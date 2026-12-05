#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
umask 077
root=$(dirname -- "$HOME")
if [[ "$HOME" != "$root/home" || "${PREFIX:-}" != "$root/usr" || ! -d "$HOME" || ! -d "$PREFIX" || -L "$HOME" || -L "$PREFIX" ]]; then
    echo 'Expected sibling Termux home and usr directories; refusing backup.' >&2
    exit 1
fi
base="$HOME/.termux-backups"
mkdir -p -- "$base"
[[ ! -L "$base" ]] || { echo 'Backup directory must not be a symlink.' >&2; exit 1; }
chmod 700 "$base"
stage=$(mktemp -d "$base/.pending.XXXXXXXX")
trap 'rm -rf -- "$stage"' EXIT
trap 'exit 1' HUP INT TERM
stamp=$(date +%Y%m%d_%H%M%S)
run="$base/run-$stamp-${stage##*.}"
tar -czf "$stage/termux-backup-$stamp.tar.gz" --exclude='./home/.termux-backups' -C "$root" ./home ./usr
tar -tzf "$stage/termux-backup-$stamp.tar.gz" >/dev/null
mkdir "$stage/config"
for file in "$HOME"/.termux/*.properties "$HOME"/.termux/*.ttf "$HOME"/.bashrc "$HOME"/.bash_profile; do
    if [[ -f "$file" ]]; then cp -- "$file" "$stage/config/"; fi
done
scripts=()
for dir in .termux/boot .shortcuts; do
    if [[ -d "$HOME/$dir" ]]; then scripts+=("$dir"); else printf 'Skipping absent optional directory: %s\n' "$dir"; fi
done
if ((${#scripts[@]})); then
    tar -czf "$stage/scripts.tar.gz" -C "$HOME" "${scripts[@]}"
    tar -tzf "$stage/scripts.tar.gz" >/dev/null
fi
mv -T -- "$stage" "$run"
trap - EXIT
printf 'Backup completed: %s\n' "$run"
