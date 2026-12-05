# Background Processes

[Handbook documentation](../README.md) · [Section index](index.md)

I collected these examples for long-running tasks. Android can still terminate processes, and swap setup requires root.

## Create Swap File (for low RAM devices)

**⚠️ Root-only:** Install the required tools in Termux first. Enter an elevated shell (`tsu` on a supported rooted device), run `id -u` and verify it returns `0` before continuing. Confirm `PREFIX` still points to the original Termux usr directory, and that the device kernel supports swap files. Root does not guarantee support; do not create swap on shared storage.

```bash
# Enter an elevated shell on a rooted device first; verify id -u prints 0.
# Kernel/filesystem/SELinux may still reject swap. Stop on any error.
# Preserve the actual Termux prefix before elevation, and substitute it if necessary.
# Do not run these commands on an existing swap file.

# Create 1GB swap file (requires root)
fallocate -l 1G "$PREFIX/var/swapfile"
chmod 600 "$PREFIX/var/swapfile"
mkswap "$PREFIX/var/swapfile"

# Enable swap (requires root - will fail without root)
swapon "$PREFIX/var/swapfile"

# Check swap status
free -h

# To disable swap
swapoff "$PREFIX/var/swapfile"
```

**Important Notes:**
- ✅ **With root:** Swap can help on low-RAM devices (but may wear out storage)
- ❌ **Without root:** Android manages memory automatically; swap commands will fail
- 💡 **Alternative:** Close background apps, use lighter packages, disable unused services

**Non-Root Memory Optimization:**

```bash
# Use lighter alternatives
pkg install busybox  # Lighter than full coreutils
pkg install micro    # Lighter than vim if you don't need all features

# Monitor memory without swap
free -h
top

# Kill memory-heavy processes
pkill process-name
```

## Process Management

```bash
# View running processes
top

# View processes (alternative)
htop  # install with: pkg install htop

# Kill process by name
pkill process-name

# Kill process by PID
kill 12345

# Force kill process
kill -9 12345

# View all Termux processes
ps aux | grep termux

# Find resource-heavy processes
ps aux --sort=-%mem | head -10
```

## Battery Optimization Settings

**Disable battery optimization for Termux:**

1. Go to Android Settings
2. Apps → Termux
3. Battery → Battery optimization
4. Select "All apps"
5. Find Termux → Select "Don't optimize"

**For Termux:API, Termux:Boot, Termux:Widget:**
Repeat the same process for each app.

## Keep Termux Running in the Background (Wake Lock)

Even with battery optimization disabled, Android can still suspend Termux's CPU access once the screen is off or the app is backgrounded. `termux-wake-lock` (provided by `termux-tools`, not the Termux:API companion; see [upstream command](https://github.com/termux/termux-tools/blob/master/scripts/termux-wake-lock.in)) requests a partial wake lock so long-running jobs (servers, syncs, backups, `sshd`) keep executing:

```bash
# Acquire wake lock - keep CPU active while Termux is backgrounded
termux-wake-lock

# Release wake lock when done
termux-wake-unlock
```

This is why boot scripts and background services elsewhere in this guide call `termux-wake-lock` before starting a server.

## Memory Management

```bash
# Check memory usage
free -h

# Clear system cache (limited effect)
sync
echo 3 > /proc/sys/vm/drop_caches  # requires root

# View memory info
cat /proc/meminfo

# Monitor memory in real-time
watch -n 1 free -h
```

## Speed Up Package Installation

```bash
# Use faster mirror
termux-change-repo
# Select mirror closest to your location

# Parallel downloads (experimental)
echo "Acquire::Queue-Mode \"access\";" >> $PREFIX/etc/apt/apt.conf.d/99custom
```

## Termux:Boot Setup

Run scripts automatically when your device boots.

### Installation

```bash
# Install from F-Droid: Termux:Boot app

# Create boot scripts directory
mkdir -p ~/.termux/boot
```

### Create Boot Script

This example allows SSH only from the device itself on port 8022 and requires a public key in `~/.ssh/authorized_keys`; password, keyboard-interactive, and root login are disabled. Follow [SSH key setup](security/ssh-security.md#ssh-key-setup) first. Install OpenSSH and place the local client's public key in this device's authorized_keys before disabling password login. Loopback prevents direct LAN access but does not isolate apps on the device. The script replaces `$PREFIX/etc/ssh/sshd_config` with the local-only configuration below, removing existing listen entries, includes, and overrides. Save any custom configuration before enabling it:

```bash
pkg install openssh
command -v termux-wake-lock
# Use an existing, reviewed public key; never copy the private key.
mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
if [ -s "$HOME/.ssh/id_ed25519.pub" ]; then
  touch "$HOME/.ssh/authorized_keys"
  chmod 600 "$HOME/.ssh/authorized_keys"
  key=$(cat "$HOME/.ssh/id_ed25519.pub")
  grep -Fqx -- "$key" "$HOME/.ssh/authorized_keys" || printf '%s\n' "$key" >> "$HOME/.ssh/authorized_keys"
else
  echo 'Generate or copy the intended client public key first.' >&2
fi
cp -n "$PREFIX/etc/ssh/sshd_config" "$PREFIX/etc/ssh/sshd_config.before-boot"
```

```bash
# Example: Start SSH server on boot
cat > ~/.termux/boot/start-sshd << 'EOF'
#!/data/data/com.termux/files/usr/bin/sh
set -e
[ -s "$HOME/.ssh/authorized_keys" ] || exit 1
command -v termux-wake-lock >/dev/null
cat > "$PREFIX/etc/ssh/sshd_config" << 'SSH_CONFIG'
Port 8022
ListenAddress 127.0.0.1
ListenAddress ::1
PubkeyAuthentication yes
AuthenticationMethods publickey
PasswordAuthentication no
KbdInteractiveAuthentication no
PermitRootLogin no
SSH_CONFIG
sshd -t
termux-wake-lock
sshd
EOF

# Make executable
chmod +x ~/.termux/boot/start-sshd
```

### More Boot Script Examples

**Start Syncthing on boot:**

```bash
cat > ~/.termux/boot/start-syncthing << 'EOF'
#!/data/data/com.termux/files/usr/bin/sh
termux-wake-lock
syncthing -no-browser &
EOF

chmod +x ~/.termux/boot/start-syncthing
```

**Run backup script on boot:**

Choose an existing source directory under your private home, replacing `important-files` in the script below before enabling it. Stop writers before backing up. For optional encrypted export, first run `termux-setup-storage`, grant Android storage access, and confirm `~/storage/downloads` exists. The boot job itself does not require shared storage or an unattended encryption passphrase.

```bash
cat > ~/.termux/boot/backup << 'EOF'
#!/data/data/com.termux/files/usr/bin/sh
termux-wake-lock
sleep 60  # Wait for system to fully boot
umask 077
source_name=important-files  # Replace with your existing directory name under HOME.
case "$source_name" in ""|.|..|.termux-backups|*/*) exit 1 ;; esac
[ -d "$HOME/$source_name" ] && [ ! -L "$HOME/$source_name" ] || exit 1
backup_dir="$HOME/.termux-backups"
[ ! -L "$backup_dir" ] || exit 1
mkdir -p "$backup_dir" || exit 1
chmod 700 "$backup_dir" || exit 1
archive="$backup_dir/auto-backup-$(date +%Y%m%d).tar.gz"
tmp_archive=$(mktemp "$backup_dir/.auto-backup.XXXXXX.tar.gz") || exit 1
trap 'rm -f -- "$tmp_archive"' EXIT
trap 'exit 1' HUP INT TERM
tar -czf "$tmp_archive" -C "$HOME" -- "$source_name" &&
    mv -f -- "$tmp_archive" "$archive"
EOF

chmod +x ~/.termux/boot/backup
```

The backup requests the shared wake lock before waiting and running `tar`. Only the designated service lifecycle owner should call `termux-wake-unlock`, after all services and backups have finished. The backup never releases that shared lock. Its exit trap removes only the temporary archive; the previous backup is replaced only after `tar` succeeds, using a rename within the same private directory. To export, follow [backup encryption](security/backups.md#backup-encryption): select the completed private archive, encrypt it interactively with GnuPG, and copy only the encrypted file to Downloads. Do not store a passphrase in the boot script.

**Test boot scripts from a local Termux terminal, not your only SSH connection:**

If sshd is already running, stop the existing listener first. For a supervised service use `sv down sshd` (do not run a second daemon alongside it); for a manual daemon identify its listener PID with `ps -A -o PID,ARGS | grep sshd` and terminate only that listener with `kill PID`. Do not proceed if you cannot identify the listener. Then:

```bash
~/.termux/boot/start-sshd
sshd -T | grep -E '^(port|listenaddress|authenticationmethods|passwordauthentication|kbdinteractiveauthentication|permitrootlogin) '
ssh -p 8022 -o PreferredAuthentications=publickey "$(whoami)@127.0.0.1"
```

Confirm the configured addresses are only loopback, authentication is public-key only, and a new key-authenticated connection works. Test the actual listener from another device on the LAN (it should not connect). If the new daemon fails, restore the saved configuration locally before restarting. For runit supervision, use the same hardened config with runit instead of launching a separate boot daemon.

---

## termux-services — Auto-Restart Background Services

**What problem does this solve?**

[Boot scripts](#termuxboot-setup) work, but if a service crashes it stays dead until you restart it manually. `termux-services` uses a supervisor called **runit** that watches your services and automatically restarts them if they crash. It also gives you clean commands to start, stop, and check services — instead of hunting down process IDs with `pkill`.

**When to use which:**

| Situation | Use |
|---|---|
| One-time setup tasks on boot (wake lock, tmux init) | [Boot scripts](#termuxboot-setup) |
| Long-running servers that must stay up (sshd, gitea) | termux-services |

### Step 1 — Install

```bash
pkg install termux-services
```

Then **fully close and reopen Termux** — runit needs to initialize when Termux starts fresh.

### Step 2 — See what services are available

```bash
ls $PREFIX/etc/sv/
# This lists built-in service configs ready to enable
# Common ones: sshd, ftpd, crond
```

### Step 3 — Enable a service

```bash
# Keep the CPU awake while the service runs
termux-wake-lock

# Enable sshd so it starts automatically and restarts if it crashes
sv-enable sshd

# You should see the service start immediately
```

### Step 4 — Manage services

```bash
# Check if a service is running
sv status sshd
# Output example: run: sshd: (pid 1234) 42s; run: log: (pid 1235) 42s

# Stop a service and release the wake lock when no other jobs need it
sv down sshd
termux-wake-unlock

# Start it again with a wake lock
termux-wake-lock
sv up sshd

# Restart it
sv restart sshd

# Disable permanently (won't start on boot anymore)
sv-disable sshd
termux-wake-unlock
```

Keep the wake lock while long-running services need to execute during device sleep, and release it after stopping them. The wake lock is shared by Termux jobs: only call `termux-wake-unlock` when no other service or backup needs it. Let a single service lifecycle owner manage unlocking after all jobs finish; the backup example only cleans up its temporary archive. Reacquire the lock when starting services after a reboot.

### Step 5 — Create your own supervised service

This example keeps a Python HTTP server running and restarts it automatically if it dies:

```bash
# 1. Create a folder for your service
mkdir -p $PREFIX/var/service/myserver

# 2. Write the run script (this is what runit executes)
cat > $PREFIX/var/service/myserver/run << 'EOF'
#!/data/data/com.termux/files/usr/bin/sh
# Start your server here — runit will restart this if it exits
# Bind to localhost only for local testing
exec python -m http.server 8080 --bind 127.0.0.1
EOF

# 3. Make it executable
chmod +x $PREFIX/var/service/myserver/run

# 4. Acquire a wake lock and enable it
termux-wake-lock
sv-enable myserver

# 5. Check it's running
sv status myserver
```

> **Important:** Use `exec` (not just the command) in your run script. This makes runit properly track the process so it can restart it cleanly.
>
> **Note:** This example binds to localhost (127.0.0.1) only, preventing direct LAN connections. Other apps on the same device may access loopback; serve only non-sensitive demo files or require authentication.

---

## tmux — Keep Sessions Alive

**What is tmux and why do you need it?**

tmux is a "terminal multiplexer" that lets you detach from a terminal session and return while its processes remain alive. It can keep work running when Termux is not visible, but sessions may be lost if Android terminates the Termux process or tmux server. See the [Android phantom-process guidance](../development/android/adb.md).

With tmux you can also split your terminal into multiple panes (side by side), which is useful when you want to run a server in one pane and write code in another.

**Step 1 — Install:**

```bash
pkg install tmux
```

**Step 2 — Start a named session:**

```bash
tmux new -s main
# "main" is just a name — you can call it anything
```

You're now inside a tmux session. You can detach and return while Termux and the tmux server remain alive; force-stopping Termux or Android killing its processes can end the session.

**Step 3 — The key you need to know:**
All tmux commands start with **Ctrl+B** (press Ctrl and B together, then release, then press the next key).

**Most important commands:**

| What you want to do | Keys |
|---|---|
| Detach (leave session running) | `Ctrl+B` then `D` |
| List your sessions | (outside tmux) `tmux ls` |
| Come back to a session | (outside tmux) `tmux attach -t main` |
| New window (like a new tab) | `Ctrl+B` then `C` |
| Switch between windows | `Ctrl+B` then `N` (next) or `P` (previous) |
| Split screen left/right | `Ctrl+B` then `%` |
| Split screen top/bottom | `Ctrl+B` then `"` |
| Move between split panes | `Ctrl+B` then an arrow key |
| Scroll up through output | `Ctrl+B` then `[` — then arrow keys (press `Q` to exit scroll) |
| Kill the main session | `tmux kill-session -t main` |

**Step 4 — Optional: Make tmux more comfortable**

Create a config file to enable mouse scrolling and other improvements:

```bash
cat > ~/.tmux.conf << 'EOF'
# Enable mouse support (lets you click to switch panes and scroll)
set -g mouse on

# Keep more scroll history
set -g history-limit 10000

# Start window numbers at 1 instead of 0 (easier to reach on keyboard)
set -g base-index 1

# Reload config without restarting tmux
bind r source-file ~/.tmux.conf \; display "Config reloaded!"
EOF
```

Apply it immediately: `tmux source-file ~/.tmux.conf` (or just close and reopen tmux).

**Step 5 — Start tmux automatically on boot (optional)**

Combined with [Termux:Boot](#termuxboot-setup), tmux can start a persistent session every time your phone turns on:

```bash
cat > ~/.termux/boot/start-tmux << 'EOF'
#!/data/data/com.termux/files/usr/bin/sh
termux-wake-lock
# Create a detached session only if main does not exist
tmux has-session -t =main 2>/dev/null || tmux new-session -d -s main
EOF

chmod +x ~/.termux/boot/start-tmux
```

> **Tip:** Run `tmux attach -t main` to return to the session if it is still running.

---
