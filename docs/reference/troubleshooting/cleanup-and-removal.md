# Cleanup, Maintenance & Removal

[Handbook documentation](../../README.md) · [Section index](../index.md)

I separate routine maintenance from destructive removal. Do not delete configuration or SSH credentials when you only need to clear a cache.

## Regular Maintenance

Update packages separately from cleaning the cache. Review proposed package changes before confirming:

```bash
pkg update && pkg upgrade
```

If you want to remove unused dependencies, review the removal list first:

```bash
apt autoremove
```

## Quick Cleanup Command

This clears cached packages without updating or removing installed packages or deleting history. It does not require a working mirror.

```bash
apt clean
```

## Clear Bash history (optional, destructive)

Close every other Bash session first. In the last remaining Bash session, run the following only if you want to delete saved command history. Exit that session afterward so another shell cannot write older in-memory history back. This is not secure erasure.

```bash
history -c && history -w
exit
```

---

## Removal Commands (DANGEROUS)

### ⚠️ EXTREME CAUTION REQUIRED

These commands will **PERMANENTLY DELETE** files and settings. **BACKUP FIRST!**

### Remove AVcleaner (optional)

Only remove the shortcut if it points to the AVcleaner clone you installed. The following removes that specific symlink without touching other commands or credentials:

```bash
if [ -L "$PREFIX/bin/clean" ] &&
   { [ "$(readlink "$PREFIX/bin/clean")" = "$HOME/AVcleaner/AVcleaner.sh" ] ||
     [ "$(readlink "$PREFIX/bin/clean")" = "$HOME/AVcleaner/run-reviewed.sh" ]; }; then
    rm -- "$PREFIX/bin/clean"
fi
```

Remove the clone using your file manager after saving any changes. See [AVcleaner installation](../../advanced-workflows/security/avcleaner.md) to install it again.

### Clear package cache


```bash
pkg clean
```

Do not delete `~/.ssh`, `~/.termux`, or application configuration directories during cache cleanup. They contain credentials, authorized keys, boot scripts and preferences. Back them up privately before any intentional reset.

### Nuclear Option - Complete Termux Removal

```bash
# ☢️ THIS DESTROYS YOUR ENTIRE TERMUX INSTALLATION ☢️
# Only use if you want to start completely fresh

rm -rf $PREFIX
# or
rm -rf /data/data/com.termux/files/home
rm -rf /data/data/com.termux/files/usr
```

**After running this, you must:**
1. Close Termux completely
2. Clear app data from Android settings
3. Reopen the existing Termux app to bootstrap a fresh environment. To switch sources instead, verify an external recovery backup before uninstalling Termux and all its add-ons; follow the [installation guide](../../setup/installation.md).

---
