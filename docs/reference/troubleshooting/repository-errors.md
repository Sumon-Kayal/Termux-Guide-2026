# Repository errors

[Handbook documentation](../../README.md) · [Section index](../index.md)

I recommend fixing the specific package-manager error before upgrading everything or adding repositories.

## 1. Check the installation and mirrors


```bash
termux-info
pkg update
```

If the mirror is unavailable, run `termux-change-repo` and choose a trusted mirror for the enabled repository, then run:

```bash
pkg --check-mirror update
```

See [installation notes](../../setup/installation.md) if you are using an unsupported or outdated Termux build. Do not disable signature verification.

## 2. Repair an interrupted package operation

Wait for another running apt or dpkg process to finish. Do not delete lock files while it is active. If dpkg reports an interrupted configuration, run these in order, stopping and reading the output if any step fails:

```bash
dpkg --configure -a
apt --fix-broken install
pkg update
pkg upgrade
```

Inspect any proposed removals or changes before accepting. Check free space with `df -h "$HOME"` if installation fails during extraction.

## 3. Package not found


```bash
pkg search PACKAGE_NAME
apt-cache policy PACKAGE_NAME
```

Replace PACKAGE_NAME with the actual name. A missing candidate can mean the package is unavailable for the enabled repositories, architecture or build. Check the [optional package guide](../../tools/packages/development-packages.md) before enabling any extra repository.

## 4. Common errors

| Error | First action |
|---|---|
| No Release file | Choose a supported mirror; check installation source |
| Temporary failure resolving host | [Networking troubleshooting](networking-errors.md) |
| dpkg interrupted | Configure packages before upgrading |
| Unmet dependencies | Repair broken dependencies, then update |
| No space left | Free safe space and rerun the interrupted operation |

Reference: [Termux package management](https://github.com/termux/termux-packages/wiki/Package-Management).
