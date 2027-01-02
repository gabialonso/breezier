# Breezier

- `icons/new`: icons drawn for this project.
- `icons/restored`: icons recovered or renamed from Breeze Chameleon or Breeze, unchanged, plus the KDE Connect, Haruna, KClock and KWeather icons from the apps themselves. Flatpak apps ask for their full ID, such as `org.videolan.VLC`.
- `icons/symbolic`: launcher categories from the original Breeze, tray icons drawn from each app's own monochrome logo, and the battery in each power mode. One color, with straight thin lines, `currentColor` and the `ColorScheme-Text` class. When Breeze and Chameleon differ, prefer Breeze's own shape: Chameleon's is rounder.
- `icons/sized`: file types, folders and other icons drawn for this project that need one drawing per size. It has the theme's own folders, such as `mimetypes/64`, and goes over the rest.
- `mime/breezier.xml`: file types that the system does not know yet. `install.sh` adds them, and removes them when you uninstall. Without the type, the icon in `mimetypes` never shows. The KDE Store packages cannot carry it. Before adding a pattern, check that no other type uses it: on a tie, KDE takes the first type in alphabetical order.
- File types with a logo all follow one rule: the sheet in the project's color, the logo solid and in one color, 25 px of optical size at 64 px and 12.7 at 32. At 16, 22 and 24 px there is no sheet, only the logo in the color of the sheet, or in the text color if it is gray.
- `upstream/dark` and `upstream/light`: Breeze Chameleon. Never edit them by hand, `scripts/sync-upstream` replaces them.
- `upstream/breeze`: the symbolic icons and the KDE app icons of the original Breeze, which go over Chameleon's. `upstream/breeze-dark` has the app icons that change on dark. Never edit them by hand, `scripts/sync-breeze` replaces them.
- `upstream/straight` and `upstream/straight-light`: the icons above with straight corners instead of rounded ones, which go over the rest. Never edit them by hand, `scripts/straighten` replaces them. A logo that is round by itself goes in the `KEEP` list of that script.
- KDE apps use their original Breeze icon. KWallet and the menu editor keep Chameleon's.
- Konsole, System Settings and the other dark tiles in `icons/new` have Breeze's shape with Chameleon's light: a 4 px highlight band at the top and a darker base. Dolphin is Breeze's folder with Chameleon's dolphin, and follows the accent color. It goes only under `org.kde.dolphin`, because other file managers use `system-file-manager`.

## Before drawing an app icon

1. Check that Breeze Chameleon does not already have the icon under another name. If it does, copy that file to `icons/restored` under the name the app uses. Look in the git history too, and in the one of [Breeze](https://invent.kde.org/frameworks/breeze-icons): it removed its third-party icons on 2025-06-06, in `fcdc255f`. When both have the app, use the one closest to the real logo.
2. Take the file name from `Icon=` in the app's `.desktop` file, exactly as written.
3. Take the logo from [Simple Icons](https://github.com/simple-icons/simple-icons) and use its path as the template. If the app is not there, use the SVG from the project's repository or brand page. Never redraw a logo from memory.
4. Simple Icons has one color. Take the other colors and the outer shape from the app's own icon.
5. Note the source in the commit message, and check in Simple Icons whether that logo has its own license or guidelines.

## Before drawing a tray icon

1. Find in the app's source code the name it asks for. If the app sends a picture instead of a name, no theme can change it.
2. Use the app's own monochrome logo, or Simple Icons. Color is only for a state, such as recording.
3. The canvas is 22×22 and the glyph takes 16×16.
4. Plasma draws the percentage over the lower half of the battery. Whatever tells the power mode goes in the upper half.

## Rules

- Do not redraw Breeze Chameleon wholesale. Redraw an inherited app icon only if it is a flat logo pasted on a background, if its logo is out of date, or if the app is popular and the icon looks out of place next to the new ones. A popular app with no icon comes before an old drawing. Folders, actions and status icons stay as they are.
- Follow the KDE guidelines for [colorful icons](https://develop.kde.org/hig/icons/colorful/) and [application icons](https://develop.kde.org/hig/icons/colorful/application/): a base and a foreground, two or three layers at most, light from above, nothing in the top and bottom 4 px. A color change casts no shadow. A metaphor of what the app does is welcome, such as a database under a database tool, as long as the logo's symbol stays.
- Redraw the logo the Breeze way. A flat logo on a circle with a shadow is not enough. Someone who knows the app must still recognise it at once: keep its symbol and its color family, and compare with the app's current logo, not an old one.
  - Build it as an object: two or three tones per shape, such as a fold down the middle, a lit and a shaded side, or a raised part that casts a shadow on a lower one.
  - Glyphs are off-white, `#fcfcfc` fading into a tint of the background, never flat white.
  - Surfaces are matte, as paper or card: no glass reflections, no white outlines, no thick side walls. A piece has a 1 px light line on its top edge and a 1 px darker base.
  - The background has a vivid vertical gradient, lighter at the top, and a darker lower rim.
  - Leave air around the glyph: about 55 to 65 % of the shape.
  - A logo with a shape of its own is the shape. A speech bubble does not go inside a circle.
  - These liberties need no permission: dropping outlines, changing the background to a circle or a straight square, raising or engraving the glyph, and leaving out a wordmark or a ring that only repeats the shape. A person still approves the result.
- Add Breeze's relief:
  - a 1 px white highlight on the top edge, 20 % opacity;
  - a copy of the shape 1 px lower, dark, 25 % opacity;
  - a long shadow at 45° towards the bottom right, `#292c2f`, that fades out.
- The canvas is 48×48. The shape takes 40×40, from 4 to 44, as Chromium does. An irregular shape may be up to 42 wide, but not taller than 40.
- The long shadow comes from the real outline of the glyph, never from a hand-drawn hull. It must not cut across the inside of a ring: pass the outer contour.
- Flatten double borders, bevels and glossy effects.
- No Mac-style tiles, that is, a logo on a rounded square. If the logo has a shape of its own, that shape is the icon. If it needs a background, use a circle or a square with straight corners.
- Plain SVG only: no embedded images, text, scripts, filters or external links. No `clip-path` either: Qt ignores part of it, and a gray square shows over the icon in Plasma.
- Do not add an icon that copies another company's logo for a third-party client. Use the client's own logo.

## Before finishing

Run `scripts/check` and `scripts/preview`, then look at `build/preview.png`. Compare the icon with the original logo, and make sure it reads at 22 px. A person approves every icon by eye before it is merged.

## Commands

- `scripts/check`: builds both themes in `build/` and checks the icons and the links.
- `scripts/preview`: draws the new icons in `build/preview.png`.
- `scripts/package`: runs the check and packs both themes in `dist/` for the KDE Store.
- `scripts/sync-upstream`: brings the latest Breeze Chameleon from the KDE Store.
- `scripts/sync-breeze`: brings the symbolic and KDE app icons from the installed `breeze-icon-theme` package. Run it after `scripts/sync-upstream`.
- `scripts/straighten`: draws the rounded folders, files, windows and tiles again with straight corners. Run it after the sync scripts and after a change in `icons/restored`, then look at the result: small glyphs near a corner can break.
- `scripts/draw-docs`: draws the README images. They show well-known apps, not Spotify, Spotifast, ZapFast, Yapfast or Polaris360.

`README.md` and `README.es.md` say the same: change both together. In `install.sh`, a new text goes in every language of `translate`, in the same order.

## Commits

Add an AI `Co-Authored-By` line only to commits that add or change icons drawn with AI. Leave it out of everything else.
