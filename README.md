<div align="center">

<img src="docs/banner.webp" width="100%" alt="Breezier: Breeze icon theme for KDE Plasma, expanded for 3rd-party apps, powered by AI">

<a href="README.md"><img src="docs/lang-en-on.webp" width="104" alt="English"></a> <a href="README.es.md"><img src="docs/lang-es.webp" width="104" alt="Español"></a>

</div>

Breezier brings the apps you install into the look of KDE Plasma, so the launcher and the panel read as one set. It is a complete theme in Dark and Light, based on Breeze Chameleon, with folders, file types and system icons. If an app is missing, you can [ask for it](#request-an-icon).

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/apps-light.webp">
  <img src="docs/apps-dark.webp" width="100%" alt="An application launcher with 30 icons in the same style, among them Firefox, Vivaldi, Telegram, Discord, Steam, Heroic, OBS Studio, Blender, GIMP, VS Code, Zed, Proton VPN, Bottles and Dolphin">
</picture>

Folders take the accent color of your Plasma color scheme.

<img src="docs/folders.webp" width="100%" alt="Two Dolphin windows with the same folders: blue on the dark theme, purple on the light theme">

## Install

```sh
git clone --depth 1 https://github.com/gabialonso/breezier.git
cd breezier
./install.sh
```

<div align="center">
<img src="docs/install.gif" width="680" alt="The installer in Konsole: press Enter and watch the icons install">
</div>

The installer speaks 11 languages, takes yours from the system and never asks for root. It copies Dark and Light to `~/.local/share/icons` and applies the one that matches your color scheme. It also adds file types that your system may not know yet, such as `.swift`, `.vue` or `.blood`, to `~/.local/share/mime`, so that they get their icon. If you switch between light and dark later, run it again or choose the other Breezier in your icon settings.

> [!NOTE]
> Tested on Plasma 6.8 (Fedora 45). Other 6.x versions should work, but are untested. The installer also applies the theme on GNOME, Cinnamon, XFCE and MATE, which is untested too.

**Update:** run `./install.sh` in the same folder and choose Update. It runs `git pull` and installs again.

**Uninstall:** run `./install.sh` and choose Uninstall. It removes both themes and the file types.

## Request an icon

[Open an issue](../../issues/new?template=icon-request.yml) with the name of the app and the `Icon=` line of its `.desktop` file.

An AI draws the icon from the app's own logo, following [this guide](AGENTS.md): the shape and colors stay, and Breeze's shading is added. A person approves every icon before it goes in.

## What's inside

```text
icons/new        app icons drawn for this project
icons/restored   app icons recovered from earlier packs
icons/symbolic   launcher and tray icons, in one color
icons/sized      file type and folder icons drawn for this project
mime/            file types that the system does not know yet
upstream/        Breeze Chameleon, the base, and Breeze's symbolic and KDE app icons
docs/            images of this page
scripts/         checks, previews, packages and upstream sync
install.sh       installer
```

## Credits

- [Breeze Chameleon](https://github.com/L4ki/Breeze-Chameleon-Icons) by L4ki, the base of this theme. You can [support the author](https://www.paypal.com/paypalme/VesnaLazic).
- [Breeze](https://invent.kde.org/frameworks/breeze-icons) by the KDE Visual Design Group, where the style and the symbolic icons come from.
- [Simple Icons](https://simpleicons.org), the main source of the logos used as templates for new icons, and [Devicon](https://devicon.dev), for some file types.

## License

[GPL-3.0](LICENSE). Logos and names belong to their owners, who are not affiliated with this project.
