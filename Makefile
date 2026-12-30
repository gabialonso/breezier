SHELL := bash
name := breeze-chameleon-extras
themes := build/$(name)-dark build/$(name)-light
new := $(sort $(wildcard icons/new/*.svg))
shown := $(filter-out %.polaris360.svg,$(new))
all := $(new) $(sort $(wildcard icons/restored/*.svg))
icons := $(or $(XDG_DATA_HOME),$(HOME)/.local/share)/icons

.PHONY: build check preview install dist sync

build:
	@for v in Dark Light; do \
		t=build/$(name)-$${v,,}; mkdir -p $$t && \
		cp -a --remove-destination upstream/$${v,,}/. $$t/ && \
		cp --remove-destination $(all) $$t/apps/48/ && \
		sed -i -E "s/^(Name[^=]*)=.*/\1=Breeze Chameleon Extras $$v/; \
			s/^(Comment[^=]*)=.*/\1=Breeze icons for KDE Plasma, expanded for third-party apps/; \
			s/^Inherits=.*/Inherits=breeze,hicolor/" $$t/index.theme || exit 1; \
	done

check: build
	@xmllint --noout $(all)
	@! grep -lE '<(image|script|foreignObject|text)|href="[^#]' $(new)
	@for f in $(all); do \
		test "$$(magick -background none "$$f" -format '%[fx:w==h]' info:)" = 1 || { echo "$$f: not square"; exit 1; }; \
	done
	@links=$$(find $(themes) -name '*.svg' -xtype l -lname '[!/]*'); test -z "$$links" || { echo "broken links: $$links"; exit 1; }
	@echo "$(words $(all)) icons ok"

preview:
	for z in 128 48 32 22; do \
		magick montage -background '#1b1e20' -density 384 $(shown) -resize $${z}x$$z -geometry 136x$$((z + 16)) -tile x1 miff:-; \
	done | magick - -append +repage docs/preview.png

install: build
	mkdir -p "$(icons)"
	cp -a --remove-destination $(themes) "$(icons)"

dist: check
	mkdir -p dist
	for t in $(notdir $(themes)); do tar -cJf dist/$$t.tar.xz -C build $$t; done

sync:
	scripts/sync-upstream
