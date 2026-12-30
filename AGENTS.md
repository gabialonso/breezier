# Drawing an icon

- `icons/new`: icons drawn for this project.
- `icons/restored`: icons recovered or renamed from Breeze Chameleon or Breeze, unchanged.
- `upstream`: the original pack. Never edit it by hand, `make sync` overwrites it.

## Before drawing

1. Check that Breeze Chameleon does not already have the icon under another name. If it does, copy that file to `icons/restored` under the name the app uses. Look in the git history too: some icons were removed.
2. Take the file name from `Icon=` in the app's `.desktop` file, exactly as written.
3. Start from the official SVG logo: the project's repository first, then its brand page. Never redraw a logo from memory. Note the source in the commit message.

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

## Commits

Add an AI `Co-Authored-By` line only to commits that add or change icons drawn with AI. Leave it out of everything else.
