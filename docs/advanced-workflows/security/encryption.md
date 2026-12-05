# Encryption & Password Management

[Handbook documentation](../../README.md) · [Section index](../index.md)

I cover file encryption and password management here. Review the pending security checks before relying on these examples to protect important data.

## File Encryption

**Encrypt files with GPG:**

```bash
# Install GPG
pkg install gnupg

# Encrypt file
gpg -c secret.txt
# Enter passphrase
# Creates: secret.txt.gpg

# Decrypt file
gpg secret.txt.gpg
# Enter passphrase
# Creates: secret.txt
```

I recommend the GPG symmetric-encryption recipe above with a strong, unique passphrase and current GnuPG defaults. Do not use `openssl enc -aes-256-cbc` for new protected backups: it lacks ciphertext authentication, and adding PBKDF2 alone does not solve that problem. Decrypt to a new private file and check GPG's exit status before trusting or extracting the result. Never ignore integrity warnings.

## Password Management

**Using pass (Unix password manager):**

```bash
# Install pass
pkg install pass

# Generate GPG key first
gpg --full-generate-key

# Initialize pass
pass init your@email.com

# Store password
pass insert email/gmail
pass insert social/facebook

# Retrieve password
pass email/gmail

# Generate random password
pass generate email/newaccount 20

# List all passwords
pass

# Remove password
pass rm email/oldaccount
```
