---
ruling: "396"
title: "DuckTyper production verification contract"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-29 against /private/tmp/ducktyper-production-verification-architecture-review-2026-08-29.md"
created: 2026-08-29
updated: 2026-08-29
landing_commit: self
binds: [ducktyper/master]
genre: ruling
---

# RULING-396 — DuckTyper production verification contract

## 0 — Disposition

**MODIFY AND ADOPT THE ARCHITECTURE REVIEW.** DuckTyper already owns substantial
test capital. Its defect is not a shortage of tests; it is the absence of one
enforced verification contract that says which tests run, where they run, what
they prove, and what evidence survives.

Master shall preserve the existing tests, inventory every executable proof, and
recompose them behind one canonical verification manifest. Local commands,
pre-push, GitHub CI, release qualification, production-run evidence, and operator
review may select different declared lanes from that manifest, but they may not
silently define different meanings of green.

**RULING-383 remains the first gate.** The current exact-head navigation-race
repair and its deterministic old-guard-red/new-guard-green regression may finish
as the final emergency addition to the current Compose smoke. This ruling does
not authorize a harness refactor, dependency installation, render, PR approval,
or release action ahead of the RULING-383 Fixture 994 then Episode 004 evidence
sequence and explicit operator acceptance.

After RULING-383 closes, no new product scenario may be added to the monolithic
Compose smoke. The next scenario lands in the extracted browser-scenario suite.

## 1 — Ground read on 2026-08-29

### 1.1 Exact repository ground

[BYTES-READ] The audit inspected committed DuckTyper
`6bb5b80292804444d014299dfe66c77a999635ce`, the published Master candidate that
failed the fresh RULING-383 gate. The working copy's later source correction and
draft held-response regression are uncommitted and are therefore not counted as
implemented architecture.

[BYTES-READ] A tracked-file census found 341 conventional `test`/`spec` files and
22 additional scripted smoke/test/verify artifacts. The failed exact-head log
reported 349 passed test-file executions and 3,846 passed assertions before the
browser failure. Those execution counts include the Compose gate re-running
Composition Canvas and Studio Web tests already invoked by the workspace test
pass; they are evidence of volume, not unique coverage.

[BYTES-READ] The exact-head receipt
`/tmp/ducktyper-6bb5b802-verify-node24-KnzjDX/output.log`, SHA-256
`d8eebd9aa7e28d7aab17a18d677a9434dd271b58389ddf740bb1ae1fed7f67bf`,
failed at `compose-fixture-smoke.mjs:577`: a 60-second `page.waitForURL` timed
out, `composition-compose-smoke` exited 1, and `make verify` exited 2. The head
and worktree status were unchanged. This is a valid red instrument, not proof
that the preceding 3,846 assertions were useless.

### 1.2 The current gates disagree

[BYTES-READ] Root `npm test` delegates to workspace `test` scripts. `make verify`
then runs doctor, hygiene, SFX structure, capability/help/dependency/media-root
checks, lint, all workspace typechecks and tests, Compose verification, visual
discovery, and variant coverage (`Makefile:1264-1306`). Its own description says
it mirrors pre-push.

[BYTES-READ] Pre-push does not mirror it. `.husky/pre-push:39-49` runs changed
content lint, hygiene, SFX enum, lint, workspace typecheck, and workspace tests.
It omits Compose browser verification, SFX catalog structure, capability/help/
dependency/media-root checks, visual discovery, and variant coverage.

[BYTES-READ] GitHub has only `content-lint` and `zeo` workflows at this head.
Neither runs typecheck, workspace tests, Compose browser verification, builds,
or real-render probes. The live `main` ruleset `21196763` requires only status
context `zeo`; `content-lint` is path-filtered and is not required. Therefore a
PR can be GitHub-green while DuckTyper's local product gate is red.

### 1.3 False-green and orphaned proof exists

[BYTES-READ] `packages/comic-episodes` contains seven conventional test files,
but its `test` script only echoes that no Vitest suite exists
(`packages/comic-episodes/package.json:17`). Those seven files do not run under
root `npm test`.

[BYTES-READ] Four workspaces use `--passWithNoTests`; `packages/sa-agents` has no
TypeScript test file, reproducing the false-green already governed by
RULING-389. Other packages report `echo ... no tests`, which is an informational
message presented through the same success channel as executed tests.

[BYTES-READ] `verify-chrome-presence`, `verify-no-panel-containers`, and
`verify-whisper-bubble-text` are real-render Make targets, but none is a member
of `make verify`, pre-push, or CI. `test-studio-py` and its character-agent
Python tests are likewise outside `make verify`. The office-hours visual suite
is wholly `describe.skip`; the exact gate reported one skipped file and eleven
skipped tests. Only Studio declares coverage thresholds; there is no repository
coverage contract.

### 1.4 The browser proof is valuable but overloaded

[BYTES-READ] `apps/studio-web/scripts/compose-fixture-smoke.mjs` is 992 lines. One
process owns server launch, six committed screenshot baselines, layout matrices,
source-backed read-only behavior, moment navigation, persistence, browser
lifecycle, and cleanup.

[BYTES-READ] It defaults to fixed port 14201
(`compose-fixture-smoke.mjs:50`), uses repeated 60-second page timeouts, writes a
persistence fixture into the source tree, and suppresses browser/server teardown
errors with `.catch(() => undefined)` (`:196-198`). Arbitrary failures do not
produce a standard trace, video, network record, and screenshot bundle.

[BYTES-READ] `UPDATE_COMPOSE_SCREENSHOTS=1` writes the current system output
directly over the committed baselines (`:56`, `:938`). The pixel-diff code and
its tests are useful instruments, but the same command can create and bless its
own expected bytes without a distinct candidate/promotion receipt. That is a
circular-baseline risk, not an acceptable visual verdict.

### 1.5 Blind spots in this ruling

[BYTES-READ] This audit establishes tracked proof, declared commands, one full
failed receipt, and the live GitHub ruleset. It does not claim semantic coverage
for every assertion, does not self-grade pixels or sound, and does not treat an
uncommitted fix as shipped.

[INFERRED] The suite feels fragile because an enormous amount of useful proof is
connected through drifting entrypoints and one stateful browser bottleneck. The
ground that would falsify this inference is a single manifest already consumed
by Make, hooks, CI, and release evidence with identical selected-test receipts.
No such manifest or receipt exists in the audited bytes.

## 2 — One canonical verification manifest

Master shall charter one verification-contract owner after RULING-383. It shall
produce a machine-readable manifest in the DuckTyper repository. The manifest,
not duplicated shell prose, is the source of truth for:

1. proof id, owner, command, lane, timeout, platform and dependency needs;
2. source/test/artifact inputs and change-impact selection;
3. whether the proof is deterministic, perceptual, or operator-gated;
4. whether zero executed tests is allowed, and why;
5. failure artifacts and cleanup invariants; and
6. the exact EngineRelease, source SHA, toolchain and manifest version recorded
   in its receipt.

`make`, `dt`, pre-push, GitHub Actions, and Engine Control are adapters to this
contract. They may not carry private test lists. A lane selection must emit the
resolved proof ids before execution and a durable, machine-readable receipt
afterward. A changed manifest changes the receipt identity.

The contract begins in an existing owner chosen by Master. A new package or
service is not authorized merely to hold the manifest. Promote it only when the
dependency graph and at least two real consumers require a first-class package.

## 3 — Required lanes and meanings

The manifest shall expose these non-overlapping meanings:

| Lane | Required proof | Verdict |
| --- | --- | --- |
| `contract` | lint, types, unit and deterministic integration tests | mechanical |
| `browser` | isolated real-Studio behavior and stable screenshot contracts | mechanical instrument |
| `render` | registered real-render pixel, motion and audio probes | mechanical instrument |
| `release` | clean install/build plus all release-required lanes at an exact head | mechanical gate |
| `acceptance` | declared artifact closure and operator eyes/ears questions | operator verdict |

The developer-facing command surface shall converge on `dt verify --lane ...`;
Make targets are stable aliases. `make verify` selects `contract + browser` and
must have the same meaning locally and in required GitHub CI. Pre-push either
runs that identical selection or explicitly reports itself as a fast advisory
lane; it may not call itself the full gate when it is not.

Real-render probes belong in `render`; no standalone proof may remain reachable
only by folklore. Exact-head production acceptance remains outside ordinary
developer tests and retains RULING-383's evidence and human-verdict boundary.

## 4 — Reconcile the existing test capital before adding more

Master shall require an executable census whose set difference is empty:

```text
tracked executable proofs
  = registered and executed
  + registered and explicitly testless
  + registered and retired with governing ruling
```

The census must identify the seven unexecuted Comic Episodes tests, every
`passWithNoTests`, every echo-only package, Python suites, skipped/todo tests,
all Make-only probes, screenshot baselines, and tests run more than once.

Rules:

- A package with tests runs them. A package without tests declares `test:none`
  in the manifest; an echo or `--passWithNoTests` is not a passing test.
- A skipped proof has an owner, reason, expiry or relieving ruling. Silent and
  indefinite skips fail the census.
- Duplicate execution is removed unless it proves a different declared
  environment. Receipts distinguish unique proofs from execution attempts.
- Coverage percentages do not replace behavior. Master may add thresholds only
  after measuring current baselines and naming the risk each threshold gates.
- RULING-389's character-agent code is integrated, decomposed, or retired; its
  Python/TypeScript proof follows that same disposition rather than being
  blindly added to every gate.

## 5 — Browser-scenario extraction

After RULING-383, extract the monolith into independently runnable scenarios
under one browser harness. At minimum separate navigation, source-read-only,
persistence, layout/screenshot matrix, and server lifecycle behavior.

Every scenario shall have:

- an automatically allocated port, isolated browser context, and temporary
  source/cache roots outside tracked repository paths;
- bounded setup, intercepts, assertions and teardown;
- teardown failure as test failure, with no swallowed cleanup error;
- trace, final screenshot, console, page-error, network and timing artifacts on
  arbitrary failure;
- zero surviving Studio/Chromium processes and zero worktree dirt after success
  or failure; and
- a standalone selector and receipt so one failure does not erase the state of
  unrelated scenarios.

The held-response race regression shall use one proven deferred-route primitive.
It exposes observed, release and completed states; fails closed when the request
is absent or duplicated; always releases in teardown; waits for fulfillment
before closing; and records the URL and timing. A red proof must run against the
old guard and a green proof against the corrected guard.

The preferred runner is `@playwright/test`, because its fixture, trace, report,
timeout and teardown model matches this contract. It is **not approved for
installation by this ruling**. It is a new dependency and requires the normal
registry provenance, age/download/security, lockfile and Master approval review.
Until then, the existing `playwright` dependency may host the extracted harness.

## 6 — Screenshot and perceptual evidence integrity

Baseline generation and baseline acceptance shall be separate commands and
receipts. A test run may write candidate pixels outside the tracked tree; it may
not overwrite an approved baseline. Promotion requires an explicit reviewed
candidate, exact source/browser/font/platform identity, hashes, and a commit
whose diff contains only the intended baseline changes.

A stable screenshot comparison is still only an instrument. Any user-perceived
claim closes through operator eyes/ears on the rendered artifact. A changed
visual path shall declare a ReviewSpec mapping affected episodes/scenes/moments
to still frames, short motion windows and audio windows. A command such as
`dt visual-review --changed-since <sha>` shall compile from clean source, render
the declaration, generate contact sheets and decoded-media checks, retain all
evidence outside the worktree, and ask explicit perceptual questions.

Frames and contact sheets remain internal evidence for RULING-395's video-only
HUD SKU; they do not become product PNG/PDF/carousel outputs.

## 7 — CI and branch-protection closure

Before this architecture is called adopted:

1. GitHub Actions runs the canonical `contract + browser` selection on every PR
   whose changes can affect DuckTyper behavior.
2. The resulting exact-head status is required by the live `main` ruleset.
3. Content lint remains change-sensitive but cannot substitute for the product
   gate; `zeo` remains the governance gate and cannot substitute for either.
4. The CI and production toolchain identities are deliberate and recorded. The
   audited CI uses Node 22 while the RULING-383 receipts use Node 24; the selected
   supported matrix shall be decided, pinned, and included in receipts.
5. A deliberate failing assertion proves that the required status goes red and
   prevents merge. A green workflow file or check name alone is insufficient.

## 8 — Reliability qualification

The new browser lane is not stable until the same committed exact head passes
twenty consecutive clean executions with:

- no retries or quarantines hiding a first-attempt failure;
- zero unexpected timeouts, port collisions, process survivors, and worktree
  changes;
- complete failure artifacts from injected missing-request, duplicate-request,
  server-start, browser-crash, assertion, and teardown failures; and
- old-guard-red/new-guard-green proof for the navigation race and at least one
  historical defect per extracted scenario.

The full manifest also needs fault-injection proof that a missing test file, an
echo-only package, a skipped required test, an unregistered Make probe, and an
unapproved baseline update each make the relevant lane red.

## 9 — Reconciliation with rulings already in force

- **RULING-383:** remains first and owns exact-head readiness, Fixture 994,
  Episode 004, artifact closure, and operator acceptance. RULING-396 may not
  invalidate or delay that candidate through broad refactor.
- **RULING-384:** the daily content lane consumes a released Engine; it does not
  rebuild or requalify the Engine for every ProductionRun. Verification receipts
  make this separation enforceable while the ten-bundle cadence trial measures
  sustainable operator time.
- **RULING-385 and RULING-386:** writers-room and Screenwriter contracts enter
  the deterministic `contract` lane; real bundle behavior still proves the
  StoryPackage is wired rather than merely typed.
- **RULING-387:** SFX catalog structure belongs in `contract`; live vault/audio
  behavior belongs in declared `render` or `acceptance` checks, never an
  undocumented sidecar command.
- **RULING-388 and RULING-389:** migrated narrative and character-agent behavior
  must be registered, proven and retired with its code. False-green empty suites
  are prohibited.
- **RULING-390:** static-comic unit tests and real visual probes become registered
  lanes; operator visual acceptance remains the verdict.
- **RULING-391:** verification receipts prove code/evidence, not branch lifecycle;
  branch durability remains separately governed.
- **RULING-392:** Engine Control invokes production-run, render and acceptance
  operations through typed commands/events and stores receipt references. It
  does not infer success from console prose, filesystem presence, or an
  unversioned cache, and it does not become a second developer-test orchestrator.
- **RULING-393:** information-display prop conversion, negative SVG scans,
  data-region/compositor/occupancy/motion checks, and provider-call fences become
  registered contract/render evidence. Readability and art acceptance remain
  operator verdicts; a mechanical lane may not promote an asset by itself.
- **RULING-394:** DuckTyper keeps one required approving review and its existing
  no-bypass/PR-only protection. This ruling adds a required product-verification
  status beside `zeo`; it does not replace the governance check or weaken the
  recorded reviewer decision.
- **RULING-395:** the daily AI Library HUD is video-only; its automated evidence
  uses this contract, while its ten-library gate remains a product/cadence gate,
  not a replacement for Engine release qualification.

## 10 — Execution order

1. Finish only the bounded navigation-race regression and source fix already
   required to retry RULING-383.
2. Obtain the exact-head zero `make verify` receipt, Fixture 994 acceptance, then
   Episode 004 acceptance. Review any changed PR head afresh.
3. Cut and publish the Engine release fixed by RULING-384.
4. Charter the verification-contract census and canonical manifest before
   further browser scenarios or broad production architecture work.
5. Repair false greens and CI/branch protection, then extract browser scenarios
   and qualify them through the twenty-run and fault-injection gates.
6. Add change-impact visual-review packets and connect production receipts to
   Engine Control as RULING-392 lands.
7. Use the released, verified Engine for the RULING-384/395 ten-production-run
   cadence gates.

## 11 — Conformance

Master's next DuckTyper verification filing shall cite this ruling and record:

1. the RULING-383 closure state without changing its precedence;
2. the exact tracked-proof census and every false-green/orphan disposition;
3. the canonical manifest owner and schema path;
4. the local/pre-push/CI/release/acceptance lane mapping;
5. the live required-check receipt;
6. the browser extraction and dependency decision; and
7. the reliability and operator-evidence receipts named above.

No claim of “verification architecture complete” is conformant while a tracked
test is silently unexecuted, a required GitHub check omits the product gate, a
browser failure can leave unexplained processes or dirt, or perceptual output is
self-approved by generated baselines.
