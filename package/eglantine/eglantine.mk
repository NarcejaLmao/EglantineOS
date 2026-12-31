EGLANTINE_VERSION = 1.3.0
# No download: build.sh already fetched the tarball.
EGLANTINE_SOURCE =
EGLANTINE_LICENSE = GPL-3.0-or-later
EGLANTINE_TARBALL = $(BR2_EXTERNAL_EGLANTINEOS_PATH)/.cache/eglantine_v1.3.0_linux-x86_64-pgo.tar.gz
EGLANTINE_SHA256 = 2e302b42cee4d1e0737c5ec80fa5167d583856fbb7f8b01e16c4a10f16c508a0

define EGLANTINE_BUILD_CMDS
	echo "$(EGLANTINE_SHA256)  $(EGLANTINE_TARBALL)" | sha256sum -c -
	tar -xzf $(EGLANTINE_TARBALL) -C $(@D)
endef

# The tarball is flat: two programs, a library and a udev rule.
# Qt and the other libraries come from Buildroot (see the defconfig).
define EGLANTINE_INSTALL_TARGET_CMDS
	rm -rf $(TARGET_DIR)/opt/eglantine
	$(INSTALL) -D -m 0755 $(@D)/eglantine $(TARGET_DIR)/opt/eglantine/eglantine
	$(INSTALL) -D -m 0755 $(@D)/eden-cli $(TARGET_DIR)/opt/eglantine/eden-cli
	$(INSTALL) -D -m 0755 $(@D)/librenhdrum.so $(TARGET_DIR)/opt/eglantine/librenhdrum.so
	$(INSTALL) -D -m 0644 $(@D)/72-eglantine-input.rules \
		$(TARGET_DIR)/usr/lib/udev/rules.d/72-eglantine-input.rules
endef

$(eval $(generic-package))
