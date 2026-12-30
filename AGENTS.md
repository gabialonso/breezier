# Drawing an icon

- `icons/new`: icons drawn for this project.
- `icons/restored`: icons recovered or renamed from Breeze Chameleon or Breeze, unchanged.
- `upstream`: the original pack. Never edit it by hand, `make sync` overwrites it.

## Before drawing

1. Check that Breeze Chameleon does not already have the icon under another name. If it does, copy that file to `icons/restored` under the name the app uses. Look in the git history too: some icons were removed.
2. Take the file name from `Icon=` in the app's `.desktop` file, exactly as written.
3. Take the logo from [Simple Icons](https://github.com/simple-icons/simple-icons) and use its path as the template. If the app is not there, use the SVG from the project's repository or brand page. Never redraw a logo from memory.
4. Simple Icons has one color. Take the other colors and the outer shape from the app's own icon.
5. Note the source in the commit message, and check in Simple Icons whether that logo has its own license or guidelines.

## Rules

- Keep the logo's geometry, proportions, colours and outer shape. Someone who knows the app must recognise it at once.
- Add only Breeze's relief:
  - a slight vertical gradient around the original background colour, lighter at the top;
  - a 1 px white highlight on the top edge, 20 % opacity;
  - a copy of the shape 1 px lower, black, 20 % opacity;
  - a long shadow at 45° towards the bottom right that fades out.
- The canvas is 48×48 and the shape takes 42×42, from 3 to 45.
- The long shadow starts at the outline of the glyph. It must not cut across the inside of a ring or an open shape.
- Flatten double borders, bevels and glossy effects.
- Plain SVG only: no embedded images, text, scripts, filters or external links.
- Do not add an icon that copies another company's logo for a third-party client. Use the client's own logo.

## Before finishing

Run `make check preview` and look at `docs/preview.png`. Compare the icon with the original logo, and make sure it reads at 22 px. A person approves every icon by eye before it is merged.

## Commands

- `make check`: checks the icons and the links.
- `make preview`: draws `docs/preview.png`.
- `make sync`: brings the latest Breeze Chameleon from the KDE Store.
- `make dist`: packs both themes for the KDE Store.

`README.md` and `README.es.md` say the same: change both together. In `install.sh`, a new text goes in every language of `translate`, in the same order.

## Commits

Add an AI `Co-Authored-By` line only to commits that add or change icons drawn with AI. Leave it out of everything else.
