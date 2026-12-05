# Permissions & Network Security

[Handbook documentation](../../README.md) · [Section index](../index.md)

I group network checks, file permissions and routine maintenance in this guide.

## Network Security

**Check open ports:**
```bash
# List all open ports
netstat -tuln

# Or with ss
ss -tuln

# Check specific port
netstat -tuln | grep :8080
```

**Firewall (requires root):**
```bash
# Note: Most users don't need this without root
# Android manages network permissions

# With root, you can use iptables
iptables -L
```

## Secure File Permissions

```bash
# Make file readable only by you
chmod 600 sensitive-file.txt

# Make directory private
chmod 700 ~/private-directory/

# Check file permissions
ls -la filename

# Remove execute permission
chmod -x script.sh

# Add execute permission
chmod +x script.sh
```

## Regular Security Maintenance

```bash
# Update all packages (security patches)
pkg update && pkg upgrade -y

# Remove old/unused packages
pkg autoremove -y

# Check for suspicious processes
ps aux

# If sshd is supervised by termux-services and the log exists:
if [ -f "$PREFIX/var/log/sv/sshd/current" ]; then
    tail -n 50 "$PREFIX/var/log/sv/sshd/current"
fi
# For a direct test launch, use sshd -D -e from a local terminal.

# Check Termux app permissions in Android settings
# Remove unnecessary permissions
```
