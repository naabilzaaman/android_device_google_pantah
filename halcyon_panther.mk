#
# SPDX-FileCopyrightText: 2021-2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/google/pantah
DEVICE_CODENAME := panther
VENDOR_PATH := vendor/google/panther

# Inherit some common Halcyon stuff
$(call inherit-product, vendor/halcyon/config/common.mk)

# Inherit AOSP device configuration
$(call inherit-product, $(DEVICE_PATH)/aosp_$(DEVICE_CODENAME).mk)

# Device identifier. This must come after all inclusions
PRODUCT_NAME := halcyon_$(DEVICE_CODENAME)
PRODUCT_SYSTEM_BRAND := google
PRODUCT_SYSTEM_MANUFACTURER := Google
PRODUCT_SYSTEM_NAME := generic_system_google

# Boot animation
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080

# Halcyon Flags
TARGET_SUPPORTS_64_BIT_APPS := true
TARGET_ENABLE_BLUR := true
WITH_GMS := true

HALCYON_MAINTAINER := Nabil Zaman
HALCYON_BUILD_TYPE := Unofficial

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="panther-user 17 CP3A.261005.002.A1 16269273 release-keys" \
    BuildSystemDesc="generic_system_google-user 17 CP3A.261005.002.A1 16269273 release-keys" \
    BuildFingerprint=google/panther/panther:17/CP3A.261005.002.A1/16269273:user/release-keys \
    BuildSystemFingerprint=google/generic_system_google/generic:17/CP3A.261005.002.A1/16269273:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)

$(call inherit-product, $(VENDOR_PATH)/$(DEVICE_CODENAME)-vendor.mk)

# Disable artifact path requirement check for GMS system files
PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := false
