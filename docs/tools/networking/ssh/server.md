# SSH Server

[Handbook documentation](../../../README.md) · [Section index](../../index.md)

I cover basic SSH server commands here. Review SSH security before allowing remote connections.

## SSH Server Setup

Find the phone's local IP in Android Settings → Wi-Fi → connected network details. `ip addr` may fail with permission denied on Android 11 and newer; the Wi-Fi settings are the fallback.

**Run SSH server in Termux:**

```bash
# Install OpenSSH
pkg install openssh

# Set password for Termux
passwd

# Start SSH server
sshd

# Optional: find your IP on devices that permit interface queries
ip addr show wlan0 | grep inet

# Default port: 8022
# Connect from PC: ssh -p 8022 username@phone-ip
```
