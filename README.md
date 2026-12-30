<div align="center">

<img src="icons/new/io.dbeaver.DBeaverCommunity.svg" width="72" alt=""> <img src="icons/new/opencode.svg" width="72" alt=""> <img src="icons/restored/org.telegram.desktop.svg" width="72" alt="">

# Breeze Chameleon Extras

**Breeze icon theme for KDE Plasma, expanded for 3rd-party apps, powered by AI.**

English · [Español](README.es.md)

<img src="docs/hero.png" width="100%" alt="Icons of 36 apps in the same Breeze style, such as Firefox, Steam, Blender, OpenCode and DBeaver">

</div>

This is a fork of [Breeze Chameleon](https://github.com/L4ki/Breeze-Chameleon-Icons) by L4ki. It keeps the whole pack, with folders that follow your color scheme, and adds the app icons that are missing.

## What it adds

- **New icons**, drawn from each app's official logo.
- **Icons that were lost.** Some apps had an icon in an earlier version of the pack, or only in one of its two variants. They are back in both.
- **Fixed names.** Some icons existed under a name the app does not use, or pointed to a different app.
- **Icons on request.** [Ask for yours](../../issues/new?template=icon-request.yml).

<img src="docs/preview.png" width="100%" alt="The new icons at 128, 48, 32 and 22 pixels">

## Install

You need `git` and `make`. The download takes about 250 MB on disk.

```sh
git clone --depth 1 https://github.com/gabialonso/breeze-chameleon-extras.git
cd breeze-chameleon-extras
make install
```

Then open System Settings → Icons and choose **Breeze Chameleon Extras Dark** or **Light**. You do not need the original pack.

To update, run `git pull && make install`.

## Request an icon

[Open an issue](../../issues/new?template=icon-request.yml) with:

1. the name of the app;
2. the `Icon=` line of its `.desktop` file;
3. a link to its official logo in SVG.

## How the icons are made

An AI draws each icon from the official logo, following [a written guide](AGENTS.md): keep the shape and colors of the logo, and add only the relief of Breeze. A person compares every icon with the original before it is added. Commits that add icons drawn with AI say so.

The icons that come from Breeze Chameleon and Breeze were not made by this project.

<details>
<summary>How the repository is organized</summary>

<br>

| | |
|---|---|
| `icons/new` | Icons drawn for this project |
| `icons/restored` | Icons recovered or renamed from Breeze Chameleon and Breeze |
| `upstream` | Breeze Chameleon as published in the KDE Store, unchanged |
| `docs` | Images of this README |

`make` joins them in `build`. The icons in `icons` win over the ones in `upstream`.

| | |
|---|---|
| `make check` | Checks the icons and the links |
| `make preview` | Draws the preview of the new icons |
| `make dist` | Packs both themes |
| `make sync` | Brings the latest Breeze Chameleon from the KDE Store |

`make check` and `make preview` need `xmllint` and ImageMagick.

</details>

## Credits

- **[L4ki](https://github.com/L4ki)**, author of Breeze Chameleon, the base of this project. The history of this repository keeps that work since 2019. You can get the original [Dark](https://store.kde.org/p/1281798) and [Light](https://store.kde.org/p/1298508) packs in the KDE Store and [support the author](https://www.paypal.com/paypalme/VesnaLazic).
- **[KDE Visual Design Group](https://invent.kde.org/frameworks/breeze-icons)**, authors of Breeze: Uri Herrera, Ken Vermette, Andrew Lake, Alexey Varfolomeev, Alessandro Longo, varlesh, Andreas Kainz and others.
- **[Simple Icons](https://simpleicons.org)**, for the outline of the DBeaver logo.

## License

[GPL-3.0](LICENSE), like Breeze Chameleon. Breeze is LGPL-3.0 or later.

Logos and names belong to their owners, and this project is not affiliated with them. If a logo is yours and you want it removed, open an issue.
