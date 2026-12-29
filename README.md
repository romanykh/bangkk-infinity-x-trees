# Motorola moto g84 5G (`bangkk`) — Unified Trees for Project Infinity X 4.3 (Android 17)

Unified bundle of all device, common, prebuilt Linux 6.1 kernel, vendor blobs, and Qualcomm HAL trees based on **Motorola-Sedona61** (`lineage-24.0` / `lineage-24.0-6.1`), adapted for **Project Infinity X 4.3** (branch `17`).

## Included Directories
- `device/motorola/bangkk` (with `infinity_bangkk.mk`, `AndroidProducts.mk`, and About Phone props)
- `device/motorola/sm6375-common` (with `venus_nv12_128` video fix and `vendor/infinity` reserved size config)
- `device/motorola/bangkk-kernel` (Linux 6.1 prebuilt kernel + modules + DTBO)
- `vendor/motorola/bangkk` & `vendor/motorola/sm6375-common`
- `hardware/qcom-caf/{common,bootctrl,thermal,fogos-legacy-audio,sm6375-6.1/*}`
- `vendor/qcom/opensource/healthd-ext`
- `hardware/motorola` & `hardware/samsung_slsi/nfc`

## Usage
From your synced Project Infinity X 4.3 (`-b 17`) root directory:
```bash
./path/to/bangkk-infinity-x-4.3-trees/install.sh /path/to/infinity
cd /path/to/infinity
source build/envsetup.sh
lunch infinity_bangkk-user
m bacon
```
