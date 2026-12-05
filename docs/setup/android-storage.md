# Android storage access

[Handbook documentation](../README.md) · [Section index](index.md)

I recommend storing scripts, Git projects and package data in Termux's private home, and using Android shared storage only for exchanging files with other apps.

## 1. Grant storage access


```bash
termux-setup-storage
```

Approve the Android permission prompt. The command creates shortcuts under `~/storage`; it does not move existing personal files.

## 2. Verify the available folders


```bash
ls -l "$HOME/storage"
ls "$HOME/storage/downloads"
```

A typical installation exposes shared, downloads, dcim, pictures, music and movies shortcuts. Some devices expose additional paths. Do not assume that a documents shortcut exists; if you need Documents, inspect `~/storage/shared/Documents` and create that directory only if desired.

## 3. Exchange a file safely


```bash
test_file=$(mktemp "$HOME/storage-test.XXXXXXXX") &&
  printf '%s\n' 'Termux storage test' > "$test_file" &&
  cp -i "$test_file" "$HOME/storage/downloads/${test_file##*/}.txt" &&
  ls -l "$HOME/storage/downloads/${test_file##*/}.txt"
```

The file should appear in the Android Downloads folder. The -i option asks before overwriting an existing file.

## 4. Understand storage restrictions

Android shared storage generally lacks Linux executable permissions, ownership semantics and symbolic links. Keep executables and repositories under your private Termux home, which is not normally accessible to other apps. On modern Android, scoped-storage rules may prevent access to other applications' private directories; permission grants do not bypass these restrictions.

If permission is denied, check Android's app permissions for Termux, then run storage setup again. Do not grant unnecessary permissions or clear Termux app data as a first step. See [storage errors](../reference/troubleshooting/storage-errors.md) and [file management](storage.md).

Reference: [Termux filesystem documentation](https://github.com/termux/termux-app/wiki).
