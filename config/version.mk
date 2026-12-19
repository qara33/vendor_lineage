PRODUCT_VERSION_MAJOR = 24
PRODUCT_VERSION_MINOR = 0

ifeq ($(LINEAGE_VERSION_APPEND_TIME_OF_DAY),true)
    LINEAGE_BUILD_DATE := $(shell date -u +%Y%m%d_%H%M%S)
else
    LINEAGE_BUILD_DATE := $(shell date -u +%Y%m%d)
endif

# LOS+ community build type (no OFFICIAL/UNOFFICIAL)
LINEAGE_BUILDTYPE := COMMUNITY
LINEAGE_EXTRAVERSION :=

# Build variant (GAPPS/VANILLA)
ifeq ($(WITH_GMS),true)
    PLUS_BUILD_ZIP_TYPE := GAPPS
else
    PLUS_BUILD_ZIP_TYPE := VANILLA
endif

# Maintainer string
PLUS_MAINTAINER ?= Unknown

LINEAGE_VERSION_SUFFIX := $(LINEAGE_BUILD_DATE)-$(LINEAGE_BUILDTYPE)-$(PLUS_BUILD_ZIP_TYPE)$(LINEAGE_EXTRAVERSION)-$(LINEAGE_BUILD)

# Internal version
LINEAGE_VERSION := $(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(LINEAGE_VERSION_SUFFIX)

# Display version
LINEAGE_DISPLAY_VERSION := $(PRODUCT_VERSION_MAJOR)-$(LINEAGE_VERSION_SUFFIX)

# LineageOS / LOS+ version properties
PRODUCT_PRODUCT_PROPERTIES += \
    ro.lineage.version=$(LINEAGE_VERSION) \
    ro.lineage.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.lineage.build.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.lineage.releasetype=$(LINEAGE_BUILDTYPE) \
    ro.plus.name=LOS+ \
    ro.plus.ziptype=$(PLUS_BUILD_ZIP_TYPE) \
    ro.plus.maintainer=$(PLUS_MAINTAINER) \
    ro.plus.buildtype=$(LINEAGE_BUILDTYPE)
