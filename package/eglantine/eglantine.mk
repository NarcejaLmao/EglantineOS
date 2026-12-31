EGLANTINE_VERSION = 1.3.0
# No download: build.sh already fetched the AppImage.
EGLANTINE_SOURCE =
EGLANTINE_LICENSE = GPL-3.0-or-later
EGLANTINE_APPIMAGE = $(BR2_EXTERNAL_EGLANTINEOS_PATH)/appimage/eglantine_v1_3_0_linux-x86_64-pgo.AppImage
EGLANTINE_SHA256 = cbf2396ae97019e4a6e1e4891b3e412c5d6d10d45694edabd11b53b2feeea404

# Unpacked at build time: no FUSE needed and faster startup.
define EGLANTINE_BUILD_CMDS
	echo "$(EGLANTINE_SHA256)  $(EGLANTINE_APPIMAGE)" | sha256sum -c -
	cp $(EGLANTINE_APPIMAGE) $(@D)/app.AppImage
	chmod +x $(@D)/app.AppImage
	cd $(@D) && ./app.AppImage --appimage-extract >/dev/null
endef

define EGLANTINE_INSTALL_TARGET_CMDS
	rm -rf $(TARGET_DIR)/opt/eglantine
	mkdir -p $(TARGET_DIR)/opt
	cp -a $(@D)/squashfs-root $(TARGET_DIR)/opt/eglantine
	chmod -R a+rX $(TARGET_DIR)/opt/eglantine
endef

$(eval $(generic-package))
