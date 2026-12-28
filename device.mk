LOCAL_PATH := device/realme/RE6054

PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_VIRTUAL_AB_OTA := true
PRODUCT_SHIPPING_API_LEVEL := 33

SPRD_VENDOR_RAMDISK_FILES := \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/recovery/root,vendor_ramdisk)

PRODUCT_COPY_FILES += $(SPRD_VENDOR_RAMDISK_FILES)
PRODUCT_COPY_FILES += $(LOCAL_PATH)/prebuilt/dtb/dtb.img:$(PRODUCT_OUT)/dtb.img
SPRD_VENDOR_RAMDISK_FILES :=

PRODUCT_PACKAGES += \
    android.system.keystore2-V4-ndk \
    android.system.keystore2-V4-ndk.recovery \
    android.hardware.security.keymint-V3-ndk \
    android.hardware.security.keymint-V3-ndk.recovery \
    android.hardware.security.rkp-V3-ndk \
    android.system.suspend-V1-ndk \
    android.security.aaid_aidl-cpp \
    android.hardware.confirmationui-V1-ndk \
    android.hardware.common-V2-ndk \
    libhidlmemory \
    check_f2fs \
    dump.erofs \
    f2fs_io \
    fsck.erofs \
    sg_write_buffer \
    checkpoint_gc \
    snapuserd \
    android.hardware.fastboot@1.0-impl-mock \
    android.hardware.fastboot@1.0-impl-mock.recovery \
    android.hardware.health-service.example_recovery \
    android.hardware.health@2.0-service \
    android.hardware.health@2.1-impl-2.1 \
    fastbootd \
    hwservicemanager

PRODUCT_HOST_PACKAGES += \
    mkfs.erofs
