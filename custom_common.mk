#
# SPDX-FileCopyrightText: 2026 Langsdorff
# SPDX-License-Identifier: Apache-2.0
#

TARGET_EXCLUDES_AUDIOFX := true
TARGET_DISABLE_MATLOG := true
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_SUPPORTS_QUICK_TAP := false

# Inherit some common MistOS stuff
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_system.mk)
# Lineage-based vendor config, first one found wins
ifneq ($(wildcard vendor/mist/config/common_full_phone.mk),)
$(call inherit-product, vendor/mist/config/common_full_phone.mk)
else ifneq ($(wildcard vendor/lineage/config/common_full_phone.mk),)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
else
$(call inherit-product, vendor/custom/config/common_full_phone.mk)
endif

# generic_system.mk selects google mainline prebuilts that are not in the tree
PRODUCT_BUILD_IGNORE_APEX_CONTRIBUTION_CONTENTS := true

# MistOS
MISTOS_MAINTAINER := Firezine

# GApps (full GMS, no mini/pico)
WITH_GMS := true
TARGET_USES_MINI_GAPPS := false
TARGET_USES_PICO_GAPPS := false

# Pixel Launcher (GMS builds only)
TARGET_DEFAULT_PIXEL_LAUNCHER := true

# Blur off
TARGET_ENABLE_BLUR := false

# Feature flags (matches the charging_control_supports_bypass=false in common.mk)
BYPASS_CHARGE_SUPPORTED := false

# About Phone specs (Galaxy A13 4G, SM-A135F)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.mist.device.name=Galaxy\ A13 \
    ro.mist.soc=Exynos\ 850 \
    ro.mist.platform=S5E3830 \
    ro.mist.screen=6.6"\ PLS\ LCD \
    ro.mist.display=1080\ x\ 2408,\ 60\ Hz \
    ro.mist.battery=5000mAh \
    ro.mist.camera=50MP\ +\ 5MP\ +\ 2MP\ +\ 2MP \
    ro.mist.front=8MP
