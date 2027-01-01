	const THEME = 'user:dark/Liquid-Glass', KEY = 'lms-material::', ls = window.localStorage;
	const state = on ? 'on' : 'off', seen = ls.getItem(KEY + 'liquidglass');
	const before = ls.getItem(KEY + 'theme');
	let theme = before;

	// only act when the choice in LMS has changed, so another theme chosen in Material stays possible
	if (on && seen !== 'on') {
		if (before && before !== THEME) ls.setItem(KEY + 'liquidglass-previous', before);
		theme = THEME;
	}
	else if (!on && seen === 'on' && before === THEME) {
		theme = ls.getItem(KEY + 'liquidglass-previous') || 'dark';
	}
	ls.setItem(KEY + 'liquidglass', state);

	if (theme && theme !== before) ls.setItem(KEY + 'theme', theme);

	function apply() {
		if (typeof store !== 'undefined' && theme && store.state.chosenTheme !== theme) {
			store.commit('setUiSettings', { theme: theme });
		}

		// after an update of the plugin: replace the stylesheet that the browser has kept
		const link = document.getElementById('themecss');
		if (theme === THEME && link && ls.getItem(KEY + 'liquidglass-version') !== version) {
			fetch(link.href, { cache: 'reload' }).then(() => {
				ls.setItem(KEY + 'liquidglass-version', version);
				link.href = link.href + '&lg=' + version;
			});
		}
	}

	if (document.readyState === 'complete') apply();
	else window.addEventListener('load', apply);
