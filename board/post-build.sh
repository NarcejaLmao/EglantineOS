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

# The app runs its own PipeWire. The system-wide copies would hold the sound card.
for u in pipewire.service pipewire.socket pipewire-manager.socket pipewire-pulse.service \
	pipewire-pulse.socket wireplumber.service; do
	ln -sf /dev/null "$TARGET_DIR/etc/systemd/system/$u"
done

# Fail the build on symbols the app needs that the image's libraries lack
# (such as Qt built without a feature) or libraries linked without a dependency. The target loader only resolves them.
libs="$TARGET_DIR/lib:$TARGET_DIR/usr/lib:$TARGET_DIR/opt/eglantine"
for bin in opt/eglantine/eglantine opt/eglantine/eden-cli usr/bin/weston; do
	bad=$(LD_TRACE_LOADED_OBJECTS=1 LD_WARN=1 LD_BIND_NOW=1 \
		"$TARGET_DIR/lib64/ld-linux-x86-64.so.2" --library-path "$libs" \
		"$TARGET_DIR/$bin" 2>&1 | grep -E "undefined symbol|not found|Relink .*IFUNC" || true)
	[ -z "$bad" ] || { echo "$bin cannot start:" >&2; echo "$bad" >&2; exit 1; }
done
