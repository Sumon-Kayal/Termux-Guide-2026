# Backup & Restore

[Handbook documentation](../../README.md) · [Section index](../index.md)

I recommend backing up important data before maintenance. These examples still need verification, especially before a restore.

## Create a full backup

I keep unencrypted backups in private Termux storage rather than Android shared storage. Stop package updates, databases and services that write files before running a backup. A live filesystem archive is not a consistent database snapshot. Ensure free space and keep an independently verified encrypted copy outside the app before clearing app data.

The [backup helper](../../../scripts/maintenance/backup-all.sh) derives the root from the current HOME and PREFIX and checks that they are sibling home and usr directories. It creates a unique private run directory containing the full archive, available configuration files, and optional boot/shortcut scripts. Missing optional files are skipped; errors are not silently suppressed. Its own backup directory is excluded from the full archive to prevent recursive growth.

From the repository root:

```bash
bash scripts/maintenance/backup-all.sh
```

The printed directory contains `termux-backup-YYYYMMDD_HHMMSS.tar.gz`, `config/`, and `scripts.tar.gz` when optional script directories exist. Inspect the result and retain the exact printed archive path. Keep the repository and helper in private storage. The helper is intended for the standard Termux sibling-directory layout; unusual layouts are rejected rather than guessed.

## Restore safely

I recommend a staged restore from an archive you created and trust, before changing any live installation. Replace the example path with the exact backup file (including date and time):

```bash
archive="$HOME/.termux-backups/run-YYYYMMDD_HHMMSS-XXXXXXXX/termux-backup-YYYYMMDD_HHMMSS.tar.gz"
tar -tzf "$archive"
mkdir -p "$HOME/.termux-backups"
restore_dir=$(mktemp -d "$HOME/.termux-backups/restore-check.XXXXXXXX")
tar -xzf "$archive" -C "$restore_dir" --no-same-owner
printf 'Staged at: %s\n' "$restore_dir"
```

Only proceed after the archive listing and extraction succeed. After inspection, remove only the exact staging directory printed above using your file manager or `rm -rI -- "$restore_dir"` after verifying the path. Compare the staged files with your expected content. Do not extract an untrusted archive or use recursive-unlink against the live Termux installation. To restore only appearance settings, compare the staged `home/.termux/` files and selectively copy the intended files after backing up current settings. For a full migration, use a compatible app build, architecture and package environment; reinstall packages where necessary and restore project data and configuration selectively. Test in a disposable installation before replacing live files. See [Termux backup documentation](https://github.com/termux/termux-app/wiki/Backing-up-Termux).

## Automated backup (optional)

Termux:Boot runs on boot, not daily. Install the matching signed add-on and open it once; see [background processes](../background-processes.md). Copy the reviewed helper to your private home. Generate a boot wrapper using the installed Bash path so alternate prefixes work:

```bash
cp -i scripts/maintenance/backup-all.sh "$HOME/backup-all.sh"
mkdir -p "$HOME/.termux/boot"
boot="$HOME/.termux/boot/backup-on-boot"
if [ ! -e "$boot" ]; then
    printf '#!%s\n' "$PREFIX/bin/bash" > "$boot"
    cat >> "$boot" <<'EOF'
set -e
termux-wake-lock
sleep 300
bash "$HOME/backup-all.sh"
EOF
    chmod 700 "$boot"
fi
```

Run only when there are no competing package updates or database writers. The shared wake lock must be managed by one service lifecycle owner. Release it with `termux-wake-unlock` when all jobs using it are finished; do not release it from a backup that may overlap another service. Android can still kill a job. Remove the boot wrapper if unattended snapshots are unsuitable.

## Retention

Each run directory contains all artifacts, so retaining or removing a run keeps the archive and its optional config/scripts together. After verifying a new backup and a separate recovery copy, list runs older than seven days:

```bash
find "$HOME/.termux-backups" -mindepth 1 -maxdepth 1 -type d -name 'run-????????_??????-????????' -mtime +7 -print
```

Review the list and remove only the selected old run directories. I do not automatically delete backups on boot; keep at least one independently verified recovery copy.

## Backup encryption

Install GnuPG (`pkg install gnupg`). Encrypt the completed archive before exporting it to Android shared storage; never pipe unchecked decrypted data directly into a live installation. Choose a new filename and use a strong passphrase.

```bash
archive="$HOME/.termux-backups/run-YYYYMMDD_HHMMSS-XXXXXXXX/termux-backup-YYYYMMDD_HHMMSS.tar.gz"
# Replace the example path with your completed archive before encrypting.
gpg --symmetric --output "$archive.gpg" "$archive" &&
  cp -i "$archive.gpg" "$HOME/storage/downloads/"
```

For recovery, decrypt to a new file in a private directory, verify successful GPG exit and list the archive before staged extraction. Do not ignore integrity warnings. Shared storage is not a private credential store; keep plaintext archives and scripts out of it. The actual Downloads shortcut is `~/storage/downloads/`.

## Shell history hygiene

Avoid putting passwords or tokens on command lines; use interactive prompts or a password manager. History deletion is not guaranteed secure erasure, and may not remove logs from other sessions. See [encryption and password management](encryption.md).
