# Storage & File Management

[Handbook documentation](../README.md) · [Section index](index.md)

I cover Android shared storage and Termux working directories separately because their permissions differ.

## Accessing Android Storage

After running `termux-setup-storage`, you'll have these shortcuts:

```bash
# Navigate to common directories
cd ~/storage/shared          # Internal storage
cd ~/storage/downloads       # Downloads folder
cd ~/storage/dcim           # Camera photos
cd ~/storage/pictures       # Pictures folder
cd ~/storage/music          # Music folder
cd ~/storage/movies         # Videos folder
```

## Create Symbolic Links

```bash
# Link Downloads to home directory
ln -s ~/storage/downloads ~/downloads

# Link DCIM for easy photo access
ln -s ~/storage/dcim ~/photos

# Link Music folder
ln -s ~/storage/music ~/music

# Create custom shortcuts
ln -s ~/storage/shared/MyFiles ~/files
```

## File Operations

```bash
# Copy files to Android storage
cp -i myfile.txt ~/storage/downloads/

# Move files
mkdir -p "$HOME/storage/shared/Documents"
mv -i myfile.txt "$HOME/storage/shared/Documents/"

# Keep working copies in Termux home
mkdir -p ~/projects/myproject

# Archive and move to storage
archive_dir=$(mktemp -d "$HOME/project-export.XXXXXXXX") &&
  tar -czf "$archive_dir/project.tar.gz" -C "$HOME/projects" myproject/ &&
  mv -i "$archive_dir/project.tar.gz" "$HOME/storage/downloads/project-${archive_dir##*.}.tar.gz"
```

Keep project working copies under `~/projects`; use shared storage to copy or export files when needed.

## File Sharing Between Termux and Android

```bash
# Make a file accessible to Android apps
cp -i document.pdf ~/storage/downloads/

# Access file shared by Android app
cat ~/storage/downloads/shared-file.txt

# Edit file with Android editor, then process in Termux
nvim ~/storage/downloads/document.txt  # install with: pkg install neovim
```

## Useful File Commands

```bash
# Find files by name
find ~/storage/shared -name "*.pdf"

# Find files modified in last 7 days
find ~/storage/downloads -mtime -7

# Search for text in files
grep -r "search term" "$HOME/storage/shared/Documents/"

# Get file size
du -h filename

# Get directory size
du -sh ~/storage/downloads/

# List files by size
ls -lhS

# List files by modification time
ls -lht
```

---
