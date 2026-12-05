# Networking errors

[Handbook documentation](../../README.md) · [Section index](../index.md)

I check basic connectivity, DNS, TLS and the service itself in that order. Avoid changing unrelated networking settings until you know which layer failed.

## 1. Check connectivity

Confirm that Wi-Fi or mobile data is working in another app. If Termux's packages are installed:

```bash
curl -I --connect-timeout 10 --max-time 20 https://example.com/
getent hosts example.com
```

If getent is unavailable, use the DNS tools in [networking packages](../../tools/packages/networking-packages.md). A failed ping alone does not prove the Internet is down; some networks block ICMP.

## 2. Diagnose the error

| Symptom | What I check |
|---|---|
| Could not resolve host | DNS settings, private DNS, VPN or network restrictions |
| Connection timed out | Internet access, firewall, proxy and destination availability |
| Connection refused | Whether the target service is running and listening on the correct port/address |
| Certificate verification failed | Android date/time, CA certificates, hostname; never disable TLS verification as a routine fix |
| HTTP 403 | Service authorization, rate limits or download link expiry |
| HTTP 404 | Correct path, release asset name or server route |

Update CA certificates using the trusted Termux repositories if needed. Do not switch to insecure mirrors or install unknown certificate authorities just to bypass an error.

## 3. Diagnose a local server


```bash
curl -v --connect-timeout 5 http://127.0.0.1:8080/
```

Use the service's actual port. If the server works on loopback but fails from another device, check its intended network binding, the phone's IP address and Wi-Fi isolation. Android may restrict access to some networking diagnostic interfaces on unrooted devices.

## 4. Related guides

- [Repository errors](repository-errors.md) for pkg and apt
- [Network diagnostics](../../tools/packages/networking-packages.md) for further commands
- [Local servers](../../advanced-workflows/self-hosting/servers/README.md) for binding and connectivity
- [APKMirror troubleshooting](../../tools/downloads/apkmirror/troubleshooting.md) for expired download URLs
