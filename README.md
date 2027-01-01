# lms_Liquidglass

Liquid Glass: a dark glass theme for the web interface and the settings pages of Lyrion Music Server (LMS 9.x).

## Contents

- `LiquidGlass/` is a plugin. It adds a "Theme" choice below "Web Interface" in Settings, Interface. The theme is added to the stylesheet of the selected web interface (Default, Logic, Classic, EN) when it is sent out. No file of the server or of a skin is changed.
- `material/Liquid-Glass.css` is a user theme for the Material skin. It then shows up in the theme list of Material.

## Install the plugin

1. Copy the folder `LiquidGlass` to the `Plugins` folder of LMS (Debian package: `/var/lib/squeezeboxserver/Plugins/`).
2. Make the files readable for the LMS user (`squeezeboxserver`).
3. Restart LMS.
4. Choose "Liquid Glass" at Settings, Interface, Theme.

Remove the folder and restart LMS to uninstall.

## Install the Material theme

Copy `material/Liquid-Glass.css` to `<LMS prefs folder>/material-skin/themes/dark/` (Debian package: `/var/lib/squeezeboxserver/prefs/material-skin/themes/dark/`). No restart is needed. Choose "Liquid Glass" in the theme list of Material (Material shows the dash as a space).
