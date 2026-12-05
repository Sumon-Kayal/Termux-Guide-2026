# Storage errors

[Handbook documentation](../../README.md) · [Section index](../index.md)

I recommend checking the path and permission before deleting or recreating any directory.

## 1. Permission denied


```bash
termux-setup-storage
ls -l "$HOME/storage"
ls "$HOME/storage/downloads"
```

Grant the requested storage permission. On Android versions before 11, it may be listed as Storage; on newer versions the names and available permissions vary by Android build and Termux distribution. Open Settings → Apps → Termux → Permissions and review the storage or files permission if available. Do not assume the app can request all-files access.

## 2. File or directory not found


```bash
pwd
ls -la "$HOME/storage"
ls -ld "$HOME/storage/shared/Documents"
```

Check whether the destination actually exists and whether its name uses the correct capitalization. Do not assume that `~/storage/documents` exists. If you need a Documents directory, create it under shared storage after checking permission. Quote paths containing spaces.

## 3. Execution or symlink errors

Shared storage has different filesystem semantics from the private Termux home. Copy scripts or source projects into a private directory before executing or creating symbolic links:

```bash
mkdir -p "$HOME/projects"
# Substitute the real filename before running:
cp -i "$HOME/storage/downloads/example.sh" "$HOME/projects/"
```

Review scripts before running them. Do not attempt to bypass Android's app-private storage restrictions.

## 4. No space left


```bash
df -h "$HOME" "$HOME/storage/shared"
du -sh "$HOME/projects" 2>/dev/null
```

Back up important files and remove only known, unnecessary data. Do not run broad recursive deletion commands. See [cleanup and removal](cleanup-and-removal.md) for warnings and [Android storage access](../../setup/android-storage.md) for setup.
