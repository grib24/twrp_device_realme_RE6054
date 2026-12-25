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
		mkdir -p $$root/a16_crypto/dlopen_lib64; \
		cp -rf $$root/a16_crypto/lib64/*.so $$root/a16_crypto/dlopen_lib64/; \
		python3 -c 'import glob,os; r={b"libc++.so\0":b"liba6+.so\0",b"liblog.so\0":b"liba6l.so\0",b"libbase.so\0":b"liba16b.so\0",b"libcutils.so\0":b"liba16cut.so\0",b"libutils.so\0":b"liba16ut.so\0",b"libbinder.so\0":b"liba16bin.so\0",b"libbinder_ndk.so\0":b"liba16bdr_ndk.so\0"}; [open(p,"wb").write(__import__("functools").reduce(lambda d,kv:d.replace(*kv),r.items(),open(p,"rb").read())) for p in glob.glob("'$$root'/a16_crypto/dlopen_lib64/*.so")]; [os.rename("'$$root'/a16_crypto/dlopen_lib64/"+k[:-1].decode(),"'$$root'/a16_crypto/dlopen_lib64/"+v[:-1].decode()) for k,v in r.items() if os.path.exists("'$$root'/a16_crypto/dlopen_lib64/"+k[:-1].decode())]' ; \
		chmod 0755 $$root/a16_crypto/dlopen_lib64/*; \
		chmod 0755 $$root/a16_crypto/bin/* $$root/a16_crypto/lib64/*; \
	done
	@touch $@

$(INSTALLED_RECOVERYIMAGE_TARGET): $(RE6054_OVERLAY_STAMP)
$(INSTALLED_VENDOR_BOOTIMAGE_TARGET): $(RE6054_OVERLAY_STAMP)
$(PRODUCT_OUT)/ramdisk-recovery.cpio: $(RE6054_OVERLAY_STAMP)
$(PRODUCT_OUT)/vendor_boot.img: $(RE6054_OVERLAY_STAMP)
endif
