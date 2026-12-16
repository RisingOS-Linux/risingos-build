# Rising Update

Notificador y actualizador de sistema para [RisingOS](https://rising-arrow.com/risingos). Vive en la bandeja de XFCE, chequea cada 24 horas si hay actualizaciones y te avisa con una notificación cuando las hay.

Es una aplicación GTK4 hecha en Python.

## Qué hace

- Revisa las actualizaciones disponibles en los repositorios de Debian y en el repositorio propio de RisingOS.
- También chequea las actualizaciones de las aplicaciones Flatpak instaladas.
- Si encuentra novedades, muestra una notificación.
- Permite aplicar la actualización (`apt upgrade` y `flatpak update`) desde una ventana simple, con un solo clic y confirmación de contraseña.
- Se inicia automáticamente con la sesión.

Funciona con dos procesos: un proceso liviano que queda en segundo plano en la bandeja, sin cargar GTK4 para gastar poca memoria en reposo, y la ventana de actualización, que se abre en un proceso aparte solo cuando hace falta.

## Requisitos

Python 3, PyGObject, GTK4, polkit y pkexec (la lista completa está en `debian/control`).

## Instalación

En RisingOS ya viene incluida. En cualquier otro sistema Debian, agregá primero el [repositorio APT de RisingOS](https://github.com/RisingOS-Linux/risingos-build#repositorio-apt) y después:

```bash
sudo apt update
sudo apt install rising-update
```

Desde el código fuente:

```bash
sudo make install      # instala en /usr
sudo make uninstall    # desinstala
make deb               # genera el paquete .deb
```

Después de `make install`, verificá la regla de sudo con `sudo visudo -cf /etc/sudoers.d/rising-update`.

## Consideraciones de seguridad

Rising Update instala una regla en `/etc/sudoers.d/rising-update` con una sola línea:

```
%sudo ALL=(root) NOPASSWD: /usr/bin/apt-get -y update
```

Permite a los miembros del grupo `sudo` ejecutar **únicamente** `apt-get -y update` sin contraseña, para que el chequeo automático en segundo plano no abra un diálogo de contraseña cada 24 horas. No concede sudo en general. La actualización real (`apt upgrade`) siempre pide confirmación con `pkexec` cuando apretás el botón en la ventana.

## Estructura del proyecto

```
src/rising-update   # la aplicación
assets/             # íconos, lanzador y regla de sudo
po/, locale/        # traducciones (gettext)
debian/             # empaquetado
Makefile
```

## Licencia

GPL-3.0-or-later. Ver el archivo [LICENSE](LICENSE).

Desarrollado por Francisco Galaso, [Rising Arrow](https://rising-arrow.com).

---

**English summary:** Rising Update is the update notifier and updater for RisingOS (GTK4, Python). It lives in the XFCE tray, checks every 24 hours for updates from the Debian and RisingOS repositories and for installed Flatpak applications, shows a notification and lets you apply them (`apt upgrade` + `flatpak update`) from a simple window with password confirmation. It installs a sudoers rule that allows only `apt-get -y update` without a password; the actual upgrade always asks for confirmation through `pkexec`. Install with `sudo apt install rising-update` from the RisingOS APT repository, or `sudo make install` from source. Licensed under GPL-3.0-or-later.
