# Maintained fork

This fork adds maintenance controls without changing upstream product behavior. Fork-only writes,
issues, releases, and workflows target `SanHsien/codex-chatgpt-web`; upstream is read-only unless
the maintainer explicitly authorizes a contribution. The reviewed upstream state is not merged
automatically: see [docs/UPSTREAM.md](docs/UPSTREAM.md), [CHANGELOG.md](CHANGELOG.md), and [ROADMAP.md](ROADMAP.md).

This is a maintained fork of miuuyy/codex-chatgpt-web, licensed under the upstream MIT License
retained in [LICENSE](LICENSE).

- Fork: [SanHsien/codex-chatgpt-web](https://github.com/SanHsien/codex-chatgpt-web)
- Upstream default branch: `main`
- Reviewed upstream baseline: `860fa576eb47d9e20d7d8289235bfea94392d2fd` (upstream `main` / `v6.1.17`, PR #934, issue #933; see [tools/upstream_baseline.json](tools/upstream_baseline.json) and [docs/UPSTREAM.md](docs/UPSTREAM.md))
- Baseline meaning: reviewed history, not merged or automatically adopted
- Adopted source version: upstream 6.1.13 (`0901b9fb1976b4a984c7e9b4082c2868767bbf7c`, adopted 2026-10-25; see [docs/DECISIONS.md](docs/DECISIONS.md)); the working tree is the fork-local `6.1.17`.
- Latest public Windows release: [`v6.1.16`](https://github.com/SanHsien/codex-chatgpt-web/releases/tag/v6.1.16).
- Reviewed version pin for the PowerShell installer and launcher updater: `v5.0.6`.

The fork's published Windows assets belong to `SanHsien/codex-chatgpt-web`. For the difference
between public release visibility and installer migration, see [release validation](docs/release-validation.md).

Follow-up work and pending tasks are tracked exclusively in [ROADMAP.md](ROADMAP.md).

The fork preserves upstream attribution and Windows product behavior. It intentionally supports
**Windows only**: its overlay supplies Windows bootstrap, verification, packaging, updater, fork
governance, security reporting boundaries, maintenance automation, and a fail-closed upstream drift
check. Evaluate upstream changes only for Windows applicability; macOS/Linux distribution and
developer-support changes are out of scope.

This is unofficial ChatGPT Web automation, not an OpenAI API or a quota bypass. Features and
allowances depend on the user's account and plan; ChatGPT UI changes can break the integration.
Users are responsible for complying with OpenAI terms and their workspace policy.
