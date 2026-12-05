# Git Workflow

[Handbook documentation](../../README.md) · [Section index](../index.md)

I organized common Git commands into setup and everyday repository operations.

## Git Workflow

**Initial Setup:**

```bash
# Install Git and the example editor
pkg install git neovim

# Configure Git
git config --global user.name "Your Name"
git config --global user.email "your@email.com"

# Set default editor
git config --global core.editor "nvim"

# Cache credentials (1 hour)
git config --global credential.helper 'cache --timeout=3600'
```

**Common Commands:**

```bash
# Clone repository
git clone https://github.com/user/repo.git
cd repo

# Check status
git status

# Add and commit
git add .
git commit -m "Update message"

# Push changes
git push -u origin HEAD

# Pull latest changes
git pull

# Create new branch
git checkout -b feature-branch

# View commit history
git log --oneline --graph
```

**GitHub CLI:**

```bash
# Install GitHub CLI
pkg install gh

# Authenticate
gh auth login

# Create repository
gh repo create my-project --public

# Clone your repos
gh repo clone username/repository

# Create issue
gh issue create --repo username/repository

# View pull requests
gh pr list --repo username/repository
```
