LOCAL_PATH := $(call my-dir)
RE6054_DEVICE_DIR := $(LOCAL_PATH)

ifeq ($(TARGET_DEVICE),RE6054)
include $(call all-subdir-makefiles,$(RE6054_DEVICE_DIR))

RE6054_PREBUILT_A16_DIR := $(RE6054_DEVICE_DIR)/prebuilt_a16
RE6054_OVERLAY_STAMP := $(PRODUCT_OUT)/.re6054_a16_crypto_overlay.stamp

$(RE6054_OVERLAY_STAMP): $(wildcard $(RE6054_PREBUILT_A16_DIR)/*/*/*)
	@echo "Applying isolated /a16_crypto overlay for RE6054..."
	@for root in $(TARGET_RAMDISK_OUT) $(TARGET_RECOVERY_ROOT_OUT) $(TARGET_VENDOR_RAMDISK_OUT); do \
		rm -f $$root/system/etc/twrp.fstab; \
		rm -rf $$root/a16_crypto; \
		mkdir -p $$root/a16_crypto/bin $$root/a16_crypto/lib64; \
		cp -rf $(RE6054_PREBUILT_A16_DIR)/system/bin/* $$root/a16_crypto/bin/; \
		cp -rf $(RE6054_PREBUILT_A16_DIR)/system/lib64/* $$root/a16_crypto/lib64/; \
		cp -rf $(RE6054_PREBUILT_A16_DIR)/vendor/lib64/* $$root/a16_crypto/lib64/; \
		for f in $(RE6054_PREBUILT_A16_DIR)/system/lib64/*.so $(RE6054_PREBUILT_A16_DIR)/vendor/lib64/*.so; do \
			b=$$(basename "$$f"); [ ! -e "$$root/system/lib64/$$b" ] && cp -f "$$f" "$$root/system/lib64/$$b"; \
		done; \
		chmod 0755 $$root/a16_crypto/bin/* $$root/a16_crypto/lib64/*; \
	done
	@touch $@

$(INSTALLED_RECOVERYIMAGE_TARGET): $(RE6054_OVERLAY_STAMP)
$(INSTALLED_VENDOR_BOOTIMAGE_TARGET): $(RE6054_OVERLAY_STAMP)
$(PRODUCT_OUT)/ramdisk-recovery.cpio: $(RE6054_OVERLAY_STAMP)
$(PRODUCT_OUT)/vendor_boot.img: $(RE6054_OVERLAY_STAMP)
endif
