# Local servers on Termux

[Handbook documentation](../../../README.md) · [Section index](../../index.md)

I recommend starting with a service that listens only on the phone. Once it works locally, decide whether you need access from another device or a public hostname.

## 1. Create and run a test web server


```bash
pkg update
pkg install python curl
demo_dir=$(mktemp -d "$HOME/server-demo.XXXXXXXX") &&
  printf '%s\n' 'Hello from Termux' > "$demo_dir/index.html" &&
  python -m http.server 8080 --bind 127.0.0.1 --directory "$demo_dir"
```

In another session:

```bash
curl --fail http://127.0.0.1:8080/
```

Open http://127.0.0.1:8080/ on the phone. The page should say Hello from Termux. Stop it with Ctrl+C in the original session.

> [!WARNING]
> Python's simple HTTP server is for development only. It has no built-in access control suitable for private data. Keep secrets and personal files out of the served directory. Other apps on the phone may access loopback.

## 2. Access options

| Method | Suitable for |
|---|---|
| Loopback (127.0.0.1) | Development on the phone |
| SSH port forwarding | Authenticated access from your own computer |
| LAN binding | Temporary demo on a trusted network |
| [Cloudflare Tunnel](../cloudflare/README.md) | Controlled remote access or a temporary public demo |

For authenticated access from another computer, restart the loopback Python server from step 1 on the phone and leave it running. Then configure [SSH securely](../../security/ssh-security.md) and [the Termux SSH server](../../../tools/networking/ssh/server.md). On that computer, substitute the Termux username and phone IP:

```bash
ssh -N -L 8080:127.0.0.1:8080 -p 8022 username@PHONE_IP
```

Then open http://127.0.0.1:8080/ on the computer. Keep the SSH session open. Verify the server host key before trusting it. If SSH was configured to listen only on loopback, remote access will not work; configure a deliberate, key-authenticated LAN listener before using this method.

In the original session (where `demo_dir` is still set), for an intentionally public-to-the-LAN demo containing no private files, stop the loopback instance and bind to the phone's actual Wi-Fi IP (replace PHONE_IP):

```bash
python -m http.server 8080 --bind PHONE_IP --directory "$demo_dir"
```

Other reachable devices can open http://PHONE_IP:8080/. Stop the demo when finished. Do not use this for sensitive content or router port forwarding.

## 3. Choose a service

- [Web development examples](../../../development/web-server/README.md)
- [Gitea](../gitea/README.md) and [Forgejo](../forgejo/README.md) for Git repositories
- [SSH server](../../../tools/networking/ssh/server.md) for remote shell and secure file transfer

## 4. Keep it maintainable

I keep each service in its own private working directory, use a distinct non-privileged port, and record its start command and data paths. Stop services cleanly before backing up databases. Review [backup and restore](../../security/backups.md), [background processes](../../background-processes.md) and [battery optimization](../../battery.md).

## Troubleshooting

If curl cannot connect, make sure the service is still running and the port and address match. If another app already occupies the port, choose another port. If a LAN client cannot connect, check the actual binding, Wi-Fi isolation and Android permissions before changing the security configuration. See [network troubleshooting](../../../reference/troubleshooting/networking-errors.md).

Reference: [Python HTTP server documentation](https://docs.python.org/3/library/http.server.html).
