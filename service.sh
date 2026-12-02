#!/system/bin/sh
MODDIR=${0%/*}

# Tunggu hingga sistem selesai booting
while [ "$(getprop sys.boot_completed)" != "1" ]; do
    sleep 2
done

# Pastikan properti pembatasan FPS & Thermal UX dinonaktifkan via resetprop
if command -v resetprop >/dev/null 2>&1; then
    resetprop -n ro.tran_high_temperature_fps.support 0
    resetprop -n ro.vendor.powerhal.thermal_ux_support 0
    resetprop -n ro.tran_thermal_cc_support 0
    resetprop -n persist.vendor.powerhal.thermal_ux_temp_min 55000
    resetprop -n persist.vendor.powerhal.thermal_ux_temp_max 70000
fi
