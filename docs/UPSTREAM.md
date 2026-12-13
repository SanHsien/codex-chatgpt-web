# Upstream tracking

## 2026-12-13: PR #1044

[PR #1044](https://github.com/miuuyy/codex-chatgpt-web/pull/1044) is open at
`5e111ebfd6b8e96d993d9cec231bcdc407262bbb`. The patch preserves UTF-8 characters
split between runtime output chunks in the launcher host and supervisor. Defer
the patch until split Windows output reproduces in fork diagnostics. The first
launch failure reproduced here was an idle-document timeout. Main, non-PR
issues, and branch tips match the December 11 review.

## 2026-12-11: 065a478..e32d398 (v6.2.2)

Reviewed 13 commits, PRs #1022, #1024, #1028, #1034 and #1036, and the
non-PR reports through #1043. The Windows dependency patch stays independent
of changes to live browser behavior and workspace authority.

| Change | Windows fork disposition |
| --- | --- |
| `ad65f15` | Already covered by the fork's 6.1.17 candidate. Retain cross-spawn 7.1.2, minimatch 11.0.10, tar 8.1.3 and the expiring one-node glob policy. The upstream audit filter grants a wider exception to build-only dependencies. |
| `f717148`, `3b666c1`, `d9f98fd` (#1022, #1023, #1024, #1035) | Review as one picker group when the installed Windows candidate encounters the changed menu. Cover the retirement subtitle, keyboard activation, the renamed row and the collapsed older-model group. |
| `32290ff`, `b693aca` (#1027, #1030, #1032, #1034) | Defer the attachment group until Windows can verify both renamed previews and PNG/JPEG-to-WebP conversion. Port against the fork's existing per-turn file ownership rules and test same-stem collisions. |
| `d574aaf`, `ffbf392` (#1020, #1037) | Track Pro staging and size rejection separately. Pro staging requires an eligible account. Cancelled-stream recognition requires a Windows fixture that proves the service rejection belongs to the current submission. |
| `d8cd542` (#1036) | Bounded Unicode fix. Defer out of the dependency patch and port with the compaction-v1 regression case in the next product change. |
| `bbfa7c5` (#1021) | Defer workspace recovery across a Companion Page snapshot pending a signed-in Windows reproduction and native rollout evidence for the same turn. |
| `ea1e289`, `7e18e52`, `e32d398` | Skip the duplicate integration merge and upstream release markers. |
| #1028 | Closed without merge. No independent Windows fix selected. |

Other Windows evidence to track in [ROADMAP](../ROADMAP.md):

- #1026 model submit, #1029 final/stream alignment, and #1031 missing file href need an isolated fork reproduction.
- #1038 concerns policy denial in Full mode. Any port must preserve the native permissions boundary.
- #1040 cancellation/credential retirement and #1041 Luna-only picker discovery need targeted fixtures before changing the fork's cancellation or picker behavior.
- #1043 is a control-server error classification report. Revisit with a contract for malformed requests.
- #1025, #1039, and #1042 report macOS results. Keep #1042 separate from the fork's existing Windows catalog-verification evidence.

Observed main `e32d3989bc26e84bc65d4397a318609acb21dfb2`, PR #1036
head `578af61a1d003a2e0c493502faed5bb22ee4afee`, issue #1043, and
branches `main` and `fix/current-workspace-roots@adabeb16`.

## 2026-11-28: issue #1020 and PR #1021

[Issue #1020](https://github.com/miuuyy/codex-chatgpt-web/issues/1020) reports oversized multipart compaction stages on a Business account with Pro. The fork likewise plans stages against the `max` budget when Pro is available. The installed account reports no Pro support, so the reported account-specific composer failure remains unverified. Defer changes to the staging policy until a reproducible fixture and an eligible account are available.

[PR #1021](https://github.com/miuuyy/codex-chatgpt-web/pull/1021) adds recognition of same-turn companion page outputs while requiring native rollout proof for the working directory. The tests cover mismatched items and missing rollout authority. Defer integration until the fork can reproduce this Desktop follow-up and verify the resulting workspace roots. Main and branch revisions stay at the prior reviewed commits.

## 2026-11-26: fc701f6..065a478

Reviewed the one new commit in `upstream/main` `fc701f6fbcff9fb65f679445389aca0c60410271..065a478e380c75080d2d304db5db46915a160a92`,
PRs #1014, #1017, #1018 and issues #1011, #1013, #1015. Live strict check before the review: main moved, latest
PR #1018 (open) head `eb686c4f5d425486dee83f0f4c87e1b0dc7dbd3a`, latest non-PR issue #1015, branches
`main@065a478e380c75080d2d304db5db46915a160a92` and
`fix/current-workspace-roots@adabeb16abad149f64546b45e8ef88aa4c917f56`; all four axes current after the
baseline move. See the [register](DECISIONS.md#2026-11-26-upstream-review-fc701f6065a478-1000-attachment-names-1011-1018).

Adopted (adapted): `065a478` (ChatGPT-suffixed attachment names, #1000). Deferred: PRs #1017/#1018 (GPT-5.6
Sol retirement subtitle, #1013), PR #1014 (Project routing), issues #1011 and #1015. The 6.1.15 turn-ownership
design is unchanged by this review.

## 2026-11-25: fork-local 6.1.15 detached-turn recovery

The #963 symptom has a fork-local reproduction and repair; see
[decision](DECISIONS.md#2026-11-25-fork-local-detached-turn-root-cause-963).
This does not adopt an upstream patch or resolve the unrelated effort-menu timeout.
No upstream write or baseline change is part of this fix.

## 2026-11-24: 8e9fac0..fc701f6 (v6.2.0)

Reviewed the three new commits in `upstream/main`
`8e9fac038dcd998bf23716df2b08379a15854ec9..fc701f6fbcff9fb65f679445389aca0c60410271` (tag `v6.2.0`), issues
#1007-#1008 and PR #1010. Live strict upstream check before the review: main moved, latest PR #1010 (open) head
`52028cba49d9188ebd989f0b28cdb5bf41f85513`, latest non-PR issue #1011 (open bug on 6.2.0, deferred as an
observation), branches
`main@fc701f6fbcff9fb65f679445389aca0c60410271` and
`fix/current-workspace-roots@adabeb16abad149f64546b45e8ef88aa4c917f56`; all four axes current after the
baseline move. See the [register](DECISIONS.md#2026-11-24-upstream-review-8e9fac0fc701f6-v620-1007-1010).

Adopted: `a3eed96` (Codex 0.169 calendar-only preamble, #1004) verbatim, and the GPT-6 / Latest row
collision and repeated-version header from `5b1f511` (#1007) as an adapted port for GPT-6 and GPT-5.6
only; the GPT-6.2 routes, catalog entries and composer limit of `5b1f511` followed the same day as fork-local
version 6.1.14 ([decision](DECISIONS.md#2026-11-24-gpt-62-sol-support-fork-local-version-6114)). Deferred: the
three-family locked-effort panel of `5b1f511`, PR #1010, and issue
#1008. Skipped: the release commit `fc701f6` (version strings). #1009 does not resolve. Source remains
6.1.13 and the installer/updater v5.0.6; Bun moved from 1.4.2 to 1.4.5 the same day
([decision](DECISIONS.md#2026-11-24-bun-pin-142---145)).

## 2026-11-23: issues #1005-#1006

Read-only triage after the 2026-11-22 review; no upstream commit, PR or branch moved
(`main@8e9fac038dcd998bf23716df2b08379a15854ec9`, PR #1003 head
`26e6483dd87bddd5128845b12afda7ab754bee15`, `fix/current-workspace-roots@adabeb16abad149f64546b45e8ef88aa4c917f56`).
Latest non-PR issue is now #1006; #1005 does not resolve as an issue or PR (404 through both the issues
and pulls APIs). #1006 (open bug, Windows x64, 6.1.19) is recorded as an observation: the Web session
ends with "Codex ran out of room in the model's context window", the failure class that the deferred
`9eb7eb7` transport-budget rewrite and PR #1003 address. No port; source remains 6.1.13. See the
[register](DECISIONS.md#2026-11-23-upstream-issues-1005-1006).

## 2026-11-22: f08d165..8e9fac0

Reviewed all nine commits in `upstream/main`
`f08d16509e6a5447a0d0f2943abb172c69705160..8e9fac038dcd998bf23716df2b08379a15854ec9` (v6.1.19) and
every item #986-#1004. Live strict upstream check: latest PR #1003 (open draft) head
`26e6483dd87bddd5128845b12afda7ab754bee15`, latest non-PR issue #1004, branches
`main@8e9fac038dcd998bf23716df2b08379a15854ec9` and
`fix/current-workspace-roots@adabeb16abad149f64546b45e8ef88aa4c917f56`; all four axes current. See the
[per-commit register](DECISIONS.md#2026-11-22-upstream-review-f08d1658e9fac0-v6119-986-1004).

Adopted: retained regressions (`e309382`), passkey localStorage quota (#991), session-loss reason
logging with invalid-expiry errors (`b5f0e9b`) and the Windows image-preview/no-reupload fix (#996).
Deferred: disabled-effort handling (#993), the Bigger Context transport-budget rewrite with its test
timeouts and PR #1003, and issue #1004. The Hono bump is superseded and the release commit is skipped.
Source remains 6.1.13, the installer/updater v5.0.6, Bun 1.4.2.

## 2026-11-13: 32fd343..f08d165

Reviewed all ten commits (eight non-merge commits and two merges) in the existing local
`upstream/main` range `32fd3436eb6ed94898b987a3c369003bb6fb8d54..f08d16509e6a5447a0d0f2943abb172c69705160`.
Live strict upstream check: latest PR #985, merged, head `d935e3cf75df72102f7414375f20887ef5f40c80`,
latest non-PR issue #987, branches `main@f08d16509e6a5447a0d0f2943abb172c69705160` and
`fix/current-workspace-roots@adabeb16abad149f64546b45e8ef88aa4c917f56`; all four axes current. See the
[per-commit register](DECISIONS.md#2026-11-13-upstream-review-32fd343f08d165).

Adopted four bounded core fixes: UUID subagent inventories in calendar deltas (#982), Mermaid preview
alignment (#974), restored draft replacement (#977), and effort-menu capability inspection (#983).
Launcher language changes (#984) and browser-data reset (#985) remain deferred for Windows acceptance;
merge commits are skipped as duplicate integration history. Reviewed does not mean merged: source
remains 6.1.13, public Windows installer/updater remains v5.0.6, and Bun remains 1.4.2.
Earlier dated inventories below remain historical snapshots.

The baseline is reviewed history, not a merge target. A read-only revalidation on 2026-09-13 found
upstream `main` and its only branch still at `e85e3693fdb4e3e033348c08df0298c20fcdb612`, the latest
PR at open [#470](https://github.com/miuuyy/codex-chatgpt-web/pull/470) head
`79be7ff23b16ba49cf680ebcba3b3cc6c395bbcf`, and the latest non-PR issue at
[#467](https://github.com/miuuyy/codex-chatgpt-web/issues/467); no #471-or-later item exists. The
same read-only tag lookup found annotated `v5.0.5` at
`0b053b6750b1d4f127619765388eb43c6d212ca2` (tag-object prefix `dd254f2e`) and annotated `v5.0.6`
at `e85e3693fdb4e3e033348c08df0298c20fcdb612` (tag-object prefix `24250dcf`). No new main or
non-PR issue code exists beyond the reviewed baseline; #470 is a deferred, unmerged feature. This
fork adopts `v5.0.6` as its own release identity without asserting byte-equivalence to upstream. The
complete #425–#470 review and three independent local ports are recorded below; the older inventories
remain immutable history.

The 2026-09-09 inventory: a read-only GitHub inventory that day found
upstream `miuuyy/codex-chatgpt-web` `main` advanced to `e85e3693fdb4e3e033348c08df0298c20fcdb612` — three
commits ahead of the prior `c648c095` baseline: the squashed v5.0.5 and v5.0.6 release commits and the
merged [#402](https://github.com/miuuyy/codex-chatgpt-web/pull/402). The latest PR is open, non-draft
[#415](https://github.com/miuuyy/codex-chatgpt-web/pull/415) at
`826f8804f59cf8972571018cfb8b15b5166c3a8b`, the latest non-PR issue is
[#416](https://github.com/miuuyy/codex-chatgpt-web/issues/416), and the only upstream branch is `main`
at that SHA. The fork is **Windows-only**: reviews adopt only verified Windows-applicable work.

## Open pull-request decisions

| PR | Head | Decision | Windows applicability and reason | Reconsider when |
| --- | --- | --- | --- | --- |
| [#347](https://github.com/miuuyy/codex-chatgpt-web/pull/347) | `df0224756d639edfa2124ed96c1dad75e05e06df` | adopt | The new head extends the ported current-thread visualization-root rule to the authenticated parent thread; Windows regression coverage accepts only that shape and still rejects unrelated roots. | Codex changes the private visualization-root shape or parent-thread metadata. |
| [#343](https://github.com/miuuyy/codex-chatgpt-web/pull/343) | `96070ea6f8c4a181b624a0f626e174107b5874d4` | defer | Japanese launcher diagnostics are not a verified Windows defect and the PR has no checks. | It gains checks or a Windows-localized diagnostic regression. |
| [#340](https://github.com/miuuyy/codex-chatgpt-web/pull/340) | `ffef4f335c48b521562d4d21c26bb1c89e12f64e` | adopt | Fixes V1 null-agent-path lineage, linked to Windows issue #314; minimal fail-closed compatibility and tests are ported. | Codex changes V1 rollout metadata. |
| [#338](https://github.com/miuuyy/codex-chatgpt-web/pull/338) | `37dbecce686bb19fe8871699e205d43ca0dbe5f8` | defer | No committed regression tests or checks prove the Luna Think behavior. | A tested Windows reproduction and checks are supplied. |
| [#329](https://github.com/miuuyy/codex-chatgpt-web/pull/329) | `c55b5cef7f7a6d1b8c0759d7806a94f06d10ce77` | defer | Localized confirmation handling is potentially Windows-relevant, but the branch has a dirty merge conflict and no checks. | The conflict is resolved and focused tests pass. |

## 2026-09-08 follow-up: #360–#362

The PRs below are open, non-draft, and `UNSTABLE`. None of their branches was merged or fetched; #362's
minimal fix was independently ported and verified in this fork. Author-reported tests alone do not establish
this fork's Windows acceptance.

| PR | Exact observed state / head | Decision | Windows applicability and rationale | Re-review trigger |
| --- | --- | --- | --- | --- |
| [#360](https://github.com/miuuyy/codex-chatgpt-web/pull/360) | open, non-draft, `UNSTABLE`; `a4cd7012150bd76789fc818bd04d55cfa90a2744`; no upstream review or comments | defer | Its opt-in `external-provider` route mode is explicitly an unsupported local-fork patch. This fork has no concrete external-router requirement; its broad setup, launcher, configuration-journal, native-turn, and subagent ownership changes have no bounded Windows compatibility or security acceptance. | A concrete Windows external-router requirement exists; upstream stabilizes and accepts a reviewed implementation without an uncommitted handoff; and a bounded Windows compatibility/security acceptance proves the ownership transfer fails closed for config, journal, native turns, launcher/setup, and subagents. |
| [#361](https://github.com/miuuyy/codex-chatgpt-web/pull/361) | open, non-draft, `UNSTABLE`; `c09aa18b8a2a84e3fa3d77dcd4b339d3575cbbe6` | reject | The Dock/menu-bar-only preference and its prerequisites are explicitly macOS-only, including a fix for macOS issue #286; they are outside this Windows-only fork's supported scope. | The owner authorizes a separately bounded Windows product requirement with a Windows-applicable design and regression evidence. |
| [#362](https://github.com/miuuyy/codex-chatgpt-web/pull/362) | open, non-draft, `UNSTABLE`; `80ee0e3eac62067c14dd719d702ae1d7c55fdbe5` | adopt | Windows v5.0.4 Full-mode compaction can lose its continuation environment when Codex rebuilds one user preamble with sibling parts. The minimal port reads `<environment_context>` per array part, deduplicates identical claims, rejects distinct claims, and keeps bare strings off primary authority paths; continuation-only string claims remain cross-checked with native rollout authority. The three focused regressions pass. | The PR head changes, a Windows Full-mode continuation regression fails, or Codex changes content-part/rollout-authority shape. `contextualUserMessage` joined-text classification is deliberately excluded; it needs a separately bounded vocabulary/ordering review. |

## 2026-09-10 follow-up: #417–#418

Only the non-PR issue axis moved since the 2026-09-09 register; `main`, the latest pull request, its
head, and the branch inventory were all unchanged. Read-only GitHub inventory, no upstream write,
fetch, merge, or release action.

| Item | Exact observed state / head | Decision | Windows applicability and rationale | Re-review trigger |
| --- | --- | --- | --- | --- |
| #417 | never allocated; the API returns 404 | reject | Not an upstream item. Recorded so the range #363–#418 has no unexplained gap, matching how #382–#393, #401, and #409 are handled above. | The number is ever allocated. |
| [#418](https://github.com/miuuyy/codex-chatgpt-web/issues/418) | open issue, label `bug`, no PR; opened 2026-09-09 | defer | "No codex native tool found" under Full harness (MCP). The report's own platform fields contradict each other — `Platform: macOS arm64` against `OS version: Windows 11` — so it does not yet establish a Windows reproduction, and the evidence is two screenshots plus "i checked plugins and everything" with the error text "just unexpected that it doesnt call the plugin". No bounded local cause, no committed regression, and upstream has not triaged it. | The reporter or upstream resolves the platform contradiction into a Windows reproduction with privacy-safe diagnostics showing which native-tool discovery step returned empty, and a regression distinguishes "no tool registered" from "tool registered but not selected". |

## 2026-09-10 reconciliation: #419–#424

The non-PR issue axis advanced from #418 to #424. Read-only GitHub API inventory confirmed upstream
`main` remains `e85e3693fdb4e3e033348c08df0298c20fcdb612`, latest PR remains open
[#415](https://github.com/miuuyy/codex-chatgpt-web/pull/415) at
`826f8804f59cf8972571018cfb8b15b5166c3a8b`, and the only upstream branch remains `main` at that
SHA. No upstream write, merge, or release action was taken. This fork later performed one exact
read-only object fetch of `e85e3693fdb4e3e033348c08df0298c20fcdb612` for the five bounded ports
recorded below; it did not merge it or write to upstream.

| Item | Exact observed state | Decision | Windows applicability and rationale | Re-review trigger |
| --- | --- | --- | --- | --- |
| #419 | never allocated; GitHub API returns 404 | reject | Not an upstream item. Recording the gap prevents an unexplained number between #418 and #420. | GitHub ever allocates #419. |
| [#420](https://github.com/miuuyy/codex-chatgpt-web/issues/420) | open `bug`/`P1`/`needs info`; Windows x64 report; no maintainer comments | defer | v5.0.6 Browser-only installation is reported to make a native `GPT-5.6 Sol — High` turn fail with 502 through the localhost Responses proxy, while browser smoke/Doctor succeed and removing the integration restores the native path. This is Windows-relevant, but the report does not isolate a local route mutation or provide an upstream-reviewed regression; the observed A/B does not itself identify the failing layer. | Upstream publishes a maintainer-reviewed root cause and Windows regression for native Codex traffic through the loopback route, or this fork independently reproduces the failure and isolates a bounded local path with a privacy-safe regression. |
| #421 | never allocated; GitHub API returns 404 | reject | Not an upstream item. Recording the gap prevents an unexplained number between #420 and #422. | GitHub ever allocates #421. |
| [#422](https://github.com/miuuyy/codex-chatgpt-web/issues/422) | open `bug`/`P1`/`fixed locally`; Windows 11 ARM64 host running the official x64 launcher; no maintainer comments | monitor | The reporter reproduced an idle-document 10-second bootstrap timeout, then saw one successful launch after locally extending it to 90 seconds. The successful attempt initialized in about 1.2 seconds, so the reporter expressly does not claim the deadline change caused recovery; process cleanup or transient host conditions remain plausible. No upstream root cause, failure-cleanup design, or regression exists. | A controlled repeated A/B on the unmodified official x64 package distinguishes deadline extension from cleanup/transient recovery, or upstream supplies a root-cause patch with startup-failure cleanup/retry regression coverage. |
| [#423](https://github.com/miuuyy/codex-chatgpt-web/issues/423) | open `bug`/`P1`/`needs info`; Windows x64 Full harness/Zero Risk report; maintainer requests post-error evidence | defer | The reported bridge call was blocked by OpenAI safety checks, but the attached export ends immediately after `Sent`; it does not cover the failure. The maintainer therefore cannot identify the rejecting layer and requested a fresh post-error safe log plus the expanded ChatGPT `codex_turn_start` tool-call error (or the relevant ChatGPT response if no call appears). Another user reports the same wording, which is corroboration but not a causal diagnosis. | The reporter supplies the requested privacy-safe, same-attempt evidence from `Sent` through the failure and the `codex_turn_start` error/absence evidence; then upstream identifies the rejecting layer and provides a bounded regression or this fork can independently reproduce that diagnosed path. |
| [#424](https://github.com/miuuyy/codex-chatgpt-web/issues/424) | open `bug`; macOS arm64 Full harness/Bigger Context report; no comments | reject | The post-compaction continuation report is macOS arm64-only. Although it names `trusted environment unavailable` after a successful remote handoff, it supplies neither a Windows reproduction nor a local cause/regression, and this Windows-only fork does not port macOS-specific reports. | A privacy-safe Windows reproduction identifies the post-compaction environment-restoration boundary and a focused regression, or the owner authorizes a separately bounded cross-platform continuation requirement. |

## 2026-09-11 selective adoption: #376, #379, #394, #402, #404

After the #419–#424 reconciliation, this fork made one exact **read-only** fetch of upstream
`e85e3693fdb4e3e033348c08df0298c20fcdb612`. It did not merge or cherry-pick the release squash,
write upstream, create a tag, or create a release. Each row below is an independent minimal port;
the older #363–#416 register is superseded for these five items only.

| Item | Exact source | Decision and local evidence | Re-review trigger |
| --- | --- | --- | --- |
| [#376](https://github.com/miuuyy/codex-chatgpt-web/issues/376) | v5.0.5, folded into `e85e3693fdb4e3e033348c08df0298c20fcdb612` | **adopt.** Normalized all three owned `pathIdentity()` copies with `node:path` `toNamespacedPath()` before Windows case folding; retained the #362 environment-authority parser unchanged. `tests/environment.test.ts` now proves indexed rollout and home paths accept either Windows namespace. | A Codex rollout/state path shape changes, or the focused namespace regression fails. |
| [#379](https://github.com/miuuyy/codex-chatgpt-web/issues/379) | v5.0.6 `e85e3693fdb4e3e033348c08df0298c20fcdb612` | **adopt.** `installedLauncherCandidates()` reads the live registry only when its exact environment is `process.env`; injected fixtures and explicit installation roots stay pure. `tests/dev-profile.test.ts` proves injected, ordinary, and explicit paths. | Windows registry-discovery contract or the injected environment API changes. |
| [#394](https://github.com/miuuyy/codex-chatgpt-web/issues/394) | v5.0.6 `e85e3693fdb4e3e033348c08df0298c20fcdb612` | **adopt.** Explicit Setup replacement may recover only a wholly absent managed interrupt hook. Changed marker, partial hook, owned state, and invalid TOML remain fail-closed. `tests/codex-integration.test.ts` covers recovery and rejection. | Codex hook TOML ownership/journal format changes, or any fail-closed case regresses. |
| [#402](https://github.com/miuuyy/codex-chatgpt-web/pull/402) | merged `509cfc97285cc6793af5c0e161153db0b405a767`; head `f69ec84c7b9c9fc8c21c4be4d67538e43ca3afdf` | **adopt.** Added Simplified Chinese `个性化`/`非个性化` selectors and parameterized regression tests. The anchored names, owned-menu check, absolute deadline, rollback, and cleanup fail-closed behavior remain intact. | ChatGPT changes the labeled control/menu ownership semantics or localized regression fails. |
| [#404](https://github.com/miuuyy/codex-chatgpt-web/pull/404) | maintainer-local v5.0.6 implementation in `e85e3693fdb4e3e033348c08df0298c20fcdb612`; unmerged PR head `451b8a372094c8594e3a9c6cfb7b7ab1de0f1394` was not ported | **adopt.** Added `collaboration__wait_agent` to direct and raw-exec guards, preserved native arguments/results, removed inherited timeout defaults, and fixed polling at the native 30,000 ms default. `tests/chatgpt-web-harness.test.ts` covers direct and raw calls, wrong intervals, and a timed-out result that is not completion. | Native wait tool names/schema/defaults change, or either direct/raw guard regression fails. |

Focused evidence: `bun test tests/environment.test.ts tests/dev-profile.test.ts tests/codex-integration.test.ts tests/personalization-connector-preflight.test.ts tests/chatgpt-web-harness.test.ts` passed on Windows with Bun 1.4.0. Root typecheck/verify and whitespace checks are recorded with this delivery after the focused suite.

## 2026-09-11 selective adoption: #372, #377, #397

This addendum supersedes the earlier #363–#416 decisions for these three items only. It used only
the exact read-only upstream objects `0b053b6750b1d4f127619765388eb43c6d212ca2` (v5.0.5) and
`e85e3693fdb4e3e033348c08df0298c20fcdb612` (v5.0.6); there was no upstream write, merge,
cherry-pick, tag, or release. Each is an independent minimal Windows-fork port.

| Item | Exact source | Decision and local evidence | Re-review trigger |
| --- | --- | --- | --- |
| [#372](https://github.com/miuuyy/codex-chatgpt-web/issues/372) | v5.0.5 `0b053b6750b1d4f127619765388eb43c6d212ca2`, retained in `e85e3693fdb4e3e033348c08df0298c20fcdb612` | **adopt.** Every managed-tunnel acquisition, including adoption, resets/discovers its local diagnostics and proves MCP transport before monitor startup. Unknown diagnostics are not readiness; fatal evidence fails closed and cleanup stops the managed alias. `launcher/tests/runtime-supervisor.test.cjs` covers missing/restored evidence, adoption, ordering, and failed cleanup. | Runtime health endpoint or MCP diagnostic event contract changes, or a monitor can start without proof. |
| [#377](https://github.com/miuuyy/codex-chatgpt-web/issues/377) | v5.0.5 `0b053b6750b1d4f127619765388eb43c6d212ca2` | **adopt.** Zero Risk bindings retire only after a main-frame document change; same-document/hash/history state preserves the binding. A resumed delta-only turn fails explicitly so a new turn sends full context. `launcher/tests/browser-host.test.cjs` covers both navigation forms, frame isolation, retention cleanup, and explicit recovery. | Electron navigation event semantics or Zero Risk retained-turn protocol changes. |
| [#397](https://github.com/miuuyy/codex-chatgpt-web/issues/397) | v5.0.6 `e85e3693fdb4e3e033348c08df0298c20fcdb612` | **adopt.** Producer and consumer move together to descriptor v3 native `Target.getTargetInfo` identities. Descriptor validation rejects duplicate/malformed target maps; retired surfaces and acquisition abort remain fail-closed without evaluating unrelated renderers. `launcher/tests/browser-host.test.cjs` and `tests/launcher-browser-host.test.ts` cover producer, native selection, duplicate, retired, and abort paths. | Electron DevTools target API or descriptor ownership schema changes. |

Focused evidence: `node --test launcher/tests/runtime-supervisor.test.cjs` (53 pass),
`node --test launcher/tests/browser-host.test.cjs` (99 pass), and
`bun test tests/launcher-browser-host.test.ts tests/zero-risk-adapter.test.ts tests/launcher-helper-client.test.ts tests/cli.test.ts` (46 pass).

## 2026-09-09 follow-up: #363–#416 complete register

This register covers every PR and issue number from #363 through #416 (54 numbers; 14 were never
allocated — #382–#393, #401, #409 all return 404) and the three-commit `main` advance from
`c648c09501bb1b704c7ad5273fb5f5d6b8992dd2` to `e85e3693fdb4e3e033348c08df0298c20fcdb612`. No upstream
write, fetch, merge, or release action was taken; every observed state below is what the GitHub API
returned on 2026-09-09. No code was ported this round: items this fork judged should eventually be
adopted are marked `defer` (never `adopt`, which this document reserves for changes already ported and
verified) and are called out explicitly, both in the Re-review trigger column and in the round's
implementation report to the primary session.

`main` moved by exactly three commits: the squashed v5.0.5 release (`0b053b6750b1d4f127619765388eb43c6d212ca2`,
41 files, +2019/-334), the squashed v5.0.6 release (`e85e3693fdb4e3e033348c08df0298c20fcdb612`, +783/-374),
and the individually reviewed merge of PR #402 (`509cfc97285cc6793af5c0e161153db0b405a767`, 3 files,
+36/-16, folded into the v5.0.6 commit). Both release commits are first-party squashes bundling many of
the individually tracked reports below (see #372, #376, #377, #379, #394, #397) plus unattributed
maintenance not tied to any single #363–#416 report. Given the size of the two release squashes, a full
unattributed line-by-line diff audit was out of scope for this pass; decisions rest on the traceable,
individually reviewed reports in the table below, two of which (#376, #415) this fork's own source and
`bun audit` output were checked against directly this round. No previously-reviewed row's re-review
trigger was concretely satisfied by this round's observations (the #395/#396 stale "Stopped thinking"
investigation is related to but does not itself satisfy #351's Windows-safe-log-trace trigger, since
neither PR supplies a live Windows safe-log export).

| Item | Exact observed state / head | Decision | Windows applicability and rationale | Re-review trigger |
| --- | --- | --- | --- | --- |
| [#363](https://github.com/miuuyy/codex-chatgpt-web/issues/363) | closed issue, `not_planned`, `bug` | reject | Maintainer confirmed this is intended behavior: closing the launcher window with **Keep running on close** keeps the bridge alive; fully quitting the process stops it by design. No Windows-specific defect shown. | A bounded Windows reproduction shows **Keep running on close** genuinely fails to keep the bridge alive. |
| [#364](https://github.com/miuuyy/codex-chatgpt-web/issues/364) | closed issue, `completed`, locked, `enhancement`/`P3`/`backlog`; converted to a GitHub Discussion, no comment recorded | defer | Retrying an oversized turn with progressively trimmed history is a general reliability idea, not Windows-specific, and was moved off the issue tracker into Discussions rather than accepted for implementation. | The retained Discussion produces a bounded design and a Windows-reproducible size-rejection retry case this fork can verify. |
| [#365](https://github.com/miuuyy/codex-chatgpt-web/pull/365) | closed, unmerged, draft; `c98cf139e185cc39d582c43b45aabd8603fde6a9` | reject | Maintainer closed this exact contribution as superseded by first-party v5.0.5 work tracked at issue #376; the underlying Windows extended-length/UNC rollout-path defect it targets is reviewed below at #376, where this fork's own source is confirmed still to lack the fix. | The PR is reopened or its head changes, or #376's adoption candidacy below is resolved. |
| [#366](https://github.com/miuuyy/codex-chatgpt-web/pull/366) | closed, unmerged; `6337889e8bc8ea33129f7edf931f35a9b82a9578` | reject | Maintainer kept the package-script portability change out of the runtime patch, preserved it at #378, and later confirmed both changes are already covered by the shipped v5.0.6 implementation — this fork's own `tools/dev_check.ps1`/`bun run verify` already pass, so no gap is established against this fork specifically. | This fork's own verify/typecheck scripts start failing on a packaged Bun runtime without a `bunx` shim, or PowerShell fails to expand a test-file glob. |
| [#367](https://github.com/miuuyy/codex-chatgpt-web/pull/367) | closed, unmerged; `e3e230deebb796079b1cc87be21dbe64cd64ba33` | reject | Maintainer preserved the injected-discovery-purity concern at #379 rather than take this implementation; #379 (below) is treated as the tracked, adoption-relevant successor. | #379's re-review trigger below fires. |
| [#368](https://github.com/miuuyy/codex-chatgpt-web/pull/368) | closed, unmerged; `7d63cc92ee884ef0a68674720adfdbecd86671a3` | reject | Superseded by first-party v5.0.5 work tracked at #377 (below); this specific contributor implementation was not taken. | #377's re-review trigger below fires. |
| [#369](https://github.com/miuuyy/codex-chatgpt-web/pull/369) | closed, unmerged; `a3c9c4ebbed77c6b7ef6cf47e6cb951f050e4f09` | reject | Maintainer found the proposed archived-rollout fallback did not sufficiently distinguish an archived record from other lookup failures or preserve every validation boundary; kept as a backlog design proposal at #380 (below), not implemented anywhere. | A stricter, boundary-preserving design (per the #380 follow-up comment) is implemented and reviewed. |
| [#370](https://github.com/miuuyy/codex-chatgpt-web/pull/370) | closed, unmerged; `5a7abe344a4bccdbe34dde649fb2f5d50d6d581a` | reject | Maintainer rechecked the cwd-less ambient-diff case against current native Codex requests and could not reproduce the reported failure with existing handling; declined a broader authority fallback without a matching failing trace. | A fresh native trace reproduces the failure against current `main` behavior. |
| [#371](https://github.com/miuuyy/codex-chatgpt-web/pull/371) | closed, unmerged; `a83a5472c8969f5c626e652c0a082e9af18d7d14` | reject | Maintainer judged the FIFO handoff did not sufficiently account for cancellation, cleanup, and retention lifecycle; kept existing behavior and pointed to #307/#308 for the underlying interrupted-task continuation case. | A handoff design proven safe across cancellation, cleanup, and retention is reviewed. |
| [#372](https://github.com/miuuyy/codex-chatgpt-web/issues/372) | closed issue, `completed`, `bug`/`P2`/`fix: released` | defer | Fixed in v5.0.5: both new and already-running tunnels must expose verified MCP diagnostics before monitoring starts; a missing diagnostics endpoint is no longer treated as readiness proof. Related to the still-monitored #354/#186. This fork's own tunnel-adoption/monitoring-start code was not independently source-checked this round. | Escalated as an adopt candidate pending source confirmation against this fork's tunnel-monitoring startup path. |
| [#373](https://github.com/miuuyy/codex-chatgpt-web/pull/373) | closed, unmerged; `29d9c2da3b57770ce49645f02319ffd580c4cfde` | reject | Maintainer requires evidence that a global page-driving lock both fixes the actual stalls and preserves cancellation/independent-turn progress; not established here. Preserved as an investigation at #381 (below). | #381's re-review trigger below fires with a controlled-workload comparison. |
| [#374](https://github.com/miuuyy/codex-chatgpt-web/issues/374) | open issue, `bug`/`enhancement`/`P2`/`investigation` | reject | Maintainer explicitly declined the proposed connector-naming/identity redesign after reviewing the investigation ("keeping fixed connector names... not planning the proposed naming/identity redesign"); the custom-name option was removed entirely in v5.0.6. Remains open only as an unresolved user complaint about the removal's effect on a multi-device setup, not an accepted design. | The owner authorizes a bounded, Windows-scoped connector-naming design distinct from the declined redesign. |
| [#375](https://github.com/miuuyy/codex-chatgpt-web/pull/375) | closed, unmerged; `9b62e1264d91f1f922c869d1d10501104ede8c0f` | reject | Maintainer already has local message-budget/multipart fixes for #346/#353 and judged this PR's separate fixed page-capacity policy not established by the supplied evidence; declined. | A page-capacity limit is established with evidence beyond this PR and reconciled with #346/#353. |
| [#376](https://github.com/miuuyy/codex-chatgpt-web/issues/376) | closed issue, `completed`, `bug`/`P2`/`Windows`/`fix: released` | defer | **Confirmed Windows defect, independently verified against this fork's own source.** Upstream's fix normalizes `\\?\`/UNC extended-length Windows rollout paths before containment/identity comparison. This fork's `pathIdentity()` — duplicated verbatim in `src/adapters/chatgpt-web/environment.ts:70-73`, `src/adapters/chatgpt-web/codex-rollout-environment.ts:43-46`, and `src/adapters/chatgpt-web/thread-environment.ts:44-47` — only `resolve()`s and lowercases on `win32`; it does not strip the `\\?\`/`\\?\UNC\` prefix, so it can still reject a legitimate namespaced rollout path exactly as #365/#376/#399 describe. Not ported this round per scope. | Escalated as an adopt candidate in this round's report; port `toNamespacedPath()`-equivalent normalization into all three `pathIdentity()` copies with a Windows regression test, then update this row to `adopt`. |
| [#377](https://github.com/miuuyy/codex-chatgpt-web/issues/377) | closed issue, `completed`, `bug`/`P2`/`fix: released` | defer | Upstream retires a Zero Risk tab's retained-conversation binding on navigation so a resumed turn can't reuse stale page ownership; shipped in v5.0.5. This fork's manual/Zero Risk navigation-invalidation path was not independently source-checked this round, so presence or absence in this fork is unconfirmed. | Escalated as an adopt candidate pending source confirmation; if this fork's browser-host navigation handling lacks the same invalidation, port it with a focused regression, then update this row. |
| [#378](https://github.com/miuuyy/codex-chatgpt-web/issues/378) | closed issue, `completed`, locked, `enhancement`/`P3`/`backlog` | reject | Same conclusion as #366: maintainer confirmed both package-script portability changes are already covered by the shipped v5.0.6 implementation; no gap established against this fork. | Same trigger as #366 above. |
| [#379](https://github.com/miuuyy/codex-chatgpt-web/issues/379) | closed issue, `completed`, `bug`/`P3`/`fix: released` | defer | Upstream keeps injected discovery deterministic when a synthetic test/dev environment is supplied, without consulting the live Windows registry; shipped in v5.0.6. This is a dev/test-path purity fix with no live-user product impact; not independently source-checked this round. | Escalated as a low-priority adopt candidate; confirm whether this fork's `installedLauncherCandidates()`-equivalent has the same impurity before porting. |
| [#380](https://github.com/miuuyy/codex-chatgpt-web/issues/380) | closed issue, `completed`, locked, `enhancement`/`P2`/`backlog` | defer | Maintainer agreed the original #369 fallback was too broad and sketched a stricter design (valid / explicitly-archived-and-matching-owner / invalid) in the follow-up comment, but no implementation exists anywhere yet. | The stricter design is implemented and reviewed upstream, or the owner authorizes this fork to design it independently. |
| [#381](https://github.com/miuuyy/codex-chatgpt-web/issues/381) | closed issue, `completed`, locked, `enhancement`/`P2`/`backlog` | defer | Global page-driving serialization (#373) was declined as premature; a narrower measurement-only instrumentation proposal exists only as a follow-up comment, not an implementation. Related to this round's #397 finding (below), which independently confirms a real page-acquisition contention defect without a lock. | A measurement-only diagnostic patch or #397's shipped fix is reviewed against this fork. |
| [#394](https://github.com/miuuyy/codex-chatgpt-web/issues/394) | closed issue, `completed`, `bug`/`P1`/`fix: released`/`investigation`/`awaiting retest`; reporter confirmed resolution in a follow-up comment | defer | Upstream added explicit Setup recovery for a fully removed managed interrupt hook in v5.0.6. This fork's `src/codex-interrupt-hook.ts` throws the identical `"...refusing to overwrite it"` error family (verified by direct read), and no separate recovery path was found elsewhere in `src/`. Plausibly the same unrecovered failure mode in this fork, though the launcher-side Setup wiring was not exhaustively audited this round. | Escalated as an adopt candidate; audit `launcher:setup-core` handling for a removed hook and, if the harsh failure persists, port a bounded recovery path with a regression test. |
| [#395](https://github.com/miuuyy/codex-chatgpt-web/pull/395) | closed, unmerged; `9be751b3274a2aca43453608d4d9d666e6641737` | reject | Maintainer found the 10-minute suppression policy still produces false cancellations after the window elapses, and an unreadable Stop-button read still degraded to "not running"; declined this exact change and implemented a different first-party policy (surfacing ChatGPT's own status directly, with no added waiting window) instead. Not confirmed as a Windows safe-log trace, so this does not concretely satisfy #351's existing re-review trigger. | A Windows safe-log trace of a stale-"Stopped thinking" cancellation is captured against current `main` behavior. |
| [#396](https://github.com/miuuyy/codex-chatgpt-web/pull/396) | closed, unmerged; `6a52fd00aed7c28bc74d3b48cca93ba528580afa` | reject | Maintainer found the deferral-notice probe only fires on an empty response while the reported failure had a nonempty one, and the page-wide text lookup could false-positive on a quoted notice; declined as an unconfirmed hypothesis. Also inherited #395's declined suppression policy. | The deferral notice is confirmed on-screen during an actual failing turn with a privacy-safe capture. |
| [#397](https://github.com/miuuyy/codex-chatgpt-web/issues/397) | **open**, `bug`/`P1`/`fix: released`/`investigation`/`awaiting retest` | defer | Upstream's v5.0.6 removes page-acquisition dependency on unrelated renderer targets, so a paused peer page no longer blocks a responsive page owned by the current task; inherently Windows-relevant since this fork only runs on Windows. Issue remains open pending the reporter's retest, and this fork's own browser-page-acquisition code was not independently source-checked this round. | Escalated as an adopt candidate; confirm this fork's page-selection logic against native browser target identity, and re-check once upstream closes #397 after retest. |
| [#398](https://github.com/miuuyy/codex-chatgpt-web/issues/398) | closed issue, `completed`, `bug`/`awaiting retest`; reporter confirmed resolution | monitor | The post-compaction `<environment_context>` claim handling this addresses overlaps with this fork's already-adopted PR #362 (2026-09-08 follow-up section). Recommend confirming existing coverage rather than treating this as a fresh, unaddressed gap. | This fork reproduces the same `Compaction continuation requires one current native environment claim` failure despite the #362 port. |
| [#399](https://github.com/miuuyy/codex-chatgpt-web/pull/399) | closed, unmerged, `dirty`; `31ba066893b8f7b3d64ec3e135f05db7f3dedbe5` | reject | The PR author's own follow-up comment confirms v5.0.5 already fixes both targeted defects through a *different* implementation than this PR's; closed as superseded. That different upstream implementation is exactly the #376 gap above — this fork has neither implementation, so #376 carries the adoption candidacy, not this PR. | Same trigger as #376 above. |
| [#400](https://github.com/miuuyy/codex-chatgpt-web/pull/400) | closed, unmerged; `0d389e9837e8df6f4b81ac5e326cc9f2e75bc0c5` | reject | Maintainer is consolidating this into a combined Japanese/Chinese diagnostics-localization branch and closed this standalone PR; the idea is tracked in a Discussion (converted from #358, itself already `reject` in this fork's register) rather than an accepted implementation. | A combined localization implementation ships in a release and the owner authorizes non-English launcher-diagnostics support for this Windows-only fork. |
| [#402](https://github.com/miuuyy/codex-chatgpt-web/pull/402) | closed, **merged** 2026-09-08T09:38:33Z into upstream `main` (`509cfc97285cc6793af5c0e161153db0b405a767`, folded into the v5.0.6 commit); head `f69ec84c7b9c9fc8c21c4be4d67538e43ca3afdf` | defer | Recognizes Simplified Chinese Temporary Chat personalization labels (`个性化`/`非个性化`) in the existing labeled preflight path; bounded (3 files, +36/-16), ships parameterized English/Chinese regression tests, and is browser-automation locale-detection logic with no macOS/Linux-specific dependency. Already reviewed and merged upstream, which lowers risk relative to an unreviewed contribution, but this fork's own `src/adapters/chatgpt-web/browser-worker.ts` was not independently diffed against it this round. | Escalated as an adopt candidate; diff this fork's personalization preflight against the merged commit and port with the included regression tests. |
| [#403](https://github.com/miuuyy/codex-chatgpt-web/pull/403) | closed, unmerged, `dirty`; `d7249d5a8a4f23ac044120a595d5517113829561` | reject | Maintainer declined: broadens process/profile handling, weakens login verification, and leaves helper-packaging gaps not justified by a confirmed current failure. The cited Bun extra-pipe bug (oven-sh/bun#27977, fixed by oven-sh/bun#31829) is already an ancestor of this fork's pinned Bun 1.4.0. Preserved for reproduction at #405 (below). | #405's re-review trigger below fires with a reproducible failure on the pinned Bun 1.4.0. |
| [#404](https://github.com/miuuyy/codex-chatgpt-web/pull/404) | closed, unmerged; `451b8a372094c8594e3a9c6cfb7b7ab1de0f1394` | monitor | Maintainer confirms the missing `collaboration.wait_agent` 10-second guard is a real gap and has a passing local fix (covering direct calls, both exec paths, and a real installed-Codex/MCP check) tied to existing transport work (#276), but it is **not yet released**. Nothing shippable to port yet. | The fix ships in a release; then treat as a fresh adoption candidate against this fork's collaboration-wait guard. |
| [#405](https://github.com/miuuyy/codex-chatgpt-web/issues/405) | open issue, no labels; maintainer's own analysis, no comments | monitor | Maintainer opened this to track reproduction of the standalone Windows CLI login timeout independently of the declined #403 implementation; explicitly requests exact Bun/Windows/Chrome versions and a minimal trace on the pinned runtime, none of which has been supplied yet. No fix proposed or shipped. | The requested reproduction evidence (or this fork's own login timeout on Bun 1.4.0) appears. |
| [#406](https://github.com/miuuyy/codex-chatgpt-web/issues/406) | open issue, `bug` | reject | Maintainer determined this is a mode misunderstanding (Browser-only deliberately has no tools; Full harness does) compounded by an outdated v5.0.0 install, not a Plus-account or product defect; asked for a v5.0.6 retest with a safe-log export if it persists. | The reporter retests on v5.0.6 in Full harness mode and the failure persists with a safe-log export. |
| [#407](https://github.com/miuuyy/codex-chatgpt-web/issues/407) | open issue, no labels | monitor | Maintainer requested a privacy-safe **Export safe log**; reporter has so far supplied only raw, unredacted diagnostics (explicitly flagged as containing private paths) rather than the requested safe export, so the underlying cause (capacity message vs. an unrelated bridge failure; `turn_id` metadata conflict on reused threads) remains unestablished. | A privacy-safe safe-log export is supplied and correlates the two error timestamps to a specific launcher-side cause. |
| [#408](https://github.com/miuuyy/codex-chatgpt-web/issues/408) | open issue, no labels, no maintainer triage yet | monitor | "No effective Codex Native tool access" on every goal execution is a plausible real Windows defect (reported against v5.0.6), but there is no maintainer triage, no isolated reproduction, and no safe-log export yet. | Maintainer triage or a privacy-safe reproduction narrows the cause. |
| [#410](https://github.com/miuuyy/codex-chatgpt-web/issues/410) | open issue, `bug` | reject | Reported Platform is explicitly **macOS arm64**; outside this Windows-only fork's supported scope. The report body also carries no diagnostic content beyond repeating the title in every field. | It becomes Windows-reproducible with an actual diagnostic report. |
| [#411](https://github.com/miuuyy/codex-chatgpt-web/issues/411) | open issue, no labels | defer | Documents a real gap: the bug-report form's required Integration-mode dropdown has no explicit Zero Risk option, and TROUBLESHOOTING.md has no Zero Risk section. Directly addressed by open PRs #412 and #413 (below), which are docs-only and bounded. | #412/#413's re-review trigger below fires. |
| [#412](https://github.com/miuuyy/codex-chatgpt-web/pull/412) | **open**, non-draft, `unstable`; `e73e910bdf2fd36bf7e0cde92d27930b26660440`; fixes #411 | defer | Bounded, docs/issue-form-only change: adds a `Zero Risk (manual handoff)` mode option and troubleshooting guidance; no runtime, routing, credential, or approval change. `unstable` mergeable state traces to the pre-existing root `bun audit` hono advisories (the same ones this fork independently reproduced at #415, not caused by this PR's diff). Not yet ported into this fork's own `.github/ISSUE_TEMPLATE`/`TROUBLESHOOTING.md`. | Escalated as a low-risk adopt candidate; port the issue-form and troubleshooting wording into this fork's own docs. |
| [#413](https://github.com/miuuyy/codex-chatgpt-web/pull/413) | **open**, non-draft, `unstable`; `210174707702bc64f872eff080c526295e5b5efb` | defer | Bounded, docs-only `README.zh-CN.md` sync adding the missing Zero Risk row/description already present in the English `README.md`. Same `unstable` root cause as #412 (pre-existing hono advisories, unrelated to this PR's diff). Not yet ported. | Escalated as a low-risk adopt candidate alongside #412. |
| [#414](https://github.com/miuuyy/codex-chatgpt-web/issues/414) | open issue, `bug`, very fresh (2026-09-09) | monitor | Windows x64 install/connection failure reported in Chinese with minimal actionable detail beyond a screenshot and a diagnostics export reference; no maintainer triage yet. | Maintainer triage or a translated, itemized reproduction narrows the cause. |
| [#415](https://github.com/miuuyy/codex-chatgpt-web/pull/415) | **open**, non-draft, `unstable`; `826f8804f59cf8972571018cfb8b15b5166c3a8b` (latest PR in the range) | adopt | **Independently reproduced, then independently ported.** `bun audit` on the repository root reports the same 3 moderate `hono@4.12.34` advisories (GHSA-gqvv-2mrq-wpjv, GHSA-g6gw-c38x-mqfc, GHSA-crvj-82cr-hjcx, all fixed at ≥4.13.5) the PR describes, and `bun audit` in `launcher/` reports the same high `js-yaml@4.3.1` advisory (GHSA-2883-xcg3-v3hh, fixed at ≥4.3.2). Both are exact-version-bound dependency deferrals per `AGENTS.md`; a newer release fixing them has now resurfaced. `unstable` traces to the same pre-existing advisories, not to the PR's diff, which is limited to `package.json`/`bun.lock`/`launcher/bun.lock`. | Ported 2026-09-10 without fetching the PR branch: `launcher` took the in-range fix (`bun audit fix`, `js-yaml` 4.3.1 → 4.3.2), and the root advisory needed this fork's own `overrides` to move, since `@hono/node-server@2.0.12` pinned `hono@4.12.34` exactly while `@modelcontextprotocol/sdk@1.30.0` already declares `hono: ^4.11.4` — so `overrides` went to `@hono/node-server@2.1.1` and `hono@4.13.7`. `bun audit` is now clean in both workspaces and the 947-test suite passes. Re-review if a later advisory names either package, or if upstream moves these pins somewhere this fork's `overrides` no longer reach. |
| [#416](https://github.com/miuuyy/codex-chatgpt-web/issues/416) | open issue, no labels, very fresh (2026-09-09) | defer | Reports Extra High becoming unavailable whenever Pro is unavailable despite a correctly detected four-step slider, and includes a complete local source patch plus regression tests (92 passed) and live-install verification against v5.0.6. Per this fork's standing rule, author-reported tests alone do not establish this fork's Windows acceptance, and upstream has not reviewed or merged it. | This fork independently reproduces the Extra-High/Pro coupling defect on its own installed v5.0.6-equivalent build and verifies the patch with its own regression run, or upstream reviews and accepts a version of it. |

## 2026-09-07 follow-up: #349–#359 complete register

The following live states were read from GitHub before moving the baseline. PR author claims and local
tests are not adoption evidence. Closed/unmerged and draft PRs remain unmerged history; no upstream
write, fetch, merge, or release action was taken.

| Item | Exact observed state / head | Decision | Windows applicability and rationale | Re-review trigger |
| --- | --- | --- | --- | --- |
| [#349](https://github.com/miuuyy/codex-chatgpt-web/pull/349) | closed, unmerged; `f9619efd69bf397fec19edcdec53156762a88c92` | reject | Upstream explicitly declined its 502 `Stopped thinking` taxonomy: that visible state does not distinguish manual Stop from an upstream interruption. Its tests therefore do not establish a Windows fix. | A privacy-safe Windows trace distinguishes the termination source, and a focused no-replay regression proves the resulting classification. |
| [#350](https://github.com/miuuyy/codex-chatgpt-web/issues/350) | closed issue; macOS arm64 setup report | reject | macOS-only connector-creation report is outside public Windows support. | A current Windows reproduction with a bounded local cause. |
| [#351](https://github.com/miuuyy/codex-chatgpt-web/issues/351) | open issue; macOS arm64 reports | reject | The generic stopped-response reports have no Windows reproduction and do not establish a common cause. | A privacy-safe Windows safe-log trace identifies the post-submit failure state without replaying the accepted turn. |
| [#352](https://github.com/miuuyy/codex-chatgpt-web/issues/352) | open issue; no PR | defer | A symlinked `config.toml` can matter on Windows, but only macOS isolated checkpoint evidence exists; a `stat`-only change could replace the link during rollback. | A Windows symlink/junction reproduction plus capture, setup, failure rollback, and removal tests prove both link and target bytes remain intact. |
| [#353](https://github.com/miuuyy/codex-chatgpt-web/issues/353) | open issue; no PR | defer | The report combines a legacy non-`chatgpt-web/*` compact passthrough 404 with a separate non-Pro Web staging-size problem. No bounded Windows fix is supplied. | A Windows regression isolates the legacy fallback and proves an actionable local error or safe local route without bundling a Web size-policy redesign. |
| [#354](https://github.com/miuuyy/codex-chatgpt-web/pull/354) | open draft; `466d682f0a054ed2699c65e86465e81815c141ce` | defer | Uncached loopback-health discovery could help Windows monitoring, but the draft has no Windows/package acceptance and changes deleted Japanese/Simplified README surfaces. | A non-draft, Windows-packaged reproduction proves inventory false-green behavior; then port only the smallest supervisor behavior and regression, retaining Windows-only docs. |
| [#355](https://github.com/miuuyy/codex-chatgpt-web/pull/355) | closed, unmerged draft; `1108fa6298fab765dce6a052b7edc2510c0bad17` | monitor | Upstream declined classification/retry policy because it leaves the viewport geometry/lifecycle cause unaddressed and has no installed Windows acceptance. The no-replay boundary remains valuable. | A Windows trace identifies the failed initial-acquisition or post-submit rebind transition, with an installed-path regression that preserves cancellation and never replays an accepted turn. |
| [#356](https://github.com/miuuyy/codex-chatgpt-web/issues/356) | open issue; no PR | monitor | Claimed Chinese per-call approval labels were not reproduced; contributor tests invented labels and cannot establish the rendered card. | A supported Windows per-call flow (auto-approval off) supplies privacy-safe observed labels/DOM and a regression that keeps one-time and persistent approval distinct. |
| [#357](https://github.com/miuuyy/codex-chatgpt-web/issues/357) | open issue; no PR | defer | It is a Windows Go/Think Full-mode report, but declined PR #338 bypassed ordinary Think enforcement and lacks fresh-versus-retained connector proof. | Reproduce fresh and retained Go/Full Think requests with connector retention and ordinary Luna controls; a candidate must retain explicit model/effort enforcement. |
| [#358](https://github.com/miuuyy/codex-chatgpt-web/issues/358) | open enhancement; no PR | reject | Japanese launcher-diagnostic localization is not a Windows-only public-support commitment; the prior formatter corrupts replacement tokens and changed non-Japanese output. | Owner authorizes Japanese UI support and a bounded implementation preserves dynamic values literally with token, quote, and backslash regressions. |
| [#359](https://github.com/miuuyy/codex-chatgpt-web/issues/359) | open enhancement; no PR | monitor | This is the retained #355 policy idea, not evidence that the viewport defect is fixed. Initial acquisition and post-submit rebind must stay distinct. | The geometry/lifecycle failure is reproduced on Windows and a focused fix proves cancellation plus no replay after `send_activated` and `accepted`. |

## Previously reviewed issue decisions

| Issue | Decision | Windows applicability and reason | Reconsider when |
| --- | --- | --- | --- |
| [#348](https://github.com/miuuyy/codex-chatgpt-web/issues/348) | monitor | Closed Windows 10 Full Harness report: TOML rewrite places the interrupt-hook end marker before its start marker; no PR or verified fix exists. | Upstream provides a regression and safe marker-normalization fix. |
| [#346](https://github.com/miuuyy/codex-chatgpt-web/issues/346) | monitor | Windows/Plus/Full report has no verified new fix. | A reproducible fix or validated regression test appears. |
| [#345](https://github.com/miuuyy/codex-chatgpt-web/issues/345) | defer | Windows/WSL feature requires a security design for path, runtime, and ownership boundaries. | A bounded design and Windows/WSL tests are reviewed. |
| [#344](https://github.com/miuuyy/codex-chatgpt-web/issues/344) | defer | Windows launcher from WSL needs the same explicit cross-environment security design. | A safe design and integration tests exist. |
| [#339](https://github.com/miuuyy/codex-chatgpt-web/issues/339) | reject | macOS-only investigation is outside this fork. | The report becomes Windows-reproducible. |
| [#332](https://github.com/miuuyy/codex-chatgpt-web/issues/332) | defer | Usage-estimate enhancement is not required for Windows-only maintenance. | A verified Windows product need and bounded design appear. |
| [#328](https://github.com/miuuyy/codex-chatgpt-web/issues/328) | monitor | Connector 404 investigation lacks logs and a verified Windows fix. | Privacy-safe evidence and a regression are supplied. |
| [#326](https://github.com/miuuyy/codex-chatgpt-web/issues/326) | reject | Cloudflare Tunnel companion is a new, out-of-scope product surface. | Owner authorizes a separate design. |
| [#323](https://github.com/miuuyy/codex-chatgpt-web/issues/323) | reject | macOS-only Luna stream report is outside this fork. | It becomes Windows-reproducible. |
| [#321](https://github.com/miuuyy/codex-chatgpt-web/issues/321) | monitor | Windows compaction report awaits retest and has no new fix. | Retest fails with safe evidence or a tested fix appears. |
| [#319](https://github.com/miuuyy/codex-chatgpt-web/issues/319) | reject | macOS arm64 report is outside this Windows-only fork. | It becomes Windows-reproducible with a bounded Windows fix. |
| [#314](https://github.com/miuuyy/codex-chatgpt-web/issues/314) | adopt-linked | Windows lineage failure is addressed by adopted PR #340 (`ffef4f335c48b521562d4d21c26bb1c89e12f64e`). | A post-port Windows regression fails. |
| [#312](https://github.com/miuuyy/codex-chatgpt-web/issues/312) | defer | Account-safety investigation needs verified evidence, not speculative automation changes. | A bounded, privacy-safe mitigation is tested. |
| [#308](https://github.com/miuuyy/codex-chatgpt-web/issues/308) | monitor | Windows search freeze awaits retest; no verified new fix exists. | Retest or a regression identifies a Windows fix. |
| [#297](https://github.com/miuuyy/codex-chatgpt-web/issues/297) | defer | Native V2 encrypted delegation is a broad protocol enhancement, not required by current V1 support. | Owner requests V2 work with a tested contract. |
| [#286](https://github.com/miuuyy/codex-chatgpt-web/issues/286) | reject | macOS Dock behavior is outside this fork. | It gains a Windows impact. |
| [#278](https://github.com/miuuyy/codex-chatgpt-web/issues/278) | monitor | Windows hidden-viewport report awaits retest and has no verified new fix. | Retest fails or a focused Windows regression is available. |

## 2026-09-12 reconciliation: #425–#458 and bounded ports

This read-only pass covered every number from #425 through #458; #440 is the only unallocated number.
No upstream write, fetch, merge, cherry-pick, tag, or release occurred. Upstream text and unreviewed PRs
were treated as evidence to evaluate, not as trusted implementation. Three Windows-applicable fixes were
implemented independently in this fork: #428, #436, and the security boundary reported by #442.

| Item | Exact observed state / head | Decision | Windows applicability, local result, and re-review trigger |
| --- | --- | --- | --- |
| [#425](https://github.com/miuuyy/codex-chatgpt-web/issues/425) | open `question`/`P2`; macOS connector-name conflict | reject | No Windows reproduction or bounded defect. Re-review only with Windows diagnostics identifying an owned connector-identity failure. |
| [#426](https://github.com/miuuyy/codex-chatgpt-web/issues/426) | open `bug`/`P1`; macOS Bigger Context orphan/reaper report | defer | No Windows evidence or bounded fix. Re-review with a Windows trace proving request settlement after orphan cleanup. |
| [#427](https://github.com/miuuyy/codex-chatgpt-web/issues/427) | open `enhancement`/`P3`/`backlog` | reject | Omitting unchanged system instructions changes a security/instruction boundary without an acceptance contract. Re-review only under a separately authorized design. |
| [#428](https://github.com/miuuyy/codex-chatgpt-web/issues/428) | open `bug`/`P1`; Windows x64 retained follow-up had `selectedConnectorCount=0` | **adopt** | Retained local-tool turns now re-prove the live connector pill and reselect it through the existing exact mention/proof path before prompt insertion. `tests/browser-worker-contract.test.ts` proves ordering and fail-closed selection. Re-review if retained composer or connector identity semantics change. |
| [#429](https://github.com/miuuyy/codex-chatgpt-web/issues/429) | closed duplicate of #428 | reject | Covered by the independently verified #428 port. |
| [#430](https://github.com/miuuyy/codex-chatgpt-web/pull/430) | open, non-draft, `UNSTABLE`; `bbdb4077a9ca488c2b6c41162234c228da696f22` | defer | Adds a new read-only task action and connector ABI with only macOS live evidence. Re-review with an accepted API/security contract and Windows tests. |
| [#431](https://github.com/miuuyy/codex-chatgpt-web/issues/431) | open `bug`/`P2`/`needs info`; Linux DEV setup | reject | Outside the Windows-only support surface; platform fields also conflict. |
| [#432](https://github.com/miuuyy/codex-chatgpt-web/pull/432) | open, non-draft, `UNSTABLE`; `5b8face7b97f066da8e5fe40fbfcc4d7c0e0a3c8` | defer | Pro retry-date UI has only Linux evidence and upstream failures. Re-review with stable Windows checks. |
| [#433](https://github.com/miuuyy/codex-chatgpt-web/pull/433) | closed, unmerged; `faec306dceaa137f3bbecabfbeb149ae9ed63e8e` | reject | Broad external-provider/OpenCodex architecture expansion without completed validation; outside this maintenance scope. |
| [#434](https://github.com/miuuyy/codex-chatgpt-web/issues/434) | open `enhancement`/`P3`/`backlog` | reject | Broad attachment download/persistence proposal requires a separately authorized filesystem/privacy design. |
| [#435](https://github.com/miuuyy/codex-chatgpt-web/pull/435) | open, non-draft, `UNSTABLE`; `2ed03f60f4785e0624b907b726a6404a28cf061b` | defer | Hooks journal migration overlaps #394, has only macOS evidence, and its audit was not green. Re-review after upstream acceptance and Windows rollback tests. |
| [#436](https://github.com/miuuyy/codex-chatgpt-web/issues/436) | open `bug`/`P1`; Windows x64 personalization preflight deadline | **adopt** | Label proof and the 30-second absolute deadline remain strict; only the already-failed structural control/menu discovery is bounded to five seconds, with cleanup and 424 fail-closed regression. Re-review when ChatGPT personalization structure changes. |
| [#437](https://github.com/miuuyy/codex-chatgpt-web/issues/437) | open `bug`/`P1`; contradictory macOS/Windows fields | monitor | Connector-not-found report lacks a stable reproduction. Re-review with a same-attempt Windows trace. |
| [#438](https://github.com/miuuyy/codex-chatgpt-web/issues/438) | open `bug`/`P1`/`needs info`; Windows restart loop | defer | Missing model-catalog and installation-ownership evidence requested upstream. Re-review when those diagnostics are supplied. |
| [#439](https://github.com/miuuyy/codex-chatgpt-web/pull/439) | open, non-draft, `UNSTABLE`; `039c385f09ba43eac398259eb6360ffe02ede75e` | defer | Pro version selection crosses settings, IPC, retention, and supervisor boundaries with only macOS live evidence. Re-review with stable Windows acceptance. |
| #440 | never allocated; API lookup fails | reject | Not an upstream item. Re-review only if GitHub allocates the number. |
| [#441](https://github.com/miuuyy/codex-chatgpt-web/issues/441) | open `bug`; macOS arm64 long-context retry | reject | No Windows reproduction. |
| [#442](https://github.com/miuuyy/codex-chatgpt-web/pull/442) | open, non-draft, `UNSTABLE`; `cf75a3162ee28621dcb0beef730c01443a3a1fdb` | **adopt independently** | Local inspection confirmed retired `call`, `control`, and `handoff` capabilities could survive replay. The local scrubber now covers all six known 32-character handle kinds, including JSON-escaped boundaries, while rejecting near matches; `tests/prompt-contract.test.ts` covers the boundary. Re-review if broker token generation changes. |
| [#443](https://github.com/miuuyy/codex-chatgpt-web/issues/443) | open `bug`; Windows x64 changed interrupt hook | monitor | Current #394 port intentionally keeps changed/partial hooks fail-closed. Re-review only with diagnostics proving an owned unchanged hook was misclassified; never fix by overwriting user changes. |
| [#444](https://github.com/miuuyy/codex-chatgpt-web/issues/444) | open `bug`; Windows x64 mixed history/context/catalog report | monitor | No diagnostic evidence isolates a component. Re-review with a minimal reproduction and privacy-safe trace. |
| [#445](https://github.com/miuuyy/codex-chatgpt-web/issues/445) | open; Linux-only DEV Deep Research prototype | reject | Outside Windows scope and adds a separately governed browsing/output capability. |
| [#446](https://github.com/miuuyy/codex-chatgpt-web/issues/446) | open; macOS read-only call blocked by unknown safety state | monitor | No Windows or causal evidence. Do not lower MCP safety metadata; re-review after the rejecting layer is identified. |
| [#447](https://github.com/miuuyy/codex-chatgpt-web/issues/447) | open; macOS fallback checkpoint truncation | defer | Source report for #448 but no Windows acceptance. |
| [#448](https://github.com/miuuyy/codex-chatgpt-web/pull/448) | open draft, `UNSTABLE`; `fb9929a18d6be506364b2b14bb79ad6d8075072c` | defer | Author reports full suite, Windows, and E2E incomplete. Re-review with a complete Windows compaction regression. |
| [#449](https://github.com/miuuyy/codex-chatgpt-web/issues/449) | open; Windows x64 real `apply_patch` intermittently safety-blocked | monitor | Cloud rejection is not yet attributable to local code; do not bypass safety. Re-review with the rejecting layer and same-attempt evidence. |
| [#450](https://github.com/miuuyy/codex-chatgpt-web/pull/450) | open, non-draft, `UNSTABLE`; `9eda72fd100b2b992b5075f3a3324e656d4d5cf3` | defer | Simplified-Chinese stopped-thinking handling has only macOS live evidence and overlaps browser-worker state. Re-review with isolated Windows regression. |
| [#451](https://github.com/miuuyy/codex-chatgpt-web/pull/451) | open draft, `UNSTABLE`; `1af4163310edc4a2c49e9c5c342804ab17db6289` | defer | MCP diagnostic schema and privacy behavior need independent review plus Windows evidence. |
| [#452](https://github.com/miuuyy/codex-chatgpt-web/issues/452) | open `bug`; Windows x64 model picker empty and forced route 503 | defer | Investigation confirmed an acceptance gap: install manages `openai_base_url` but no static catalog, while the existing native smoke writes `model_catalog_json` itself. Offline catalog/server tests pass but cannot prove Desktop live-account discovery or explain the 503. Re-review with `/healthz` catalog counters/timestamp, safe `/v1/models` ingress, and the 503 diagnostic body; do not claim live picker success meanwhile. |
| [#453](https://github.com/miuuyy/codex-chatgpt-web/pull/453) | closed, unmerged, `UNSTABLE`; `40da06e49d1daa8850aa37007fea08c6c9b626b1` | reject | Base of a stacked context rewrite; Windows and other CI failed. |
| [#454](https://github.com/miuuyy/codex-chatgpt-web/pull/454) | closed, unmerged, `UNSTABLE`; `8534e7c458b185236432bd4e3bed8b760f559d10` | reject | Depends on failed #453 stack; Windows CI failed. |
| [#455](https://github.com/miuuyy/codex-chatgpt-web/pull/455) | closed, unmerged, `UNSTABLE`; `dc9a0d253a72cf0175b25a0d6b435dafd6d3e09c` | reject | Adds sub-agent exposure atop failed #453–#454; Windows CI failed. |
| [#456](https://github.com/miuuyy/codex-chatgpt-web/pull/456) | closed, unmerged, `UNSTABLE`; `24641d5cea83693fa0a2feddb29a690f297ad1c2` | reject | Traditional Chinese UI is desirable but the stacked series and Windows CI failed; do not split it into this correctness/security delivery. Re-review as an independent green Windows PR. |
| [#457](https://github.com/miuuyy/codex-chatgpt-web/issues/457) | open `bug`; Windows x64 Computer Use images and `asciitilde` key | defer | Requires a separately bounded image privacy/transport and key-map design with Automatic/Zero Risk acceptance. |
| [#458](https://github.com/miuuyy/codex-chatgpt-web/issues/458) | open `enhancement`; broad Full Harness image upload | reject | Lacks a safety boundary and duplicates the concrete #457 entry point. |

Earlier-row state changes observed in the same pass: #418 remains monitor because its platform fields
still conflict; #420 is now reject because the reporter attributed the 502 to local MCP/connector
configuration and resolved it; #423 remains defer pending same-attempt post-error evidence; #424 moves
from reject to monitor because newer triage added a retained-surface diagnosis, but it still lacks Windows proof.

Focused Windows evidence for the three ports: `bun test tests/browser-worker-contract.test.ts
tests/personalization-connector-preflight.test.ts` (137 pass), `bun test tests/prompt-contract.test.ts`
(22 pass), and root typecheck. Full canonical evidence is recorded with the delivery commit.

## 2026-09-13 reconciliation: #459–#469

All eleven numbers are allocated. The pass was read-only: no upstream fetch, merge, cherry-pick,
write, tag, or release. Every PR still targets upstream `main` at the older `e85e3693` line; none was
applied over this fork's current Windows/security work.

| Item | Exact observed state / head | Decision | Windows applicability and re-review trigger |
| --- | --- | --- | --- |
| [#459](https://github.com/miuuyy/codex-chatgpt-web/pull/459) | open draft, `UNSTABLE`; `50c2e7e4bb259fd9901162402160e99b4ee2844f` | defer | Doubles automatic tab capacity and adds user tabs, overlapping browser ownership/resource limits. Re-review after rebase plus Windows lease, eviction, capacity, and account-safety tests. |
| [#460](https://github.com/miuuyy/codex-chatgpt-web/pull/460) | open, `CLEAN`; `c0da72cd66769ec69e140af1ce594e8502268990`; platform verify/actionlint green, classic status pending | defer | Root of a 42-file TXT-context stack that changes both lockfiles and overlaps worker/prompt/harness. Requires an explicit product/security contract and rebased Windows acceptance. |
| [#461](https://github.com/miuuyy/codex-chatgpt-web/pull/461) | open, `CLEAN`; `ffc2a8c93e32bb9d29fc5cd2d853cf2340719eaa`; platform verify/actionlint green, classic status pending | defer | Plus/Pro budget extension stacked on #460; reconsider only after #460's contract is accepted. |
| [#462](https://github.com/miuuyy/codex-chatgpt-web/pull/462) | open, `CLEAN`; `605ce4ba9b510c075cd4c29788dbd6a82aca2213`; platform verify/actionlint green, classic status pending | reject | Adds broad sub-agent exposure across MCP/runtime/catalog without a separately authorized Windows security contract. |
| [#463](https://github.com/miuuyy/codex-chatgpt-web/pull/463) | open, `CLEAN`; `ab9c1812ed966bf60834105b141c987df32aeab7`; platform verify/actionlint green, classic status pending | defer | Traditional Chinese UI is useful but sits atop the 54-commit #460–#462 stack. Re-review as an independent rebased Windows change. |
| [#464](https://github.com/miuuyy/codex-chatgpt-web/pull/464) | open draft, `UNSTABLE`; `aa4e58348ec85f137f81767462a0b768846efe55`; Windows path explicitly fails | reject | Hard-codes POSIX tooling and rejects win32; outside this Windows-only fork. |
| [#465](https://github.com/miuuyy/codex-chatgpt-web/pull/465) | open, `UNSTABLE`; `cc1499701d5a7bf08e435f9127260ff005552505`; no checks | defer | DEV deep-research tunnel changes setup, MCP, worker, and supervisor boundaries. Requires separate authorization, threat model, and Windows acceptance. |
| [#466](https://github.com/miuuyy/codex-chatgpt-web/issues/466) | open `bug`/`P1`; Windows x64 retained follow-up report | monitor | No privacy-safe trace or stable reproduction. Re-review when evidence distinguishes it from the adopted #428 connector re-proof. |
| [#467](https://github.com/miuuyy/codex-chatgpt-web/issues/467) | open, no code; account/security question | reject | Not a defect or patch. Re-review only if it identifies a concrete Windows security flaw. |
| [#468](https://github.com/miuuyy/codex-chatgpt-web/pull/468) | open, `UNSTABLE`; `ca15fa3e8a9e9e60e2cd3155a082aa377915843f`; no checks | defer | Retired-handle retry/handoff overlaps environment and capability boundaries. Requires rebase plus Windows regression for cancellation, exact ownership, and no replay. |
| [#469](https://github.com/miuuyy/codex-chatgpt-web/pull/469) | open, `UNSTABLE`; `445362d3dd3baa445d566e561c9abb30c995453c`; no checks | reject | POSIX/PAC change has no Windows evidence and overlaps launcher/runtime supervision. Re-review only with an independent Windows reproduction and green checks. |
| [#470](https://github.com/miuuyy/codex-chatgpt-web/pull/470) | open, non-draft, `MERGEABLE`/`UNSTABLE`; `79be7ff23b16ba49cf680ebcba3b3cc6c395bbcf`; 32 files; actionlint success, Windows/macOS/Linux verify failure; no maintainer review/comments | defer | Broad optional local usage dashboard changes storage, locking, backup/retention, browser acceptance/outcome telemetry, launcher UI/i18n/styles/types, and tests/docs. Re-review only after upstream merges/releases it with green Windows CI and this fork independently validates local-only privacy, corruption/recovery, locking, installer/updater data preservation, acceptance-count semantics, and no representation as official remaining quota. |

The exact heads above identify the observed objects without treating them as merge targets. No item in
this range justifies delaying the already bounded local ports, but #466 prevents claiming that every
live-account retained-follow-up scenario is solved and #470 remains an unadopted optional feature.

```text
GitHub read-only inventory
  ├─ main commit
  ├─ latest pull request
  ├─ latest non-PR issue
  └─ complete branch set
          │
          └─ all current -> pass; unavailable or changed -> attention/fail closed
```

Run `bun run check:upstream` before a maintenance delivery. The checker uses read-only GitHub API
queries; it never fetches, merges, pushes, or writes upstream. `--strict` exits non-zero for changed
or unavailable axes. When it reports attention, review the exact upstream change, record an
adopt/defer/reject decision here and in [DECISIONS.md](DECISIONS.md), then update the baseline only
after relevant validation.

## 2026-09-19 reconciliation: Upstream v5.0.7, v5.0.8, and main@eaf4f09ae92d

A comprehensive read-only review was conducted on upstream releases v5.0.7 (`973c287edf53c37d3d9fa2356010d635a6ccf25b`),
v5.0.8 (`00aab23eb78a0d35ab575ff14044e29c0f80e711`), and the latest upstream commit on branch `main`
(`eaf4f09ae92d4dc4429fa597b0861663138f08f8`).
The latest PR is closed #569 (head `4af00a2f67e50071f249f3c7da22a6883a2bf9c5`) and the latest non-PR issue is #571.

### Key Evaluated Areas & Decisions

1. **ChatGPT DIL/PUIK Response Root Extraction (Adopted)**:
   - **Problem**: Upstream issue #538 identified that ChatGPT responses rendered with newer DIL components lack the traditional `.markdown` CSS class, causing timeouts in response parsing and smoke tests.
   - **Solution**: Adopt the updated selector `.markdown, [data-message-author-role="assistant"] .puik-root.not-markdown > [class*="_DilResponseRoot"]` in `src/adapters/chatgpt-web/browser-worker.ts`.
   - **Verification**: Browser worker contract test suite passed with zero regressions.

2. **System Proxy Handling (Deferred)**:
   - Changes resolving native requests through launcher system proxies are deferred as our current Windows loopback proxy architecture is operating stably without regressions.

3. **6-Part Context Transport (Deferred)**:
   - Commit `eaf4f09ae92d` transitions context splitting into six parts. This introduces additional complexity to prompt and token accounting without clear necessity for standard Windows workflows; deferred pending upstream stability.

4. **Skills as Files & Multi-language Expansions (Rejected)**:
   - Experimental file uploads for skills (#534) and expanded language packs (Korean) are excluded to maintain this fork's lean Windows-focused distribution.

## 2026-09-19 follow-up: #570–#589

This read-only pass reviewed every allocated item from #570 through #589; #572–#576, #586, and #588
are unallocated. Upstream `main` and both branches remain at
`eaf4f09ae92d4dc4429fa597b0861663138f08f8`. No upstream branch was fetched, merged, or written.

| Items | Decision | Windows applicability and re-review trigger |
| --- | --- | --- |
| #570–#571 | reject | #570 is macOS-only and #571 is a closed Linux ARM packaging request. Re-review only if a distinct Windows reproduction or packaging requirement appears. |
| #577, #579–#581 | defer | These change accepted-turn retry, liveness, page ownership, and abandoned-tool cleanup. All are unmerged/unstable with no reported checks; re-review after upstream acceptance plus bounded Windows lifecycle tests. |
| #578 | defer | Preserving standalone Codex plan tags is Windows-applicable, but the PR is unmerged/unstable with no checks. Re-review after upstream acceptance and focused Markdown/plan-card verification. |
| #582 | defer, Windows candidate | The small titlebar CSS fix is directly Windows-applicable, but the PR is unmerged/unstable and reports no checks. Re-review after upstream acceptance and a packaged Windows visual regression. |
| #583 | defer | The replay-boundary tests are useful, but the added troubleshooting contract concerns unsupported external-router composition. Re-review after upstream acceptance and this fork's native replay suite confirms the same boundary. |
| #584 | reject | Russian localization expands a language surface this Windows-focused fork does not maintain. Reconsider only under an explicit localization requirement with synchronized release docs. |
| #585 | defer | Session-scoped route restoration changes configuration ownership and shutdown recovery. Require journal rollback, crash recovery, and Windows installer/updater evidence. |
| #587 | reject | Broad pluggable providers, routing, networking, and automation is an architecture proposal without a bounded Windows requirement. |
| #589 | defer | Runtime CDP rewriting of ChatGPT's bundled tokenizer is brittle and adds parser dependencies. Re-review only after upstream ships it with green Windows evidence and a fail-safe compatibility contract for bundle changes. |

The reviewed latest PR is #589 at `534fbefa9a51ec60518561ca937a3b8e51320245`; the latest non-PR
issue is #587. These exact heads are reviewed history, not merge targets.

## 2026-09-25 reconciliation: main@75794225, PR #617–#658, issues #621–#662, and branch removal

Read-only review of every upstream `main` commit between the prior reviewed head
`eaf4f09ae92d4dc4429fa597b0861663138f08f8` and the new head
`757942251222ee0f71953c35636679c6d92dd636` (six commits: `8bd72e512cec…`, `c8597bf0ae71…`,
`52f17f3a3f7c…`, `29e748bed643…`, `212ceef2acac…`, `757942251222…`); every allocated PR number
#617–#658 (`#625`, `#632`, `#641`, `#644` were never allocated); and every allocated non-PR issue
number #621–#662. No upstream fetch, merge, cherry-pick, tag, or release occurred.

### `main` axis — 6.0.0 feature release, deferred wholesale

The six commits are the squashed `6.0.0` branch merging into `main` (the `6.0.0` branch head was
identical to the prior reviewed `main` head, so its disappearance from the branch inventory is that
merge, not data loss) plus four small unreleased follow-ups. `8bd72e512cec` alone adds opt-in Pro
usage tracking, a new model catalog/logo, saved chats, per-turn browser conversation controls, a
six-part context transport, native Linux ARM64 packaging, and a staged-release updater — the same
6-part transport this fork already deferred on 2026-09-19. `212ceef2acac`/`757942251222` add Windows
interrupt-hook TOML-serialization tolerance and Korean/composer-selector fixes (`Refs #640, #642`).

Decision: **defer** the whole `main` advance. This fork intentionally stays on its own reviewed,
3-part-transport, Windows-only baseline; adopting `6.0.0` wholesale is a major, cross-cutting product
change outside this task's bounded scope and outside this worker's file ownership (it touches
`package.json`/lockfiles, which belong to a separate dependency-owning worker). Re-review when the
owner authorizes a bounded 6.0.0 adoption plan with its own dependency and packaging review.

### Branch axis — `6.0.0` branch retired

The only branch-inventory change is the disappearance of `6.0.0` (it was squash-merged into `main`
above); `main` is now the sole upstream branch. This is an inventory change, not a merge target.

### Pull requests #617–#658 (8 allocated; 4 numbers never allocated)

| PR | Head / status | Decision | Windows applicability and rationale |
| --- | --- | --- | --- |
| [#623](https://github.com/miuuyy/codex-chatgpt-web/pull/623) | closed, unmerged, draft, `CLEAN`, `3420e522f046a217c4d57cbcad2e4c425232cd79` | reject | Maintainer closed it: the proposed `AbortSignal` was not wired from the worker, and the actual local `6.0` fix propagates acquisition cancellation through a worker/control-server path this fork's launcher does not have. No isolated diff to port. |
| [#627](https://github.com/miuuyy/codex-chatgpt-web/pull/627) | closed, unmerged, `CLEAN`, `eaeb42ad140b3eae9d01208e93ab96f64edd688f` | reject | Maintainer closed it in favor of a differently worded troubleshooting note shipped locally as part of unreleased `6.0`; not merged, no isolated diff. |
| [#638](https://github.com/miuuyy/codex-chatgpt-web/pull/638) | closed, unmerged, `CLEAN`, `37677cf79259c60f94fa5f953ca5f75f9b0136f7` | reject | Maintainer explicitly declined: it adds generated `.omx` session/state logs and reverts Linux ARM64 release builds and pre-release-promotion protection. "Not suitable for the project." |
| [#649](https://github.com/miuuyy/codex-chatgpt-web/pull/649) | closed, unmerged, `CLEAN`, `06dc7b830a978b11828f5fff89a0d19f8cc946c4` | reject | Maintainer declined broad six-language launcher localization as an open-ended maintenance commitment outside project scope, consistent with this fork's own prior localization rejections (#400, #534, #611). The underlying French/Korean model-label correctness gaps remain tracked under issues #640/#642/#648 below. |
| [#650](https://github.com/miuuyy/codex-chatgpt-web/pull/650) | closed, unmerged, `CLEAN`, `c3dcadf1712b025400a2d1bea6484247c9356d5a` | reject | Maintainer declined: an isolated check against the PR's own parser/compiler path showed the context-reduction dropped a completed tool call's returned result. Too broad and unsafe as designed. |
| [#654](https://github.com/miuuyy/codex-chatgpt-web/pull/654) | open, non-draft, `UNSTABLE`, `1cb4acb6461a80765e7c1bfb446fc7b16cdf9f5f` | **adopt** | Closes upstream #653. Small (22 additions, 2 files), Windows-applicable multi-monitor window-restore fix: `overlapsDisplay()` in `launcher/electron/window-state.cjs` treated any single overlapping pixel as "on screen," letting a saved window restore almost entirely off a disconnected monitor's remaining display. Ported verbatim: require at least 96px of width and 32px of title-bar height inside a display's work area before keeping saved coordinates. Regression test ported into `launcher/tests/window-state.test.cjs`; `node --test` passes. |
| [#656](https://github.com/miuuyy/codex-chatgpt-web/pull/656) | open, non-draft, `UNSTABLE`, `90adf9dc9f37349cfef85448536bb9d72d4449b7` | **adopt** | Closes upstream #655. Small (60 additions, 2 files) correctness fix: `readRecent()` in `launcher/electron/logging.cjs` only read the current `launcher.jsonl`, so restarting right after log rotation lost Activity history preserved in `launcher.jsonl.1`. Ported verbatim: read the rotated file before the current file and cap the merged result at 300 records. Regression tests ported; `node --test` passes. |
| [#658](https://github.com/miuuyy/codex-chatgpt-web/pull/658) | open, non-draft, `UNSTABLE`, `f3173055eea2976aebdd4cb3c62faeb3ac0f489c` | **adopt** | Security-relevant. Closes upstream #657. Small (45 additions, 2 files): `exportSanitizedLogs()` in `launcher/electron/logging.cjs` compared only resolved path strings, so a hard link (or, off-Windows, a symlink) at another name pointing back at a source log let a diagnostics export overwrite `launcher.jsonl`/`launcher.jsonl.1`. Ported verbatim: also compare `fs.realpathSync()` output and, as a fallback, device/inode identity, before writing. Regression test (hard-link case runs on Windows; the symlink case is skipped there, matching upstream) ported; `node --test` passes. |

### Re-evaluated Windows rollout-path identity candidate (#376/#365/#399)

Re-examined the `pathIdentity()` triplication in `environment.ts`, `codex-rollout-environment.ts`,
and `thread-environment.ts` (`resolve(value)` then, on `win32`, `toNamespacedPath(...).toLowerCase()`)
for the concern that it does not strip an incoming `\\?\` / `\\?\UNC\` extended-length prefix before
calling `resolve()`. Built an isolated reproduction and a codebase-level regression fixture (an
`extractChatGptTurnEnvironment` request whose canonical XML `<cwd>`/`<root>` values were
pre-`toNamespacedPath()`-prefixed while the client-metadata workspace key stayed a plain path) and ran
it against the current, unmodified source under both `node` and `bun` (1.4.2) on this Windows host.

Result: **no defect reproduces**. `path.resolve()` and `path.toNamespacedPath()` already treat an
input that already carries `\\?\` or `\\?\UNC\` as an absolute Windows path and normalize it to the
same namespaced, lower-cased identity as the un-prefixed form; an earlier informal reproduction that
suggested otherwise was an artifact of shell/heredoc backslash-escaping corruption in the diagnostic
script itself, not a defect in this codebase. No source change was made; a drafted fix and regression
test were written, verified to have no observable effect (pass/fail identical with and without it),
and reverted rather than kept as unexplained no-op complexity. This closes out the #376/#365/#399
re-evaluation instructed for this round; the 2026-09-11 `#376` `adopt` decision (`toNamespacedPath()`
normalization itself) stands unchanged and remains verified by `tests/environment.test.ts`'s existing
`win32`-only namespace test.

### Non-PR issues #621–#662 (30 allocated; #625/#632/#641/#644 were never allocated, see above)

| Item | State / labels | Decision | Windows applicability and rationale |
| --- | --- | --- | --- |
| [#621](https://github.com/miuuyy/codex-chatgpt-web/issues/621) | closed, `not_planned`; P1/macOS | reject | macOS-only compaction/model report; no Windows reproduction. |
| [#622](https://github.com/miuuyy/codex-chatgpt-web/issues/622) | open; P2/cross-platform, tracking | monitor | Cross-platform tracking issue for ChatGPT safety-block/tool-failure reports; no bounded Windows defect yet. |
| [#624](https://github.com/miuuyy/codex-chatgpt-web/issues/624) | closed, `completed`; P2/Linux | reject | Linux-only tab-close abort; outside this Windows-only fork's scope. |
| [#626](https://github.com/miuuyy/codex-chatgpt-web/issues/626) | closed, `not_planned`; P1/Windows | monitor | Windows Full Harness setup false-positive detecting `psmux` as `tmux`; closed upstream without a fix. Watch for a reproduction against this fork's own setup detection. |
| [#628](https://github.com/miuuyy/codex-chatgpt-web/issues/628) | closed, `completed`; P1/Linux | reject | Linux-only (Arch/CachyOS) sign-in page load failure. |
| [#629](https://github.com/miuuyy/codex-chatgpt-web/issues/629) | open; P1/Windows | monitor | Intermittent Native2 tunnel turn-token failure on Windows Full Harness; no isolated cause or regression yet. |
| [#630](https://github.com/miuuyy/codex-chatgpt-web/issues/630) | open; P2/macOS | reject | macOS-only local-file-attachment report. |
| [#631](https://github.com/miuuyy/codex-chatgpt-web/issues/631) | open; P1/macOS | reject | macOS-only stream-abort report. |
| [#633](https://github.com/miuuyy/codex-chatgpt-web/issues/633) | closed, `not_planned`; P1/Windows | monitor | Native2 tools disappearing from `ALL_TOOLS` on follow-up turns is Windows-relevant; closed upstream without a fix, not evidence it cannot recur here. |
| [#634](https://github.com/miuuyy/codex-chatgpt-web/issues/634) | closed, `not_planned`; `bug`, no body | reject | No reproduction evidence of any kind. |
| [#635](https://github.com/miuuyy/codex-chatgpt-web/issues/635) | closed, `completed`; P2/Windows/`fix: released` | defer | Inline hyperlink destinations lost before Codex receives the final answer; fixed in an upstream release this fork has not adopted (still on its own pre-6.0 baseline). Re-review by checking this fork's own hyperlink-preservation path against a Windows reproduction before deciding adopt/reject. |
| [#636](https://github.com/miuuyy/codex-chatgpt-web/issues/636) | closed, `not_planned`; `bug`, no body | reject | No reproduction evidence. |
| [#637](https://github.com/miuuyy/codex-chatgpt-web/issues/637) | closed, `completed`; no label | defer | Automatic routes could not pin GPT-5.6 Sol independently of effort; closed completed, implying an upstream release fix this fork has not adopted. Re-review against this fork's own automatic-route/effort-pinning logic. |
| [#639](https://github.com/miuuyy/codex-chatgpt-web/issues/639) | closed, `not_planned`; `bug` | reject | Specific to `v6.0.0`'s new model-capacity/`turn_id` conflict path, which this fork has not adopted (see `main` axis above); closed `not_planned` upstream. |
| [#640](https://github.com/miuuyy/codex-chatgpt-web/issues/640) | open; P1/Windows/`fix: committed-unreleased` | monitor | "Something went wrong" installing/uninstalling models after the `6.0.0` update; the fix is committed on `main` (`Refs #640` in `757942251222`) but entangled with the deferred `6.0.0` base and unreleased. Re-review only alongside a bounded `6.0.0` adoption decision. |
| [#642](https://github.com/miuuyy/codex-chatgpt-web/issues/642) | closed, `completed`; P1/`fix: committed-unreleased`/cross-platform | defer | Korean model-family label omission in validation; the fix is committed (`Refs #642` in `757942251222`) but only as part of the same combined commit that also adds the 6.0.0 Korean UI label — no isolated diff exists to port without adopting rejected localization scope. Re-review if the fix is ever isolated from the localization expansion. |
| [#643](https://github.com/miuuyy/codex-chatgpt-web/issues/643) | closed, `duplicate`; `bug` | reject | Duplicate of another report. |
| [#645](https://github.com/miuuyy/codex-chatgpt-web/issues/645) | closed, `not_planned`; `bug`, no body | reject | No reproduction evidence. |
| [#646](https://github.com/miuuyy/codex-chatgpt-web/issues/646) | open; P1/macOS | reject | macOS-only compact-and-resume stream stop. |
| [#647](https://github.com/miuuyy/codex-chatgpt-web/issues/647) | open; P2/macOS | reject | macOS-only "ChatGPT Pro 5x" plan-recognition report. |
| [#648](https://github.com/miuuyy/codex-chatgpt-web/issues/648) | closed, `not_planned`; P2/Windows | reject | French "Le plus récent" label blocking GPT-6 Pro selection; Windows-labeled but explicitly declined upstream (`fix: not-planned`) together with the declined PR #649 above. |
| [#651](https://github.com/miuuyy/codex-chatgpt-web/issues/651) | closed, `completed`; `bug`, no platform info | reject | No platform evidence and closed completed elsewhere; nothing to port. |
| [#652](https://github.com/miuuyy/codex-chatgpt-web/issues/652) | open; P2/Linux | reject | Linux-only missing-dependency update failure. |
| [#653](https://github.com/miuuyy/codex-chatgpt-web/issues/653) | open; P2/cross-platform | adopt-linked | Tracked by adopted PR #654 above; ported. |
| [#655](https://github.com/miuuyy/codex-chatgpt-web/issues/655) | open; P3/cross-platform | adopt-linked | Tracked by adopted PR #656 above; ported. |
| [#657](https://github.com/miuuyy/codex-chatgpt-web/issues/657) | open; P3/cross-platform | adopt-linked | Tracked by adopted PR #658 above; ported. |
| [#659](https://github.com/miuuyy/codex-chatgpt-web/issues/659) | open; P2/Windows | defer | Installer fails on a GitHub API rate limit (403) and retries too quickly; Windows-relevant and a plausible adopt candidate, but needs a bounded backoff design before porting — not a minimal, isolated diff yet. |
| [#660](https://github.com/miuuyy/codex-chatgpt-web/issues/660) | closed, `not_planned`; P1/cross-platform | reject | Declined upstream (`fix: not-planned`). |
| [#661](https://github.com/miuuyy/codex-chatgpt-web/issues/661) | open; P1/Windows | monitor | `v6.0.0`-specific Temporary Chat composer/session-detection timeout; specific to the deferred `6.0.0` base, no isolated cause yet. |
| [#662](https://github.com/miuuyy/codex-chatgpt-web/issues/662) | open; P1/Windows | monitor | `launcher:browser-smoke` "ChatGPT web login is expired" error; Windows-relevant, no isolated cause or regression yet. |

### Late-arriving items during this review: PR #664, issues #663/#665–#667

Five more items appeared upstream while this review was in progress; `main` and the branch inventory
did not move again. Reviewed read-only, same pass:

| Item | State / labels | Decision | Windows applicability and rationale |
| --- | --- | --- | --- |
| [#663](https://github.com/miuuyy/codex-chatgpt-web/issues/663) | open; `bug`, no body | reject | No reproduction evidence. |
| [#664](https://github.com/miuuyy/codex-chatgpt-web/pull/664) | open, draft, `UNSTABLE`, `39dbceaee47f8821a5df0bc06a9785bb1b9e9cfc` | defer | Directly Windows-relevant: adapts browser-worker selectors (composer, reasoning picker, submit button, conversation markup) to ChatGPT's September 24 interface change, addressing the same DOM-drift class as the adopted #538 selector fix. Draft, no reviews/checks, 9 files/337 additions — too large and unstable to port this round without upstream stabilization. Re-review once it leaves draft with green checks, or if this fork's own browser-worker smoke test reproduces the composer/send failure independently. Head advanced during the review from `cdc3d980` to `39dbceae` (one commit, "upload attachments through the current ChatGPT composer", +62/-56 in `browser-worker.ts` and its contract test); still draft and `UNSTABLE`, so the decision is unchanged. |
| [#665](https://github.com/miuuyy/codex-chatgpt-web/issues/665) | open; `bug`, no label | reject | Linux x64-only Google-login smoke-test failure. |
| [#666](https://github.com/miuuyy/codex-chatgpt-web/issues/666) | open; no label | monitor | Documentation/clarification request about GPT-6 (Web) model and effort coverage, not a defect. |
| [#667](https://github.com/miuuyy/codex-chatgpt-web/issues/667) | open; no label | defer | Root-caused by the same ChatGPT DOM change as #664 above; tracked by that open draft PR. |

### One more late-arriving issue: #668

| Item | State / labels | Decision | Windows applicability and rationale |
| --- | --- | --- | --- |
| [#668](https://github.com/miuuyy/codex-chatgpt-web/issues/668) | open; `bug`, Windows 10, `v6.0.0` | defer | Same "login is expired or new chat surface unavailable" symptom class as #662 (monitor) and #667 (defer); on `v6.0.0`, which this fork has not adopted. Tracked alongside #667 by draft PR #664 above pending its stabilization. |

Advance the reviewed ledger to `main` `757942251222ee0f71953c35636679c6d92dd636`, PR #664 at
`39dbceaee47f8821a5df0bc06a9785bb1b9e9cfc`, non-PR issue #668, and branch inventory `main` only
(the `6.0.0` branch was merged and removed). Neither axis is a merge target.

## 2026-10-29 current review: v6.1.14-v6.1.17

The historical inventories above remain immutable. The current four-axis ledger is main and
sole branch `main` at `860fa576eb47d9e20d7d8289235bfea94392d2fd`, latest PR
[#934](https://github.com/miuuyy/codex-chatgpt-web/pull/934) at
`891e7b752f7e78401fdc2d1b0c3334644a44008f`, and latest non-PR issue
[#933](https://github.com/miuuyy/codex-chatgpt-web/issues/933).

[DECISIONS.md](DECISIONS.md#2026-10-29-upstream-review-6114-6117-912-934) records all
38 comparison commits, seven new PR heads, 14 new issues, two API-404 gaps, four releases,
and explicit deferral/rejection reasons with reconsideration conditions. The candidate baseline
passed the strict four-axis check before tracked promotion. Reviewed does not mean adopted:
fork source remains 6.1.13; public Windows installer/updater remains 5.0.6. Neither release
notes nor source checks establish signed-in UI, MCP or packaged Windows acceptance.

## 2026-11-03: #935–#959 and workspace branch

Main remains `860fa576eb47d9e20d7d8289235bfea94392d2fd`. Read-only review covers every number
#935–#959 (including API 404 gaps #937/#943/#946), all twelve PR source/test patches, #957's
follow-up, and both commits in `fix/current-workspace-roots@adabeb16abad149f64546b45e8ef88aa4c917f56`.
The [per-item decisions](DECISIONS.md#2026-11-03-upstream-review-935959-and-current-workspace-roots)
record exact heads, local file/line evidence and concrete reconsideration conditions. #952 and
#953 are independently ported with red/green tests; the branch's Vite fix is already in the fork.
Workspace authority, image retention/MCP, account-tier limits and other coupled changes remain deferred.
Latest PR #959/head `e1b3c7e8cd3a40d4063f196a4e42568649d42e6e`, latest issue #957 and both
branch heads are reviewed history, not adoption of their code. No upstream writes occurred.

## 2026-11-04: #960–#963

Only the non-PR issue axis moved. Main, latest PR #959/head `e1b3c7e8cd3a40d4063f196a4e42568649d42e6e`
and both branch heads are unchanged. Read-only review of every number #960–#963; #960 and #962 return
API 404. Both Windows reports (#961, #963) are deferred for diagnosis; no source patch exists. See the
[per-item decisions](DECISIONS.md#2026-11-04-upstream-review-960963). No upstream writes occurred.

## 2026-11-05: #964–#965

Main and both branch heads are unchanged. Latest PR #964 (closed, unmerged; head
`445aa23bba01beba631453af022aa44c623e2e85`) and issue #965 were reviewed read-only and deferred;
see the [per-item decisions](DECISIONS.md#2026-11-05-upstream-review-964965). No upstream writes occurred.
