package Plugins::LiquidGlass::Plugin;

# Liquid Glass: one dark glass theme for every web interface (skin) of
# Lyrion Music Server. No file of the server or of a skin is changed: the
# theme is added to a skin's stylesheet at the moment it is sent out.

use strict;
use base qw(Slim::Plugin::Base);

use File::Basename qw(dirname);
use File::Path qw(make_path);
use File::Spec::Functions qw(catdir catfile);

use Slim::Utils::Log;
use Slim::Utils::Prefs;
use Slim::Utils::Strings qw(string);

my $log = Slim::Utils::Log->addLogCategory({
	category     => 'plugin.liquidglass',
	defaultLevel => 'ERROR',
	description  => 'PLUGIN_LIQUIDGLASS',
});

my $prefs       = preferences('plugin.liquidglass');
my $serverPrefs = preferences('server');

# skin => the parts of the theme it needs. Material is not here: it has its own themes, see postinitPlugin.
my %parts = (
	DEFAULT => [qw(glass.css)],
	LOGIC   => [qw(glass.css)],
	CLASSIC => [qw(glass.css classic.css)],
	EN      => [qw(glass.css classic.css)],
);

my %names = (DEFAULT => 'Default', LOGIC => 'Logic', CLASSIC => 'Classic', EN => 'EN');

sub getDisplayName { 'PLUGIN_LIQUIDGLASS' }

sub initPlugin {
	my $class = shift;

	$prefs->init({ theme => '' });

	if (main::WEBUI) {
		require Slim::Web::HTTP;
		require Slim::Web::Pages;
		require Slim::Web::Settings::Server::UserInterface;

		Slim::Web::Pages->addRawFunction(qr{^/(?:(?:Default|Logic|Classic|EN)/)?skin\.css$}i, \&_stylesheet);
		Slim::Web::Pages->addRawFunction(qr{plugins/LiquidGlass/material\.js$}, \&_materialScript);
		_extendInterfacePage();
	}

	$class->SUPER::initPlugin(@_);
}

# Material: put the theme in its theme list and let its pages follow the choice made in LMS
sub postinitPlugin {
	my $register = main::WEBUI && UNIVERSAL::can('Plugins::MaterialSkin::Plugin', 'registerPluginJS') || return;

	$register->('plugins/LiquidGlass/material.js');

	my $theme = catfile(dirname(__FILE__), 'css', 'material.css');
	my $dir   = catdir(Slim::Utils::Prefs::dir(), 'material-skin', 'themes', 'dark');
	my $link  = catfile($dir, 'Liquid-Glass.css');

	return if -l $link && readlink($link) eq $theme;

	eval {
		make_path($dir);
		unlink $link;

		# a link follows updates of this plugin by itself, a copy is refreshed at every start
		if (!eval { symlink($theme, $link) }) {
			require File::Copy;
			File::Copy::copy($theme, $link) || die "$!\n";
		}
	};
	$log->error("Can't add the theme to Material: $@") if $@;
}

# Material keeps its theme in the browser. This script, loaded by every Material page, switches the
# browser when the choice in LMS has changed, and back when the theme is switched off.
sub _materialScript {
	my ($httpClient, $response) = @_;

	return unless $httpClient->connected;

	my $on      = $prefs->get('theme') ? 1 : 0;
	my $version = (stat catfile(dirname(__FILE__), 'css', 'material.css'))[9] || 0;
	my $body    = "(function(on, version) {\n" . _read('material.js') . "})($on, '$version');\n";

	_send($httpClient, $response, 'application/javascript', $body);
}

sub _read {
	my $file = shift;

	open my $fh, '<:raw', catfile(dirname(__FILE__), 'css', $file) or do {
		$log->error("Can't read $file: $!");
		return '';
	};
	local $/;
	return scalar <$fh>;
}

sub _send {
	my ($httpClient, $response, $type, $body) = @_;

	$response->code(200);
	$response->content_type($type);
	$response->content_length(length $body);

	# the same address gives another result after the theme is switched, so don't let browsers keep it
	$response->header('Cache-Control' => 'no-cache');

	Slim::Web::HTTP::addHTTPResponse($httpClient, $response, \$body);
}

# the skin's own stylesheet, followed by the theme if that is switched on
sub _stylesheet {
	my ($httpClient, $response) = @_;

	return unless $httpClient->connected;

	my ($skin) = $response->request->uri->path =~ m{^/([^/]+)/skin\.css$}i;
	$skin = $skin ? $names{uc $skin} : $serverPrefs->get('skin');

	my $own  = Slim::Web::HTTP::getStaticContent('skin.css', { skinOverride => $skin });
	my $body = ref $own eq 'SCALAR' && defined $$own ? $$own : '';

	if ($prefs->get('theme') && $parts{uc $skin}) {
		$body .= "\n" . _read($_) for @{ $parts{uc $skin} };
	}

	_send($httpClient, $response, 'text/css', $body);
}

# adds the choice "Theme" below "Web Interface" on the Interface settings page
sub _extendInterfacePage {
	my $page = 'Slim::Web::Settings::Server::UserInterface';
	my $original = $page->can('handler') || return;

	no strict 'refs';
	no warnings 'redefine';

	*{"${page}::handler"} = sub {
		my ($class, $client, $params, @rest) = @_;

		if ($params->{saveSettings} && defined $params->{pref_liquidglass}) {
			my $new = $params->{pref_liquidglass} ? 1 : '';

			if ($new ne ($prefs->get('theme') || '')) {
				$prefs->set('theme', $new);

				# the server shows this itself when the web interface changes as well
				$params->{warning} .= '<span id="popupWarning">' . string('SETUP_SKIN_OK') . '</span>'
					if ($params->{pref_skin} || '') eq $serverPrefs->get('skin');
			}
		}

		my $html = $original->($class, $client, $params, @rest);

		if (ref $html eq 'SCALAR' && $$html) {
			my $field = eval {
				Slim::Web::HTTP::filltemplatefile('plugins/LiquidGlass/theme.html', {
					%$params,
					liquidglassTheme => $prefs->get('theme'),
				});
			};
			$log->error($@) if $@;

			if (ref $field eq 'SCALAR' && $$field) {
				$$html =~ s{(name="pref_skin".*?)(?=<div class="settingSection")}{$1$$field}s
					|| $log->warn('Interface page looks different, no place found for the theme choice');
			}
		}

		return $html;
	};
}

1;
