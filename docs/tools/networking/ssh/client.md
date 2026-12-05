# SSH Client

[Handbook documentation](../../../README.md) · [Section index](../../index.md)

I use this page as a quick reference for connecting to an SSH server.

```bash
# Install SSH client tools
pkg install openssh

# Connect to remote server
ssh user@hostname

# Connect with specific key
ssh -i ~/.ssh/id_rsa user@hostname

# Copy files to remote server
scp file.txt user@hostname:/path/to/destination/

# Copy files from remote server
scp user@hostname:/path/to/file.txt ./
```
