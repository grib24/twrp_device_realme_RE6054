LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),RE6054)
include $(call all-subdir-makefiles,$(LOCAL_PATH))

RE6054_PREBUILT_A16_DIR := $(LOCAL_PATH)/prebuilt_a16

.PHONY: re6054_a16_crypto_overlay
re6054_a16_crypto_overlay:
	@echo "Applying Android 16 crypto & binder overlay for RE6054..."
	@rm -f $(TARGET_RECOVERY_ROOT_OUT)/system/etc/additional.fstab
	@mkdir -p $(TARGET_RECOVERY_ROOT_OUT)/system/bin $(TARGET_RECOVERY_ROOT_OUT)/system/lib64 $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
	@cp -rf $(RE6054_PREBUILT_A16_DIR)/system/bin/* $(TARGET_RECOVERY_ROOT_OUT)/system/bin/
	@cp -rf $(RE6054_PREBUILT_A16_DIR)/system/lib64/* $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/
	@cp -rf $(RE6054_PREBUILT_A16_DIR)/vendor/lib64/* $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64/
	@chmod 0755 $(TARGET_RECOVERY_ROOT_OUT)/system/bin/servicemanager $(TARGET_RECOVERY_ROOT_OUT)/system/bin/keystore2

$(INSTALLED_RECOVERYIMAGE_TARGET): re6054_a16_crypto_overlay
$(INSTALLED_VENDOR_BOOTIMAGE_TARGET): re6054_a16_crypto_overlay
$(PRODUCT_OUT)/ramdisk-recovery.cpio: re6054_a16_crypto_overlay
$(PRODUCT_OUT)/vendor_boot.img: re6054_a16_crypto_overlay
endif
