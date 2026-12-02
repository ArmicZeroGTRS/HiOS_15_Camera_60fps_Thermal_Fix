# HiOS 15 Camera 60fps Thermal Fix

A lightweight KernelSU / Magisk module designed to eliminate lag and frame drops when recording **60fps** video on the stock **HiOS 15** camera by disabling high-temperature FPS throttling.

## Module Info

- **ID**: `hios15_camera60fps_fix`
- **Version**: `v1.0`
- **Author**: `ArmicZeroGTRS`

## How It Works

This module modifies system properties via `system.prop` and reinforces them after boot in `service.sh` using `resetprop -n` (so the system does not override them):

| Property | Value | Purpose |
| :--- | :--- | :--- |
| `ro.tran_high_temperature_fps.support` | `0` | Disables high-temperature FPS limiting (Transsion/HiOS) |
| `ro.vendor.powerhal.thermal_ux_support` | `0` | Disables vendor PowerHAL `thermal_ux` support |
| `ro.tran_thermal_cc_support` | `0` | Disables Transsion `thermal_cc` control |
| `persist.vendor.powerhal.thermal_ux_temp_min` | `55000` | Raises `thermal_ux` minimum threshold to **55°C** |
| `persist.vendor.powerhal.thermal_ux_temp_max` | `70000` | Raises `thermal_ux` maximum threshold to **70°C** |

## Installation

1. Download the module `.zip` file.
2. Open **KernelSU** (or **Magisk**) Manager.
3. Go to **Modules** → **Install** and select the `.zip` file.
4. Reboot your device.

## Disclaimer

This module only modifies runtime system properties and does not permanently alter system files. However, because thermal FPS throttling is disabled/raised, your device may run warmer during extended 60fps video recording sessions. Use at your own risk.
