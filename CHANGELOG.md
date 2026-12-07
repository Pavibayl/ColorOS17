# Changelog

## v2.4.0 — 2026-12-07
- **Fixed the real cause of the laggy AOD → lockscreen → home clock transition on PLY110/ColorOS 17.**
  - `oplus_customize_screen_refresh_rate` was set to `1` in v2.3.1. On ColorOS that value means **90 Hz**, so the system rewrote `peak_refresh_rate=90` after every screen-on/unlock. The transition had to switch `30 → 120 → 90 Hz` mid-animation.
  - v2.4.0 sets the secure policy to `3` (**High / max**) and keeps `peak_refresh_rate`/`min_refresh_rate` at `120`.
- Watchdog now runs continuously (30 s interval) and also re-asserts the High policy if ColorOS changes it.
- Verified on device: `peak=120`, `min=120`, `cust=3` survive screen off/on and AOD.
- GPU was checked and is not throttled on this build: Adreno 810, `max_clock=1150 MHz`, `max_pwrlevel=0`, `thermal_pwrlevel=0`, thermal status `0`.

## v2.3.1
- Blur/animations restored, AOD/lockscreen clock flags bind-mounted, 120 Hz watchdog added.
- Known issue: refresh policy was left on 90 Hz (`oplus_customize_screen_refresh_rate=1`), causing 90 Hz drops after unlock.

## v2.3.0
- AOD/clock feature flags and bind-mounted XMLs.

## v2.2.0
- Performance experiment with blur disabled (rejected, superseded).

## v2.1.0
- Initial visual/animation unlock.
