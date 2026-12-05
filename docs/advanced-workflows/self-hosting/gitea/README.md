# Gitea on Termux

[Handbook documentation](../../../README.md) · [Section index](../../index.md)

I use Gitea as a self-hosted Git service for private repositories, issue tracking and local development. This tutorial sets up a single-user, SQLite-backed instance on the phone, reachable from the phone itself. No Android root access is required.

## 1. Check prerequisites and install

Use an up-to-date Termux installation and a private directory under your Termux home. Keep Git repositories, the database and credentials off Android shared storage.


```bash
pkg update
pkg search gitea
apt-cache policy gitea
```

If the exact package has an installation candidate, install it:

```bash
pkg install gitea git curl nano
gitea --version
gitea web --help
```

If the package is unavailable for your architecture or enabled repositories, read [package troubleshooting](../../../reference/troubleshooting/repository-errors.md). Do not install an arbitrary binary from an unknown source. A Linux binary is not necessarily compatible with Android's native libraries. The alternative is a supported Linux host or [Debian in PRoot](../../proot/debian.md), following the [official binary installation guide](https://docs.gitea.com/installation/install-from-binary/) for its architecture; run the remaining steps in that environment with the matching verified binary and required dependencies installed. PRoot does not provide systemd service management by default. Check that the chosen build supports SQLite.

For Debian in PRoot, first install the verified binary and dependencies as the guest administrator. Create a dedicated non-root guest account (skip creation if it already exists):

```bash
# Inside Debian as the guest root user
apt install adduser
adduser --disabled-password --gecos '' gitservice
exit

# Back in Termux; substitute your installed guest name if different
proot-distro login --user gitservice debian
id -u
```

The UID must be nonzero. Run all remaining Gitea commands as that guest account with a writable private home and the verified binary on its PATH. On a separate Linux host, likewise use a dedicated non-root account. Do not bypass the application's root-execution protection. This guest workflow still needs on-device verification.

## 2. Create private working directories and initial settings

Run this only for a new instance. The initial configuration binds to loopback, not every network interface. I use port 3000 so Gitea (3000) and Forgejo (3001) can run independently.


```bash
umask 077
mkdir -p "$HOME/gitea/custom/conf" "$HOME/gitea/data" "$HOME/gitea/repositories"
cd "$HOME/gitea"
if [ ! -e custom/conf/app.ini ]; then
  cat > custom/conf/app.ini <<'EOF'
[server]
PROTOCOL = http
HTTP_ADDR = 127.0.0.1
HTTP_PORT = 3000
ROOT_URL = http://127.0.0.1:3000/
DISABLE_SSH = true
EOF
fi
chmod 600 custom/conf/app.ini
```

Do not replace the configuration of an existing installation with the example.

## 3. Start the web installer


```bash
cd "$HOME/gitea"
gitea --work-path "$HOME/gitea" --config "$HOME/gitea/custom/conf/app.ini" web
```

Leave this terminal running. For a separate Linux host (not a guest on the phone), first install `openssh` in Termux and run `ssh -N -L 127.0.0.1:3000:127.0.0.1:3000 user@LINUX_HOST` on the phone, replacing the host and user and verifying its SSH host key. Keep the authenticated SSH session open for browser and clone access. Open [http://127.0.0.1:3000/](http://127.0.0.1:3000/) in your Android browser. If the installation screen does not appear, review the terminal output and check that the instance is not already initialized.

| Installer setting | Value |
|---|---|
| Database | SQLite3 |
| Database path | Absolute path to the instance's data directory, ending in gitea.db |
| Repository root | Absolute path to the instance's repositories directory |
| HTTP listen port | 3000 |
| SSH server port | 0 (disabled) |
| Base URL | http://127.0.0.1:3000/ |
| Administrator | Create a unique administrator account with a strong password |

Use the paths printed by the following command; do not enter a literal dollar-sign variable in a browser form:

```bash
printf 'Database: %s\nRepositories: %s\n' "$HOME/gitea/data/gitea.db" "$HOME/gitea/repositories"
```

Review any remaining installer fields before submitting. Do not enable public registration or the built-in SSH server for this local-only setup. After installation, stop the foreground process with Ctrl+C, open the existing configuration with `nano "$HOME/gitea/custom/conf/app.ini"`, and confirm the server values above were retained. In the existing `[server]` section explicitly set `DISABLE_SSH = true` and `START_SSH_SERVER = false` before restarting. Under the existing `[service]` section set `DISABLE_REGISTRATION = true` and under `[security]` confirm `INSTALL_LOCK = true`. Do not duplicate sections or replace generated secrets. Restart with the same web command. Keep the file private.

## 4. Verify and create a repository

In a second shell:

```bash
curl -I http://127.0.0.1:3000/
```

An HTTP response (often a redirect to the sign-in page) confirms that the server is responding. Sign in, create a private repository named `demo`, and initialize it with a README. Copy its HTTP clone URL from the web interface. For example, replace the placeholder administrator name below:

```bash
mkdir -p "$HOME/projects"
cd "$HOME/projects"
git clone 'http://127.0.0.1:3000/YOUR_USERNAME/demo.git' gitea-demo
cd gitea-demo
git status
```

Use an access token if the server requires one. Do not put tokens in a command or URL that will be saved in shell history.

## 5. Stop, restart and back up

Press Ctrl+C in the server terminal to stop it cleanly. To restart, rerun the web command from step 3. For long-running use, see [background processes](../../background-processes.md) and [battery settings](../../battery.md); Android can terminate even a supervised process.

Before backing up, stop the application and any other processes writing to its database or repositories. Then create a private archive:

```bash
umask 077
mkdir -p "$HOME/server-backups"
backup_dir=$(mktemp -d "$HOME/server-backups/gitea.XXXXXXXX")
tar -czf "$backup_dir/gitea.tar.gz" -C "$HOME" "gitea" && tar -tzf "$backup_dir/gitea.tar.gz" >/dev/null
```

Record the application version and check that the archive includes the database, repositories and configuration (including generated secrets). Keep an encrypted copy elsewhere. To recover, use a separate test directory and the matching application version, adjust absolute configuration paths for that instance, and verify repositories before replacing any live data. See [backup and restore](../../security/backups.md).

## Troubleshooting

| Problem | What I check |
|---|---|
| Package unavailable | Exact package candidate and CPU architecture; use the supported alternative above |
| Address already in use | Stop the conflicting process or choose a different unused port and update both port and base URL |
| Installer cannot write | Ownership and permissions of the private working directory |
| SQLite unavailable | Whether the installed binary includes SQLite support |
| Clone authentication fails | Repository permissions and token requirements |
| Server stops when the screen is off | Android battery and process restrictions |

Loopback prevents direct LAN access, but other applications on the same Android device may reach local sockets. Keep authentication enabled. Do not expose this setup publicly or forward ports without HTTPS, access controls, updates and a recovery plan.

## Upstream references

- [Installation](https://docs.gitea.com/installation/install-from-binary/)
- [Command-line options](https://docs.gitea.com/administration/command-line/)
- [Configuration settings](https://docs.gitea.com/administration/config-cheat-sheet/)
- [Development and optional packages](../../../tools/packages/development-packages.md)
- [Cloudflare Tunnel](../cloudflare/README.md) (optional, read exposure warnings first)
