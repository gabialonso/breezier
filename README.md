<div align="center">

<img src="icons/new/io.dbeaver.DBeaverCommunity.svg" width="72" alt=""> <img src="icons/new/opencode.svg" width="72" alt=""> <img src="icons/restored/org.telegram.desktop.svg" width="72" alt="">

# Breezier

Breeze icon theme for KDE Plasma, expanded for 3rd-party apps,<br>powered by AI.

<a href="README.md"><img src="docs/lang-en-on.png" height="34" alt="English"></a> <a href="README.es.md"><img src="docs/lang-es.png" height="34" alt="Español"></a>

<sub>Dark and Light · Thousands of icons · Folders follow your color scheme</sub>

<br>

<img src="docs/hero.png" width="100%" alt="Icons of 36 apps in the same Breeze style, such as Firefox, Steam, Blender, OpenCode and DBeaver">

</div>

Breezier is Breeze with more apps. It keeps the look of KDE and brings your other apps into it, so the menu and the panel look like one set.

- **More apps.** New icons are drawn from the logo of each app.
- **On request.** If yours is missing, [ask for it](#request-an-icon).
- **Complete.** It is a full theme, with folders, file types and system icons, based on Breeze Chameleon.

<div align="center">
<img src="docs/preview.png" alt="New icons at 128, 48, 32 and 22 pixels">
</div>

## Install

```sh
git clone --depth 1 https://github.com/gabialonso/breezier.git
cd breezier
./install.sh
```

<div align="center">
<img src="docs/install.webp" width="620" alt="The installer: choose a language, choose Dark, Light or both, and watch the icons install">
</div>

The installer speaks 11 languages and never asks for root. It copies the icons to `~/.local/share/icons` and, if you want, applies them.

> [!NOTE]
> Tested on Plasma 6.8 (Fedora 45). Other 6.x versions should work, but are untested.

<details>
<summary>Update or uninstall</summary>

<br>

To update, run `git pull && ./install.sh` in the same folder.

To uninstall, open System Settings → Icons, choose another theme and delete this one there.

</details>

## Request an icon

[Open an issue](../../issues/new?template=icon-request.yml) with the name of the app and the `Icon=` line of its `.desktop` file.

An AI adapts the logo to the Breeze style, following [this guide](AGENTS.md): it keeps the shape and colors, and adds only the shading. A person checks every icon before it is added.

## What's inside

```text
icons/new        icons drawn for this project
icons/restored   icons recovered from earlier packs
upstream/        Breeze Chameleon, the base
install.sh       installer
```

## Credits

- [Breeze Chameleon](https://github.com/L4ki/Breeze-Chameleon-Icons) by L4ki, the base of this theme. You can [support the author](https://www.paypal.com/paypalme/VesnaLazic).
- [Breeze](https://invent.kde.org/frameworks/breeze-icons) by the KDE Visual Design Group, where the style comes from.
- [Simple Icons](https://simpleicons.org), the main source of the logos used as templates for new icons.

<div align="center">
<br>
<sub>Licensed under <a href="LICENSE">GPL-3.0</a>. Logos and names belong to their owners, who are not affiliated with this project.</sub>
</div>
