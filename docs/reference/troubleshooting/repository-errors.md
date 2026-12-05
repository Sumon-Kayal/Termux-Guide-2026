# Repository Errors

[Handbook documentation](../../README.md) · [Section index](../index.md)

I collected common mirror and package-manager recovery steps here.

## Packages Won't Install
```bash
# Reset repository mirrors
termux-change-repo

# Force a mirror availability check, then update
pkg --check-mirror update

# Fix broken packages
pkg upgrade -y
dpkg --configure -a
```
