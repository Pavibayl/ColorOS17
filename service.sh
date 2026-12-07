#!/system/bin/sh
MODDIR=${0%/*}
LOG=/data/local/tmp/dev_user.visualanim.log
{
  echo "=== $(date) visualanim service v2.4.0 start ==="
  echo "author: pavibayl (https://t.me/pavibayloff)"
  resetprop -n ro.launcher.blur.appLaunch 1
  resetprop -n ro.oplus.display.disable.volume_blur 0
  resetprop -n ro.surface_flinger.supports_background_blur 1
  resetprop -n ro.sf.blurs_are_expensive 1
  resetprop -n persist.sys.sf.disable_blurs 0
  resetprop -n persist.sys.sf.enable_blurs 1
  resetprop -n persist.sys.renderengine.blur.support 1
  resetprop -n persist.sys.renderengine.blur.gauss_blur_disabled 0
  resetprop -n persist.sys.feature.support.edrlistener true
  resetprop -n persist.sys.renderengine.blur.enable 1
  resetprop -n debug.sf.enable_gl_backpressure 1
  resetprop -n persist.sys.oplus.anim_level 1
  resetprop -n ro.surface_flinger.use_content_detection_for_refresh_rate false
  resetprop -n vendor.display.enable_optimize_refresh 0

  # wait for settings provider
  i=0
  until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 2; i=$((i+1)); [ $i -gt 60 ] && break; done
  sleep 5

  apply() {
    settings put global window_animation_scale 1.0
    settings put global transition_animation_scale 1.0
    settings put global animator_duration_scale 1.0
    settings put global reduce_transitions 0
    settings put system reduce_animations 0
    settings put global disable_window_blurs 0
    settings put system system_material_blur_enable 1
    settings put system system_material_blur_changed_by_user 1
    settings put global accessibility_reduce_transparency 0
    # Force ColorOS "High" refresh mode.
    # oplus_customize_screen_refresh_rate: 0=auto, 1=90Hz, 2=60Hz, 3=High/max.
    # Setting it to 1 (old v2.3.1) actually selected the 90Hz policy and made
    # ColorOS rewrite peak_refresh_rate=90 after every unlock -> laggy transitions.
    settings put secure oplus_customize_screen_refresh_rate 3
    settings put secure oplus_refreshrate_override 1
    settings put system peak_refresh_rate 120.0
    settings put system min_refresh_rate 120.0
    settings put system user_refresh_rate 120.0
    settings put global peak_refresh_rate 120.0
    settings put global min_refresh_rate 120.0
    settings put secure min_refresh_rate 120.0
    settings put secure peak_refresh_rate 120.0
  }

  apply
  echo "settings_applied"

  # Watchdog: ColorOS may rewrite refresh-rate settings after screen/power events.
  # The decisive key is the secure "High" mode (3); if it drops to 1 (90Hz mode),
  # peak_refresh_rate will keep coming back as 90 no matter what we write.
  while true; do
    cur=$(settings get system peak_refresh_rate 2>/dev/null)
    min=$(settings get system min_refresh_rate 2>/dev/null)
    cust=$(settings get secure oplus_customize_screen_refresh_rate 2>/dev/null)
    fixed=0
    if [ "$cust" != "3" ]; then
      settings put secure oplus_customize_screen_refresh_rate 3
      fixed=1
    fi
    if [ "$cur" != "120.0" ] && [ "$cur" != "120.00001" ] && [ "$cur" != "120" ] || [ "$min" != "120.0" ] && [ "$min" != "120.00001" ] && [ "$min" != "120" ]; then
      settings put system peak_refresh_rate 120.0
      settings put system min_refresh_rate 120.0
      settings put system user_refresh_rate 120.0
      settings put global peak_refresh_rate 120.0
      settings put global min_refresh_rate 120.0
      fixed=1
    fi
    if [ "$fixed" = "1" ]; then
      echo "$(date) watchdog fix peak=$cur min=$min cust=$cust"
    fi
    sleep 30
  done

  echo "done"
} >> "$LOG" 2>&1
