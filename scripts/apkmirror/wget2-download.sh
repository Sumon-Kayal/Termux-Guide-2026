#!/data/data/com.termux/files/usr/bin/bash
# Usage: ./wget2-download.sh 'APKMirror_DOWNLOAD_URL' [output.apk]
set -euo pipefail
URL="${1:-}"
OUTPUT="${2:-download.apk}"
if (( $# < 1 || $# > 2 )) || [[ "$URL" != https://www.apkmirror.com/* && "$URL" != https://apkmirror.com/* ]]; then
    echo "Usage: $0 'https://www.apkmirror.com/...' [output.apk]" >&2
    exit 2
fi
for tool in wget2 unzip mktemp; do
    command -v "$tool" >/dev/null 2>&1 || { echo "Missing $tool; install wget2 and unzip with pkg." >&2; exit 127; }
done
if [[ -e "$OUTPUT" || -L "$OUTPUT" ]]; then
    echo "Output already exists; choose a new filename." >&2
    exit 1
fi
tmp=$(mktemp -- "$(dirname -- "$OUTPUT")/.apk-download.XXXXXXXX")
trap 'rm -f -- "$tmp"' EXIT
trap 'exit 1' HUP INT TERM
wget2 \
  --user-agent="Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.8010.37 Mobile Safari/537.36" \
  --referer="https://www.apkmirror.com/" \
  -O "$tmp" \
  -- "$URL"
if ! unzip -tqq "$tmp" >/dev/null 2>&1 || ! unzip -Z1 "$tmp" | grep -Fx 'AndroidManifest.xml' >/dev/null; then
    echo "Download is not an intact APK archive." >&2
    exit 1
fi
# Same-directory rename; GNU mv -nT never overwrites an existing destination.
mv -nT -- "$tmp" "$OUTPUT"
if [[ -e "$tmp" ]]; then
    echo "Output appeared during download; not overwritten." >&2
    exit 1
fi
printf 'Saved %s; verify the publisher signature before installing.\n' "$OUTPUT"
