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
    "device/motorola/bangkk-kernel"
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

echo "Done! Now run: source build/envsetup.sh && lunch infinity_bangkk-user && m bacon"
