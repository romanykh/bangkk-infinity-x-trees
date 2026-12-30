#!/system/bin/sh

MARKER=/data/local/tmp/.gcam_bsg92_installed

[ -f "$MARKER" ] && exit 0

if pm install -r /product/etc/GoogleCamera/GoogleCamera.apk; then
    touch "$MARKER"
fi
