#!/system/bin/sh
SLOT=$(getprop ro.boot.slot_suffix)
V_SPL=""
S_SPL=""

mkdir -p /tmp/v_spl
if mount -o ro "/dev/block/mapper/vendor${SLOT}" /tmp/v_spl 2>/dev/null; then
    V_SPL=$(grep -m1 '^ro.vendor.build.security_patch=' /tmp/v_spl/build.prop | cut -d'=' -f2 | tr -d '\r\n')
    umount /tmp/v_spl 2>/dev/null
fi
rmdir /tmp/v_spl 2>/dev/null

mkdir -p /tmp/s_spl
if mount -o ro "/dev/block/mapper/system${SLOT}" /tmp/s_spl 2>/dev/null; then
    if [ -f /tmp/s_spl/system/build.prop ]; then
        S_SPL=$(grep -m1 '^ro.build.version.security_patch=' /tmp/s_spl/system/build.prop | cut -d'=' -f2 | tr -d '\r\n')
    elif [ -f /tmp/s_spl/build.prop ]; then
        S_SPL=$(grep -m1 '^ro.build.version.security_patch=' /tmp/s_spl/build.prop | cut -d'=' -f2 | tr -d '\r\n')
    fi
    umount /tmp/s_spl 2>/dev/null
fi
rmdir /tmp/s_spl 2>/dev/null

[ -z "$S_SPL" ] && S_SPL="$V_SPL"
[ -z "$V_SPL" ] && V_SPL="$S_SPL"

if [ -n "$S_SPL" ]; then
    /system/bin/resetprop ro.build.version.security_patch "$S_SPL"
fi
if [ -n "$V_SPL" ]; then
    /system/bin/resetprop ro.vendor.build.security_patch "$V_SPL"
fi
