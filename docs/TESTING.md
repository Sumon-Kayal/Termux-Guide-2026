# Testing and verification

[Handbook documentation](README.md) · [Project README](../README.md)

I use this page to distinguish recorded checks from tests still needed. A documented command is not a guarantee that it works on every device or installation source.

## Second CodeRabbit follow-up — 5 December 2026

Review baseline: `d2e3ec2`; 28 new inline findings. I kept the working AVcleaner workflow and pinned the statically inspected upstream commit `4163d4f17b7a07116e40ea2f25a12f4071fe2df0` (script blob `ac89eccebafdb0bb841d8bdf4cce2a37e998b8a8`). The exact revision has not been executed on a device in this pass.

| Check | Result |
|---|---|
| Backup script (retrieved source copied into disposable Linux fixture) | Bash syntax passed; valid sibling layout archived real home/usr data, excluded backup directory; symlinked home, symlinked prefix and missing home rejected |
| File preservation | Bash noclobber preserved an existing requirements file; unique demo directories preserved existing example files |
| Upstream checks | Termux TigerVNC wrapper, AOSP device_config, native uv packaging and ARM64 OCI image documentation consulted |
| Boot encryption | Private archive; manual interactive GnuPG export only, no unattended passphrase |
| Full checkout, CodeRabbit CLI, CI and Android runtime | Not run locally; the sandbox could not resolve GitHub. Native VNC, SSH, ADB and AVcleaner runtime tests remain pending. |

## CodeRabbit follow-up — 5 December 2026

Review baseline: [6bfec2c](https://github.com/Sumon-Kayal/Termux-Guide-2026/commit/6bfec2c53ced7fb78d7d2141f3c56451aa3aff3f). Remediation snapshot: [58a7ae8](https://github.com/Sumon-Kayal/Termux-Guide-2026/commit/58a7ae859ac7ac583e436540fbe39012b04f3583).

| Check | Recorded result |
|---|---|
| Actionable findings | 40 addressed (38 initially open inline findings plus two PRoot non-root findings in the review summary) |
| Live review threads at remediation snapshot | 145 total; 0 unresolved |
| Changed files | 34 documentation files; AVcleaner unchanged |
| Markdown | Targeted heading, fence and list spacing fixes; no fresh markdownlint run recorded |
| Upstream references | Termux signing keys and brightness API, Gitea/Forgejo binary installation, PRoot-Distro non-root login |
| CI | No pull-request workflow runs returned for the remediation snapshot |
| Actual Android, PRoot, VNC, SSH and backup execution | Not performed in this pass |

I retained deliberate first-person wording and valid technical spellings (PRoot, Referer) rather than applying irrelevant LanguageTool suggestions. The earlier review also explicitly confirmed the Android Developer Options claim and custom runit service layout; those behaviors did not require correction. Thread resolution is not a substitute for fresh automated review or device testing.

## Archive and documentation audit — 5 December 2026

Baseline: [56ab346](https://github.com/Sumon-Kayal/Termux-Guide-2026/commit/56ab3467bcdb7b4617de48f1ce65f0d1aa82de12), [PR #6](https://github.com/Sumon-Kayal/Termux-Guide-2026/pull/6).

| Check | Recorded result |
|---|---|
| Handbook archive inventory | All 76 files present in the PR tree |
| Blob comparison | 51 matched; 25 differed |
| Old APKMirror helper | Download behavior retained in renamed helper |
| Legacy paths | Five redundant files identified |
| PR review | CodeRabbit automatic reviews paused; CodeAnt incremental review completed 29 September 2026 |
| Review threads at baseline | 71 resolved; 36 unresolved (3 outdated) |
| On-device command testing | Not performed during this pass |

The version and package notes from September 2026 are not newly verified release information.

## Tutorial completion — 5 December 2026

I expanded 14 tutorials, using official Gitea, Forgejo, Cloudflare, PRoot-Distro, Termux and GitHub documentation as references. These are documentation-level instructions, not recorded device tests. The exact native package candidates for Gitea and Forgejo were not verified on a Termux installation; the guides include conditional availability checks and a supported Linux alternative.

- [ ] Test Gitea and Forgejo initialization, private clone and backup on a disposable device.
- [ ] Test Quick Tunnel and managed Access policy with a harmless origin and unauthorized client.
- [ ] Test Debian installation, exit/reentry and backup/restore on both supported CLI generations where available.
- [ ] Test storage access, background-task behavior and wget2 resume with disposable files.

## Review remediation — 5 December 2026

Baseline: 8c2dfe6. I addressed the outstanding inline findings, including duplicated backup and encryption reports, without changing the license or unrelated tutorials.

| Check | Result |
|---|---|
| Downloader (Linux Bash, mocked wget2) | Six cases passed: HTML, non-APK ZIP, failed transfer, disallowed origin, structurally valid fixture, existing output preserved |
| Backup helper (Linux Bash, disposable sibling home/usr) | Missing optional files/directories, repeat runs, self-exclusion and staged restore passed |
| Upstream research | pkg conditional refresh and termux-tools wake lock confirmed; Python main-package suggestion supports checking Tkinter availability rather than assuming X11-only |
| APK signature validation | Not implemented; users must verify publisher identity |
| Native Termux and Android runtime | Pending; no actual device, live APKMirror request, SSH, PRoot GUI or root swap test |

The tests used fixture files, not genuine signed APKs. Full backup recovery requires a compatible installation and separate device testing. Do not treat thread resolution as an on-device test.

## AVcleaner — maintainer device report

I confirm AVcleaner works on my device. The installation and optional clean shortcut are retained with private-storage, revision-review and deletion precautions. The exact tested commit, Termux version and cleanup categories have not been recorded; this report does not establish a security audit or cross-device compatibility.

## Outstanding verification

- [ ] Verify current Termux versions, bootstrap tags and package availability upstream.
- [ ] Recheck remediation against a fresh automated review; perform actual device verification of SSH, backup/restore and downloader behavior.
- [ ] Check initial setup and permissions for supported installation sources.
- [ ] Run syntax checks and test examples in the correct shell.
- [ ] Test backup and restoration with disposable data.
- [ ] Verify downloaded files before installation.
- [ ] Check link targets and heading anchors.
- [ ] Record Android and Termux versions, expected results and actual outcomes.
- [ ] Request fresh automated review and resolve verified findings.

See [contributing guidance](../CONTRIBUTING.md) for reporting results.
