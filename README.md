# Termux Handbook

**Setup, tools, development and advanced workflows**

<p align="center">
  <img src="assets/screenshots/1782247350294.jpg" alt="Termux Handbook screenshot" width="300">
</p>

<div align="center">

[![Android][Android]][Android-url]
[![Termux][Termux]][Termux-url]
[![License][License]][License-url]
[![Stars][Stars]][Stars-url]

[Get started](#get-started) · [Documentation](#documentation) · [Safety](#safety-first) · [Testing](docs/TESTING.md) · [Contributing](CONTRIBUTING.md)

</div>

I created this handbook to make Termux easier to set up, understand and use on Android. I keep everyday commands, development tools and advanced workflows in separate guides so you can find what you need without reading one enormous README.

> [!NOTE]
> This is the reorganized handbook under development. The technical version notes in the installation guide describe the September 2026 snapshot, not a newly verified December release. See [testing and review status](docs/TESTING.md) for the remaining checks.

| Property | Details |
|---|---|
| Platform | Android 7.0+ for the F-Droid/GitHub builds covered here |
| Root | Not needed for normal use; root-only operations are marked |
| Installation | [F-Droid][F-Droid-url] or [official GitHub Releases][Releases-url] |
| License | [CC BY-SA 4.0](LICENSE) |

## Get started

1. Read the [installation guide](docs/setup/installation.md) and choose an installation source.
2. Follow [first steps](docs/setup/first-steps.md), including the safety warnings.
3. Set up [Android storage](docs/setup/android-storage.md) if you need shared files.
4. Learn [package management](docs/setup/package-management.md), then install only the tools you need.
5. Use [troubleshooting](docs/reference/index.md) if something fails.

I recommend F-Droid or official GitHub builds for the workflows in this handbook. Google Play builds have different restrictions and API support; see the [installation notes](docs/setup/installation.md#google-play-build-2026-changes) before following instructions for another build. Keep add-ons from the same signing-key source as the main Termux app.

## Documentation

[Browse the complete handbook](docs/README.md).

| Guide | What I cover |
|---|---|
| [Setup](docs/setup/index.md) | Installation, first steps, storage, packages and customization |
| [Tools](docs/tools/index.md) | Essential and optional packages, SSH, downloads, APKMirror and Termux:API |
| [Development](docs/development/index.md) | Python, Node.js, Git, compilation, databases, servers and ADB |
| [Advanced workflows](docs/advanced-workflows/index.md) | Proot, desktop GUI, background processes, self-hosting, backups and security |
| [Reference](docs/reference/index.md) | Troubleshooting, FAQ and resources |
| [Testing](docs/TESTING.md) | Recorded checks and remaining work |
| [Contributing](CONTRIBUTING.md) | Documentation conventions and workflow |
| [Changelog](CHANGELOG.md) | Development history |

## Safety first

I recommend reading each command block before running it and keeping backups of important files. Do not run destructive removal commands as part of ordinary maintenance. Some advanced examples require root, permissions, an add-on or a particular Android version. Android may still stop background processes even with battery optimization disabled.

Run exit commands only when you want to leave the current shell. Back up `~/.termux/termux.properties` and `~/.termux/colors.properties` before changing configuration. For Android 14 and newer, see the [phantom process guide](docs/development/android/adb.md) for the developer-options setting and alternative ADB steps. For optional language-version managers such as mise, asdf and uv, consult their documentation before installation.

## Repository layout

| Directory | Purpose |
|---|---|
| `docs/` | The handbook |
| `scripts/` | Runnable helpers, including the [APKMirror wget2 helper](scripts/apkmirror/wget2-download.sh) |
| `examples/` | Locations reserved for future runnable examples |
| `translations/` | Locale-specific work; placeholders are not completed translations |
| `assets/` | Screenshots, images and diagrams |

## Contributing

I welcome focused corrections, tested commands, device-specific compatibility reports and translations. Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request. For updates, see the [changelog](CHANGELOG.md).

## Credits and license

I thank the Termux development team, agnostic-apollo (Awesome Termux), tool maintainers and the Termux community. The [resources guide](docs/reference/resources.md) links to upstream projects and community resources.

The handbook is shared for educational purposes under [Creative Commons Attribution-ShareAlike 4.0 International](LICENSE). Individual tools retain their own licenses.

---

<p align="center">
  Maintained by <a href="https://github.com/Sumon-Kayal">Sumon Kayal</a>
</p>

[Android]: https://img.shields.io/badge/Android-7.0%2B-3DDC84?style=flat&logo=android
[Android-url]: https://www.android.com/
[Termux]: https://img.shields.io/badge/Termux-handbook-222222?style=flat
[Termux-url]: https://termux.dev/
[License]: https://img.shields.io/badge/license-CC%20BY--SA%204.0-blue?style=flat
[License-url]: LICENSE
[Stars]: https://img.shields.io/github/stars/Sumon-Kayal/Termux-Guide-2026?style=flat&logo=github
[Stars-url]: https://github.com/Sumon-Kayal/Termux-Guide-2026/stargazers
[F-Droid-url]: https://f-droid.org/packages/com.termux/
[Releases-url]: https://github.com/termux/termux-app/releases
