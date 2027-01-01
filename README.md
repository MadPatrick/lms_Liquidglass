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

Clone this repository as `LiquidGlass` in the `Plugins` folder of LMS and restart LMS. On Debian:

```
sudo git clone https://github.com/MadPatrick/lms_Liquidglass.git /var/lib/squeezeboxserver/Plugins/LiquidGlass
sudo systemctl restart lyrionmusicserver
```

Then choose **Settings > Interface > Theme > Liquid Glass**.

In Material, every browser switches to the theme as soon as you open or reload it. You can still pick another theme in Material itself (menu > Interface > Theme) for one browser. Choosing **Standard** in the LMS settings brings back the theme a browser had before.

## Update

```
sudo git -C /var/lib/squeezeboxserver/Plugins/LiquidGlass pull
```

Changes in colours and style show up after reloading the page. Restart LMS when `Plugin.pm`, `strings.txt` or a file in `HTML` has changed.

## Remove

Choose **Standard** in the LMS settings and reload Material once in your browsers. Then remove the folder `LiquidGlass` and the file `material-skin/themes/dark/Liquid-Glass.css` in the LMS prefs folder, and restart LMS.
