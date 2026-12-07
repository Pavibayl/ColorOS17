#!/system/bin/sh
MODDIR=${0%/*}
LOG=/data/local/tmp/dev_user.visualanim.log
exec >>"$LOG" 2>&1
echo "=== $(date) visualanim post-fs-data v2.3.1 ==="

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
resetprop -n persist.oplus.display.vrr 1

# Bind-mount augmented feature xmls (no partition writes)
for basep in /my_product/etc/extension /my_bigball/etc/extension; do
  if [ -f "$MODDIR/my_product_etc_extension/com.oplus.app-features.xml" ] && [ -f "$basep/com.oplus.app-features.xml" ]; then
    mount --bind "$MODDIR/my_product_etc_extension/com.oplus.app-features.xml" "$basep/com.oplus.app-features.xml" && echo "bind app-features $basep ok" || echo "bind app-features $basep fail"
  fi
  if [ -f "$MODDIR/my_product_etc_extension/com.oplus.oplus-feature.xml" ] && [ -f "$basep/com.oplus.oplus-feature.xml" ]; then
    mount --bind "$MODDIR/my_product_etc_extension/com.oplus.oplus-feature.xml" "$basep/com.oplus.oplus-feature.xml" && echo "bind oplus-feature $basep ok" || echo "bind oplus-feature $basep fail"
  fi
done

echo "post-fs-data done"
