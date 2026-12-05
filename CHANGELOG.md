# Changelog

[Project README](README.md) · [Handbook documentation](docs/README.md)

## 2026-12-05 (second CodeRabbit follow-up)

- I addressed 28 new inline findings, including private boot backups, VNC setup and authenticated remote access, non-overwriting examples, Android settings preservation, native package prerequisites, and the backup layout guard.
- AVcleaner remains optional. Its guide now names a statically inspected upstream revision and verifies both the checkout and script contents before execution through the documented launcher.
- I recorded disposable Linux checks and outstanding device verification in [TESTING.md](docs/TESTING.md).

## 2026-12-05 (CodeRabbit follow-up)

- I addressed 40 actionable findings from the review of `6bfec2c`, including 38 initially open threads and two non-root PRoot execution findings in the review summary.
- I corrected prerequisites, ADB target selection, SSH listener handling, local server bindings, VNC display selection, safe archive export and optional history cleanup. Gitea and Forgejo now document non-root guest accounts and remote-host SSH forwarding.
- I improved Markdown heading, fence and list formatting without changing the requested first-person author voice. AVcleaner remains unchanged.
- See [TESTING.md](docs/TESTING.md) for verification limits and the recorded review status.

## 2026-12-05 (AVcleaner retention)

- I restored the optional AVcleaner installation, interactive usage and clean shortcut after confirming that the tool works on my device. I retained the source-review, private-storage and deletion precautions and documented safe shortcut removal.

## 2026-12-05 (review remediation)

- I addressed the remaining review findings with safer backup and staged restore, APK archive validation, private-storage guidance, SSH key and restart instructions, optional package handling, Android reset guidance and authenticated encryption recommendations.
- I removed anonymous TCP audio and automatic execution of unreviewed AVcleaner code. I corrected upstream assumptions about pkg, wake locks and Tkinter.
- I recorded disposable Linux regression results and remaining Android/device tests in [TESTING.md](docs/TESTING.md).

## 2026-12-05 (tutorial completion)

- I expanded 14 short or incomplete guides into task-based tutorials: Gitea, Forgejo, Cloudflare Tunnel, local servers, Debian, PRoot overview and troubleshooting, battery optimization, Android storage, networking/repository/storage errors, GitHub release downloads and wget2.
- I separated native Termux commands from guest Linux commands, documented package availability checks, local-first service binding, SQLite setup, verification, backups and troubleshooting.
- I updated the advanced workflow index and recorded upstream research and remaining device tests. Translation placeholders are not part of this tutorial pass.

## 2026-12-05 (documentation organization)

- I reorganized the main README and section indexes around beginner-friendly navigation and first-person author voice.
- I added topic introductions and navigation while preserving the existing command examples and review fixes.
- I added a testing and review-status page, clarified incomplete guides and corrected the APKMirror default-filename heading.
- I checked the 76-file Handbook archive inventory against the PR tree and removed five redundant pre-migration paths. Their canonical replacements remain.
- Technical version refresh, outstanding review findings and device testing remain separate work.

## 2026-09-29 (Termux Handbook)

- Renamed the project to **Termux Handbook: Setup, Tools, Development & Advanced Workflows**.
- Regrouped `docs/` into `setup/`, `tools/`, `development/`, `advanced-workflows/` and `reference/`, each with an `index.md`; no page content was removed.
- Moved: SSH, curl, wget2 and downloads into `tools/`; web servers and databases into `development/`; proot, desktop GUI, background processes, battery, self-hosting and security into `advanced-workflows/`; troubleshooting, FAQ and resources into `reference/`.

## 2026-09-29 (APKMirror)

- Added APKMirror download guide with wget2 (`docs/tools/downloads/apkmirror/`) and helper script `scripts/apkmirror/wget2-download.sh`.

## 2026-09-29 (web update)

- Added Google Play build changes (googleplay.2026.02.11 and 2026.06.21: built-in Termux API methods, Boot/Widget integrated).
- Added newest bootstrap tag, repository merges (science/game/unstable into main), glibc-repo/glibc-runner, Termux:GUI and termux-gui-package.
- Added the Android 14+ "Disable child process restrictions" toggle, Android 16 mention, and the missing ADB pairing/connect/disable steps to the phantom process fix.
- Added new links to `docs/resources.md`.

## 2026-09-29

- Merged the four README revisions into the latest one; content from older revisions that the latest already covered was not duplicated.
- Split the single README into a `docs/` tree (getting-started, packages, development, networking, downloads, proot, services, android, security, troubleshooting, faq).
- Added extra pages for content without a slot in the planned layout: `docs/getting-started/customization.md`, `docs/development/compilation.md`, `docs/services/desktop-gui.md`, `docs/security/encryption.md`, `docs/security/avcleaner.md`, `docs/security/security-tools.md`, `docs/troubleshooting/cleanup-and-removal.md`, `docs/resources.md`.
- Licence: removed the MIT badge and text from the oldest revision; the project is CC BY-SA 4.0. `LICENSE.md` renamed to `LICENSE`.
- Moved the screenshot to `assets/screenshots/` and the Hindi placeholder to `translations/hi_IN/`.
- Removed maintenance notes describing how sections were merged.
