# Desktop GUI (Termux:X11 & VNC)

[Handbook documentation](../README.md) · [Section index](index.md)

I cover Termux:X11 and VNC separately so you can choose the setup that fits your device.

## 🆕 Modern Approach (2026): Termux:X11 (Recommended)

**Termux:X11** provides better performance than VNC for GUI applications.

**Installation:**

```bash
# Install Termux:X11 app from GitHub
# Download: https://github.com/termux/termux-x11/releases
# Install the APK manually

# Install required packages in Termux
pkg install x11-repo
pkg install termux-x11-nightly
pkg install pulseaudio
```

**Using with Proot-Distro:**

```bash
# Install a Linux distribution
pkg install proot-distro
proot-distro install ubuntu

# Install desktop environment in proot
proot-distro login ubuntu

# Inside Ubuntu:
apt update
apt install xfce4 xfce4-goodies dbus-x11 -y
exit

# Start Termux:X11 and desktop
termux-x11 :0 &
# Audio is optional; do not start an unauthenticated TCP PulseAudio listener.
# For audio, configure a private Unix socket or authenticated PulseAudio separately.

proot-distro login ubuntu --shared-tmp -- bash -c "export DISPLAY=:0; dbus-launch --exit-with-session startxfce4"
```

This example starts the desktop without network audio. I do not enable anonymous TCP audio even on loopback, because other Android applications may reach it. If you need guest audio, follow [PulseAudio authentication guidance](https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/Network/) using a private socket or cookie authentication.

**Advantages of Termux:X11:**
- ✅ Better performance than VNC
- ✅ Hardware acceleration support
- ✅ Lower latency
- ✅ Direct window integration

---

## Traditional Approach: VNC Server

VNC is still useful for remote access or if Termux:X11 doesn't work on your device.

### Install VNC Server

```bash
# Enable X11 packages, then install TigerVNC
pkg install x11-repo
pkg install tigervnc dbus

# Install desktop environment (choose one)
pkg install xfce4  # Recommended - lightweight

# or
pkg install lxde  # Very lightweight

# or
pkg install openbox  # Minimal
```

### Configure VNC

```bash
# Set the password at the path used by the Termux wrapper
mkdir -p "$HOME/.vnc"
chmod 700 "$HOME/.vnc"
vncpasswd "$HOME/.vnc/passwd"
chmod 600 "$HOME/.vnc/passwd"
```

Before the first launch, configure the selected desktop. If `~/.vnc/xstartup` already exists, back it up and edit it manually rather than overwriting it. For a new configuration, choose one of the commands below and keep it in the foreground:

```bash
# XFCE (replace startxfce4 with openbox-session for Openbox,
# or startlxde for LXDE, if installed)
if [ ! -e "$HOME/.vnc/xstartup" ] && [ ! -L "$HOME/.vnc/xstartup" ]; then
    printf '#!%s\nexec dbus-launch --exit-with-session startxfce4\n' "$PREFIX/bin/sh" > "$HOME/.vnc/xstartup"
    chmod 700 "$HOME/.vnc/xstartup"
fi
```

### Start VNC Server

```bash
# Start VNC server
vncserver :1 -localhost

# This explicitly starts display :1 (port 5901).
```

### Connect from Android

**Install VNC Viewer on Android:**
1. Install "VNC Viewer" from Play Store
2. Create new connection:
   - Address: `localhost:5901` (5900 + display number)
   - Name: Termux VNC

### Connect from another device (optional)

The loopback-bound VNC server is not directly reachable from another device. Configure a key-authenticated SSH listener reachable on a trusted LAN using the [SSH security guide](security/ssh-security.md) and verify its host key. From your other device:

```bash
ssh -N -L 127.0.0.1:5901:127.0.0.1:5901 -p 8022 username@PHONE_IP
```

Keep the SSH session open and connect the remote VNC viewer to `127.0.0.1:5901` on that device. If SSH itself is loopback-only, remote forwarding will not work; do not expose VNC directly.

### Create Start/Stop Scripts

**Start VNC:**

```bash
cat > ~/start-vnc << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
vncserver -kill :1 2>/dev/null || true
vncserver :1 -localhost -geometry 1920x1080 -depth 24
EOF

chmod +x ~/start-vnc
```

**Stop VNC:**

```bash
cat > ~/stop-vnc << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
vncserver -kill :1
EOF

chmod +x ~/stop-vnc
```

### Usage

```bash
# Start VNC server
~/start-vnc

# Open VNC Viewer app on Android
# Connect to localhost:5901

# Stop VNC server when done
~/stop-vnc
```

### VNC with XFCE Desktop

```bash
# For an existing configuration, back it up before replacing it.
# Configure XFCE to start with VNC
cat > ~/.vnc/xstartup << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
exec dbus-launch --exit-with-session startxfce4
EOF

chmod +x ~/.vnc/xstartup

# Restart VNC server
vncserver -kill :1
vncserver :1 -localhost -geometry 1920x1080
```

### Troubleshooting VNC

```bash
# Check if VNC is running
ps aux | grep vnc

# View VNC log
cat ~/.vnc/*.log

# Kill all VNC sessions
vncserver -kill :*

# Change VNC resolution
vncserver -kill :1
vncserver :1 -localhost -geometry 1280x720
```

---

## Performance Comparison (2026)

| Method | Performance | Remote Access | Setup Difficulty |
|--------|-------------|---------------|------------------|
| **Termux:X11** | ⚡⚡⚡ Excellent | ❌ Local only | 🔧 Medium |
| **VNC** | ⚡⚡ Good | Via authenticated SSH tunnel | 🔧 Easy |
| **No GUI** | ⚡⚡⚡⚡ Best | ✅ SSH | 🔧 Easy |

**Recommendation:** Use Termux:X11 for local GUI apps, VNC for local access or authenticated SSH-tunneled remote access, or command-line for best performance.

---
