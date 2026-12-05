# PRoot-Distro overview

[Handbook documentation](../../README.md) · [Section index](../index.md)

I recommend PRoot-Distro for running Linux userlands when native Termux packages are not enough. It needs no Android root access, but it uses the Android kernel and cannot isolate untrusted applications like a hardened container runtime or VM.

## 1. Install and choose a distribution


```bash
pkg update
pkg install proot-distro
proot-distro --help
proot-distro install --help
proot-distro list
```

In older versions, list shows supported distribution aliases; OCI-capable versions show installed guests. Consult installed help before copying commands.

| Distribution | Why I choose it |
|---|---|
| [Debian](debian.md) | Stable general-purpose Linux environment |
| [Ubuntu](ubuntu.md) | Ubuntu package ecosystem |
| Fedora | RPM-based Linux development |
| Arch Linux | Rolling-release experimentation |

For OCI-capable versions, choose a trusted image and explicit release tag where available (for example, `proot-distro install ubuntu:24.04` or `proot-distro install debian:trixie`). For legacy alias-based versions, choose one of `proot-distro install ubuntu`, `proot-distro install debian`, `proot-distro install fedora` or `proot-distro install archlinux` if it appears in the supported list. Do not assume that all aliases exist in every version.

## 2. Enter and leave a guest


```bash
# Example: log in to the guest you installed; replace ubuntu if needed.
proot-distro login ubuntu
```

Inside the guest:

```bash
cat /etc/os-release
exit
```

Run distro-specific package management inside the guest and Termux pkg outside it. Files persist after exit; only use reset or remove after verifying a separate backup. See the Debian guide for a backup example.

## 3. Understand the limits

PRoot emulates parts of the filesystem and user identity, not the entire Linux kernel. It does not provide real root privileges, a full init system or kernel container isolation. Expect extra CPU and memory use, especially with desktops or cross-architecture execution.

See [desktop GUI](../desktop-gui.md), [troubleshooting](troubleshooting.md) and [upstream PRoot-Distro documentation](https://github.com/termux/proot-distro).
