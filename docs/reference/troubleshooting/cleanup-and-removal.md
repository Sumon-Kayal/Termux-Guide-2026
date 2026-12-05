# Cleanup, Maintenance & Removal

[Handbook documentation](../../README.md) · [Section index](../index.md)

I separate routine maintenance from destructive removal. Do not delete configuration or SSH credentials when you only need to clear a cache.

### Regular Maintenance
```bash
# Update all packages
pkg update -y && pkg upgrade -y

# Clean package cache
apt clean && pkg clean

# Remove unused packages
apt autoremove -y && pkg autoclean

# Clear command history (optional)
cat /dev/null > ~/.bash_history && history -c
```

### Quick Cleanup Command
```bash
pkg update -y && pkg upgrade -y && \
apt clean && pkg clean && \
pkg autoclean && apt autoremove -y && \
cat /dev/null > ~/.bash_history && history -c
```

---

## Removal Commands (DANGEROUS)

### ⚠️ EXTREME CAUTION REQUIRED

These commands will **PERMANENTLY DELETE** files and settings. **BACKUP FIRST!**

### Remove AVcleaner (optional)

Only remove the shortcut if it points to the AVcleaner clone you installed. The following removes that specific symlink without touching other commands or credentials:

```bash
if [ -L "$PREFIX/bin/clean" ] &&
   [ "$(readlink "$PREFIX/bin/clean")" = "$HOME/AVcleaner/AVcleaner.sh" ]; then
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
3. Reinstall Termux from F-Droid

---
