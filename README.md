# risingos-build

Sistema de construcción de **RisingOS**, una distribución Linux basada en Debian 13 (Trixie), creada por [Rising Arrow](https://rising-arrow.com) para la comunidad de software libre hispanohablante y latinoamericana.

Este repositorio contiene todo lo necesario para generar la ISO: la configuración de `live-build`, las listas de paquetes por *flavor*, los hooks de personalización, el repositorio APT de RisingOS y, como submódulos, las aplicaciones propias.

- Sitio: <https://rising-arrow.com/risingos>
- Descargas (ISO): <https://sourceforge.net/projects/risingos-linux/>
- English summary: see the end of this file.

## Flavors

Hoy el build genera un único flavor: **`xfce`** (versión 1.1). El sistema está organizado por flavors, cada uno con su propia lista de paquetes, sus hooks y su configuración de Calamares, para poder sumar otros en el futuro.

## Requisitos

Un equipo Debian 13 (o derivado) con acceso a `sudo` y conexión a internet. Como mínimo:

```bash
sudo apt install git live-build debootstrap xorriso squashfs-tools
```

Las versiones con las que se construye hoy la ISO son `live-build 1:20250505+deb13u1`, `debootstrap 1.0.141`, `xorriso 1.5.6` y `squashfs-tools 4.6.1`.

## Cómo construir la ISO

Cloná el repositorio **con submódulos** (las aplicaciones propias viven en sus propios repositorios):

```bash
git clone --recurse-submodules https://github.com/RisingOS-Linux/risingos-build.git
cd risingos-build
```

Primero hacé una corrida en seco, que prepara el flavor pero no ejecuta `lb build`:

```bash
./build.sh xfce --dry-run
```

Si todo sale bien, construí la ISO:

```bash
./build.sh xfce
```

El script:

1. Limpia los symlinks y archivos que haya dejado un build anterior.
2. Enlaza la lista de paquetes, los hooks y los `.deb` del flavor elegido.
3. Ejecuta `sudo lb clean --purge`, `sudo lb config` y `sudo lb build`.
4. Guarda el registro completo en `build-<flavor>-<fecha>.log`.

El resultado es `RisingOS-amd64.hybrid.iso`, una imagen que arranca tanto desde medios ópticos como desde USB. Las ISO no se versionan en este repositorio: se publican en SourceForge.

## Estructura del repositorio

```
build.sh                  # punto de entrada del build (./build.sh xfce)
build-theme-deb.sh        # empaqueta los temas de íconos RisingOS en un .deb
auto/                     # scripts de live-build
config/
  package-lists-flavors/  # lista de paquetes de cada flavor
  packages.chroot/        # .deb propios incluidos en todos los flavors
  packages-chroot-flavors/<flavor>/   # .deb propios de un solo flavor
  hooks/flavors/<flavor>/ # hooks de personalización por flavor
  includes.chroot/        # archivos que se copian tal cual al sistema
apt-repo/                 # copia del repositorio APT de RisingOS
rising-ia/                # submódulo: Rising IA
rising-update/            # submódulo: Rising Update
rising-welcome/           # submódulo: Rising Welcome
risingbiz/                # submódulo: RisingBiz
rising-today/             # submódulo: Rising Today
```

### Aplicaciones como submódulos

Cada aplicación propia vive en su propio repositorio y se enlaza acá como submódulo de Git. Para trabajar en una de ellas, hacé los cambios dentro de su carpeta (es un repositorio independiente), subilos allí y después actualizá el puntero en este repositorio con un commit.

### Paquetes propios y flavors

Los `.deb` que viven en `config/packages-chroot-flavors/<flavor>/` se enlazan solo cuando se construye ese flavor. Un `.deb` copiado como archivo real (no symlink) en `config/packages.chroot/` queda disponible en todos los flavors.

## Aplicaciones propias

| Aplicación | Descripción |
|---|---|
| [Rising Welcome](https://github.com/RisingOS-Linux/rising-welcome) | Asistente de bienvenida, distingue modo live de sistema instalado |
| [Rising IA](https://github.com/RisingOS-Linux/rising-ia) | Instalador y lanzador de IA local |
| [Rising Update](https://github.com/RisingOS-Linux/rising-update) | Actualizador con icono en la bandeja del sistema |
| [RisingBiz](https://github.com/RisingOS-Linux/risingbiz) | Gestión de negocio: clientes, productos, ventas e insumos |
| [Rising Today](https://github.com/RisingOS-Linux/rising-today) | Tablero personal con reloj, clima, agenda, tareas, correo y notas |

Rising Welcome, Rising IA, Rising Update y Rising Today son aplicaciones GTK4 en Python; RisingBiz es una aplicación web en PHP. Todas se publican bajo GPL-3.0-or-later.

## Repositorio APT

RisingOS tiene su propio repositorio, para recibir actualizaciones de las aplicaciones sin esperar una nueva ISO. Para agregarlo en cualquier sistema Debian:

```bash
curl -fsSL https://repo.rising-arrow.online/dists/stable/rising-os-repo-key.asc \
  | sudo gpg --dearmor -o /usr/share/keyrings/risingos.gpg

echo "deb [signed-by=/usr/share/keyrings/risingos.gpg] https://repo.rising-arrow.online stable main" \
  | sudo tee /etc/apt/sources.list.d/risingos.list

sudo apt update
```

Huella de la clave de firma: `0D63 7544 D88A 900D 93A4 45D2 5E8D 42A8 95F5 943D`.

## Licencias

Las aplicaciones propias de RisingOS (Rising Welcome, Rising IA, Rising Update, RisingBiz y Rising Today) se publican bajo **GPL-3.0-or-later**; cada una incluye su archivo `LICENSE`. Los paquetes que vienen de Debian conservan sus licencias originales, que se pueden consultar en `/usr/share/doc/<paquete>/copyright` de un sistema instalado.

## Reportar problemas

Si encontrás un error en RisingOS o en alguna de las aplicaciones, abrí un *issue* en este repositorio, indicando el flavor y la versión de la ISO.

---

## English summary

**risingos-build** is the build system for **RisingOS**, a Debian 13 (Trixie)-based Linux distribution made by [Rising Arrow](https://rising-arrow.com). It holds the `live-build` configuration, per-flavor package lists and hooks, the RisingOS APT repository and, as Git submodules, the in-house applications (Rising Welcome, Rising IA, Rising Update, RisingBiz and Rising Today), each with its own repository.

**Requirements:** a Debian 13 host with `sudo`, plus `git live-build debootstrap xorriso squashfs-tools`.

**Build:**

```bash
git clone --recurse-submodules https://github.com/RisingOS-Linux/risingos-build.git
cd risingos-build
./build.sh xfce --dry-run   # prepare the flavor without building
./build.sh xfce             # build the ISO
```

The result is `RisingOS-amd64.hybrid.iso`, bootable from optical media and USB. Build logs are saved as `build-<flavor>-<date>.log`. ISOs are published on [SourceForge](https://sourceforge.net/projects/risingos-linux/).

**Flavors:** currently `xfce` (released). The build system is organized per flavor so others can be added later.

**Licenses:** RisingOS' in-house applications (Rising Welcome, Rising IA, Rising Update, RisingBiz and Rising Today) are GPL-3.0-or-later; Debian packages keep their original licenses.
