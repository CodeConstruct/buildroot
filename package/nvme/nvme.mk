################################################################################
#
# nvme
#
################################################################################

NVME_VERSION = 2.13
NVME_SITE = $(call github,linux-nvme,nvme-cli,v$(NVME_VERSION))
NVME_LICENSE = GPL-2.0+
NVME_LICENSE_FILES = LICENSE
NVME_DEPENDENCIES = libnvme

$(eval $(meson-package))
