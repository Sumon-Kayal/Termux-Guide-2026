# PRoot troubleshooting

[Handbook documentation](../../README.md) · [Section index](../index.md)

I diagnose the host and guest separately before reinstalling or deleting a distribution.

## 1. Check the host (Termux)


```bash
command -v proot-distro
command -v proot
proot-distro list
uname -m
df -h "$HOME"
```

If commands are missing, install or repair the host package with `pkg install proot-distro`. If storage is nearly full, free safe space before trying again. Do not run PRoot inside another PRoot session.

## 2. Check the guest

Use the actual guest name from the list:

```bash
proot-distro login debian
```

Inside a Debian or Ubuntu guest:

```bash
cat /etc/os-release
apt update
```

If an earlier upgrade was interrupted, run `dpkg --configure -a` and then `apt --fix-broken install`, inspecting prompts. Use the guest's own package manager for other distributions. Do not mix Debian, Ubuntu or Termux repositories.

## 3. Identify the failure

| Symptom | What to check |
|---|---|
| Unknown distribution or image | Installed PRoot-Distro help; alias-based and OCI versions differ |
| Download or registry limit | Network, exact image/tag and registry limits; retry after the limit resets |
| Exec format error | Device architecture and guest architecture; matching architecture is simplest |
| Permission denied on shared storage | Store working files in the guest or Termux private home, not /sdcard |
| systemctl fails | A typical PRoot login has no systemd boot; start the required app directly |
| Guest stops unexpectedly | Android process restrictions, available RAM and storage |
| GUI cannot connect | Correct X11/VNC server, display address and guest environment |
| TLS failure | Device clock and CA certificates; never bypass certificate checks as a routine fix |

## 4. Recovery without losing files

Exit guest processes cleanly and use the installed tool's backup help. See [Debian backup steps](debian.md#5-back-up-or-restore). Verify the archive and a separate restore before attempting a reset. Reset and remove can permanently delete the guest, so I do not recommend them as first-line fixes.

See [common errors](../../reference/troubleshooting/common-errors.md), [networking errors](../../reference/troubleshooting/networking-errors.md), [desktop GUI](../desktop-gui.md), [Android phantom processes](../../development/android/adb.md) and [upstream issues](https://github.com/termux/proot-distro/issues).
