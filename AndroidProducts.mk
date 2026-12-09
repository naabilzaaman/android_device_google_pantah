#
# SPDX-FileCopyrightText: 2019 The Android Open-Source Project
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/aosp_cheetah.mk \
    $(LOCAL_DIR)/aosp_panther.mk \
    $(LOCAL_DIR)/lineage_cheetah.mk \
    $(LOCAL_DIR)/lineage_panther.mk \
    $(LOCAL_DIR)/halcyon_panther.mk \
    $(LOCAL_DIR)/halcyon_cheetah.mk

COMMON_LUNCH_CHOICES := \
    halcyon_panther-cp2a-userdebug \
    halcyon_panther-cp2a-user \
    halcyon_cheetah-cp2a-userdebug
