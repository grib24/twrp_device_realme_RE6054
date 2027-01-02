$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/gsi_keys.mk)
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)

$(call inherit-product, device/realme/RE6054/device.mk)

PRODUCT_DEVICE := RE6054
PRODUCT_NAME := twrp_RE6054
PRODUCT_BRAND := realme
PRODUCT_MODEL := Realme ums9230_latte
PRODUCT_MANUFACTURER := realme
PRODUCT_RELEASE_NAME := RE6054


PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)/prebuilt
