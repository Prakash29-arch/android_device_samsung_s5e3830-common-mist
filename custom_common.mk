#
# SPDX-FileCopyrightText: 2026 Langsdorff
# SPDX-License-Identifier: Apache-2.0
#

TARGET_EXCLUDES_AUDIOFX := true
TARGET_DISABLE_MATLOG := true
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_SUPPORTS_QUICK_TAP := false

# EvolutionX (don't fail the build on packages missing from the tree)
TARGET_DISABLE_EPPE := true

# Inherit some common EvolutionX stuff
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_system.mk)
# Lineage-based vendor config, first one found wins
ifneq ($(wildcard vendor/evolution/config/common_full_phone.mk),)
$(call inherit-product, vendor/evolution/config/common_full_phone.mk)
else ifneq ($(wildcard vendor/lineage/config/common_full_phone.mk),)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
else
$(call inherit-product, vendor/custom/config/common_full_phone.mk)
endif

# generic_system.mk selects google mainline prebuilts that are not in the tree
PRODUCT_BUILD_IGNORE_APEX_CONTRIBUTION_CONTENTS := true

# Boot animation (panel is 1080x2408)
TARGET_BOOT_ANIMATION_RES := 1080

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
