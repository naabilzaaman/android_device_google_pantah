#
# SPDX-FileCopyrightText: 2021-2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit some common Halcyon stuff
$(call inherit-product, vendor/halcyon/config/common.mk)

# Inherit device configuration
$(call inherit-product, device/google/pantah/device-panther.mk)

# Inherit vendor blobs
$(call inherit-product, vendor/google/panther/panther-vendor.mk)

# Boot animation
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080

# Halcyon Flags
TARGET_SUPPORTS_64_BIT_APPS := true
TARGET_ENABLE_BLUR := true
WITH_GMS := true

HALCYON_MAINTAINER := Nabil Zaman
HALCYON_BUILD_TYPE := Unofficial

PRODUCT_NAME := halcyon_panther
PRODUCT_DEVICE := panther
PRODUCT_BRAND := google
PRODUCT_MODEL := Pixel 7
PRODUCT_MANUFACTURER := Google

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="panther-user 17 CP3A.261005.002.A1 16269273 release-keys" \
    BuildFingerprint=google/panther/panther:17/CP3A.261005.002.A1/16269273:user/release-keys \
    DeviceProduct=panther
