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
    fastbootd

PRODUCT_HOST_PACKAGES += \
    mkfs.erofs

PRODUCT_COPY_FILES += \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.system.keystore2-V4-ndk.so:$(TARGET_RECOVERY_ROOT_OUT)/system/lib64/android.system.keystore2-V4-ndk.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.security.keymint-V3-ndk.so:$(TARGET_RECOVERY_ROOT_OUT)/system/lib64/android.hardware.security.keymint-V3-ndk.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.security.rkp-V3-ndk.so:$(TARGET_RECOVERY_ROOT_OUT)/system/lib64/android.hardware.security.rkp-V3-ndk.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.system.suspend-V1-ndk.so:$(TARGET_RECOVERY_ROOT_OUT)/system/lib64/android.system.suspend-V1-ndk.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.security.aaid_aidl-cpp.so:$(TARGET_RECOVERY_ROOT_OUT)/system/lib64/android.security.aaid_aidl-cpp.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.confirmationui-V1-ndk.so:$(TARGET_RECOVERY_ROOT_OUT)/system/lib64/android.hardware.confirmationui-V1-ndk.so
