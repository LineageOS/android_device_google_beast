#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

## Bluetooth
BOARD_HAVE_BLUETOOTH_RTK_TV := true
include hardware/realtek/rtkbt/rtkbt.mk

## DRM
PRODUCT_PACKAGES += \
    liboemcrypto_shim \
    libsecmem_shim

## Init
PRODUCT_PACKAGES += \
    init.amlogic.wifi_buildin.rc \
    init.recovery.beast.rc

## Keylayout (IR)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/Vendor_0001_Product_0001.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/Vendor_0001_Product_0001.kl

## Keymaster
PRODUCT_PACKAGES += \
    android.hardware.keymaster@4.1-service

## Netflix
PRODUCT_PACKAGES += \
    NetflixConfig \
    BeastNetflixConfigOverlay

## Soong Namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH) \
    device/amlogic/gx-common/compat/drm

## Wi-Fi
include hardware/realtek/wlan/wlan.mk

## Inherit from the common tree product makefile
$(call inherit-product, device/amlogic/gx-common/gx.mk)

## Inherit from the proprietary files makefile
$(call inherit-product, vendor/google/beast/beast-vendor.mk)
