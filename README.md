# lms_Liquidglass

Liquid Glass: a dark glass theme for the web interface and the settings pages of Lyrion Music Server (LMS). One plugin, one choice, for every web interface: Material, Default, Classic, Light and Logic Turquoise.

No file of the server or of a web interface is changed.

## Screenshots

Choosing the theme in the LMS settings:

![Settings, Interface, with Theme set to Liquid Glass](screenshots/settings.jpg)

Material:

![Home page of Material](screenshots/material.jpg)

Default:

![Default web interface](screenshots/default.jpg)

Classic:

![Classic web interface](screenshots/classic.jpg)

## Install

Needs LMS 9.0 or later. Use one of these two ways, not both.

**From LMS itself:** open **Settings > Manage Plugins**, add this address under **Additional Repositories** and save:

```
https://raw.githubusercontent.com/MadPatrick/lms_repo/main/repo.xml
```

Then tick **Liquid Glass** in the list of plugins, save and restart LMS. New versions show up on the same page.

**With git:** clone this repository as `LiquidGlass` in the `Plugins` folder of LMS and restart LMS. On Debian:

```
sudo git clone https://github.com/MadPatrick/lms_Liquidglass.git /var/lib/squeezeboxserver/Plugins/LiquidGlass
sudo systemctl restart lyrionmusicserver
```

Then choose **Settings > Interface > Theme > Liquid Glass**.

In Material, every browser switches to the theme as soon as you open or reload it. You can still pick another theme in Material itself (menu > Interface > Theme) for one browser. Choosing **Standard** in the LMS settings brings back the theme a browser had before.

## Update

Installed from LMS: update on the page **Manage Plugins**, as with other plugins. Installed with git:

```
sudo git -C /var/lib/squeezeboxserver/Plugins/LiquidGlass pull
```

Changes in colours and style show up after reloading the page. Restart LMS when `Plugin.pm`, `strings.txt`, `install.xml` or a file in `HTML` has changed.

## Remove

Choose **Standard** in the LMS settings and reload Material once in your browsers. Then remove the plugin on the page **Manage Plugins**, or delete the folder `LiquidGlass` if you installed it with git. Delete the file `material-skin/themes/dark/Liquid-Glass.css` in the LMS prefs folder and restart LMS.

## New version

Raise the version number in `install.xml` and push. GitHub then makes the release with the zip file and updates `repo.xml` by itself. [lms_repo](https://github.com/MadPatrick/lms_repo) picks that up within six hours.
