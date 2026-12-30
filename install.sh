#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Usage: $0 <path-to-infinity-x-root>"
    exit 1
fi

SRC="$(cd "$(dirname "$0")" && pwd)"
DST="$(cd "$1" && pwd)"

DIRS=(
    "device/motorola/bangkk"
    "device/motorola/sm6375-common"
    "kernel/motorola/bangkk"
    "vendor/motorola/bangkk"
    "vendor/motorola/sm6375-common"
    "hardware/qcom-caf/common"
    "hardware/qcom-caf/bootctrl"
    "hardware/qcom-caf/thermal"
    "hardware/qcom-caf/fogos-legacy-audio"
    "hardware/qcom-caf/sm6375-6.1"
    "vendor/qcom/opensource/healthd-ext"
    "hardware/motorola"
    "hardware/samsung_slsi/nfc"
    "hardware/dolby"
    "packages/apps/DolbyUI"
)

for d in "${DIRS[@]}"; do
    echo "Installing $d ..."
    rm -rf "$DST/$d"
    mkdir -p "$(dirname "$DST/$d")"
    cp -a "$SRC/$d" "$DST/$d"
done

# Required linkfile symlinks from hardware/qcom-caf/common
mkdir -p "$DST/hardware/qcom" "$DST/device/qcom/sepolicy_vndr" "$DST/hardware/qcom-caf/sm6375-6.1"
ln -sf qcom-caf/common/os_pickup_aosp.mk "$DST/hardware/qcom/Android.mk"
ln -sf ../../../hardware/qcom-caf/common/os_pickup_sepolicy_vndr.mk "$DST/device/qcom/sepolicy_vndr/SEPolicy.mk"
ln -sf ../common/os_pickup_qssi.bp "$DST/hardware/qcom-caf/sm6375-6.1/Android.bp"

# Apply optional frameworks/base patch for Wallpaper & style hidden nav pill
if [ -d "$DST/frameworks/base" ] && [ -f "$SRC/patches/frameworks_base_wallpaper_insets.patch" ]; then
    if git -C "$DST/frameworks/base" apply --check "$SRC/patches/frameworks_base_wallpaper_insets.patch" 2>/dev/null; then
        echo "Applying Wallpaper & style hidden nav pill fix to frameworks/base ..."
        git -C "$DST/frameworks/base" apply "$SRC/patches/frameworks_base_wallpaper_insets.patch"
    else
        echo "frameworks/base patch already applied or skipped."
    fi
fi

echo "Done! Now run: source build/envsetup.sh && lunch infinity_bangkk-user && m bacon"
