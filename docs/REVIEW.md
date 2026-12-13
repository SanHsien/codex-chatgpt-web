# Review evidence

Review the exact proposed SHA and record evidence for:

- diff and scope: only intended files; no lockfile, product, credential, generated-report, or
  absolute-path changes;
- security and privacy: no browser profile, cookie, token, account claim, or broadened workflow
  permission; canonical gates use only authenticated read-only GitHub and package-registry access,
  never ChatGPT account activity;
- upstream: all four strict baseline axes are current, or the documented decision explains attention;
- dependencies: both workspaces have passing audits and every lagging package is either deferred
  within a declared exact-version or numeric-prefix bound with an honest reason, or surfaced for action;
- verification: focused tests, canonical gate, and `git diff --check` are tied to the reviewed SHA.

Do not claim browser, MCP, account, live-model, or packaged-release acceptance from source tests.

## 2026-12-13 cold launcher startup

Fixed in `862b3c4` (2026-12-13). The v6.1.17 candidate's first launch on a clean
Windows 11 guest hit the 10-second local idle-document deadline. The launcher's
Retry opened onboarding. Initial launcher startup now allows 30 seconds for the
first embedded view to commit. Turn tabs and renderer recovery retain their
existing deadline. A regression simulating a 15-second commit failed before the
fix. The browser-host and runtime-host suites passed all 200 tests afterward.
Packaged Windows retest is pending.

## 2026-12-13 v6.1.17 MCP credential status

Fixed in `428fcb8` (2026-12-13). The hidden browser exposed a duplicate
Open ChatGPT action, making background Windows control ambiguous. The
empty state keeps its Open or Sign in action. The toolbar keeps Hide
while ChatGPT is visible. The regression failed before the fix and all
94 focused launcher tests and the renderer build passed afterward.

Fixed in `315de01` (2026-12-13). The launcher settings switches had no
accessible names. Windows background automation could read the labels but
could not distinguish the Temporary Chat switch from other switches.
The switches now expose their translated labels. The regression failed
before the fix. All 94 renderer and runtime-host tests and type checking
passed after the fix. The packaged Windows accessibility check is pending.

Fixed in `67cbf8a` (2026-12-13). Reopening the MCP wizard could show blank
credential fields after a successful Full setup. The parent renderer kept
the credential status from launcher startup. The wizard now reads saved
credential status for the selected interaction mode when it opens. An
unconfigured Zero Risk profile still asks for its own credentials.
The regression reproduced the stale renderer state before the fix. Afterward,
94 renderer and runtime-host tests passed, as did type checking and the
renderer build. Packaged Full and Zero Risk account verification is pending.

The strict dependency gate also surfaced a new Chromium BiDi build on the
same version line. Commit `5583aaa` (2026-12-13) advances the exact pin to
`161.0.8216-0`. The Playwright BiDi import compatibility test passed.

## 2026-12-12 v6.1.17 model selection and cancellation

Fixed in `84e5e58` (2026-12-12). The published v6.1.16 browser smoke could
not verify the GPT-5.6 model picker. Model selection now accepts the renamed
GPT-5.6 row, can expand a uniquely identified collapsed model group, and
still verifies the selected family and effort before Send.

The v6.1.16 launcher could leave Home busy after the last turn tab closed
and could cut off a cancelled stream before the terminal event reached Codex.
The launcher now derives Home readiness from active turns, preserves cancelled
trace identities against replay, and allows the terminal stream to drain before
aborting any remaining HTTP work. This also applies to the launcher quit path.

The focused Edge picker, lifecycle and launcher browser-host suites passed
13, 62 and 139 tests respectively. Two lifecycle tests were skipped by the
suite. TypeScript checking passed. Account-bound streaming, cancellation and
quit still require the packaged Windows acceptance run.

Fixed in `2bcfd99` (2026-12-12). The first packaged v6.1.17 candidate still
failed model selection when the live Traditional Chinese picker combined
the GPT-5.6 title with a retirement notice in a single accessible name.
The corrected selector matches the visible model title in that row. On
Windows 11, the rebuilt browser helper used the same isolated signed-in
launcher and returned the expected browser smoke marker at High effort.
The next packaged candidate still needs its own smoke run.

The legacy launcher cannot update beyond its compiled version pin. The
standalone PowerShell updater now accepts a local x64 installer and its
reviewed SHA-256, then uses the existing per-user NSIS install and relaunch
path. Windows PowerShell 5.1 rejected both an incorrect digest and an
update while a launcher was running. The fixture migration workflow tests
v5.0.6 and the previously published v6.1.16. Live login and MCP credential
preservation remain part of the release gate.

The Windows CI artifact passed clean NSIS install and embedded runtime smoke.
The standalone updater preserved the four fixture state classes on both
legacy versions. Windows 11 testing of that exact package still failed:
the launcher browser smoke accepted Send and timed out, and the native turn
disconnected before the final message. The native diagnostic showed mounted
assistant content but no binding to the submitted turn. Commit `17dd9f8`
adds counts and boolean ownership evidence at that failure boundary. Authenticated
streaming, compaction, and the remaining account-bound release checks are open.

Fixed in `42fb4ac` (2026-12-12). A source rerun showed one mounted assistant
and one user that failed full-text identity matching after rendering. Automatic
inline Browser-only sends now carry a separate per-send marker that conveys
no tool authority. The existing ownership rule requires it to be visible,
unique, and absent from the recorded baseline. The isolated native Codex
turn received streaming commentary and its expected final answer with the
rebuilt helper. The focused Edge marker fixture and 213 source regressions
passed. The candidate installer still needs live verification of this change.

## 2026-12-11 Windows candidate dependency refresh

The first trial of Playwright 1.66.0 failed the BiDi import check against
chromium-bidi 12.1.0. Playwright now imports the Chromium-generated layout.
Pairing it with chromium-bidi 161.0.8214-0 resolved those imports. One run of
the focused Windows fixtures, including offline Edge model selection, ended
with 46 passing tests and one skip. The same run covered Domino 2.3.0 and
fflate 0.8.4. Electron 45.7.0 reports embedded Node 24.23.0, so the launcher
type definitions stay on the Node 24 line at 24.19.5.

The earlier PR revision `c6e10de` passed clean Windows CI, including the
installer smoke. Its local EXE contained cross-spawn 7.1.2; neither its
standalone runtime nor its launcher archive contained glob. Electron Builder
26.18.0 still selects the legacy build-only glob node. Its single-advisory
exception was re-reviewed with the same bound and now expires on 2026-12-20
(Taipei). This candidate still requires authenticated acceptance.

The local canonical run found one fixture failure after passing both strict
checks. The intentional client timeout reset its loopback HTTP request and
the fixture had no reset handler. Fixed in afde799 (2026-12-11). The launcher
browser-host suite then passed all 21 tests. Product timeout behavior and
the deadline assertion stay the same.

## 2026-12-06 Windows release dependency review

Fixed in `4ca67a7` (2026-12-06). The public v6.1.16 installer contains
`cross-spawn@7.0.6`; its release workflow stopped at the root audit before the
package and publish jobs. Both workspaces now lock 7.1.2. The launcher build
also locks minimatch 11.0.10 and tar 8.1.3 for additional advisories found in the
same review. Package metadata and the runtime agree on candidate 6.1.17.

The root audit reports no findings. The launcher audit reports one exact
build-time glob 7.2.3 exception, expiring on 2026-12-13 (Taipei). The NSIS
packaging call supplies explicit file streams to ASAR. The lock does not put
glob in the product runtime or launcher production dependencies. Keep the
exception limited to the recorded node and advisory.

The canonical gate reached and stopped on the strict upstream check. The
independent freshness check surfaced new dependency versions for review.
The published v6.1.16 remains the previous release for 6.1.17 acceptance.
GitHub no longer serves the fork's v5.0.6 release or tag, while the legacy
installer and updater pin remains v5.0.6.

## 2026-11-27 hidden history in long Web prompts (fork 6.1.16)

Fixed in `2dfa41b` (2026-11-27). Repeated Windows failures ended after Send with a mounted assistant response. A preserved page contained three raw token occurrences and one visible token in the final bridge contract. The prior ownership predicate rejected this shape. The new predicate recognized that same page without submitting another turn or reading browser storage. It still rejects a duplicate current token, visible foreign tokens, foreign tokens inside the contract, and an untrusted nonterminal contract.

The focused Chrome and server suites ran 101 passing tests. Type checking passed. The canonical gate reached the strict upstream issue check (#1015 reviewed, #1020 observed), so no full-gate pass is recorded. An installed signed-in end-to-end test remains a separate acceptance step.

### 2026-11-28 stable-release validation progress

- GitHub Windows CI for `ba5d51e` passed the packaged clean-runner install and embedded runtime smoke. The full local maintenance gate passed at `3b82d5e`, including upstream, dependency, and relocatable runtime checks.
- Windows 11 build 26300, fork-local 6.1.16. The signed-in, isolated DEV profile completed a Browser-only turn and a separate Temporary Chat on GPT-6.2 Sol Instant. The ordinary-chat smoke crossed the 32,000-token threshold with one synthetic fill, recorded one compaction, then returned the expected continuation marker. The DEV ordinary-chat preference was restored. The earlier automatic 5.6 route failed before Send and remains outside the successful model evidence.
- For item 4, a signed-in Browser-only turn on GPT-6.2 Sol delivered a nonempty commentary event to the DEV CLI before the final answer arrived in a later stdout read. The final matched `STREAMCOMPLETE` and the CLI exited 0. The optional requested progress marker was absent from the commentary.
- For the first-run portion of item 7, the installed 6.1.16 launcher rendered onboarding in a clean, isolated Windows profile with separate launcher, runtime, and Codex directories. The interaction picker displayed both With Automation and Zero Risk, selected With Automation by default, and let the test select Zero Risk. This check stopped before committing the choice. The Zero Risk route, signed-in turns, and compaction still need end-to-end evidence.
- The installed Full bridge recorded three completed browser turns with successful tool receipts. For item 5, the production Activity log recorded `mcp.verification_requested`, then `connector.verified` for `Codex Native2` 16 seconds later. The current Automatic-mode launcher state also records successful MCP setup. The installed account does not expose Pro. The active model catalog overlay preserves all 28 native rows and contains nine distinct Web rows without duplicate effort entries.
- For item 3, a fresh process using the installed native Codex CLI (0.171.0-alpha.13.2) loaded the active catalog through an isolated configuration. The native `model/list` picker endpoint returned all six visible Web entries with the expected unique effort choices and all 19 visible native entries. After the owner restarted Codex, the actual Windows desktop model menu exposed the same six Web names exactly once and all 19 native names through its accessibility tree. This inspection opened and closed the picker without selecting a model. The separate Web-effort submenus were not opened, and the launcher's own restart indicator still reported that catalog verification was pending.
- The 6.1.15-to-6.1.16 manual upgrade retained a working bridge. The stable gate still requires the previous public-version upgrade, Zero Risk, live cancellation and restart, and Voice route restoration evidence. No release tag has been issued.
- For the close-tab part of item 8, one isolated DEV turn reached the launcher's submitted ChatGPT activity stage. Closing that exact tab recorded `browser.tab_closed` as `aborted`. The DEV CLI surfaced a cancellation error and exited 1. The terminal log classified the turn as `failed`; the launcher had no running tab and recorded one turn start and no replacement during the observation window. The production launcher cancellation action still needs a separate test.
- For the browser and session portion of item 9, the installed DEV launcher quit through its normal window-close path during one submitted turn. The DEV CLI returned a cancellation error and exited 1. After relaunch, a new process reported the existing ChatGPT session authenticated and zero running tabs. The browser descriptor was unavailable during the initial 36-second observation and became ready on the same process afterward. The original keep-running preference was restored. The DEV harness does not install a native Codex route, so route validation remains open.
- The v5.0.6 tag's updater source supplies its own reviewed v5.0.6 release metadata and rejects other versions. The current candidate also retains the v5.0.6 pin. The published release has no Windows launcher installer EXE, although its PowerShell script requests one. The downloaded public ZIP matched the published SHA-256 and contains the CLI runtime, with no launcher installer or launcher executable. Publishing 6.1.16 alone cannot exercise item 11. The state-preserving upgrade from a v5.0.6 launcher installation is still unverified.

## 2026-11-26 detached-turn ownership redesign (fork 6.1.15)

Working tree only, **uncommitted by explicit task instruction**; fix commit hash: none.
No push, login, model call or release validation. Replaces the earlier round-by-round
notes; design and limits are in
[DECISIONS](DECISIONS.md#2026-11-25-fork-local-detached-turn-root-cause-963).

Review findings that drove it: (HIGH) a history turn remounted after the baseline could become
the "accepted" anchor and have its old answer bound when our own user was briefly unmounted;
(HIGH) `acceptedUserIdentity` was set from any single new user, so remounted history could abort
our turn or own the answer; (MEDIUM) a multi-condition `pendingHistory`, two anchor notions and
a shared 5 s budget. All three are removed by `ownerOf`/`resolve` rather than patched.

Second review (same round, all fixed): (1) HIGH the old "any new assistant binds / acknowledges"
path survived when no non-baseline `group:user:` existed; it is removed, so a remounted answer
(or several, previously a false "N new conversation turns" abort) is neither bound nor evidence.
(2) MEDIUM acknowledgement returned undefined when a long prompt's tail was collapsed and Stop was
not visible, which the compaction retry paths read as "not sent" (composer reset, prompt re-sent);
a new answer paired with a not-conclusively-foreign new user now acknowledges, and an unproven
non-baseline turn is reported as `uncertain`, on which the retry paths refuse to reset or re-attach.
(3) MEDIUM-LOW token-less text candidates must follow the last mounted baseline user, and without a
mounted baseline user only a previously proven key can own. (4) MEDIUM only the last four
non-baseline users after the last baseline user are probed per poll.

Sixth review, also fixed: (1) HIGH the token-less proof from expanding a truncated message was
dropped by a one-user ownership check that ignored the baseline anchor; it is now decided on the real
observation. (2) Legacy non-`group:` layouts regressed; they keep the base behavior (layout split in
DECISIONS). (3) Remounted history pairs counted as Send acknowledgement; the paired user must now be
a probed candidate after the last mounted baseline user. (4) Retry paths failed on remounted history;
only a non-baseline user after that anchor is "uncertain".

Evidence (offline, installed Edge for DOM cases; not signed-in acceptance):

- Browser-free tests, default CI. `tests/turn-ownership.test.ts` (36 cases; 5 new for the second
  review: token-less anchor, candidate before a baseline user, bounded probe targets, lone remounted
  answer is never evidence, paired answer vs foreign history) plus real-worker contract tests over a
  mocked DOM state in `tests/browser-worker-contract.test.ts`: `a remounted old answer is neither
  acknowledged nor bound as ours`, `an unproven new user is uncertain, never 'not sent', so a
  compaction retry cannot resend` (real `attachPromptWithCompactionRetry`: 1 attempt, 0 resets),
  `a new answer paired with a new user whose tail is collapsed acknowledges Send`, and `owner proof
  reads at most a few users per poll`. The round-5 code (legacy bind path, unbounded probe, no
  `uncertain`) cannot satisfy them by construction; the round-5 tree was not kept to re-run them red.
- Sixth-review tests (default CI): in `tests/browser-worker-contract.test.ts` `token-less ownership proven
  by expanding a truncated message keeps the baseline anchor and binds` (reconcile and first binding),
  `legacy turn ids keep the original acknowledgement and binding; group ids use ownership rules`, `remounted
  history before the last baseline user never fails a compaction retry; a user after it does`; in
  `tests/turn-ownership.test.ts` `remounted history pairs before the last baseline user are neither evidence
  nor uncertainty` and `a pair outside the probed last users is not acknowledgement`. The base tests for
  `chatGptNewTurnIdentity`, `chatGptReboundTurnIdentity` and `chatGptSubmissionEvidence` are restored.
  Mutation check: reinstating the old one-user transfer fails the first of these.
- Edge DOM: `tests/turn-ownership.test.ts tests/browser-detached-round2.test.ts
  tests/browser-turn-binding.test.ts tests/multipart-history.test.ts tests/browser-worker-contract.test.ts`,
  267 pass, 0 fail (unit 38, contract 167, DOM 62).
  Owner-less shell groups are no longer bound at first binding, so DOM tests start detached bindings
  from a shell (`shellBinding`), the Send test is acknowledged by a visible Stop, the multipart tests
  keep a mounted baseline user as the token-less anchor, and a lone Activity fallback group now waits.
  Earlier adaptations stand: token-less cases need the exact text as last user; removed pinned internals
  (`chatGptNewTurnIdentity`, `chatGptSubmissionEvidence`, `chatGptReboundTurnIdentity`,
  `acceptedTurnIdentities`, `userMessageMatchesSubmission`, now `tests/ownership-probe.ts`). Tests use
  `.catch` rather than Bun's `expect().rejects` for multi-round-trip Playwright paths (it starves the
  browser pipe). A wider sweep of every DOM-env file earlier showed `composer-insert` "a selected
  connector never appends…" timing out identically on the untouched base commit, and load-dependent
  5 s/20 s timeouts in `browser-live-progress` and `delivery-timeout` that pass alone.
- `bunx tsc --noEmit` and `git diff --check`: exit 0. `bun run verify` (no Edge variable, so DOM
  cases skip there): exit 0; root 1,225 pass, 148 skip, 0 fail (1,373 tests, 97 files), launcher 439 pass, 1 skip, 0 fail (440 tests), both typechecks/audits, builds, notices and `RELOCATABLE_RUNTIME_SMOKE_OK`. Independent offline verification, not the canonical Full gate
  or account/release acceptance.

## 2026-11-24 gate refused to run on the machine's Bun

Fixed in `45a296a` (2026-11-24). `tools/dev_check.ps1` threw `Bun 1.4.2 is required; found '1.4.5'`
because the machine runs the WinGet Bun 1.4.5 and every pin said 1.4.2; the pin has no recorded reason, so
all pins moved to 1.4.5 together (see DECISIONS "2026-11-24 Bun pin"). Behind it sat a real checker defect
first recorded under 2026-11-03 external gate changes: `check-dependency-freshness.ts` ran
`bun outdated --json`, which 1.4.2 ignored and 1.4.4+ rejects. It now runs `bun outdated` and
`tests/dependency-freshness.test.ts` pins that. `check-version.ts` now fails when any Bun pin drifts.
Upstream review `8e9fac0..fc701f6` and the two ports are in `a63651d`. Full
`pwsh -NoProfile -File tools/dev_check.ps1` with Bun 1.4.5: exit 0, root suite 1179 pass / 0 fail,
launcher 439 pass / 0 fail, strict upstream and dependency checks current. Not covered: packaged installer
smoke (CI only), and any signed-in ChatGPT picker check for the #1007 port.

## 2026-11-22 hidden-window turn tabs miss the idle bootstrap

Fixed in `8c522fd` (2026-11-22), which adds `configureBrowserProcessSwitches`; comment clarified in `8e72cb4` (2026-11-23). With the
launcher window hidden to the tray, every new turn tab failed with
`Browser idle document did not commit within 10000ms` (launcher.jsonl 13:12-13:50 UTC,
12 failures; also 06:50-07:53 UTC). Not a regression from the v6.1.19 ports: a standalone
Electron probe on the same host reproduced it on Electron 45.4.1, 45.3.1 and 43.7.0 with a
hidden window (no renderer committed within 15 s), while a shown window committed in about
0.1 s. `--disable-renderer-backgrounding` made the hidden case commit in 0.3-2.3 s
(6 of 6 runs); without it 13 of 14 hidden runs took 10 s or more. Host load is the trigger,
background renderer priority the mechanism. Packaged-launcher confirmation is pending.

## 2026-11-22 browser reply remount

Fixed in `f0a56dc` (2026-11-22). Local diagnostics recorded repeated turn identity
errors after Send had succeeded. A Windows Edge regression reproduced that
error when the submitted user message remounted before its assistant node.
The observer now waits under its existing deadline after verifying the
message's ownership. It does not resend the prompt or accept competing turns.

The focused Edge test failed before the fix and passed after it (30 assertions,
including cases that reject other or modified messages). The full check saw a
timeout in the unrelated Compatibility V1 route test; that test passed in
isolation. Live ChatGPT confirmation of this specific transition is pending.

## 2026-10-29 reviewed upstream ledger

Base HEAD: `8e31e86`. Scope: DECISIONS/UPSTREAM review registers, CHANGELOG, ROADMAP,
the four-axis baseline, this evidence note, the baseline literals in fork-contract tests and
the exact-version `chromium-bidi` deferral bound (registry latest moved to 159.0.8131-0 at
2026-10-29T15:45Z; decision unchanged).
The comparison covers 38 commits through `860fa576eb47d9e20d7d8289235bfea94392d2fd` (v6.1.17),
seven PRs and 14 non-PR issues; each decision and re-review condition is in
[DECISIONS.md](DECISIONS.md#2026-10-29-upstream-review-6114-6117-912-934).
No product source, manifest, lockfile, installer pin, workflow permission or account data changes.
The review made no upstream writes; upstream was read through the GitHub API and one local fetch.

Observed verification before the canonical gate:

- System Bun 1.4.4 failed bootstrap's required-version check (exit 1). A repository-local
  official Bun 1.4.2 baseline archive was verified against its release SHA-256 listing;
  only this process's PATH was adjusted, with no system installation change.
- `pwsh -NoProfile -File tools/bootstrap_dev.ps1`: exit 0;
  `BOOTSTRAP PASSED: Bun 1.4.2, both frozen lockfiles, and Electron runtime.`
- Old-ledger `bun run scripts/check-upstream-baseline.ts --strict`: exit 1, all axes attention (later, the `b618281` candidate also failed strict, on the main and branch axes only, once upstream reached `860fa57`).
  The proposed ledger passed that same strict command through UPSTREAM_BASELINE_PATH
  (exit 0, Status current, all four axes current) before tracked promotion.
- Existing-contract red check, `bun test tests/fork-contract.test.ts`, after changing the
  expected ledger but before changing the baseline: exit 1, 3 pass / 1 fail.
- Green check, `bun test tests/fork-contract.test.ts tests/upstream-baseline.test.ts`:
  exit 0, 11 pass / 0 fail, 176 assertions. This is a ledger-contract red/green check,
  not a product-bug regression; no product fix is included.

Full `pwsh -NoProfile -File tools/dev_check.ps1` output is retained locally in ignored
`.maintenance-reports/dev-check.log`; the delivery report records its observed exit and tail.
The gate must recheck live upstream, both workspace freshness/audits, all normal tests,
typechecks, renderer/runtime build, relocatable smoke and whitespace. A changing or
unavailable upstream axis remains a failure, never an assumed pass. This evidence covers
source maintenance only, not signed-in UI, MCP execution or installed-package acceptance.

Canonical gate result: exit 0. Core: 1,077 pass / 92 skip / 0 fail; launcher:
411 pass / 1 skip / 0 fail. Both audits were clean, strict upstream and dependency status
were current, typechecks and renderer/runtime builds passed. Final output:

```text
RELOCATABLE_RUNTIME_SMOKE_OK
DEV CHECK PASSED: Bun 1.4.2, fork contract, strict upstream/dependency checks, verify, and whitespace.
```

The gate was run on the ledger pointing at `860fa576eb47` (v6.1.17), after the earlier
`b618281` ledger went stale when upstream advanced; its counts matched the earlier run. Only
this verification-result text was appended after the gate; final whitespace and scope checks
were repeated. No product behavior changed.

## 2026-11-02 port of 7e6e1a0, 0a8f233, 89f0ead, b6043e0

Base HEAD: `147a062`. Acceptance covers the four ported upstream fixes together with the review
corrections: the six-position slider contract, the real-child ownership-persistence segment, the
Doctor integration no-mutation assertion, stream diagnostics stored as LF, and the corrected
decision register. Both lockfiles are unchanged; the roadmap port row remains open for the
decision-gated and dependent commits.

Observed with Bun 1.4.2 on Windows:

- `pwsh -NoProfile -File tools/bootstrap_dev.ps1`: exit 0; both frozen lockfiles and Electron ready.
- `bun test tests/browser-worker-contract.test.ts -t "effort slider ARIA state"` before the
  correction: exit 1, 0 pass / 1 fail; the old max=5 rejection received a valid slider state.
- Real-child red check: temporarily substituted only `launcher/electron/runtime-supervisor.cjs`
  with its HEAD bytes, ran `node --test --test-name-pattern="starts, health-checks, drains, and
  stops its daemon" launcher/tests/runtime-supervisor.test.cjs`, and restored the exact saved
  worktree bytes in a finally block. Exit 1: expected null daemon, received a live ChildProcess.
  With the ported implementation the same test passed: exit 0, 1 pass / 0 fail; the later full
  launcher test run also exercised the restored implementation and the child exit assertion.
- Set `CHATGPT_DOM_TEST_BROWSER` to the installed Microsoft Edge executable for the offline
  fixture run: `bun test tests/browser-turn-binding.test.ts tests/chatgpt-model-family-browser.test.ts
  tests/browser-worker-contract.test.ts tests/doctor-compaction.test.ts tests/stream-diagnostics.test.ts`.
  Exit 0, 187 pass / 0 fail / 0 skip, 1,119 assertions. This actually executed the new explicit-picker
  and rendered-token DOM cases. No historical red result is claimed for those DOM cases.
- `bun run test`: exit 0, 1,094 pass / 98 skip / 0 fail, 8,854 assertions
  (1,192 tests across 88 files, 150.57 seconds). DOM fixtures gated by the unset environment
  variable are skipped here; their separate Edge run above provides execution evidence.
- `bun run launcher:test`: exit 0, 415 pass / 1 skip / 0 fail (416 tests).
- `pwsh -NoProfile -File tools/dev_check.ps1 -Quick`: exit 0, 16 pass / 0 fail;
  `VERSION_SYNC_OK 6.1.13 bun@1.4.2`, typecheck and whitespace passed;
  `QUICK CHECK PASSED: Bun 1.4.2, focused fork tests, version, typecheck, and whitespace.`
- `pwsh -NoProfile -File tools/dev_check.ps1`: exit 1 at the strict upstream gate:
  `Upstream check requires attention: attention.` Observed PR #955, issue #956 and the additional
  `fix/current-workspace-roots` branch exceed the reviewed ledger. The gate stopped before
  dependency freshness/audits and verify, so this run makes no new minimatch audit claim and
  provides no Full completion evidence. These pre-existing maintenance items are outside this fix.

Local logs are ignored under `.maintenance-reports/fix-*.log`; a final worktree fingerprint is
retained there for the uncommitted inputs. Source/fixture tests do not prove signed-in ChatGPT,
MCP, model-service behavior or packaged-release acceptance.

## 2026-11-03 launcher minimatch security maintenance

Base HEAD: `1bbf072d0c913549fa2dea3d593cbd2cd25450ff`. Scope: launcher manifest/lockfile,
version-scoped minimatch override, advisory-specific audit policy and checker, freshness integration,
regressions and maintenance documentation. The root lockfile, product versions, installer pins,
Electron version and workflow permissions are unchanged. The required launcher lockfile delta is
limited to the scoped override, patched minimatch and its dependency graph (Bun lock format 3).

Observed with Bun 1.4.2 on Windows:

- Raw `bun run launcher:audit` before the fix: exit 1, GHSA-g3hv-75wg-m249 reported
  minimatch 10.2.6, 3.1.5, 9.0.9 and 5.1.9; dependency parents were confirmed from `bun pm why`
  and the lockfile.
- Red regression: `node --test launcher/tests/minimatch-compatibility.test.cjs`, exit 1,
  1 pass / 1 fail. Legacy archive/filter behavior passed; modern consumers failed the missing
  reviewed override assertion. No changing package version is hardcoded in the assertions.
- Same regression after override/install: exit 0, 2 pass / 0 fail. Real ASAR creation/extraction
  (with unpack pattern), FileMatcher, filelist, glob and dir-compare were exercised.
- A regular Bun install left old nested minimatch artifacts in this existing node_modules tree;
  the consumer regression detected them. `bun install --cwd launcher --force --frozen-lockfile`
  refreshed the installed tree (exit 0); this step does not modify the generated lockfile.
- `pwsh -NoProfile -File tools/bootstrap_dev.ps1`: exit 0;
  `BOOTSTRAP PASSED: Bun 1.4.2, both frozen lockfiles, and Electron runtime.`
- `bun run launcher:audit`: exit 0; explicitly reports the three deferred legacy lock nodes,
  revisit 2026-11-17, and ends `LAUNCHER_AUDIT_OK`. Raw Bun audit is still executed; remaining
  findings are accepted only through the checked policy, not reported as zero vulnerabilities.
- `bun test tests/launcher-audit.test.ts tests/dependency-freshness.test.ts`: exit 0,
  11 pass / 0 fail, 53 assertions. Covers expiry, future/malformed/duplicate policies,
  unknown advisories, changed range/severity/nodes/versions, process/parse errors and honest
  `deferred` reporting in freshness.
- `pwsh -NoProfile -File tools/dev_check.ps1 -Quick`: exit 0, 18 pass / 0 fail, 201 assertions;
  `VERSION_SYNC_OK 6.1.13 bun@1.4.2`; ends
  `QUICK CHECK PASSED: Bun 1.4.2, focused fork tests, version, typecheck, and whitespace.`
- `pwsh -NoProfile -File tools/dev_check.ps1`: exit 1 at strict upstream tracking;
  `Upstream check requires attention: attention.` Observed PR #958, issue #957 and branch
  `fix/current-workspace-roots` exceed the reviewed ledger. This is outside minimatch maintenance;
  the gate stopped before freshness/verify and produced no Full completion evidence.
- Independent `bun run check:dependencies`: exit 1, `Dependency freshness requires attention: attention.`
  Existing exact latest bounds are exceeded by chromium-bidi 159.0.8138-0, motion 14.9.0,
  @vitejs/plugin-react 6.2.1 and Electron 45.2.1. Root audit is clean; launcher audit is explicitly
  `deferred`. No unrelated deferral bounds were silently renewed.
- The `bun run verify` test stages passed: root 1,100 pass / 98 skip / 0 fail,
  8,889 assertions (1,198 tests across 89 files); launcher 417 pass / 1 skip / 0 fail
  (418 tests). Both typechecks, renderer/runtime builds and third-party notices generation passed.
  The final Quick and focused runs also cover freshness's explicit deferred-status presentation.
- `bun run verify`: exit 0, ending `RELOCATABLE_RUNTIME_SMOKE_OK`. This includes relocated
  runtime startup, HTTP/lifecycle checks and graceful shutdown, without browser/account activity.

Ignored local logs use `.maintenance-reports/minimatch-*.log`. This work makes no signed-in UI,
MCP, live-model or Windows installer acceptance claim. The new roadmap follow-up is a plan for
re-review; the original unrelated port row stays open, and the completed security fix had no row
to remove. The audit checker reads the revisit deadline directly from the policy file.

## 2026-11-03 dependency rereview

Base HEAD: `545cd44a5159a83878182fe7a7ee9e58426dea82`. Scope: Electron launcher pin/lock,
exact freshness policy, the Playwright/BiDi import regression, CHANGELOG, DECISIONS and ROADMAP.
Root manifest/lockfile, Bun 1.4.2, app version 6.1.13, public installer pin v5.0.6 and the
minimatch security exception/deadline are unchanged. Decisions and re-review conditions:
[DECISIONS.md](DECISIONS.md#2026-11-03-dependency-rereview).

Observed on Windows x64 with Bun 1.4.2:

- `pwsh -NoProfile -File tools/bootstrap_dev.ps1`: exit 0;
  `BOOTSTRAP PASSED: Bun 1.4.2, both frozen lockfiles, and Electron runtime.`
  The installed Electron executable independently reports Electron 45.2.1, Node 24.22.1,
  Chromium 156.0.8078.75. Node 24 typings remain appropriate.
- `bun run check:dependencies` before changes: exit 1, four attention rows.
  After adoption/deferrals: exit 0, `Status: **current**`, no attention rows.
  Root audit is clean; launcher audit is explicitly `deferred` for three exact minimatch
  nodes under GHSA-g3hv-75wg-m249, with the existing 2026-11-17 deadline. This is not zero
  vulnerabilities. The verify run independently passed both audit commands.
- Red: trial-install chromium-bidi latest, then
  `bun test tests/chromium-bidi-compatibility.test.ts`: exit 1, 0 pass / 1 fail;
  `Cannot find module 'chromium-bidi/lib/cjs/bidiMapper/BidiMapper'`.
  Green: restore the original chromium-bidi dependency, then the same command: exit 0,
  1 pass / 0 fail, 3 assertions. No dependency version is hardcoded in the test.
  This guards a rejected upgrade's import compatibility; no product bug fix is claimed.
- `pwsh -NoProfile -File tools/dev_check.ps1`: exit 1. The focused contracts passed
  (18 pass / 0 fail), then strict upstream tracking reported
  `Upstream check requires attention: attention.` PR #958, issue #957, changed latest PR head
  and the extra `fix/current-workspace-roots` branch exceed the reviewed ledger. Main is current.
  This existing upstream-review requirement is outside dependency maintenance; the gate stops
  before freshness/verify and produces no successful Full completion record.
- Independent `bun run verify`: exit 0; root 1,101 pass / 98 skip / 0 fail, 8,892 assertions
  (1,199 tests across 90 files); launcher 417 pass / 1 skip / 0 fail (418 tests).
  Both typechecks, renderer/runtime builds and notices generation passed. Final output:
  `RELOCATABLE_RUNTIME_SMOKE_OK`.
- `bun run app:package`: exit 0; NSIS installer and blockmap built with Electron 45.2.1.
  Installer `codex-web-gpt-6.1.13-win-x64.exe` SHA-256:
  `e5b5e6a5cc83741d8c780c09b887c4b1daa34cd14b1f8418ab24f412b6b3930b`.
- First `bun run app:smoke`: exit 1, installer `/S /currentuser` timed out at 120 seconds
  (`ETIMEDOUT`) while verify was also running. No installation registry entry existed afterward.
  One isolated repeat of the same command, after verify completed, exited 0:
  `PACKAGED_LAUNCHER_SMOKE_OK win32/x64`. Timeouts were not increased. Resource contention is
  a hypothesis, not a confirmed cause. No third attempt was made.
- `git diff --check`: exit 0. Final relative-path input hashes and base SHA are retained in
  ignored `.maintenance-reports/dependency-worktree.json`; command logs share the
  `.maintenance-reports/dependency-` prefix.

The package smoke uses the existing current-user NSIS install path and leaves the installed
6.1.13 launcher in place; application/Codex/core data paths for the smoke are isolated and
cleaned by the runbook script. The smoke verifies packaged startup and the durable runtime,
not account login, ChatGPT/MCP/model calls, animation inspection or signed release acceptance.
Motion's visual condition remains deferred; the recurring roadmap row remains a future plan.

## 2026-11-03 navigation details and dependency version-line bounds

Base HEAD: `da1513e5d0625d0e052a1fc491a4d4d0163f10c0`. Scope: the two navigation guards,
their event fixtures and regressions, dependency-bound validation/matching and its tests,
the chromium-bidi 159-line deferral, maintenance guidance, changelog and roadmap.
Electron 45's installed declarations expose `details.url` and `details.isMainFrame` for both
`will-navigate` and `will-redirect`; the guards no longer depend on deprecated positional fields.
Renderer tests execute the registered handlers with the real destination policy in both development
and packaged modes. Turn tests check main-frame authentication interception and subframe exclusion.
These are offline event fixtures, not browser, account, MCP or packaged-release acceptance.

Dependency entries declare exactly one of `latest` (unchanged exact equality) or `latestPrefix`
(whole numeric components, one to three). Only chromium-bidi changes to a version-line bound;
the existing Playwright layout rationale and re-review conditions remain in the policy. Tests use
synthetic versions to cover prereleases, build metadata, prefix collisions, crossing boundaries,
workspace/package isolation and rejected malformed/ambiguous bounds. The two finished roadmap
rows contain no unique revisit date; the separate minimatch deadline and recurring review row remain.

Observed with Bun 1.4.2 on Windows; logs use the ignored `.maintenance-reports/roadmap-` prefix:

- `bun test tests/dependency-freshness.test.ts`: before implementation, exit 1,
  7 pass / 2 fail (prefix-only entry rejected; ambiguous bounds accepted). After implementation,
  exit 0, 9 pass / 0 fail, 69 assertions.
- `node --test --test-name-pattern="guards read details" launcher/tests/browser-host.test.cjs
  launcher/tests/renderer-wiring.test.cjs`: before implementation, exit 1, 0 pass / 2 fail;
  main-frame authentication was not blocked and the allowed renderer destination was blocked.
- `node --test --test-name-pattern="guards read details|a turn sign-in redirect"
  launcher/tests/browser-host.test.cjs launcher/tests/renderer-wiring.test.cjs`: after implementation,
  exit 0, 3 pass / 0 fail. This also verifies the existing sign-out/session-probe behavior.
- `pwsh -NoProfile -File tools/bootstrap_dev.ps1`: exit 0;
  `BOOTSTRAP PASSED: Bun 1.4.2, both frozen lockfiles, and Electron runtime.`
- `pwsh -NoProfile -File tools/dev_check.ps1`: exit 1 after 20 focused tests passed;
  `Command failed (1): bun run scripts/check-upstream-baseline.ts --strict`.
  Main is current; PR #958, issue #957, the latest PR head and additional
  `fix/current-workspace-roots` branch exceed the reviewed ledger. The gate stops before
  freshness/verify and does not produce a successful Full completion record. Reviewing those
  upstream changes is outside the two roadmap items; the baseline is unchanged.
- Independent `bun run check:dependencies`: exit 0, `Status: **current**`;
  root audit clean, launcher audit explicitly deferred under the existing exact-node minimatch
  exception (`revisit` 2026-11-17). The chromium-bidi 159-line latest is deferred.
- Independent `bun run verify`: exit 0; root 1,103 pass / 98 skip / 0 fail
  (1,201 tests across 90 files); launcher 419 pass / 1 skip / 0 fail (420 tests).
  Both typechecks, renderer/runtime builds and notices generation passed. Final output:
  `RELOCATABLE_RUNTIME_SMOKE_OK`.
- `git diff --check`: exit 0. Both lockfiles are unchanged; modified files retain LF.
  Only verification-result documentation was appended after the gates; final whitespace and scope
  checks were repeated. Final input hashes and base SHA are retained in ignored
  `.maintenance-reports/roadmap-worktree.json`.

## 2026-11-03 delivery compaction and delayed finals

Base HEAD: `e27d403c7886ec85901c9836a02c25b4b3ac37a8`. Scope: shared browser worker,
adapter retry classification, prompt compaction/diagnostics, helper forwarding, their regressions,
CHANGELOG, troubleshooting, DECISIONS and ROADMAP. All three reviewed upstream fixes apply to
Windows. Model/effort rules, Windows path handling, both lockfiles, source version, Bun pin and
public installer pin are unchanged. The remaining port row stays open for the other deferred groups;
no unique revisit deadline is removed. ROADMAP's existing dependency-review plan covers freshness
outside declared bounds, including a latest version below a numeric prefix.

Observed on Windows with Bun 1.4.2 (command logs under ignored `.maintenance-reports/ports-`):

- Initial bootstrap exited 1 because the default executable was Bun 1.4.4. The official Bun 1.4.2
  Windows archive was extracted under the ignored report directory and prepended to the process
  PATH only. `pwsh -NoProfile -File tools/bootstrap_dev.ps1` then exited 0, ending
  `BOOTSTRAP PASSED: Bun 1.4.2, both frozen lockfiles, and Electron runtime.`
- Before source changes, the following regression command exited 1 (289 pass / 4 skip / 21 fail):
  `bun test tests/browser-live-progress.test.ts tests/browser-worker-contract.test.ts
  tests/chatgpt-web-usage.test.ts tests/launcher-helper-client.test.ts
  tests/multipart-compaction.test.ts tests/chatgpt-web-harness.test.ts`.
  Failures include the 125-second delayed final, premature idle verdict, missing diagnostics/helper
  forwarding, over-ceiling compaction and the pending-result retry guard.
- Added the duplicate-result case before retry-source changes:
  `bun test tests/chatgpt-web-harness.test.ts --test-name-pattern 'delivery timeout retries'`
  exited 1 (2 pass / 2 fail), rejecting the old pending/duplicate-result retry behavior.
- Initial source integration exposed an unported upstream serializer reference (309 pass / 4 skip /
  2 fail). Diagnostic counting was adapted to this fork's actual serializer; the unrelated rendering
  and compaction-continuation deferrals were not imported.
- `bun test tests/multipart-compaction-boundary.test.ts` with only the compaction-ceiling patch
  temporarily reversed exited 1 (0 pass / 2 fail); exact equality failed to trim. The original
  working bytes were restored in a `finally` block. Then
  `bun test tests/multipart-compaction-boundary.test.ts tests/multipart-compaction.test.ts
  tests/chatgpt-web-usage.test.ts` exited 0 (29 pass / 0 fail, 219 assertions). Boundary probes isolate
  tokenizer granularity; integration cases use actual serialized messages, attachments and token
  estimates. No dependency version is pinned in a test assertion.
- Offline Edge fixtures use `CHATGPT_DOM_TEST_BROWSER`: `bun test tests/delivery-timeout.test.ts`
  first passed the visible bound-alert exclusions (1 pass) but failed the ACK case (1 fail) after
  repeated `setContent` on one page yielded an absent snapshot. One diagnostic repeat reproduced it;
  the underlying observer failure was not established. Each ACK variant now owns a fresh page,
  and that isolated fixture passes; no product timeout
  was increased. `bun test tests/delivery-timeout.test.ts --test-name-pattern 'damaged staging'`
  against the original ACK error code/retryability exited 1, then the restored fix exited 0
  (1 pass / 0 fail, 11 assertions). Exact, truncated and wrong-context ACKs are exercised.
- `pwsh -NoProfile -File tools/dev_check.ps1`: exit 1 at strict upstream tracking, after focused
  contracts passed. Main remains at the reviewed SHA; PR #959, issue #957, the latest PR head and
  additional `fix/current-workspace-roots` branch exceed the ledger. Tail:
  `Command failed (1): bun run scripts/check-upstream-baseline.ts --strict`.
  No successful Full completion evidence is produced; the upstream ledger is unchanged.
- `npm run check:dependencies`: exit 1, `Dependency freshness requires attention: attention.`
  Registry latest chromium-bidi is `157.0.8103-39`, outside the declared `159` prefix. Root audit is
  clean; launcher audit is explicitly deferred for three exact minimatch nodes through 2026-11-17.
  This is neither zero vulnerabilities nor an automatic renewal of the dependency bound.

- Independent `bun run verify`: exit 0. Core: 1,131 pass / 100 skip / 0 fail, 9,189 assertions
  (1,231 tests across 93 files). Launcher: 419 pass / 1 skip / 0 fail (420 tests). Both typechecks,
  renderer/runtime builds and notices generation passed. Tail: `RELOCATABLE_RUNTIME_SMOKE_OK`.
  This final suite covers all updated non-DOM regression files, including pending/duplicate native
  results, delayed finals and context diagnostics. Environment-gated browser tests are accounted
  for separately above; skips are not claimed as runtime acceptance.
- `git diff --check`: exit 0, no output. The accumulated diff was self-reviewed; original line
  endings, both lockfiles and empty index are confirmed. Only verification-result documentation
  was added after verify; final whitespace and scope were checked again. Final relative-path
  input hashes, HEAD and command outcomes are retained in ignored
  `.maintenance-reports/ports-worktree.json`.

These tests do not establish signed-in ChatGPT, MCP service, live-model, or packaged-release
acceptance. Those remain subject to the existing TEST_PLAN and release runbooks. MCP ABI,
Temporary Chat defaults and the Full Access workspace group still require their original decisions.

## 2026-11-03 external gate changes

Base HEAD: `ece4d7c38c901d19da3bd737a290e4a63a7e30a9`. Scope: the exact chromium-bidi
latest deferral, four-axis upstream ledger, independent #952 JSON and #953 busy-status ports,
their regression tests and maintenance documentation. The [dependency decision](DECISIONS.md#2026-11-03-dependency-rereview)
and [per-item upstream register](DECISIONS.md#2026-11-03-upstream-review-935959-and-current-workspace-roots)
record package evidence, exact upstream heads, fork file/line evidence and reconsideration conditions.
Original author of the #952 and #953 ports: r83bksga8fc3 (upstream PRs #952, #953).

Read-only registry revalidation confirmed latest `157.0.8103-39`, published after the checked
159 release. `npm view chromium-bidi time --json` and `versions --json` still list 159;
exact metadata for both checked releases has no deprecated field, and time has no unpublished
record. `npm pack chromium-bidi@157.0.8103-39 --dry-run --json` lists 310 files and the
`out/Default/gen/src/bidiMapper/BidiMapper.js` mapper, with zero required `lib/cjs/bidiMapper`
or `lib/cjs/cdp` paths. This supports the exact deferral, not a claim about why the tag moved.
Read-only GitHub revalidation inspected #957's follow-up, #959's patch and both workspace-branch
commits. Workspace authority and the coupled account-tier/composer changes remain deferred;
the branch's Vite 6.4.5 lock node is already present. No upstream writes were made.

Observed Windows verification (logs under ignored `.maintenance-reports/resume-`):

- System Bun 1.4.4: `pwsh -NoProfile -File tools/bootstrap_dev.ps1` and
  `pwsh -NoProfile -File tools/dev_check.ps1` each exit 1,
  `Bun 1.4.2 is required; found '1.4.4'.` `bun run verify` exits 1 at check-version,
  `Expected Bun 1.4.2, received 1.4.4`; subsequent verify steps are not executed by that command.
  `npm run check:dependencies` exits 1 with `Status: **check-failure**`: both workspaces report
  `bun outdated has no --json flag`. This is a runtime/checker incompatibility (fixed in `45a296a`, 2026-11-24), not evidence
  that a dependency is outdated or vulnerable. The packageManager/engines pins remain unchanged.
- The existing repo-local official Bun 1.4.2 executable was selected only through the verification
  process PATH; the system installation was unchanged. With that executable,
  `pwsh -NoProfile -File tools/bootstrap_dev.ps1` exits 0,
  `BOOTSTRAP PASSED: Bun 1.4.2, both frozen lockfiles, and Electron runtime.`
- Red: with only `src/adapters/chatgpt-web/markdown.ts` and `browser-worker.ts` temporarily
  replaced by HEAD bytes, `bun test tests/chatgpt-web-markdown.test.ts tests/browser-response-dom.test.ts`
  exits 1, 46 pass / 7 fail. Failures cover strict JSON parsing, observed paragraph layout,
  lexical spelling, line breaks, streaming rewrite protection and busy accessibility announcements.
  The working source bytes were restored in a `finally` block and checked byte-for-byte.
- Green: `bun test tests/chatgpt-web-markdown.test.ts tests/browser-response-dom.test.ts
  tests/chromium-bidi-compatibility.test.ts` exits 0, 54 pass / 0 fail, 744 assertions.
  The busy-status case executes the production page callback using an offline DOM fixture;
  it requires no browser/account and retains real reasoning, commentary and final text.
  Compatibility assertions test installed import/layout properties, not a dependency version.

Source and installer versions, Windows packaging, model/effort rules, both lockfiles and the empty
index are preserved. These checks do not establish signed-in ChatGPT, MCP, live-model or packaged
release acceptance. The original roadmap port row and conditional re-review plans remain because
their separate acceptance conditions still apply; these external gate changes were not roadmap rows.

With Bun 1.4.2, `pwsh -NoProfile -File tools/dev_check.ps1` exits 0. The gate executes
the following checks sequentially and aborts on any nonzero child exit; each listed step exited 0:

| Command / gate step | Result / ending output |
| --- | --- |
| `bun test tests/fork-contract.test.ts tests/upstream-baseline.test.ts tests/dependency-freshness.test.ts` | 20 pass / 0 fail |
| `bun run scripts/check-upstream-baseline.ts --strict` | `Status: **current**`, all four axes current |
| `bun run scripts/check-dependency-freshness.ts --strict` | `Status: **current**`; exact chromium-bidi latest deferred; root audit clean, launcher security exceptions explicitly deferred |
| `bun run check-version` | Pinned Bun/source/release version contract passed |
| `bun run audit` | Root audit clean |
| `bun run launcher:audit` | Three exact minimatch nodes deferred under the existing exception, `revisit` 2026-11-17; not zero vulnerabilities |
| `bun run typecheck` | `tsc --noEmit`, no errors |
| `bun run test` | 1,140 pass / 100 skip / 0 fail; 1,240 tests across 93 files |
| `bun run launcher:typecheck` | `tsc --noEmit`, no errors |
| `bun run launcher:test` | 419 pass / 1 skip / 0 fail; 420 tests |
| `bun run --cwd launcher build:renderer` | Vite production build passed, 442 modules transformed |
| `bun run scripts/build-runtime-bundle.ts <scratch-runtime>` | Relocatable runtime built |
| `bun run scripts/generate-third-party-notices.ts <scratch-notices> --include-launcher` | Notices generated for 111 runtime packages |
| `bun run scripts/smoke-release.ts <scratch-runtime>` | `RELOCATABLE_RUNTIME_SMOKE_OK` |
| `git diff --check`, `git diff --cached --check`, `git show --check --format= HEAD` | No whitespace errors |

The enclosed `bun run verify` therefore exited 0 after all eleven verification steps.
Canonical tail: `DEV CHECK PASSED: Bun 1.4.2, fork contract, strict upstream/dependency checks,
verify, and whitespace.` The Full summary is local maintenance evidence; account/release
acceptance remains separate. No model quota was used.

No repository Markdown-link checker is configured in scripts or workflows. The local
`python .maintenance-reports/resume-check-links.py` checks every newly added Markdown local
target and heading fragment plus chromium-bidi's decision link: exit 0,
`NEW_LOCAL_LINKS: 8 checked, 0 broken`. In particular, both references to this section and
both DECISIONS heading fragments resolve. Verification-result text was added after the Full gate;
final link/whitespace checks and the complete diff review cover those documentation additions.
Relative input hashes and command outcomes are retained in ignored
`.maintenance-reports/resume-worktree.json`.

## 2026-11-03 opt-in Temporary Chat and MCP readiness

Base HEAD: `1be63e57449268b51dec32fd7bf598bceaeb9ea5`. Port `7c7c10e` (#918) with inverse
legacy preference migration, and `a738f04` (#893/#895) with installation/catalog separation.
Original author for both ports: vechen <147659719+miuuyy@users.noreply.github.com>.
The maintainer's dispatch resolves the former decision boundary: reject `ad9a611` default-on;
coordinate `53b6050` with the next installer version and one connector refresh; keep the Full Access
group deferred. See [DECISIONS](DECISIONS.md#2026-11-03-opt-in-temporary-chat-and-mcp-readiness).

Scope includes CLI/setup/provider/worker, both helper IPC paths, launcher runtime reads and state,
settings and Doctor, regressions, CHANGELOG and the English/Traditional Chinese documentation.
Legacy saved-chat false/true becomes Temporary Chat true/false. A stored file with neither key
becomes Temporary Chat: v5.0.6 (`git show v5.0.6:src/chatgpt-session.ts`, the `temporary-chat`
check) always opened Temporary Chat and wrote no chat-mode key, and no 6.x config or launcher-state
writer omits one (`saveConfig` only serializes `defaultConfig` or a parsed config; the state store
writes its full defaults), so absence in an existing file identifies v5.0.6. Only a brand-new
install with no file takes the saved-chat default. Regression tests pin a v5.0.6-shaped config and
state, explicit legacy and current values, and the new-install default in core and launcher.
An explicit new false takes precedence over legacy false. Reads normalize before UI synchronization;
subsequent persistence drops the legacy key. Existing CLI `--saved-chats` remains an alias for
`--ordinary-chats`. Retained Automatic and Zero Risk tabs retire on a privacy-preference change;
Zero Risk does not gain DOM access. Login, account inspection and smoke remain explicitly temporary.

Windows verification used the existing repo-local Bun 1.4.2 through process PATH only. Logs are
under ignored `.maintenance-reports/temporary-`; system Bun was not selected or modified.

- `pwsh -NoProfile -File tools/bootstrap_dev.ps1`: exit 0;
  `BOOTSTRAP PASSED: Bun 1.4.2, both frozen lockfiles, and Electron runtime.`
- Red before production edits: `bun test tests/runtime-layout.test.ts tests/cli.test.ts
  tests/browser-worker-contract.test.ts`: exit 1, 195 pass / 3 fail. Failures are inverse migration,
  missing connector guidance and Doctor catalog result separate from a healthy proxy.
- Red before production edits: `bun test launcher/tests/state.test.cjs
  launcher/tests/renderer-wiring.test.cjs`: exit 1, 40 pass / 2 fail. Legacy state migration is absent;
  installed integration remains blocked by unverified catalog. The behavioral renderer test also
  checks that incomplete installations stay blocked and connecting does not fabricate verification.
- `bun test launcher/tests/runtime-host.test.cjs --test-name-pattern 'runtime snapshots migrate'`:
  exit 1 before launcher snapshot normalization (0 pass / 1 fail).
- `bun test launcher/tests/browser-host.test.cjs --test-name-pattern 'Zero Risk new tabs'`:
  exit 1 against HEAD browser-host bytes; a `finally` block restored and byte-compared working bytes.
  The first runner attempt did not resolve its executable and is not counted as red evidence;
  the corrected absolute executable runner produced the failing test.
- `bun test tests/chatgpt-session.test.ts --test-name-pattern
  'login verification still|account inspection and smoke'`: exit 1 (0 pass / 2 fail) before making
  maintenance chat mode explicit; together with the Zero Risk case, the corrected production code
  passes `bun test tests/chatgpt-session.test.ts launcher/tests/browser-host.test.cjs
  --test-name-pattern 'login verification still|account inspection and smoke|Zero Risk new tabs'`:
  exit 0, 3 pass / 0 fail. No signed-in browser or live model was used.
- Focused green command: `bun test tests/runtime-layout.test.ts tests/cli.test.ts
  tests/browser-worker-contract.test.ts tests/chatgpt-session.test.ts tests/launcher-helper-client.test.ts
  tests/server-predictions.test.ts launcher/tests/state.test.cjs launcher/tests/renderer-wiring.test.cjs
  launcher/tests/localization.test.cjs launcher/tests/runtime-host.test.cjs launcher/tests/browser-host.test.cjs`:
  exit 0, 484 pass / 0 fail. It includes real helper subprocess IPC and transactional runtime rollback.
  The subsequent maintenance regression above adds two cases covered by the independent verify run.
- `pwsh -NoProfile -File tools/dev_check.ps1`: exit 0, `DEV CHECK PASSED: Bun 1.4.2, fork contract,
  strict upstream/dependency checks, verify, and whitespace.` Focused contracts: 22 pass / 0 fail;
  strict upstream tracking: all four axes current; dependency freshness current with chromium-bidi
  `159.0.8140-0` deferred by the version-line list below; core 1,148 pass / 100 skip / 0 fail;
  launcher 423 pass / 1 skip / 0 fail; runtime smoke `RELOCATABLE_RUNTIME_SMOKE_OK`.
  Root audit is clean; launcher retains the three exact minimatch security exceptions through
  2026-11-17.

ROADMAP keeps the remaining conditional ports and independently tracks account acceptance, the
next release's ABI work, dependency re-review and the existing machine-enforced security revisit.
No deadline-tracking row is removed. Source version, public installer pin, Bun pin, both lockfiles,
Windows packaging and model/effort constraints are preserved. These checks do not establish
signed-in ChatGPT, live MCP connector or packaged-release acceptance.

Independent `bun run verify`: exit 0, ending `RELOCATABLE_RUNTIME_SMOKE_OK`.
Core: 1,145 pass / 100 skip / 0 fail (1,245 tests, 9,434 assertions).
Launcher: 423 pass / 1 skip / 0 fail (424 tests). Both typechecks, renderer build (442 modules),
relocatable runtime build and notices for 111 runtime packages passed. Audit retains the existing
explicit minimatch deferral; skips are not live acceptance.

After that suite's source/test inputs were consumed, final review updated the remaining personalization
failure guidance to the new Settings label and strengthened preference fixtures. The isolated old-label
regression (`bun test tests/personalization-connector-preflight.test.ts --test-name-pattern
'absolute personalization deadline always'`) first exits 1 (0 pass / 1 fail).
The final affected-files command (`bun test tests/browser-worker-contract.test.ts
tests/personalization-connector-preflight.test.ts tests/server-predictions.test.ts
tests/chatgpt-session.test.ts tests/cli.test.ts tests/launcher-helper-client.test.ts
launcher/tests/browser-host.test.cjs launcher/tests/runtime-host.test.cjs`) reports 436 pass / 1 fail:
the saved multipart fixture still asserted the old polarity after its input was corrected to saved mode.
Correcting that fixture's assertion preserves the original saved-chat coverage, including unchanged
effort re-proof after a conversation URL appears. Only that failed case is rerun:
`bun test tests/browser-worker-contract.test.ts --test-name-pattern 'two-part saved chats'`
exits 0 (1 pass / 0 fail). `bun test tests/personalization-connector-preflight.test.ts` exits 0
(19 pass / 0 fail, 178 assertions), proving the final wording against production code.
The other 436 affected cases passed against those final production inputs. `bun run typecheck`
also exits 0 after the final fixture changes. The independent verify result above binds its earlier
inputs; these focused results cover the later wording and test refinements without repeating the
unchanged full suite or runtime smoke.

Final whitespace, original tracked-file line endings, local Markdown targets/fragments, empty index,
unchanged HEAD and both lockfiles were checked. Complete relative input hashes and command outcomes
are retained in ignored `.maintenance-reports/temporary-worktree.json`.

### Upgrade privacy: configurations with no chat-mode key

The only public release, v5.0.6, always opens `?temporary-chat=true`
(`git show v5.0.6:src/chatgpt-session.ts:169`) and its version 3 configuration has no chat-mode
key. Reading a missing key as saved chats would silently move an upgrading v5.0.6 user to ChatGPT
history. Writer audit: `saveConfig` is the only configuration writer; it serializes either
`defaultConfig()` or a `parseConfig()` result, and both always contain the key (tags `v6.0.0` through
`v6.1.13`, the adopted lineage, carry `useSavedChats` in both; upstream `v6.1.14` onward removed Temporary
Chat and writes neither key, which this fork has deferred and which would also map to the private
direction). The launcher state store writes its full defaults on every `update()`, which include the
key. So a stored file without either key is a v5.0.6 file, and the version field (3 for config, 1 for
state in both generations) cannot distinguish the generations.
`parseConfig`, `migrateChatPreferences` and the launcher state reader therefore map "stored, neither
key" to Temporary Chat, while `defaultConfig()` and a missing state file stay on saved chats.

Red before the change: `bun test tests/runtime-layout.test.ts`: 3 fail / 21 pass (the v5.0.6-shaped
config, the legacy/current matrix and the preference-survives-reload case read `false`);
`node --test tests/state.test.cjs tests/runtime-host.test.cjs`: 3 fail / 67 pass (the v5.0.6-shaped
launcher state, the state matrix and the runtime snapshot matrix). Green after: runtime-layout 24 pass /
0 fail; state and runtime-host 70 pass / 0 fail. Two existing fixtures that described a 6.x file without
the key now carry it explicitly (`persisted sidebar corruption ...` and the `launcherConfig` helper).
Tests pin: v5.0.6-shaped config and state become Temporary Chat in core and launcher, in Automatic and
Zero Risk provider configs and after re-saving; explicit legacy and current values are unchanged; a new
install (no file, or an unreadable or unversioned state file) stays on saved chats.

### chromium-bidi: both version lines deferred

npm latest alternated between the 157 and 159 lines (`159.0.8139-2`, then `157.0.8103-39`, then
`159.0.8140-0` at `2026-11-03T06:19:13.518Z`). `npm pack chromium-bidi@159.0.8140-0 --dry-run` lists
319 files with no `lib/cjs` entry, the same layout as `157.0.8103-39`, while installed Playwright
1.64.1 imports `chromium-bidi/lib/cjs/bidiMapper/BidiMapper` and `chromium-bidi/lib/cjs/cdp/CdpConnection`.
The deferral is now `latestPrefix: ["157", "159"]`; the checker accepts a prefix or a non-empty list of
unique prefixes (fail-closed on empty, duplicate, malformed or mixed-with-`latest` bounds). Red:
the new "several version lines" test failed (1 fail / 10 pass) before the checker change; green after:
`bun test tests/dependency-freshness.test.ts` 11 pass / 0 fail. `npm run check:dependencies` exits 0
with no attention rows. The assertions use synthetic fixture versions only.

## 2026-11-04 upstream #960–#963 and Electron 45.2.2

Base HEAD: `3f1cecf23a458e2670916b6c23a1412968c8af64`.

- Full `tools\dev_check.ps1`: exit 0, `DEV CHECK PASSED` (strict upstream and dependency gates
  current); root 1,158 pass / 100 skip / 0 fail; launcher 423 pass / 0 fail;
  `RELOCATABLE_RUNTIME_SMOKE_OK`. A first run failed one launcher test,
  `manual browser operations wait for the first measured surface` (1 ms polling against a 1 s
  deadline) while other sessions loaded the machine; it passed three isolated reruns and the next
  full run. No test or timeout was changed.
- `bun run app:package`: exit 0; installer `codex-web-gpt-6.1.13-win-x64.exe` SHA-256
  `12411cca8441c8c698d8e7bb8514457d352410f4b483ecb7655e64cb806d0733`.
- `bun run app:smoke`: exit 1 three times; the silent installer (`/S /currentuser`) exceeded its
  120 s limit each time (`ETIMEDOUT`). The packaged runtime has 5,565 files (172 MB); the machine
  was concurrently running other test suites, and in the first attempt the local bridge watchdog
  restarted the launcher during installation. These are hypotheses, not a confirmed cause.
  Timeouts were not increased. The killed installer left `resources
untime` incomplete, so the
  launcher refused to start (`Runtime bundle file is missing`); the directory was restored from
  the same build (`launcher/build/runtime`, bundleId `88928d4c…`, 5,565 files).
- Instead of the scripted smoke, the installed Electron 45.2.2 launcher was started: bridge
  healthy, `doctor` ready, one `anthropic/claude-haiku-4-5` `codex exec` returned `PONG`, and the
  Codex model list showed four `(Web)` rows. This is not the isolated `--launcher-smoke-test`
  acceptance; the scripted package smoke remains outstanding for the next release pass.

## 2026-11-05 proxy start timeout and Electron 45.2.3

Base HEAD: `9644687`. Full `tools\dev_check.ps1`: exit 0 (root 1,158 pass / 0 fail; launcher
426 pass / 0 fail; new `proxy start` regressions red before the fix, green after).
`bun run app:package`: exit 0. The scripted `app:smoke` was not rerun. Instead the installer
was run directly (`/S /currentuser`, no timeout) while a temporary standalone bridge kept
`127.0.0.1:17841` healthy, so the local bridge watchdog could not restart the launcher during
installation: exit 0 in 75 s, `resources
untime` complete (5,565 files). The installed launcher
contains `PROXY_START_TIMEOUT_MS = 90_000`; its daemon reached `listening` 2 s after start, the
Codex route reconnected, and `native_upstream` is the pre-setup route. The first launcher window
appeared about two minutes after launch, consistent with first-run scanning of the new binaries
(not measured further). The scripted package smoke remains outstanding for the release pass.

## 2026-11-07 rich JSON rendering (#886) and connector navigation diagnostics (#925)

Base HEAD: `2f110f135b9d311fa8dfbf52e463a502df2f8a48`.

Scope: Port standalone Windows-applicable fixes from 6.1.14–6.1.17 deferrals:
- `1a0e8934e608` (connector navigation failure logging, #925)
- `d3cf95a70387` (rich JSON delimiter shielding in multipart context, #886)
- Ledger updates in `docs/DECISIONS.md` (2026-10-29 table and 2026-11-07 disposition section) and roadmap alignment in `ROADMAP.md`.

Red-then-green regression verification:
- `1a0e8934e608` (`connector.verification_failed` diagnostic on pre-helper navigation abort):
  - Red check (`node --test --test-name-pattern="connector verification records a pre-helper navigation abort once" launcher/tests/browser-host.test.cjs` before implementation): exit 1 (assertion failed: record not added, manual operation not released).
  - Green check (`node --test launcher/tests/browser-host.test.cjs` after implementation): exit 0 (136 pass / 0 fail).
- `d3cf95a70387` (rich JSON delimiter shielding in multipart context):
  - Red check (`bun test tests/prompt-contract.test.ts` before implementation): exit 1 (assertion failed: raw delimiters unshielded).
  - Green check (`bun test tests/prompt-contract.test.ts` after implementation): exit 0 (32 pass / 0 fail).

Gate results:
- `bun run launcher:test`: 427 pass / 1 skip / 0 fail.
- Not run in this review: `bun run verify` and the Full `tools/dev_check.ps1` gate.
- Whitespace: `git diff --check` exits 0.

## 2026-11-13 Electron 45.3.1 package and installer smoke

- Launcher `bun run test`: 427 pass, 0 fail, 1 skip. `bun run package:win` built the unsigned Windows installer. `bun run smoke:package` installed it silently (`/S /currentuser`) within 120 s, ran `--launcher-smoke-test`, verified the durable runtime manifest and printed `PACKAGED_LAUNCHER_SMOKE_OK win32/x64`.
- Side effect: the installer uses the product GUID, so on a machine that already has Codex Web GPT installed for the current user it replaces that installation in place (`%LOCALAPPDATA%\Programs\Codex Web GPT`). On 2026-11-13 this replaced the maintainer's working launcher with the local 45.3.1 build; the launcher restarted and the bridge on 127.0.0.1:17841 answered `/healthz` 200 again about 13 minutes later. Fixed 2026-11-13 in `88f84f7`: the script now refuses when `HKCU\Software\<guid>` has an `InstallLocation`, unless `CODEX_WEB_GPT_SMOKE_ALLOW_OVERWRITE=1` (see `docs/DEVELOPMENT.md`).

## 2026-11-14 turn-binding DOM fixture lifecycle correction

The Edge close issue is addressed in `tests/browser-turn-binding.test.ts` by moving
process launch/shutdown to bounded suite hooks and explicitly closing each case's
contexts in `finally`. The previous interpretation of every timeout as a non-returning
`browser.close()` is superseded: shutdown can finish after the case deadline and overlap
the next case. The existing exact-text, destination, competing-turn and token assertions
are retained, as are their case timeouts. See the
[decision](DECISIONS.md#2026-11-14-dom-fixture-browser-lifecycle).

## 2026-12-05 native gpt-6.x `web.run` reserved-tool 400 after Web turns

- Fix commit: `72c13a2` (2026-12-05).
- Root cause: `buildChatGptWebModel` cloned `use_responses_lite: true` from native 6.x templates while setting `tool_mode: null`, causing Codex Desktop to persist a non-code-mode `additional_tools` entry containing the reserved `web.run` namespace into thread compaction history. Switching back to native `gpt-6.2-sol` / `gpt-6.1-sol` replayed that item and OpenAI rejected the turn with HTTP 400 (`Function 'web.run' is reserved for use by this model and must match the configured schema`).
- Fix: `src/model-catalog.ts` explicitly sets `use_responses_lite: false` on routed `chatgpt-web/*` models; `src/native-passthrough.ts` (`scrubBridgeArtifactsForNative`) strips reserved `web.run` entries from `input[].additional_tools` before native forwarding so already-poisoned threads recover without touching normal native requests.
- Verification: `bun run typecheck` exit 0; `bun test tests/model-catalog.test.ts tests/native-passthrough.test.ts tests/responses-lite-tools.test.ts tests/codex-integration.test.ts` 83 pass / 2 skip / 0 fail; `bun run build` exit 0; live runtime (`127.0.0.1:17841`) reloaded and refreshed `model-catalog.json` (`use_responses_lite: false` on `chatgpt-web/gpt-6.2-*`).
