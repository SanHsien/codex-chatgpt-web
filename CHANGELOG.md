# Changelog

This file records maintained-fork work and release identity. See this fork's
[releases](https://github.com/SanHsien/codex-chatgpt-web/releases) for published Windows assets.

## 2026-12-16

- **Maintenance stopped; repository archived.** ChatGPT and Codex now share one usage quota, so the
  ChatGPT Web route no longer adds capacity, and the maintainer does not need Web-only models.
  The last published release is `v6.1.16` (2026-12-04). The one-line installer and in-app update are
  pinned to the `v5.0.6` release, which does not exist, so both fail at archive time and will not be
  fixed. Only `main` is kept; the v6.1.17 audit and QA validation branches and PR #3 were closed
  and deleted. All ROADMAP items are withdrawn. The unfinished 6.1.17 candidate (`a0022df`) is
  kept as tag and pre-release `v6.1.17-candidate`, with its 11-item acceptance status. The `main`
  history was squashed into one commit before archiving; tags `v6.1.16` and `v6.1.17-candidate`
  keep the earlier history reachable.

## 2026-11-27

- Fork-local 6.1.16 recognizes the current Web turn when ChatGPT retains hidden older tokens in a long prompt. The current token must still be unique and visible, and older tokens are ignored only before the final bridge contract.

## 2026-11-25

- Version 6.1.15 (fork-local): rebuild detached-answer binding around one ownership rule
  (`turn-ownership.ts`). A user turn is ours only by this Send's per-turn token (or, for
  token-less browser text, the accepted key or the unique exact-text last user), never by
  "a new user appeared". Remounted virtualized history is ignored instead of aborting the
  turn, never acknowledges Send and never supplies an answer; a user after our owner still
  aborts; with no provable owner the turn waits under its existing deadline, and a lone
  remounted answer is never bound or taken as proof of Send. A non-baseline user after the last
  mounted baseline user is "uncertain", so compaction retries never reset or re-send. Probing is
  bounded per poll. The legacy non-group turn layout keeps its original behavior. No history
  expansion, failure diagnostics carry counts only. No upstream writes.
  Also adapted upstream `065a478` (#1000): attachment previews and upload observation accept ChatGPT's
  parenthesized numeric/timestamp rename of an attached file; review `fc701f6..065a478` advances the baseline. Launcher dev dependencies move to Electron 45.5.0,
  `@types/node` 24.19.4 and `@types/react` 19.3.3 so the strict freshness check is current.

## 2026-11-24

- Version 6.1.14 (fork-local; not upstream 6.1.14, whose other changes are not adopted): add GPT-6.2 Sol and
  GPT-6.2 Sol Instant routes (`chatgpt-web/gpt-6.2-sol`, `chatgpt-web/gpt-6.2-sol-instant`), the `6.2` model
  family in selection and verification, the GPT-6.2 Instant 500,000-character composer limit and the
  Bigger Context budget shared with GPT-6, ported from upstream `5b1f511` (#1007). The installer/updater pin
  stays v5.0.6. The three-family locked-effort panel is not ported.
- Move Bun 1.4.2 -> 1.4.5 (the pin had no recorded reason); `LICENSES/Bun-1.4.5.md` replaces the 1.4.2 notice.
  `check-dependency-freshness.ts` no longer passes `--json` to `bun outdated` (rejected since 1.4.4), and
  `check-version.ts` now also covers the dev-check, bootstrap, workflow, notices and doc pins.
- Port the Codex 0.169 date/timezone-only initial preamble check (upstream `a3eed96`, #1004) and the GPT-6
  versus `Latest` picker-row collision with the repeated bare-version header (upstream `5b1f511`, #1007) for
  GPT-6 and GPT-5.6; GPT-6.2 routes, PR #1010 and issue #1008 are deferred. Review `8e9fac0..fc701f6` and
  advance the baseline to `fc701f6`, PR #1010 and issue #1008. Source remains 6.1.13; installer/updater v5.0.6.

## 2026-11-21

- Remove the expired minimatch audit exception: GHSA-g3hv-75wg-m249 now covers only `>=7.0.0 <11.0.1`,
  the legacy 3.1.5 nodes are outside it, and the launcher audit is clean without any exception.
- Adopt Electron 45.4.1 for the launcher (ANGLE/Chromium/Dawn/FFmpeg/PDFium/V8 backports).
- Re-defer motion 14.14.0, playwright-core 1.65.1 and @types/bun 1.4.5; see DECISIONS.

## 2026-11-13

- Raise the `hono` override 4.13.12 -> 4.13.18 (GHSA-4m76-xfj5-7975 and the 2026-11-12 Hono advisory batch).
- Adopt Electron 45.3.1 for the launcher (Chromium/V8 backports, Windows hidden-window fix, revoked
  eMudhra intermediates distrusted); packaged launcher smoke passes. Re-defer motion 14.13.0.
- Review all ten upstream commits in `32fd343..f08d165`; advance the reviewed main and branch watermarks
  to `f08d165` and latest PR #985 head to `d935e3c`. The live strict upstream check is current on all four axes. Source remains 6.1.13; public Windows installer/updater remains v5.0.6.
- Port UUID subagent-list recognition for corroborated calendar deltas (#982), Mermaid preview-shell
  alignment (#974), atomic restored-draft replacement for plain prompts (#977), and owned Radix effort-menu
  activation with sanitized failure diagnostics before cleanup (#983), with regression coverage.
- Keep launcher language/restart changes (#984) and browser-data reset/lifecycle changes (#985) deferred
  for Windows acceptance; record each commit and reconsideration condition in DECISIONS.
- Raise the `@hono/node-server` override 2.1.3 -> 2.1.6 for two moderate advisories
  (GHSA-qv5m-9pm6-hqp3, GHSA-jpvv-r467-5p4w); `bun run audit` is clean again.

## 2026-11-11

- Review upstream 860fa57..32fd343 (v6.1.18, 12 commits, PRs #973-#985, issues #965-#983) and advance the
  reviewed watermark to `32fd343` (issues through #987). Fork source stays 6.1.13; the public Windows installer/updater stays v5.0.6.
- Port upstream fixes: exported recognized stream network error codes only (`3d43448`), retained observed
  ChatGPT turn identities across helper replacement (`1be1e97`, #948), minimatch 11.0.5 for the modern line
  (`5d4d9b6`, GHSA-g3hv-75wg-m249, lock regenerated), and the ready-tunnel test hardening (`32fd343`).
- Defer the native-task and Full Access authority groups, update-check reporting, and the macOS-only browser
  login fix, with triggers recorded in DECISIONS.

## 2026-11-05

- Instant Web models always run at their only effort (`low`) instead of rejecting a global
  Codex effort such as `medium`.
- Adopt Electron 45.2.3 (backported Chromium/V8 fixes); re-defer Vite 8.3.6.
- Wait up to 90 s (was 20 s) for a live Responses daemon to become healthy, so a slow cold start
  after reboot no longer stops it and restores the previous Codex route. A daemon that exits still
  fails the wait immediately.

## 2026-11-04

- Review upstream issues #960–#963 (#960/#962 are API 404; Windows reports #961/#963 deferred for
  diagnosis) and advance the reviewed issue axis to #963.
- Adopt Electron 45.2.2 (Chromium 156.0.8078.80, Node 24.22.2); re-defer turndown 7.2.5 and
  motion 14.9.1 with refreshed bounds.
- Forward non-Web models to the route Codex used before setup (recorded in the integration
  journal), or to `nativeUpstreamUrl` when configured, instead of the hardcoded official backend.
  All native endpoints share that upstream; `/healthz` and Doctor report it.
  A loopback upstream is fetched directly instead of asking the launcher for a proxy, which the
  launcher only resolves for the official backend.
- When Codex pins `model_catalog_json`, point it at a bridge-owned merged copy (pinned catalog plus
  Web models) while the route is active; disconnect and uninstall restore the original line, and a
  running bridge re-merges when the pinned file changes. See
  [DECISIONS](docs/DECISIONS.md#2026-11-04-native-upstream-follows-the-route-codex-used-before-setup).

## 2026-11-03

- Port verified opt-in Temporary Chat (`7c7c10e`, #918) across CLI, settings, IPC and worker.
  Preserve legacy saved-chat choices by inverse migration and keep saved history as the default
  for new installs. An existing configuration or launcher state with neither chat-mode key (every
  v5.0.6 file, which always opened Temporary Chat) stays on Temporary Chat after upgrading.
  Retain `--saved-chats` as an alias for `--ordinary-chats`. Include connector-unavailable guidance
  and Automatic / Zero Risk regressions. Do not adopt `ad9a611`'s default-on change.
- Separate MCP setup readiness from catalog verification (`a738f04`, #893/#895); installation
  permits MCP setup while Doctor keeps catalog failure visible beside a healthy proxy.
  Original author of both ports: vechen <147659719+miuuyy@users.noreply.github.com>.
- Coordinate the deferred `53b6050` tools/list ABI change with the next Windows installer release
  so the connector needs only one refresh. Keep the Full Access workspace group deferred together.

- Recheck the chromium-bidi latest-tag rollback and defer the incompatible 157 and 159 version
  lines together (`latestPrefix` accepts a list of version lines); preserve Playwright's installed
  import contract and both lockfiles.
- Review upstream #935–#959 and both workspace-branch commits; port #952 plain JSON preservation
  and #953 busy-status channel filtering with regression tests. Record bounded deferrals and
  advance only the reviewed-history ledger.
  Original author of #952 and #953: r83bksga8fc3 (upstream PRs #952, #953).

- Port delivery/staging retry guards (`e1780b1`), multipart compaction transport limits
  (`f9325c9`) and delayed-final/context-cost diagnostics (`ffe041f`) to the Windows shared path.
  Guard pending and duplicate native tool results against replay, preserve checkpoint/final
  instructions, rebuild trimmed attachments and retain ordinary history. Keep source/release pins.

- Read Electron navigation and redirect guard URLs from event details, preserving renderer
  destination restrictions and main-frame authentication interception without deprecated arguments.
- Support explicit numeric `latestPrefix` dependency deferrals alongside unchanged exact `latest`
  matching; apply the chromium-bidi 159-line bound and test component boundaries and invalid policies.

- Upgrade the Windows launcher to Electron 45.2.1 and remove its freshness deferral.
- Re-review chromium-bidi, Motion and the React build plugin against exact registry releases;
  retain bounded deferrals for Playwright import-layout compatibility, animation inspection,
  and the Vite 8 peer requirement. Add a version-independent Playwright/BiDi import regression.

- Override modern launcher minimatch consumers to the patched line for GHSA-g3hv-75wg-m249.
  Preserve legacy callable APIs for ASAR/glob/directory filters under an exact-node,
  advisory-specific audit deferral expiring on 2026-11-17 (Asia/Taipei).
- Keep live Bun audit enabled in verify and dependency freshness; reject other advisories,
  changed vulnerable nodes/ranges/severity, malformed results and expired exceptions.
- Add archive, file-filter and audit-policy regressions; retain Bun, Electron and installer pins.

## 2026-11-02

- Ported four independent upstream 6.1.14-6.1.17 fixes: Doctor compaction-override check
  (`7e6e1a0`, #919), stopping the owned runtime when ownership persistence fails (`0a8f233`, #905),
  exact model selection in the explicit ChatGPT picker with the six-position effort slider
  (`89f0ead`, #921, keeping this fork's #911 effort labels), and rendered turn identity with stream
  completion tracing (`b6043e0`, #914).
- Each port carries upstream's regression tests, including the owned-runtime real-child segment and
  the Doctor no-mutation assertion. Fork source stays 6.1.13; the public Windows installer/updater
  stays v5.0.6. The remaining roadmap port row (decision-gated and dependent commits) stays open.

## 2026-10-29

- Reviewed the 38-commit upstream delta through v6.1.17 (`860fa57`), new PRs #914-#934 and
  non-PR issues #912-#933; recorded each decision and reconsideration condition.
- Advanced only the strict four-axis reviewed-history ledger and its contract assertions.
  Fork source stays 6.1.13; the public Windows installer/updater stays v5.0.6.
- Updated [ROADMAP.md](ROADMAP.md) and review evidence; source ports, account and package acceptance
  remain separate work.

## 2026-10-25

- Adopted upstream 6.x in three single-parent merge stages (A: 6.0 line `7579422`,
  B: 6.1.0-6.1.3 `fa2d2c6`, C: 6.1.4-6.1.13 `0901b9f`), bringing fork source to 6.1.13
  while keeping the public Windows release and installer pinned to v5.0.6.
- Restored ChatGPT Web browser automation for the updated ChatGPT UI (composer, model picker,
  power slider, turn keys, send/stop selectors), aligned launcher with 6.0 CLI and symlinked
  `config.toml`, and adopted saved chats, composer predictions, attachment upload, tunnel proxy,
  and `skills/pro-researcher`.
- Preserved Windows named-pipe handling, `toNamespacedPath`, `Codex Native2` connector identity,
  Windows-only packaging/updater, Electron 44.9.1, Bun 1.4.2, and the 80 s tool timeout cap (#904).
- Added fork fix in `chatGptModelFamilyMatches` to accept observed Chinese effort labels
  (`即时`, `中`, `高`) from upstream issue #911.
- Monitored upstream issue #910 and advanced the reviewed ledger through PR #909 and issue #911.
- Updated dependency overrides (Hono 4.13.12, `@hono/node-server` 2.1.3).
- Backlog and follow-up work are tracked in [ROADMAP.md](ROADMAP.md).

## 2026-09-20

- Added a disabled-by-default, bounded quality-loop contract. Quick verification is
  feedback-only; only a successful Full gate can emit schema-v1 evidence bound to
  the current Git HEAD.
- Reviewed upstream items #570–#589 and advanced the fail-closed baseline to PR #589
  and issue #587 without adopting unverified upstream code.

## 2026-09-13

- Adopted the reviewed upstream `v5.0.6` release identity for this fork's Windows package,
  installer, and updater. Fork assets are released and supported only from
  `SanHsien/codex-chatgpt-web`; this does not claim byte-equivalence to upstream.

## 2026-09-06

- Added the Windows-only maintained-fork overlay: frozen bootstrap, networked canonical maintenance gate,
  reviewed upstream baseline, and fork documentation.
- Removed public macOS/Linux distribution, packaging, autostart, updater, release, and developer-support
  surfaces. Future upstream changes are evaluated only for Windows applicability.
- Aligned the overlay with four-axis fail-closed upstream tracking, whole-workspace
  dependency freshness, least-privilege scheduled checks, and explicit review/test boundaries.
