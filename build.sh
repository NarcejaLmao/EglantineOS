#!/bin/sh
# Usage: ./build.sh [make target]   (x86_64 Linux host, ~40 GB free)
# Downloads and compiler output are cached in .cache/ and reused.
set -e
cd "$(dirname "$0")"
# Uploading through a browser or zip drops the executable bit; restore it.
chmod +x build.sh board/post-build.sh board/post-image.sh board/overlay/usr/bin/*
APP=appimage/eglantine_v1_3_0_linux-x86_64-pgo.AppImage
URL=https://github.com/Eglantine-Community/Eglantine/releases/download/v1.3.0/eglantine_v1.3.0_linux-x86_64-pgo.AppImage
mkdir -p appimage .cache
if [ ! -f "$APP" ]; then
	curl -fL --retry 3 -o "$APP.part" "$URL"
	mv "$APP.part" "$APP"
fi
[ -d buildroot ] || git clone --depth 1 -b 2026.11 https://github.com/buildroot/buildroot
make -C buildroot O="$PWD/output" BR2_EXTERNAL="$PWD" eglantineos_defconfig
make -C output "$@"
