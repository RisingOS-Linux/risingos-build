# Rising IA

Instalador gráfico de IA local para [RisingOS](https://rising-arrow.com/risingos). Con un clic, instala y configura un asistente de IA que corre en tu propia computadora: Ollama como motor, el modelo de lenguaje que elijas y Open WebUI como interfaz web.

Es una aplicación GTK4 hecha en Python.

## Qué hace

- Instala [Ollama](https://ollama.com) con su script oficial y activa su servicio.
- Descarga el modelo que elijas: **DeepSeek-R1** o **Qwen 2.5 Coder**.
- Instala Docker y levanta [Open WebUI](https://github.com/open-webui/open-webui), disponible en `http://localhost:3000`.
- Detecta si el equipo tiene una GPU NVIDIA.

## Requisitos

- Python 3.11 o superior, PyGObject, GTK4 y polkit (la lista completa está en `debian/control`).
- Conexión a internet: se descargan Ollama, Docker y el modelo elegido.

## Instalación

En RisingOS ya viene incluida. En cualquier otro sistema Debian, agregá primero el [repositorio APT de RisingOS](https://github.com/RisingOS-Linux/risingos-build#repositorio-apt) y después:

```bash
sudo apt update
sudo apt install rising-ia
```

Desde el código fuente:

```bash
sudo make install      # instala en /usr
sudo make uninstall    # desinstala
make deb               # genera el paquete .deb
```

## Consideraciones de seguridad

- Rising IA instala software de terceros y pide permisos de administrador mediante polkit para hacerlo.
- Ollama queda configurado con `OLLAMA_HOST=0.0.0.0`, es decir, escuchando en todas las interfaces de red, para que Open WebUI pueda conectarse desde Docker. Ollama no tiene autenticación: en redes que no sean de confianza conviene bloquear su puerto (11434 por defecto) con un firewall.

## Estructura del proyecto

```
src/rising-ia     # la aplicación
assets/           # estilos e íconos
po/, locale/      # traducciones (gettext)
debian/           # empaquetado
Makefile
```

## Licencia

GPL-3.0-or-later. Ver el archivo [LICENSE](LICENSE).

Desarrollado por Francisco Galaso, [Rising Arrow](https://rising-arrow.com).

---

**English summary:** Rising IA is a GTK4 installer for local AI on RisingOS. It sets up Ollama, a model of your choice (DeepSeek-R1 or Qwen 2.5 Coder) and Open WebUI (served at `http://localhost:3000`) in one click. Install with `sudo apt install rising-ia` from the RisingOS APT repository, or `sudo make install` from source. Note that Ollama is configured to listen on all network interfaces and has no authentication, so use a firewall on untrusted networks. Licensed under GPL-3.0-or-later.
