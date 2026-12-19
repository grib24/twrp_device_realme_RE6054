LOCAL_PATH := $(call my-dir)
RE6054_DEVICE_DIR := $(LOCAL_PATH)

ifeq ($(TARGET_DEVICE),RE6054)
include $(call all-subdir-makefiles,$(RE6054_DEVICE_DIR))

RE6054_PREBUILT_A16_DIR := $(RE6054_DEVICE_DIR)/prebuilt_a16
RE6054_OVERLAY_STAMP := $(PRODUCT_OUT)/.re6054_a16_crypto_overlay.stamp

$(RE6054_OVERLAY_STAMP): $(wildcard $(RE6054_PREBUILT_A16_DIR)/*/*/*)
	@echo "Applying Android 16 crypto & binder overlay for RE6054..."
	@for root in $(TARGET_RECOVERY_ROOT_OUT) $(TARGET_VENDOR_RAMDISK_OUT); do \
		rm -f $$root/system/etc/additional.fstab; \
		mkdir -p $$root/system/bin $$root/system/lib64 $$root/vendor/lib64; \
		cp -rf $(RE6054_PREBUILT_A16_DIR)/system/bin/* $$root/system/bin/; \
		cp -rf $(RE6054_PREBUILT_A16_DIR)/system/lib64/* $$root/system/lib64/; \
		cp -rf $(RE6054_PREBUILT_A16_DIR)/vendor/lib64/* $$root/vendor/lib64/; \
		chmod 0755 $$root/system/bin/servicemanager $$root/system/bin/keystore2; \
	done
	@touch $@

$(INSTALLED_RECOVERYIMAGE_TARGET): $(RE6054_OVERLAY_STAMP)
$(INSTALLED_VENDOR_BOOTIMAGE_TARGET): $(RE6054_OVERLAY_STAMP)
$(PRODUCT_OUT)/ramdisk-recovery.cpio: $(RE6054_OVERLAY_STAMP)
$(PRODUCT_OUT)/vendor_boot.img: $(RE6054_OVERLAY_STAMP)
endif
