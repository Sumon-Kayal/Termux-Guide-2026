# AVcleaner Tool

[Handbook documentation](../../README.md) · [Section index](../index.md)

I use AVcleaner as an optional interactive cleanup tool, and I have confirmed that it works on my device. Read the deletion warnings before using it.

**⚠️ ADVANCED/NICHE TOOL - Most users don't need this!**

## What is AVcleaner?

[AVcleaner](https://github.com/RedQueen979/AVcleaner) is an interactive Termux cleanup script. Its [source](https://github.com/RedQueen979/AVcleaner/blob/main/AVcleaner.sh) offers to:

- Clear downloaded package caches with `apt-get clean`.
- Delete files recursively under `/data/data/com.termux/files/home/tmp/`.
- Delete all files matching `*.log` recursively under Termux home.

**⚠️ Deletion risk:** The selected files are permanently deleted, including logs or temporary files you may still need. Review the script and back up important files before answering its prompts. It does not check whether files are in use.

## Installation (optional)

Install Git and clone the official project in Termux's private home directory, not under Android shared storage.

```bash
pkg install git
cd "$HOME"
git clone https://github.com/RedQueen979/AVcleaner
cd "$HOME/AVcleaner"
git rev-parse HEAD
git show HEAD:AVcleaner.sh
```

Review the script and note the full commit SHA printed above. The following step pins the checkout to the revision you have just inspected; do not proceed if the source or deletion scope is unexpected. If you already have a working installation, do not overwrite it.

```bash
cd "$HOME/AVcleaner"
git checkout --detach HEAD && chmod +x AVcleaner.sh
```

### Optional clean command

If no existing command named `clean` is installed, create a shortcut:

```bash
if ! command -v clean >/dev/null 2>&1 &&
   [ ! -e "$PREFIX/bin/clean" ] && [ ! -L "$PREFIX/bin/clean" ]; then
    ln -s "$HOME/AVcleaner/AVcleaner.sh" "$PREFIX/bin/clean"
else
    printf '%s\n' 'An existing clean command or path was found; use the direct script instead.'
fi
```

## Usage

```bash
cd "$HOME/AVcleaner"
./AVcleaner.sh
```

Or, if you created the shortcut, run `clean` from any Termux directory. Read each interactive prompt and select only the cleanup categories you need.

Keep the clone in place while using the shortcut. Review and record a new commit before updating; never automatically pull and execute changes from the upstream branch. The upstream project uses GPL-3.0; see its [repository](https://github.com/RedQueen979/AVcleaner). My device test confirms functionality, not an independent security audit or compatibility with every Termux installation.

## When not to use it

- Do not select temporary-file or log cleanup while those files are needed by running jobs.
- Back up important files first.
- Use `pkg clean` if all you need is package-cache cleanup.

For safe removal, see [cleanup and removal](../../reference/troubleshooting/cleanup-and-removal.md#remove-avcleaner-optional).
