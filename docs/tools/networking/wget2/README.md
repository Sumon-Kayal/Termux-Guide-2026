# wget2

[Handbook documentation](../../../README.md) · [Section index](../../index.md)

I use wget2 for command-line downloads in Termux. This page covers ordinary HTTPS downloads; the [APKMirror-specific guide](../../downloads/apkmirror/wget2.md) covers its additional headers and temporary URLs.

## 1. Install and check the tool


```bash
pkg update
pkg install wget2
wget2 --version
wget2 --help
```

If unavailable, check the repository and architecture using [repository troubleshooting](../../../reference/troubleshooting/repository-errors.md).

## 2. Download a file

Replace the URL with the actual direct HTTPS file link. Use a new output filename, and quote URLs containing query parameters.

```bash
mkdir -p "$HOME/downloads"
cd "$HOME/downloads"
wget2 -O example.html 'https://example.com/'
ls -lh example.html
```

This example downloads an HTML page, not an APK. For an archive or APK, use the corresponding asset's exact URL and a matching extension. An HTTP success or filename extension alone does not prove the downloaded content is valid.

## 3. Resume cautiously

If the installed version documents --continue, and the partial file belongs to exactly the same unchanged remote resource, use:

```bash
wget2 --continue -O example.html 'https://example.com/'
```

Some servers do not support byte-range resume and temporary URLs expire. Never append data from a different version or URL. Restart into a new file if the resource changed. Verify the complete file against the publisher's checksum when available.

## 4. Troubleshoot

| Issue | Action |
|---|---|
| 403 | Check authorized access and whether the URL expired |
| 404 | Confirm the exact file path |
| Certificate error | Check date/time and trusted CA certificates; do not disable verification |
| Truncated output | Check free space, network and the publisher's digest |
| Unexpected HTML | Copy the direct asset URL rather than the download page |

See [curl and wget](../curl/README.md), [GitHub releases](../../downloads/github/releases.md) and [APKMirror troubleshooting](../../downloads/apkmirror/troubleshooting.md).

Upstream: [GNU Wget2](https://gitlab.com/gnuwget/wget2).
