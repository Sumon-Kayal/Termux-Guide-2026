# Contributing

[Project README](README.md) · [Handbook documentation](docs/README.md)

I welcome focused corrections, tested examples, navigation improvements and translations.

## Workflow

1. Check the [handbook index](docs/README.md) and find the existing topic.
2. Create a focused branch from the appropriate development base. The current migration uses `upgrade` and targets `main` through [PR #6](https://github.com/Sumon-Kayal/Termux-Guide-2026/pull/6).
3. Make the smallest necessary change. Keep author explanations in first person and commands in clear instructional language.
4. Check relative links, prerequisites and shell syntax. Record the Android version, Termux source and actual results of any device tests.
5. Describe what changed and what remains unverified.

## Documentation conventions

| Location | Content |
|---|---|
| `docs/setup/` | Installation and initial configuration |
| `docs/tools/` | Packages and utilities |
| `docs/development/` | Programming and local development |
| `docs/advanced-workflows/` | Advanced workflows and security |
| `docs/reference/` | Troubleshooting and references |
| `scripts/` | Runnable helpers |
| `examples/` | Runnable examples |
| `translations/<locale>/` | Locale-specific documentation (bn_IN, hi_IN) |
| `assets/` | Images and diagrams |

I prefer one topic per page, a clear H1, links to the section index, readable steps and copyable fenced commands. Put prerequisites and warnings before risky commands. Distinguish Termux from guest Linux shells, mark root-only instructions and identify incomplete guides.

Update the [changelog](CHANGELOG.md) for significant changes and use the [testing checklist](docs/TESTING.md) before requesting review.

Contributions are licensed under CC BY-SA 4.0, matching [LICENSE](LICENSE).
