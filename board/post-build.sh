#!/bin/sh
set -e
W="$TARGET_DIR/etc/systemd/system/multi-user.target.wants"
mkdir -p "$W"
for s in eglantine eglantine-wifi; do
	ln -sf /usr/lib/systemd/system/$s.service "$W/$s.service"
done
cp "$BR2_EXTERNAL_EGLANTINEOS_PATH/board/grub.cfg" "$BINARIES_DIR/efi-part/EFI/BOOT/grub.cfg"

# Ship the license notices in the image.
mkdir -p "$TARGET_DIR/usr/share/licenses/eglantineos"
cp "$BR2_EXTERNAL_EGLANTINEOS_PATH/LICENSE" "$BR2_EXTERNAL_EGLANTINEOS_PATH/THIRD_PARTY_NOTICES.md" \
	"$TARGET_DIR/usr/share/licenses/eglantineos/"

# Fail the build if any library the app needs is missing from the image.
missing=
for lib in $(find "$TARGET_DIR/opt/eglantine" -type f -exec "$HOST_DIR/bin/x86_64-linux-readelf" -d {} \; |
		sed -n 's/.*(NEEDED).*\[\(.*\)\]/\1/p' | sort -u); do
	[ -n "$(find "$TARGET_DIR/lib" "$TARGET_DIR/usr/lib" "$TARGET_DIR/opt/eglantine" -name "$lib" -print -quit)" ] ||
		missing="$missing $lib"
done
[ -z "$missing" ] || { echo "Missing libraries:$missing" >&2; exit 1; }

# A liblua that is not linked to libm crashes Weston and WirePlumber at boot.
for lib in "$TARGET_DIR"/usr/lib/liblua.so.*; do
	"$HOST_DIR/bin/x86_64-linux-readelf" -d "$lib" | grep -q 'NEEDED.*libm\.so' ||
		{ echo "$lib is not linked to libm; run: make -C output lua-dirclean all" >&2; exit 1; }
done
