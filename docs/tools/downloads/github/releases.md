# Download GitHub release assets

[Handbook documentation](../../../README.md) · [Section index](../../index.md)

I recommend downloading Termux and add-ons from their official release pages rather than a re-upload from an unknown site.

## 1. Choose the correct asset

Open [Termux releases](https://github.com/termux/termux-app/releases) and select the intended version. Read release notes and minimum Android requirements. Choose an APK matching your device architecture or a universal APK if offered. On Android:

```bash
getprop ro.product.cpu.abilist
uname -m
```

The device's supported ABI list matters more than its marketing name. Keep Termux and its add-ons from the same signing-key source. See [installation](../../../setup/installation.md) and [resources](../../../reference/resources.md).

## 2. Download the exact release asset

In the release's Assets section, copy the link to the file itself, not the release page or the automatically generated source archive. After replacing the example URL with the actual HTTPS asset URL:

```bash
pkg install curl
mkdir -p "$HOME/downloads"
cd "$HOME/downloads"
curl --fail --location --output release.apk 'https://github.com/OWNER/REPO/releases/download/TAG/ASSET.apk'
```

Choose a new output name so an existing download is not overwritten. Alternatively, with GitHub CLI installed, use `gh release download TAG --repo OWNER/REPO --pattern 'ASSET.apk'`, replacing the placeholders.

## 3. Verify before installing


```bash
ls -lh release.apk
sha256sum release.apk
```

Compare the result against a checksum published by the trusted project for that exact asset. When the publisher provides a signature or attestation, verify it using the project's documented method. For APKs, a checksum alone does not establish a trusted signing certificate; verify the app signing identity when possible and let Android enforce its update-signature checks.

Do not install if the digest or signature does not match, the file is an HTML error page, or the signing source is unexpected. To move a verified file to Android Downloads after granting storage access:

```bash
cp -i release.apk "$HOME/storage/downloads/"
```

Open it through Android's package installer only if you intend to install it. Do not remove an existing Termux installation without backing up its private data.

References: [GitHub download documentation](https://docs.github.com/en/repositories/working-with-files/using-files/downloading-files-from-github), [release integrity verification](https://docs.github.com/en/code-security/how-tos/secure-your-supply-chain/secure-your-dependencies/verify-release-integrity) and [general download tools](../../networking/curl/README.md).
