# Project Infinity X Device Trees for Motorola moto g84 5G (`bangkk`)

Unified device, common, vendor, HAL, Dolby Atmos, GCam, and Linux 6.1 kernel prebuilt trees for building **Project Infinity X** for Motorola moto g84 5G (`bangkk`, SM6375 / `blair`).

**Maintainer:** Romanykh

## Highlights
- **Linux 6.1.145 GKI kernel** (`kernel/motorola/bangkk/6.1`) with:
  - **BakaSU** (`CONFIG_KSU=y`, multi-manager support)
  - **SuSFS** (`gki-android14-6.1`, full kernel-side root hiding)
  - **Droidspaces** GKI container support (with SYSVIPC kABI preservation patch)
  - **10-level progressive vibration curve** (`ledtrig-transient.c`, `2..4 ms` → `100 ms`)
- **Motorola Dolby Atmos** (`hardware/dolby`) + **LunarisDolby** Material 3 UI (`packages/apps/DolbyUI`)
- **GCam (BSG MGC 9.2.113 V29)** via first-boot `pm install` (`device/motorola/bangkk/GoogleCamera`, split into 40MB chunks and assembled by Soong `genrule`)
- **Wallpaper & style fix** (`patches/frameworks_base_wallpaper_insets.patch`) for hidden gesture navigation pill

## Usage

```bash
./install.sh /path/to/infinity-x-source
cd /path/to/infinity-x-source
source build/envsetup.sh
lunch infinity_bangkk-user
m bacon
```
