# Rising Welcome

Asistente de bienvenida de [RisingOS](https://rising-arrow.com/risingos). Es un tour guiado de 7 pantallas que se ejecuta al iniciar sesión y te ayuda a empezar a usar el sistema.

Es una aplicación GTK4 hecha en Python.

## Qué incluye

Las siete pantallas del tour:

1. **Bienvenida**
2. **Actualizaciones**: actualiza el sistema pidiendo permisos de administrador con Polkit.
3. **Tour del escritorio**
4. **Personalización**
5. **Aplicaciones preinstaladas**
6. **Rising IA**: integración con el [instalador de IA local](https://github.com/RisingOS-Linux/rising-ia).
7. **Final**

Rising Welcome distingue si estás probando RisingOS en modo live o si ya lo instalaste, y adapta el mensaje de bienvenida y el paso de actualización en cada caso.

## Requisitos

Python 3.11 o superior, PyGObject, GTK4, polkit y pkexec (la lista completa está en `debian/control`).

## Instalación

En RisingOS ya viene incluida. En cualquier otro sistema Debian, agregá primero el [repositorio APT de RisingOS](https://github.com/RisingOS-Linux/risingos-build#repositorio-apt) y después:

```bash
sudo apt update
sudo apt install rising-welcome
```

Para generar el paquete `.deb` desde el código fuente:

```bash
dpkg-buildpackage -us -uc -b
```

## Estructura del proyecto

```
src/rising-welcome   # la aplicación
assets/              # estilos, íconos y capturas del tour
po/, locale/         # traducciones (gettext)
debian/              # empaquetado
Makefile
```

## Licencia

GPL-3.0-or-later. Ver el archivo [LICENSE](LICENSE).

Desarrollado por Francisco Galaso, [Rising Arrow](https://rising-arrow.com).

---

**English summary:** Rising Welcome is the welcome assistant for RisingOS: a 7-screen guided tour (GTK4, Python) that runs at login. It covers system updates (via Polkit), a desktop tour, customization, preinstalled applications and integration with Rising IA, and it tells live mode apart from an installed system. Install with `sudo apt install rising-welcome` from the RisingOS APT repository, or build the package with `dpkg-buildpackage -us -uc -b`. Licensed under GPL-3.0-or-later.
