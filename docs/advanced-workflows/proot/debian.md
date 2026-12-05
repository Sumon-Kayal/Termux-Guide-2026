# Debian in PRoot-Distro

[Handbook documentation](../../README.md) · [Section index](../index.md)

I use Debian when I need a conventional Linux userland and Debian's package manager on Android without rooting the device. PRoot is not a VM or a Docker security boundary; only install trusted software.

## 1. Install from the Termux shell


```bash
pkg update
pkg install proot-distro
proot-distro --help
proot-distro install --help
```

Current OCI-capable versions accept a release tag:

```bash
proot-distro install debian:trixie
proot-distro login debian
```

Older versions that use distribution aliases instead of OCI images use:

```bash
proot-distro install debian
proot-distro login debian
```

Choose one installation method according to your installed version; do not install both under the same name. If you chose a custom name, use it in login and subsequent commands.

## 2. Configure Debian (inside the guest)


```bash
cat /etc/os-release
apt update
apt upgrade
apt install ca-certificates curl wget git nano less build-essential python3 python3-venv
```

Check the Debian release printed by os-release. Read any upgrade prompts before accepting. The default guest root identity is emulated and does not grant Android root access. Do not use Termux's pkg or Ubuntu-only repositories inside Debian.

## 3. Create a project and verify the environment


```bash
mkdir -p "$HOME/projects/hello"
cd "$HOME/projects/hello"
python3 -m venv .venv
. .venv/bin/activate
python -c 'print("Hello from Debian")'
deactivate
```

Expected output: Hello from Debian. For a graphical desktop, see [desktop GUI](../desktop-gui.md), taking care to install Debian packages within Debian and Termux:X11 support in Termux.

## 4. Exit and return later


```bash
exit
```

Back in Termux:

```bash
proot-distro list
proot-distro login debian
```

Your guest files persist across normal exits. Exit guest sessions before making a backup.

## 5. Back up or restore

From the Termux shell, check the installed version's backup/restore syntax:

```bash
proot-distro backup --help
proot-distro restore --help
umask 077
mkdir -p "$HOME/proot-backups"
backup_dir=$(mktemp -d "$HOME/proot-backups/debian.XXXXXXXX")
proot-distro backup --output "$backup_dir/debian.tar.gz" debian && tar -tzf "$backup_dir/debian.tar.gz" >/dev/null
```

Keep a separate encrypted copy. Read restore help and use a separate name or disposable Termux environment for a restore test; do not overwrite a live guest. Bound host directories are not necessarily part of the guest archive and need their own backup.

## 6. Troubleshooting and limits

See [PRoot troubleshooting](troubleshooting.md) for missing packages, storage and process failures. PRoot does not give you a new kernel, kernel modules, real systemd boot or Docker-grade isolation. Use a regular Linux host when a workload needs those facilities.

References: [PRoot-Distro upstream](https://github.com/termux/proot-distro), [Debian documentation](https://www.debian.org/doc/) and [Ubuntu alternative](ubuntu.md).
