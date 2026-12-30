<div align="center">

<img src="icons/new/io.dbeaver.DBeaverCommunity.svg" width="72" alt=""> <img src="icons/new/opencode.svg" width="72" alt=""> <img src="icons/restored/org.telegram.desktop.svg" width="72" alt="">

# Breezier

El tema de íconos Breeze para KDE Plasma, ampliado para apps de terceros<br>con ayuda de IA.

<a href="README.md"><img src="docs/lang-en.png" height="34" alt="English"></a> <a href="README.es.md"><img src="docs/lang-es-on.png" height="34" alt="Español"></a>

<sub>Dark y Light · Miles de íconos · Las carpetas siguen tu esquema de colores</sub>

<br>

<img src="docs/hero.png" width="100%" alt="Íconos de 36 apps con el mismo estilo Breeze, como Firefox, Steam, Blender, OpenCode y DBeaver">

</div>

Breezier es Breeze con más apps. Mantiene el aspecto de KDE y suma a tus otras apps, para que el menú y el panel se vean como un solo conjunto.

- **Más apps.** Los íconos nuevos se dibujan a partir del logo de cada app.
- **A pedido.** Si falta la tuya, [pídela](#pedir-un-ícono).
- **Completo.** Es un tema entero, con carpetas, tipos de archivo e íconos del sistema, basado en Breeze Chameleon.

<div align="center">
<img src="docs/preview.png" alt="Íconos nuevos en 128, 48, 32 y 22 píxeles">
</div>

## Instalar

```sh
git clone --depth 1 https://github.com/gabialonso/breezier.git
cd breezier
./install.sh
```

<div align="center">
<img src="docs/install.webp" width="620" alt="El instalador: eliges el idioma, eliges Dark, Light o las dos, y ves cómo se instalan los íconos">
</div>

El instalador está en 11 idiomas y nunca pide permisos de administrador. Copia los íconos a `~/.local/share/icons` y, si quieres, los aplica.

> [!NOTE]
> Probado en Plasma 6.8 (Fedora 45). Otras versiones 6.x deberían funcionar, pero no están probadas.

<details>
<summary>Actualizar o desinstalar</summary>

<br>

Para actualizar, ejecuta `git pull && ./install.sh` en la misma carpeta.

Para desinstalar, abre Preferencias del sistema → Iconos, elige otro tema y borra este desde ahí.

</details>

## Pedir un ícono

[Abre un issue](../../issues/new?template=icon-request.yml) con el nombre de la app y la línea `Icon=` de su archivo `.desktop`.

Una IA adapta el logo al estilo Breeze siguiendo [esta guía](AGENTS.md): conserva la forma y los colores, y agrega solo el sombreado. Una persona revisa cada ícono antes de sumarlo.

## Qué hay adentro

```text
icons/new        íconos dibujados para este proyecto
icons/restored   íconos recuperados de packs anteriores
upstream/        Breeze Chameleon, la base
install.sh       instalador
```

## Créditos

- [Breeze Chameleon](https://github.com/L4ki/Breeze-Chameleon-Icons), de L4ki, la base de este tema. Puedes [apoyar al autor](https://www.paypal.com/paypalme/VesnaLazic).
- [Breeze](https://invent.kde.org/frameworks/breeze-icons), del KDE Visual Design Group, de donde viene el estilo.
- [Simple Icons](https://simpleicons.org), la fuente principal de los logos que sirven de plantilla para los íconos nuevos.

<div align="center">
<br>
<sub>Licencia <a href="LICENSE">GPL-3.0</a>. Los logos y los nombres son de sus dueños, que no tienen relación con este proyecto.</sub>
</div>
