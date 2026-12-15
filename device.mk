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
    android.hardware.common-V2-ndk.vendor \
    android.hardware.common-V2-ndk \
    libhidlmemory.vendor \
    libhidlmemory \
    libclang_rt.ubsan_standalone-aarch64-android \
    libclang_rt.ubsan_standalone-aarch64-android.vendor \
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
