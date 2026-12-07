# Oplus Visual/Animation Unlock (Turbo 6V)

Magisk module for **OnePlus Turbo 6V (PLY110, ColorOS 16/17 China)** that restores blur/animations and enables AOD/lockscreen clock-transition related feature flags (PLK110-style), while forcing 120Hz.

## Author
- **pavibayl**
- Telegram: https://t.me/pavibayloff

## What it does
- Re-enables blur/animation-related system props (stock PLY110 disables some of them).
- Bind-mounts augmented feature XMLs (no partition writes):
  - `/my_product/etc/extension/com.oplus.app-features.xml`
  - `/my_product/etc/extension/com.oplus.oplus-feature.xml`
- Adds AOD/clock-transition related flags (including `panoramic_aod`, `aod_support`, clock transition flags).
- Forces 120Hz settings and runs a post-boot watchdog (~20 min) because ColorOS may reset refresh-rate settings.

## Important notes
- **No system/super partition writes.** All changes are Magisk bind-mounts/props/settings.
- Blur + AOD clock transition is a heavy scene on PLY110 firmware; clock animation may still stutter on some builds even at 120Hz.
- Tested target: OnePlus Turbo 6V `PLY110` (ColorOS 17). Other Oplus/OnePlus models may behave differently.

## Install
1. Install the ZIP from Magisk.
2. Reboot.
3. Set display refresh rate to High/120Hz.

## Rollback
- Disable/remove the module in Magisk and reboot.

## Logs
- `/data/local/tmp/dev_user.visualanim.log`

## Build release ZIP
The Magisk-installable ZIP must contain `module.prop` at the root.

```bash
zip -r dist/oplus-visual-anim-unlock-v2.3.1.zip module.prop system.prop post-fs-data.sh service.sh my_product_etc_extension
```

## License
MIT (see `LICENSE`).
