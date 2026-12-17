# RisingBiz

Aplicación web de gestión de negocio para [RisingOS](https://rising-arrow.com/risingos): clientes, productos, ventas e insumos. Viene instalada por defecto en la distribución.

Está hecha en PHP, usa SQLite como base de datos y se sirve con Apache.

## Qué incluye

- **Asistente de configuración inicial**: el primer acceso te guía para crear el usuario administrador desde el navegador, sin pasos por terminal.
- **Clientes, productos, ventas e insumos.**
- **Gestión de usuarios**: alta, edición y baja.
- **Dashboard** con ventas, ganancia, balance e insumos.

Las contraseñas se guardan con hash, nunca en texto plano.

## Cómo funciona

Instalada desde el paquete `.deb`, la aplicación se abre en el navegador en `risingbiz.local`. El paquete ubica el código en `/usr/share/risingbiz`, la configuración en `/etc/risingbiz` y los datos en `/var/lib/risingbiz`, separados del código.

En desarrollo, si no existe `/etc/risingbiz/config.php`, la aplicación usa `storage/database.sqlite`. Ese archivo no se sube al repositorio.

La base de datos tiene cinco tablas: `clientes`, `productos`, `movimientos`, `usuarios` e `insumos` (ver `schema.sql`).

## Instalación

En RisingOS ya viene incluida. En cualquier otro sistema Debian, agregá primero el [repositorio APT de RisingOS](https://github.com/RisingOS-Linux/risingos-build#repositorio-apt) y después:

```bash
sudo apt update
sudo apt install risingbiz
```

Para generar el paquete `.deb` desde el código fuente, ejecutá desde la raíz del repositorio:

```bash
bash deb-support/build-deb.sh
```

El paquete queda en `deb-build/`.

## Estructura del proyecto

```
app/            # configuración y plantillas
public/         # páginas web y recursos (CSS e imágenes)
bootstrap.php   # arranque de la aplicación
schema.sql      # esquema de la base de datos
storage/        # base de datos de desarrollo (no se versiona)
deb-support/    # empaquetado: build-deb.sh, scripts de instalación,
                # servicio systemd y archivo de copyright
```

## Licencia

GPL-3.0-or-later. Ver el archivo [LICENSE](LICENSE).

Desarrollado por Francisco Galaso, [Rising Arrow](https://rising-arrow.com).

---

**English summary:** RisingBiz is a small-business management web app (clients, products, sales and supplies) bundled with RisingOS. It is written in PHP with SQLite and served by Apache. It includes a first-run setup wizard that creates the administrator from the browser, user management and a dashboard with sales, profit, balance and supplies. Install with `sudo apt install risingbiz` from the RisingOS APT repository, or build the package with `bash deb-support/build-deb.sh`. Licensed under GPL-3.0-or-later.
