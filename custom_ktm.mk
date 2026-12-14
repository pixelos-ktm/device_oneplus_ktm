#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from ktm device
$(call inherit-product, device/oneplus/ktm/device.mk)

# Inherit some common PixelOS stuff.
$(call inherit-product, vendor/custom/config/common_full_phone.mk)

PRODUCT_NAME := custom_ktm
PRODUCT_DEVICE := ktm
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := PLQ110

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

# Online Virtual A/B OTA (net.pixelos.ota) & dynamic wallpaper theming default
PRODUCT_PACKAGES += \
    Updater \
    PixelOSUpdaterOverlayKtm \
    PixelOSThemingDefaultsOverlayKtm

PRODUCT_COPY_FILES += \
    vendor/custom/config/permissions/privapp-permissions-custom.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-custom.xml

PRODUCT_PRODUCT_PROPERTIES += \
    net.pixelos.build_type=unofficial \
    remote_provisioning.enable_rkpd=true \
    remote_provisioning.hostname=remoteprovisioning.googleapis.com

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi-user 16 BP2A.250605.015 1785914195466 release-keys" \
    BuildFingerprint=OnePlus/PLQ110/OP6113L1:16/BP2A.250605.015/B.19fa10c_b26ef2_b26ef5:user/release-keys \
    BuildSystemFingerprint=OnePlus/PLQ110/OP6113L1:16/BP2A.250605.015/B.19fa10c_b26ef2_b26ef5:user/release-keys \
    DeviceName=OP6113L1 \
    DeviceProduct=PLQ110 \
    SystemDevice=OP6113L1 \
    SystemName=PLQ110
