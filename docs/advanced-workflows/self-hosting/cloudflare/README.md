# Cloudflare Tunnel on Termux

[Handbook documentation](../../../README.md) · [Section index](../../index.md)

I use Cloudflare Tunnel to demonstrate a local HTTP service without opening inbound router ports. A tunnel publishes a route to a service; it does not automatically make that service private.

## 1. Install cloudflared


```bash
pkg update
apt-cache policy cloudflared
pkg install cloudflared python curl
cloudflared --version
```

If the package has no candidate, check [repository troubleshooting](../../../reference/troubleshooting/repository-errors.md). Do not substitute unverified binaries.

## 2. Start a harmless test server

Use a dedicated directory, not your home or shared-storage root:

```bash
demo_dir=$(mktemp -d "$HOME/tunnel-demo.XXXXXXXX") &&
  printf '%s\n' 'Termux tunnel demo' > "$demo_dir/index.html" &&
  python -m http.server 8080 --bind 127.0.0.1 --directory "$demo_dir"
```

Open another Termux session and test the origin:

```bash
curl --fail http://127.0.0.1:8080/
```

Expected output: Termux tunnel demo.

## 3. Create a temporary Quick Tunnel


```bash
cloudflared tunnel --url http://127.0.0.1:8080
```

Open the generated HTTPS URL in your browser. Anyone with an unprotected URL can access the origin; share only non-sensitive demo content. The address is temporary and changes on restart. Quick Tunnels are for testing, not production, and have usage and uptime limitations.

Cloudflare also documents email-restricted Quick Tunnels. If your installed cloudflared is at least 2026.9.2 and supports the option, use your own allowed email instead of the example:

```bash
cloudflared tunnel --url http://127.0.0.1:8080 --allowed-mail alice@example.com
```

Check the actual CLI help if the flag is unavailable. Email verification requires a browser and does not make this a general-purpose private API.

## 4. Use a stable hostname (optional)

I recommend a managed tunnel and Cloudflare Access for an ongoing private web application.

1. Sign in to the Cloudflare dashboard, with an active domain in your account.
2. Create a remotely managed tunnel under Networking/Tunnels.
3. Copy the generated connector token and keep it secret. Run the connector in Termux without installing a desktop Linux system service:

   ```bash
   read -r -s -p 'Tunnel token: ' TUNNEL_TOKEN; printf '\n'
   cloudflared tunnel run --token "$TUNNEL_TOKEN"
   unset TUNNEL_TOKEN
   ```

4. In the dashboard, configure an Access application and restrictive allow policy for the intended hostname before routing sensitive services. Add a published application route pointing to HTTP at 127.0.0.1:8080.
5. Test from a separate browser session: an unauthorized visitor must be blocked and an authorized user must reach only the intended app. Retain the application's own authentication.

The token may be visible to other processes with sufficient access; do not share logs or screenshots containing it. Revoke and rotate exposed tokens. Do not expose SSH, database listeners, private Git data or file directories through a public demo tunnel.

## 5. Stop or troubleshoot

Stop cloudflared with Ctrl+C, then stop the test server in its own terminal. For permanent shutdown of a managed tunnel, remove the published route or revoke its connector in the dashboard.

| Symptom | Action |
|---|---|
| Origin error or 502 | Check the Python server, local curl response and origin address/port |
| No public URL | Inspect cloudflared output and outbound connectivity; check for conflicting configuration files |
| Tunnel drops in background | Review [battery settings](../../battery.md) and [background processes](../../background-processes.md) |
| Access denied | Verify the intended Access policy and identity; do not disable authentication to work around it |

## References

- [Quick Tunnels](https://developers.cloudflare.com/tunnel/get-started/quick-tunnels/)
- [Managed tunnel setup](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/get-started/create-remote-tunnel/)
- [Cloudflare Access](https://developers.cloudflare.com/cloudflare-one/access-controls/)
- [Local server guide](../servers/README.md)
- [Development and optional packages](../../../tools/packages/development-packages.md)
