Format: 3.0 (quilt)
Source: gnome-keyring
Binary: gnome-keyring, gnome-keyring-pkcs11, libpam-gnome-keyring
Architecture: any
Version: 48.0-1+deb13r1
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Dmitry Shachnev <mitya57@debian.org>, Iain Lane <laney@debian.org>, Jeremy Bícha <jbicha@ubuntu.com>, Tim Lunn <tim@feathertop.org>
Homepage: https://wiki.gnome.org/GnomeKeyring
Standards-Version: 4.7.0
Vcs-Browser: https://salsa.debian.org/gnome-team/gnome-keyring
Vcs-Git: https://salsa.debian.org/gnome-team/gnome-keyring.git
Build-Depends: debhelper-compat (= 13), dh-sequence-gnome, dpkg-build-api (= 1), ca-certificates, dbus <!nocheck>, docbook-xml, docbook-xsl, libgck-1-dev (>= 3.3.4), libgcr-3-dev (>= 3.27.90), libgcrypt20-dev (>= 1.2.2), libglib2.0-dev (>= 2.80), libglib2.0-doc, libp11-kit-dev (>= 0.15.1), libpam0g-dev, libselinux1-dev [linux-any], libsystemd-dev [linux-any], libtasn1-6-dev, libtasn1-bin, meson, openssh-client, python3:native <!nocheck>, systemd-dev [linux-any], xsltproc
Package-List:
 gnome-keyring deb gnome optional arch=any
 gnome-keyring-pkcs11 deb libs optional arch=any
 libpam-gnome-keyring deb admin optional arch=any
Checksums-Sha1:
 ea4575e0ff0c2bb89bd43c04a8e45e5bf5589b64 767428 gnome-keyring_48.0.orig.tar.xz
 7617143a45907670e11b254c4c13a8d274ff5b52 20948 gnome-keyring_48.0-1+deb13r1.debian.tar.xz
Checksums-Sha256:
 f20518c920e9ea3f9c9b8b44be8c50d8d7feecd0dd5624960f77bd2ca4fbeb9d 767428 gnome-keyring_48.0.orig.tar.xz
 6ca08ca0c85e3fb688872130ebb99f45c7a335e37f688a823a01c9f513606677 20948 gnome-keyring_48.0-1+deb13r1.debian.tar.xz
Files:
 d19a99eadeb5d92774b7960c51d1c5dc 767428 gnome-keyring_48.0.orig.tar.xz
 9ac891c6f821ad9745454e4c34231d4e 20948 gnome-keyring_48.0-1+deb13r1.debian.tar.xz
