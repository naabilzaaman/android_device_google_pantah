#
# SPDX-FileCopyrightText: 2021-2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/google/pantah
DEVICE_CODENAME := panther
VENDOR_PATH := vendor/google/panther

# Halcyon Flags (defined before inheriting vendor/halcyon/config/common.mk)
WITH_GMS := true
TARGET_SUPPORTS_64_BIT_APPS := true
TARGET_ENABLE_BLUR := true

# Inherit AOSP device configuration first
$(call inherit-product, device/google/gs201/aosp_common.mk)
$(call inherit-product, $(DEVICE_PATH)/device-$(DEVICE_CODENAME).mk)

# Inherit common Halcyon configuration AFTER AOSP so Halcyon overrides take precedence
$(call inherit-product, vendor/halcyon/config/common.mk)

# Inherit proprietary vendor blobs
$(call inherit-product, $(VENDOR_PATH)/$(DEVICE_CODENAME)-vendor.mk)

# Disable AOSP GSI artifact path check (required when bundling vendor/gms into /system)
PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := false

# Boot animation
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080

# Device identifier (must come after all inclusions)
PRODUCT_NAME := halcyon_$(DEVICE_CODENAME)
PRODUCT_DEVICE := $(DEVICE_CODENAME)
PRODUCT_BRAND := google
PRODUCT_MODEL := Pixel 7
PRODUCT_MANUFACTURER := Google

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="panther-user 17 CP3A.261005.002.A1 16269273 release-keys" \
    BuildSystemDesc="generic_system_google-user 17 CP3A.261005.002.A1 16269273 release-keys" \
    BuildFingerprint=google/panther/panther:17/CP3A.261005.002.A1/16269273:user/release-keys \
    BuildSystemFingerprint=google/generic_system_google/generic:17/CP3A.261005.002.A1/16269273:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)

# Bundle official Google Camera and override Aperture
PRODUCT_PACKAGES += \
    GoogleCamera

# Stock Pixel Launcher, Wallpaper & Theme Suite (CP4A.261205.008.B2)
PRODUCT_PACKAGES += \
    NexusLauncherRelease \
    WallpaperPickerGoogleRelease \
    GoogleWallpaperDataClient \
    PixelThemesStub2022_and_newer \
    CustomizationBundlePrebuiltFullVersion \
    DeviceIntelligenceNetworkPrebuiltAstrea
