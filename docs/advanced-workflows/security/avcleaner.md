# AVcleaner Tool

[Handbook documentation](../../README.md) · [Section index](../index.md)

I treat AVcleaner as optional. Review the deletion warnings before considering it.

**⚠️ ADVANCED/NICHE TOOL - Most users don't need this!**

## What is AVcleaner?

[AVcleaner](https://github.com/RedQueen979/AVcleaner) is an interactive Termux cleanup script. Its [source](https://github.com/RedQueen979/AVcleaner/blob/main/AVcleaner.sh) offers to:

- Clear downloaded package caches with `apt-get clean`.
- Delete files recursively under `/data/data/com.termux/files/home/tmp/`.
- Delete all files matching `*.log` recursively under Termux home.

**⚠️ Deletion risk:** The selected files are permanently deleted, including logs or temporary files you may still need. Review the script and back up important files before answering its prompts. It does not check whether files are in use.

## Installation (Optional)

```bash
cd "$HOME"
git clone https://github.com/RedQueen979/AVcleaner
cd "$HOME/AVcleaner"
# Inspect available revisions and the source before selecting one.
git log --oneline -n 10
git show HEAD:AVcleaner.sh
```

## Usage and source integrity

I do not provide an automatic install or persistent executable symlink for an unreviewed upstream branch. The clone above is for inspection in private Termux storage, not for execution. Select and independently review a specific full commit SHA, verify its provenance and deletion scope, and check out that exact revision before considering any execution. Do not run `git pull` and automatically execute updated scripts. No upstream revision has been independently audited for this handbook; use `pkg clean` for ordinary cache cleanup. Shared storage is unsuitable for executable scripts and symlinks.

## When NOT to Use

- Don't run it unless you understand which files it deletes.
- Don't select temporary-file or log cleanup while those files are needed by running jobs.
- Don't run it without backups of files you want to keep.

For package-cache cleanup alone, use `pkg clean`.

---
