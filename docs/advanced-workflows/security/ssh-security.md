# SSH Keys & Secure Installation

[Handbook documentation](../../README.md) · [Section index](../index.md)

I recommend reviewing key setup and secure SSH configuration before enabling remote access.

## SSH Key Setup

**Generate SSH Key:**

```bash
# Generate new SSH key
ssh-keygen -t ed25519 -C "your@email.com"

# Or RSA (for compatibility)
ssh-keygen -t rsa -b 4096 -C "your@email.com"

# Save to: ~/.ssh/id_ed25519
# Set a strong passphrase
```

**Copy public key to server:**

Port 22 is typical for a conventional remote Linux server. Use port 8022 for a default Termux SSH server; verify the actual port and host key first.

```bash
# View your public key
cat ~/.ssh/id_ed25519.pub

# Copy to remote server
ssh-copy-id -p 22 user@remote-server

# For a default Termux server instead:
ssh-copy-id -p 8022 user@PHONE_IP

# Or manually, for a conventional remote Linux server:
cat ~/.ssh/id_ed25519.pub | ssh user@remote-server 'umask 077; mkdir -p ~/.ssh; cat >> ~/.ssh/authorized_keys; chmod 600 ~/.ssh/authorized_keys'
```

**Configure SSH client:**

```bash
# Create SSH config only if it does not exist
mkdir -p ~/.ssh
chmod 700 ~/.ssh
if [ ! -e ~/.ssh/config ] && [ ! -L ~/.ssh/config ]; then
  cat > ~/.ssh/config << 'EOF'
Host myserver
    HostName example.com
    User username
    Port 22
    IdentityFile ~/.ssh/id_ed25519

Host github
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519
EOF

  chmod 600 ~/.ssh/config
else
  cp -i ~/.ssh/config ~/.ssh/config.before-handbook
  printf '%s\n' 'Merge the sample Host entries manually into your existing config.'
fi

# After creating or merging the entries, you can connect with:
ssh myserver
```

## Secure Termux Installation

**Set Termux password:**

```bash
# Set password (for SSH access)
passwd

# Use strong password with:
# - Minimum 12 characters
# - Mix of uppercase, lowercase, numbers, symbols
```

**Disable password login (SSH keys only):**

Keep a local Termux terminal open and verify public-key login from another session before disabling password authentication. Back up the config with `cp -i "$PREFIX/etc/ssh/sshd_config" "$PREFIX/etc/ssh/sshd_config.before-hardening"`. Edit the existing config with `nano "$PREFIX/etc/ssh/sshd_config"`; these are configuration directives, not shell commands:

```text
Port 8022
PasswordAuthentication no
KbdInteractiveAuthentication no
PermitRootLogin no
PubkeyAuthentication yes
```

Check syntax with `sshd -t` before restarting. For a supervised service use `sv restart sshd` from a local Termux terminal. For a manually started daemon, identify the listener process, stop it from the local terminal, and run `sshd` again. Do not kill your only remote session. Test a new key-authenticated connection; restore the saved config from the local terminal if needed.
