#!/usr/bin/env bash
# build-theme-deb.sh - empaqueta el tema de iconos de RisingOS en un .deb
#
# Uso (desde la raiz de risingos-build):
#     bash build-theme-deb.sh [directorio_de_salida]
#
# Variables opcionales:  VERSION (por defecto 1.0.0)   MAINT ("Nombre <mail>")
#
# Toma los temas RisingOS* de config/includes.chroot/usr/share/icons/ y arma
# risingos-icon-theme_VERSION_all.deb. Se detiene (sin generar nada) si
# encuentra algo que podria traer de vuelta el problema de Whisker.
set -euo pipefail

PKG="risingos-icon-theme"
VERSION="${VERSION:-1.0.0}"
MAINT="${MAINT:-Rising Arrow <noreply@rising-arrow.com>}"
SRC="config/includes.chroot/usr/share/icons"
OUT="${1:-.}"
MAX_SVG_KB=5120      # 5 MB: ningun icono SVG razonable se acerca a esto

die() { echo "ERROR: $*" >&2; exit 1; }

command -v dpkg-deb >/dev/null 2>&1 || die "falta dpkg-deb"
[ -d "$SRC" ] || die "no encuentro $SRC (corre el script desde la raiz de risingos-build)"
[ -d "$OUT" ] || die "no existe el directorio de salida: $OUT"

mapfile -t THEMES < <(find "$SRC" -mindepth 1 -maxdepth 1 -type d -name 'RisingOS*' \
                          -exec test -f '{}/index.theme' \; -print | sort)
[ "${#THEMES[@]}" -gt 0 ] || die "no hay temas RisingOS* con index.theme en $SRC"

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/usr/share/icons" "$STAGE/DEBIAN"

echo "Temas incluidos:"
for t in "${THEMES[@]}"; do
    cp -a "$t" "$STAGE/usr/share/icons/"
    echo "  - $(basename "$t")"
done
# las caches se regeneran en la instalacion
find "$STAGE/usr/share/icons" -name 'icon-theme.cache' -delete

# --- controles ---------------------------------------------------------------
big="$(find "$STAGE/usr/share/icons" -type f -name '*.svg' -size +"${MAX_SVG_KB}k" -printf '%s bytes  %P\n')"
if [ -n "$big" ]; then
    echo "$big" >&2
    die "hay SVG de mas de 5 MB: un archivo asi es lo que traba el panel. Reemplazalo antes de empaquetar."
fi

abs="$(find "$STAGE/usr/share/icons" -type l -lname '/*' -printf '%P -> %l\n')"
if [ -n "$abs" ]; then
    printf '%s\n' "$abs" | sed -n '1,20p' >&2
    die "hay enlaces simbolicos absolutos (apuntarian a rutas de esta maquina)"
fi

# (se capturan en una variable: cortar una tuberia con head + pipefail mataria el script)
broken_list="$(find "$STAGE/usr/share/icons" -xtype l -printf '%P -> %l\n')"
if [ -n "$broken_list" ]; then
    broken="$(printf '%s\n' "$broken_list" | wc -l)"
    echo "AVISO: $broken enlaces simbolicos apuntan a archivos que no existen dentro del paquete."
    echo "       Si el destino esta en el mismo tema, ya estaban rotos en el repo: el paquete los copia tal cual."
    echo "       Por tema:"
    printf '%s\n' "$broken_list" | cut -d/ -f1 | sort | uniq -c | sed 's/^/         /'
    echo "       Primeros 10:"
    printf '%s\n' "$broken_list" | sed -n '1,10p' | sed 's/^/         /'
fi

# permisos normalizados (incluida la raiz del paquete: mktemp la crea con 700)
chmod 755 "$STAGE"
find "$STAGE/usr" -type d -exec chmod 755 {} +
find "$STAGE/usr" -type f -exec chmod 644 {} +

# --- metadatos ---------------------------------------------------------------
INSTALLED_KB="$(du -sk "$STAGE/usr" | cut -f1)"
cat > "$STAGE/DEBIAN/control" <<EOF
Package: $PKG
Version: $VERSION
Architecture: all
Maintainer: $MAINT
Section: x11
Priority: optional
Homepage: https://rising-arrow.com/risingos
Installed-Size: $INSTALLED_KB
Description: Tema de iconos de RisingOS (naranja y naranja oscuro)
 Iconos de RisingOS. Incluye el logo liviano de la distribucion
 (distributor-logo) que usa el boton del menu de aplicaciones, en reemplazo
 del SVG pesado que traba Whisker Menu en la ISO 1.1 original.
EOF

cat > "$STAGE/DEBIAN/postinst" <<'EOF'
#!/bin/sh
# Regenera la cache de iconos de los temas de RisingOS.
set -e

case "$1" in
    configure)
        if command -v gtk-update-icon-cache >/dev/null 2>&1; then
            for d in /usr/share/icons/RisingOS*; do
                if [ -f "$d/index.theme" ]; then
                    gtk-update-icon-cache -q -f "$d" || true
                fi
            done
        fi
        ;;
esac

exit 0
EOF

cat > "$STAGE/DEBIAN/postrm" <<'EOF'
#!/bin/sh
# Quita las caches generadas, para que dpkg pueda borrar los directorios.
set -e

case "$1" in
    remove|purge)
        rm -f /usr/share/icons/RisingOS*/icon-theme.cache
        ;;
esac

exit 0
EOF

chmod 755 "$STAGE/DEBIAN/postinst" "$STAGE/DEBIAN/postrm"
chmod 644 "$STAGE/DEBIAN/control"
( cd "$STAGE" && find usr -type f -print0 | sort -z | xargs -0 md5sum > DEBIAN/md5sums )

# --- construir ---------------------------------------------------------------
DEB="$OUT/${PKG}_${VERSION}_all.deb"
dpkg-deb --root-owner-group -Zxz --build "$STAGE" "$DEB" >/dev/null

echo
echo "Listo: $DEB"
echo "  tamano del .deb : $(du -h "$DEB" | cut -f1)"
echo "  archivos        : $(dpkg-deb -c "$DEB" | grep -vc '/$')"
echo "  SVG mas pesado  : $(find "$STAGE/usr/share/icons" -type f -name '*.svg' -printf '%s %P\n' | sort -rn | awk 'NR==1{printf "%.0f KB  %s", $1/1024, $2}')"
