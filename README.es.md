<div align="center">

<img src="docs/banner.webp" width="100%" alt="Breezier: tema de íconos Breeze para KDE Plasma, ampliado para apps de terceros con ayuda de IA">

<a href="README.md"><img src="docs/lang-en.webp" width="104" alt="English"></a> <a href="README.es.md"><img src="docs/lang-es-on.webp" width="104" alt="Español"></a>

</div>

Breezier lleva las apps que instalas al estilo de KDE Plasma, para que el menú y el panel se vean como un solo conjunto. Es un tema completo en Dark y Light, basado en Breeze Chameleon, con carpetas, tipos de archivo e íconos del sistema. Si falta una app, puedes [pedirla](#pedir-un-ícono).

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/apps-light.webp">
  <img src="docs/apps-dark.webp" width="100%" alt="Un menú de aplicaciones con 30 íconos del mismo estilo, entre ellos Firefox, Vivaldi, Telegram, Discord, Steam, Heroic, OBS Studio, Blender, GIMP, VS Code, Zed, Proton VPN, Bottles y Dolphin">
</picture>

Las carpetas toman el color de acento de tu esquema de colores de Plasma.

<img src="docs/folders.webp" width="100%" alt="Dos ventanas de Dolphin con las mismas carpetas: azules en el tema oscuro, violetas en el claro">

## Instalar

```sh
git clone --depth 1 https://github.com/gabialonso/breezier.git
cd breezier
./install.sh
```

<div align="center">
<img src="docs/install.gif" width="680" alt="El instalador en Konsole: pulsas Enter y ves cómo se instalan los íconos">
</div>

El instalador está en 11 idiomas, toma el tuyo del sistema y nunca pide permisos de administrador. Copia Dark y Light a `~/.local/share/icons` y aplica la que coincide con tu esquema de colores. También agrega a `~/.local/share/mime` tipos de archivo que tu sistema quizás no conoce todavía, como `.swift`, `.vue` o `.blood`, para que tengan su ícono. Si después cambias entre claro y oscuro, vuelve a correrlo o elige el otro Breezier en la configuración de íconos.

> [!NOTE]
> Probado en Plasma 6.8 (Fedora 45). Otras versiones 6.x deberían funcionar, pero no están probadas. El instalador también aplica el tema en GNOME, Cinnamon, XFCE y MATE, que tampoco está probado.

**Actualizar:** ejecuta `./install.sh` en la misma carpeta y elige Actualizar. Corre `git pull` y vuelve a instalar.

**Desinstalar:** ejecuta `./install.sh` y elige Desinstalar. Quita los dos temas y los tipos de archivo.

## Pedir un ícono

[Abre un issue](../../issues/new?template=icon-request.yml) con el nombre de la app y la línea `Icon=` de su archivo `.desktop`.

Una IA dibuja el ícono a partir del logo de la app, siguiendo [esta guía](AGENTS.md): la forma y los colores se mantienen, y se agrega el sombreado de Breeze. Una persona aprueba cada ícono antes de sumarlo.

## Qué hay adentro

```text
icons/new        íconos de apps dibujados para este proyecto
icons/restored   íconos de apps recuperados de packs anteriores
icons/symbolic   íconos del menú y la bandeja, de un color
icons/sized      íconos de tipos de archivo y carpetas dibujados para este proyecto
mime/            tipos de archivo que el sistema todavía no conoce
upstream/        Breeze Chameleon, la base, y los íconos simbólicos y de apps de KDE de Breeze
docs/            imágenes de esta página
scripts/         revisión, vistas previas, paquetes y sincronización
install.sh       instalador
```

## Créditos

- [Breeze Chameleon](https://github.com/L4ki/Breeze-Chameleon-Icons), de L4ki, la base de este tema. Puedes [apoyar al autor](https://www.paypal.com/paypalme/VesnaLazic).
- [Breeze](https://invent.kde.org/frameworks/breeze-icons), del KDE Visual Design Group, de donde vienen el estilo y los íconos simbólicos.
- [Simple Icons](https://simpleicons.org), la fuente principal de los logos que sirven de plantilla para los íconos nuevos, y [Devicon](https://devicon.dev), para algunos tipos de archivo.

## Licencia

[GPL-3.0](LICENSE). Los logos y los nombres son de sus dueños, que no tienen relación con este proyecto.
