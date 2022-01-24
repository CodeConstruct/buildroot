################################################################################
#
# mctp
#
################################################################################

MCTP_VERSION = 71c090503e54ab18e9b5adbcc16b7056ed2dd9b2
MCTP_SITE = https://github.com/CodeConstruct/mctp
MCTP_SITE_METHOD = git
MCTP_LICENSE = GPL-2.0
MCTP_LICENSE_FILES = LICENSE
MCTP_DEPENDENCIES = host-pkgconf
MCTP_CONF_OPTS = -Dtests=false

$(eval $(meson-package))

ifeq ($(BR2_PACKAGE_SYSTEMD),y)
MCTP_DEPENDENCIES += systemd
MCTP_POST_INSTALL_TARGET_HOOKS += MCTP_INSTALL_DBUS_CONF
endif

ifeq ($(BR2_PACKAGE_MCTP_DEBUG_TOOLS),y)
MCTP_POST_INSTALL_TARGET_HOOKS += MCTP_INSTALL_DEBUG
endif

define MCTP_INSTALL_INIT_SYSTEMD
	$(INSTALL) -D -m 644 $(@D)/conf/mctpd.service \
		$(TARGET_DIR)/usr/lib/systemd/system/mctpd.service
endef

define MCTP_INSTALL_DBUS_CONF
	$(INSTALL) -D -m 644 $(@D)/conf/mctpd-dbus.conf \
		$(TARGET_DIR)/usr/share/dbus-1/system.d/mctpd.conf
endef

define MCTP_INSTALL_DEBUG
	$(INSTALL) -D -m 755 $(@D)/buildroot-build/mctp-req $(TARGET_DIR)/usr/bin/mctp-req
	$(INSTALL) -D -m 755 $(@D)/buildroot-build/mctp-echo $(TARGET_DIR)/usr/bin/mctp-echo
	$(INSTALL) -D -m 755 $(@D)/buildroot-build/mctp-bench $(TARGET_DIR)/usr/bin/mctp-bench
endef
