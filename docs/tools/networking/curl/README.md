# curl & wget Downloads

[Handbook documentation](../../../README.md) · [Section index](../../index.md)

I collected general curl and wget examples here for everyday downloads.

## Download Tools

```bash
# Install the download tools
pkg install wget curl

# Download file with wget
wget https://example.com/file.zip

# Download with progress bar
wget --progress=bar https://example.com/file.zip

# Resume interrupted download
wget -c https://example.com/file.zip

# Download with curl
curl -O https://example.com/file.zip

# Download and save with different name
curl -o myfile.zip https://example.com/file.zip
```

---


For `wget2` and APKMirror, see [APKMirror with wget2](../../downloads/apkmirror/wget2.md).
