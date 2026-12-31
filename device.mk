#
# Copyright (C) 2022-2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

## Device Path
DEVICE_PATH := device/huawei/bond

## Inherit common device
$(call inherit-product, device/huawei/hi6250-9-common/common.mk)

## Inherit vendor blobs
$(call inherit-product, vendor/huawei/bond/bond-vendor.mk)

# Audio
PRODUCT_COPY_FILES += \
    frameworks/av/services/audiopolicy/config/default_volume_tables.xml:$(TARGET_COPY_OUT_ODM)/etc/audio/volume/default_volume_tables.xml

# Display
TARGET_SCREEN_DENSITY := 480
TARGET_SCREEN_HEIGHT := 2160
TARGET_SCREEN_WIDTH := 1080

# Init
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/init/bond.rc:$(TARGET_COPY_OUT_ODM)/etc/init/bond.rc

# Overlays
PRODUCT_PACKAGES += \
    FrameworksResOverlayBond \
    WifiResOverlayBond

# Power
PRODUCT_VENDOR_PROPERTIES += \
    vendor.powerhal.config=powerhint-bond.json \
    vendor.powerhal.interaction.min=80 \
    vendor.powerhal.interaction.max=1000 \
    vendor.powerhal.interaction.offset=0
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/powerhint-bond.json:$(TARGET_COPY_OUT_VENDOR)/etc/powerhint-bond.json

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)

# USB
PRODUCT_PACKAGES += \
    android.hardware.usb@1.0-service

