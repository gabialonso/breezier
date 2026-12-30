<div align="center">

<img src="icons/new/io.dbeaver.DBeaverCommunity.svg" width="72" alt=""> <img src="icons/new/opencode.svg" width="72" alt=""> <img src="icons/restored/org.telegram.desktop.svg" width="72" alt="">

# Breeze Chameleon Extras

**El tema de íconos Breeze para KDE Plasma, ampliado para apps de terceros con ayuda de IA.**

[English](README.md) · Español

<img src="docs/hero.png" width="100%" alt="Íconos de 36 apps con el mismo estilo Breeze, como Firefox, Steam, Blender, OpenCode y DBeaver">

</div>

Es un fork de [Breeze Chameleon](https://github.com/L4ki/Breeze-Chameleon-Icons), de L4ki. Mantiene el pack completo, con carpetas que siguen tu esquema de colores, y agrega los íconos de apps que faltan.

## Qué agrega

- **Íconos nuevos**, dibujados a partir del logo oficial de cada app.
- **Íconos que se habían perdido.** Algunas apps tenían ícono en una versión anterior del pack, o solo en una de sus dos variantes. Volvieron a las dos.
- **Nombres corregidos.** Algunos íconos existían con un nombre que la app no usa, o apuntaban a otra app.
- **Íconos a pedido.** [Pedí el tuyo](../../issues/new?template=icon-request.yml).

<img src="docs/preview.png" width="100%" alt="Los íconos nuevos en 128, 48, 32 y 22 píxeles">

## Instalar

Necesitás `git` y `make`. La descarga ocupa unos 250 MB en disco.

```sh
git clone --depth 1 https://github.com/gabialonso/breeze-chameleon-extras.git
cd breeze-chameleon-extras
make install
```

Después abrí Preferencias del sistema → Iconos y elegí **Breeze Chameleon Extras Dark** o **Light**. No hace falta tener el pack original.

Para actualizar, ejecutá `git pull && make install`.

## Pedir un ícono

[Abrí un issue](../../issues/new?template=icon-request.yml) con:

1. el nombre de la app;
2. la línea `Icon=` de su archivo `.desktop`;
3. un enlace a su logo oficial en SVG.

## Cómo se hacen los íconos

Una IA dibuja cada ícono a partir del logo oficial, siguiendo [una guía escrita](AGENTS.md): conservar la forma y los colores del logo, y sumar solo el relieve de Breeze. Una persona compara cada ícono con el original antes de agregarlo. Los commits que agregan íconos dibujados con IA lo dicen.

Los íconos que vienen de Breeze Chameleon y de Breeze no los hizo este proyecto.

<details>
<summary>Cómo está organizado el repositorio</summary>

<br>

| | |
|---|---|
| `icons/new` | Íconos dibujados para este proyecto |
| `icons/restored` | Íconos recuperados o renombrados de Breeze Chameleon y Breeze |
| `upstream` | Breeze Chameleon tal como se publica en la KDE Store, sin cambios |
| `docs` | Imágenes de este README |

`make` los une en `build`. Los íconos de `icons` tienen prioridad sobre los de `upstream`.

| | |
|---|---|
| `make check` | Controla los íconos y los enlaces |
| `make preview` | Dibuja la vista previa de los íconos nuevos |
| `make dist` | Empaqueta los dos temas |
| `make sync` | Trae el último Breeze Chameleon de la KDE Store |

`make check` y `make preview` necesitan `xmllint` e ImageMagick.

</details>

## Créditos

- **[L4ki](https://github.com/L4ki)**, autor de Breeze Chameleon, la base de este proyecto. El historial de este repositorio conserva ese trabajo desde 2019. Los packs originales [Dark](https://store.kde.org/p/1281798) y [Light](https://store.kde.org/p/1298508) están en la KDE Store, y podés [apoyar al autor](https://www.paypal.com/paypalme/VesnaLazic).
- **[KDE Visual Design Group](https://invent.kde.org/frameworks/breeze-icons)**, autores de Breeze: Uri Herrera, Ken Vermette, Andrew Lake, Alexey Varfolomeev, Alessandro Longo, varlesh, Andreas Kainz y otros.
- **[Simple Icons](https://simpleicons.org)**, por el contorno del logo de DBeaver.

## Licencia

[GPL-3.0](LICENSE), igual que Breeze Chameleon. Breeze es LGPL-3.0 o posterior.

Los logos y los nombres son de sus dueños, y este proyecto no tiene relación con ellos. Si un logo es tuyo y querés que se saque, abrí un issue.
