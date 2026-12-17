#
# SPDX-FileCopyrightText: 2020 The Android Open-Source Project
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The Calyx Institute
# SPDX-License-Identifier: Apache-2.0
#

# Kernel
TARGET_LINUX_KERNEL_VERSION := 6.1
TARGET_KERNEL_DEVICE := raviole
TARGET_KERNEL_DIR := device/google/$(TARGET_KERNEL_DEVICE)-kernels/$(TARGET_LINUX_KERNEL_VERSION)
TARGET_KERNEL_PLATFORM_SOURCE := google/gs-$(TARGET_LINUX_KERNEL_VERSION)

# Inherit from gs101
include device/google/gs101/common.mk

# Overlays
PRODUCT_PACKAGES += \
    DeviceAsWebcamRaviole \
    FrameworkResOverlayProductRaviole \
    FrameworkResOverlayVendorRaviole \
    GoogleConfigOverlayRaviole \
    ONSOverlayVendorRaviole \
    PixelNfcOverlayRaviole \
    SafetyRegulatoryInfoOverlayProductRaviole \
    SconeCbrsOverlay \
    SystemUIGoogleOverlayVendorRaviole

PRODUCT_PACKAGES += \
    DMServiceOverlayVendorRaven \
    FrameworkResOverlayProductRaven \
    FrameworkResOverlayVendorRaven \
    PixelNfcOverlayRaven \
    PixelUwbOverlayR4 \
    SettingsGoogleOverlayProductRaven \
    SettingsGoogleRavenOverlay \
    SettingsOverlayG8V0U \
    SettingsOverlayGF5KQ \
    SettingsOverlayGLU0G \
    SystemUIGoogleOverlayProductRaven \
    SystemUIGoogleOverlayVendorRaven

PRODUCT_PACKAGES += \
    ApertureOverlayRaven \
    LineageSdkOverlayRaviole \
    SettingsOverlayRaviole

# PowerShare
include hardware/google/pixel/powershare/device.mk

# Preinstalled packages
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/sysconfig/preinstalled-packages-prebuilt-product.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/preinstalled-packages-prebuilt-product.xml \
    $(DEVICE_PATH)/sysconfig/preinstalled-packages-prebuilt-system_ext.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/sysconfig/preinstalled-packages-prebuilt-system_ext.xml

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/$(DEVICE_CODENAME)/product.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/$(DEVICE_CODENAME)/vendor.prop

# Recovery
PRODUCT_COPY_FILES += \
    device/google/gs101/conf/init.recovery.device.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.raven.rc

PRODUCT_PACKAGES += \
    init.recovery.raven.touch.rc

# SecureElement
PRODUCT_PACKAGES += \
    android.hardware.secure_element@1.2-service-gto-ese2

# Shipping API level
PRODUCT_SHIPPING_API_LEVEL := 31

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# UWB
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.uwb.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.uwb.xml

# Vibrator
PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/lib/android.hardware.vibrator-V2-ndk.so \
    system/lib64/android.hardware.vibrator-V2-ndk.so

# VINTF
DEVICE_MANIFEST_FILE += \
    $(DEVICE_PATH)/vintf/manifest.xml
DEVICE_PRODUCT_COMPATIBILITY_MATRIX_FILE += \
    $(DEVICE_PATH)/vintf/device_framework_matrix_product.xml
