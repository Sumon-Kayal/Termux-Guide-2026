# ADB & Android 12+ Phantom Process Fix

[Handbook documentation](../../README.md) · [Section index](../index.md)

I explain why Android may stop child processes and which troubleshooting method applies to each Android version.

## 🆕 Android 12+ Phantom Process Killing Fix

**What is this?**
Android 12 and newer can terminate excess Termux child processes when the system-wide phantom-process limit is exceeded. This means your running servers, Python scripts, and compilation jobs can die without any error message. This is one of the most common reasons things "randomly stop working" in Termux on modern phones.

**How do you know you're affected?**
- You're on Android 12 or newer
- The terminal shows `[Process completed (signal 9) - press Enter]`
- Running servers (sshd, gitea, nginx) stop on their own
- Long scripts die partway through for no reason
- `termux-wake-lock` doesn't help (it only prevents CPU sleep, not this)


### Quick fix on Android 14 and newer (no ADB)

Android 14 added a Developer Options toggle:

1. Enable Developer Options (Settings → About Phone → tap Build Number 7 times).
2. Open Developer Options and turn on **Disable child process restrictions**.
3. Reboot if the change does not apply.

Keep Developer Options enabled: turning them off re-enables phantom process killing. Some ROMs (for example Wear OS 6.1 on the Pixel Watch 4) do not show this toggle; use the ADB method below there.

### ADB method (Android 12, 12L, 13, or when the toggle is missing)

**The fix — do this once and it survives reboots:**

You don't need a PC. Android 11+ lets you use ADB wirelessly from Termux itself.

> **⚠️ Warning:** This uses a debug command (`set_sync_disabled_for_tests`) that disables Android's configuration sync. If you have issues after a system update or want to restore normal behavior, use the recorded originals as described in the restore section. The following is an example for default settings:
> ```bash
> adb -s DEVICE_IP:CONNECT_PORT shell "settings put global settings_enable_monitor_phantom_procs true"
> adb -s DEVICE_IP:CONNECT_PORT shell "/system/bin/device_config delete activity_manager max_phantom_processes"
> adb -s DEVICE_IP:CONNECT_PORT shell "/system/bin/device_config set_sync_disabled_for_tests none"
> ```

**Step 1 — Enable Developer Options on your phone:**
1. Open **Settings** → **About Phone**
2. Tap **Build Number** 7 times quickly
3. You'll see "You are now a developer!" — that's the confirmation

**Step 2 — Install ADB in Termux and turn on Wireless debugging:**

```bash
pkg install android-tools
```

In Developer Options, enable **Wireless debugging**. Use split-screen so Termux and the Wireless debugging screen are visible together.

**Step 3 — Pair and connect (the pairing port differs from the connection port):**

Replace `DEVICE_IP` with the target device’s IP address shown in Wireless debugging (use the Wear OS device’s IP when connecting to a watch).

```bash
# Pair: use the IP:port and code from "Pair device with pairing code"
adb pair DEVICE_IP:PAIR_PORT PAIRING_CODE

# Connect: use the IP:port shown on the main Wireless debugging screen
adb connect DEVICE_IP:CONNECT_PORT
```

**Step 4 — Record original settings, then disable phantom process monitoring:**

Confirm the intended target with `adb devices -l`. Use its current connection port for every configuration and restore command; reconnect if the port changes. Before making changes, run the following and save the outputs privately, including `null` (no explicit value) and the original sync mode. Stop if a query fails or the original values cannot be determined.

```bash
adb -s DEVICE_IP:CONNECT_PORT shell settings get global settings_enable_monitor_phantom_procs
adb -s DEVICE_IP:CONNECT_PORT shell /system/bin/device_config get activity_manager max_phantom_processes
adb -s DEVICE_IP:CONNECT_PORT shell /system/bin/device_config get_sync_disabled_for_tests
```

```bash
# Android 12L and above
adb -s DEVICE_IP:CONNECT_PORT shell "settings put global settings_enable_monitor_phantom_procs false"

# Android 12 (and to raise the 32-process limit on any version)
adb -s DEVICE_IP:CONNECT_PORT shell "/system/bin/device_config set_sync_disabled_for_tests persistent"
adb -s DEVICE_IP:CONNECT_PORT shell "/system/bin/device_config put activity_manager max_phantom_processes 2147483647"
```

Reboot if it does not take effect. On rooted devices the same commands work with `su -c`.

### Restore normal behavior

Disabling these limits can increase battery drain. Restore all changed settings, not only monitoring. The commands below illustrate a default configuration; substitute the recorded original values. If monitoring originally returned `null`, use `settings delete global settings_enable_monitor_phantom_procs` instead of `settings put`. If the limit had a custom override, use `device_config put activity_manager max_phantom_processes ORIGINAL_VALUE` instead of `delete`. Restore the recorded sync mode rather than assuming `none`.

```bash
adb -s DEVICE_IP:CONNECT_PORT shell "settings put global settings_enable_monitor_phantom_procs true"
adb -s DEVICE_IP:CONNECT_PORT shell "/system/bin/device_config delete activity_manager max_phantom_processes"
adb -s DEVICE_IP:CONNECT_PORT shell "/system/bin/device_config set_sync_disabled_for_tests none"
adb disconnect DEVICE_IP:CONNECT_PORT
```

Turn off Wireless debugging in Developer Options. If you previously had custom settings, restore the original values instead. Reboot if needed.
