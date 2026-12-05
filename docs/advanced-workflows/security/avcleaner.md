# AVcleaner Tool

[Handbook documentation](../../README.md) · [Section index](../index.md)

I use AVcleaner as an optional interactive cleanup tool, and I have confirmed that it works on my device. Read the deletion warnings before using it.

**⚠️ ADVANCED/NICHE TOOL - Most users don't need this!**

## What is AVcleaner?

[AVcleaner](https://github.com/RedQueen979/AVcleaner) is an interactive Termux cleanup script. Its [source](https://github.com/RedQueen979/AVcleaner/blob/4163d4f17b7a07116e40ea2f25a12f4071fe2df0/AVcleaner.sh) offers to:

- Clear downloaded package caches with `apt-get clean`.
- Delete files recursively under `/data/data/com.termux/files/home/tmp/`.
- Delete all files matching `*.log` recursively under Termux home.

**⚠️ Deletion risk:** The selected files are permanently deleted, including logs or temporary files you may still need. Review the script and back up important files before answering its prompts. It does not check whether files are in use.

## Installation (optional)

I retain the working tool, but limit this guide to [reviewed upstream commit `4163d4f`](https://github.com/RedQueen979/AVcleaner/blob/4163d4f17b7a07116e40ea2f25a12f4071fe2df0/AVcleaner.sh) (v0.2.0). Static inspection found three interactive cleanup choices, hardcoded standard Termux paths, recursive deletion of all matching logs, and a relative cleanup log file. This is a source inspection, not an independent security certification or a device test of this exact revision. Do not use it on alternate Termux layouts or with elevated privileges.

Install Git and Bash. Clone into private storage only if there is no existing installation; do not overwrite a working clone.

```bash
pkg install git bash
if [ ! -e "$HOME/AVcleaner" ] && [ ! -L "$HOME/AVcleaner" ]; then
    git clone https://github.com/RedQueen979/AVcleaner "$HOME/AVcleaner"
fi
cd "$HOME/AVcleaner"
git show 4163d4f17b7a07116e40ea2f25a12f4071fe2df0:AVcleaner.sh
```

Review the displayed deletion behavior. If the clone is new, check out the exact reviewed revision with `git checkout --detach 4163d4f17b7a07116e40ea2f25a12f4071fe2df0`. For an existing clone, save your changes before switching revisions. Do not run a different revision through this guide.

### Verified launcher and optional clean command

Create the following launcher only if it does not already exist. It refuses to run unless the checked-out commit and script content match the reviewed revision. It uses Bash explicitly, works without modifying upstream file permissions, and keeps the cleanup log in the private clone.

```bash
cd "$HOME/AVcleaner"
if [ ! -e run-reviewed.sh ] && [ ! -L run-reviewed.sh ]; then
    printf '#!%s\n' "$PREFIX/bin/bash" > run-reviewed.sh
    cat >> run-reviewed.sh <<'EOF'
set -euo pipefail
umask 077
cd "$HOME/AVcleaner"
[ "$(id -u)" -ne 0 ] && [ "$HOME" = /data/data/com.termux/files/home ] || exit 1
[ "$(git rev-parse HEAD)" = 4163d4f17b7a07116e40ea2f25a12f4071fe2df0 ] || exit 1
[ -f AVcleaner.sh ] && [ ! -L AVcleaner.sh ] || exit 1
[ "$(git hash-object -- AVcleaner.sh)" = ac89eccebafdb0bb841d8bdf4cce2a37e998b8a8 ] || exit 1
[ ! -L cleanup_log.txt ] || exit 1
exec bash ./AVcleaner.sh
EOF
    chmod 700 run-reviewed.sh
fi
```

Inspect the launcher before creating the optional shortcut. Do not replace an existing `clean` command automatically; see the removal guide if you choose to migrate an old AVcleaner shortcut.

```bash
if [ "$(git -C "$HOME/AVcleaner" rev-parse HEAD)" = 4163d4f17b7a07116e40ea2f25a12f4071fe2df0 ] &&
   [ "$(git -C "$HOME/AVcleaner" hash-object -- AVcleaner.sh)" = ac89eccebafdb0bb841d8bdf4cce2a37e998b8a8 ] &&
   [ -x "$HOME/AVcleaner/run-reviewed.sh" ] &&
   ! command -v clean >/dev/null 2>&1 &&
   [ ! -e "$PREFIX/bin/clean" ] && [ ! -L "$PREFIX/bin/clean" ]; then
    ln -s "$HOME/AVcleaner/run-reviewed.sh" "$PREFIX/bin/clean"
fi
```

## Usage

```bash
"$HOME/AVcleaner/run-reviewed.sh"
```

Or run `clean` if it points to the verified launcher above. Read each prompt carefully; answer no to any category you do not intend to delete. Keep the clone in place, and review a new revision before updating the pinned commit and blob hash. The upstream project uses GPL-3.0; see its [repository](https://github.com/RedQueen979/AVcleaner).

## When not to use it

- Do not select temporary-file or log cleanup while those files are needed by running jobs.
- Back up important files first.
- Use `pkg clean` if all you need is package-cache cleanup.

For safe removal, see [cleanup and removal](../../reference/troubleshooting/cleanup-and-removal.md#remove-avcleaner-optional).
