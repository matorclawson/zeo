---
sow: attestation-v012-gate-failures
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-09-03
updated: 2026-09-03
supersedes: none
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-attestation-v012-gate-failures
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-attestation-v012-gate-failures (provisioned this session, removed after use — read-only investigation, no ducktyper commits)
branch: stream/attestation-v012-gate-failures/sow-01
last_host: rodbot
last_head_sow_repo: 0de20b29
last_head_work_repo: 2b2f4cf8
requested_by: "DuckTyper Master (seat dtm5), dispatch of attestation-v012-gate-failures — GitHub Actions run rodriveracom/ducktyper#33705305262"
ledger:
  - claim: no-timeout-override-default-5000ms-applies
    state: FINDING
    commit: self
    check: "grep -n testTimeout packages/assets/vitest.config.ts packages/cast-art-pipeline/vitest.config.ts (ducktyper@57e31206) -> no match in either file; grep -n timeout packages/assets/tests/cast-svg-promotion.test.ts packages/cast-art-pipeline/test/catalogContactSheet.test.ts -> no match. Vitest's documented default testTimeout is 5000ms, unmodified in either config. Contrast: packages/studio (10_000), apps/preview (30_000, comment: 'palette-session server ... spins up a real Vite middleware-mode dev server'), packages/office-hours-scenes (30_000), packages/chiptune (30_000, comment: 'Real synth-render + DPP/PreferenceGP bakes ... genuinely take multiple seconds each') all carry an EXPLICIT override with a documented reason for CPU/IO-heavy work. assets and cast-art-pipeline never got that treatment despite doing comparably heavy rasterization work."
    gate: "none — config grep, not a project verify gate"
  - claim: both-refs-pass-locally-tag-and-main-byte-identical
    state: FINDING
    commit: self
    check: "npx vitest run tests/cast-svg-promotion.test.ts (packages/assets) at ducktyper@57e31206: PASS, 6/6, target subtest 2641ms. Same at ducktyper@2b2f4cf8 (origin/main): PASS, 6/6, target subtest 2626ms. npx vitest run test/catalogContactSheet.test.ts (packages/cast-art-pipeline) at 57e31206: PASS 2/2, 1435ms+1239ms. Same at 2b2f4cf8: PASS 2/2, 1398ms+1227ms. git diff 57e31206 2b2f4cf8 -- <both test files> -> empty (byte-identical). git rev-list --count 57e31206..2b2f4cf8 -> 9 commits, none touching packages/assets or packages/cast-art-pipeline (git log --oneline 57e31206..2b2f4cf8 -- packages/assets packages/cast-art-pipeline -> empty). git merge-base --is-ancestor 57e31206 2b2f4cf8 -> true, tag is an ancestor of main."
    gate: "none — direct vitest invocation, local machine (12 logical cores per sysctl -n hw.ncpu), not CI"
  - claim: never-a-passing-run-under-this-gate-before-not-a-classic-regression
    state: FINDING
    commit: self
    check: "gh run view 33660206926 (engine-release, tag-push trigger, 2026-09-02T17:18, PRE-PR#114) --log-failed | grep -i 'Cannot find module' -> 'Error: Cannot find module @rollup/rollup-linux-x64-gnu. npm has a bug related to optional dependencies (npm/cli#4828)' fired inside the vitest run step itself (apps/preview, apps/studio-web, packages/assets all hit it at require-time before any test executed). That run never reached cast-svg-promotion.test.ts or catalogContactSheet.test.ts in any executable state. gh run view 33705305262 (this session's target run, workflow_dispatch, 2026-09-03T01:51, POST-PR#114) is the FIRST engine-release run whose 'Install locked dependencies' + 'Repair npm optional-deps omission' steps both went green and reached '[4/6] test'. Both target test files were introduced well before the tag (git log --diff-filter=A -- packages/assets/tests/cast-svg-promotion.test.ts -> 355a4bae; git log --diff-filter=A -- packages/cast-art-pipeline/test/catalogContactSheet.test.ts -> 743ea21e; both confirmed ancestors of 57e31206 via git merge-base --is-ancestor). So: these are old, stable tests, but this is the first time this specific CI gate (ubuntu-latest engine-release attestation) has ever executed them to completion — there is no prior green CI baseline to regress FROM under this gate."
    gate: "none — gh run view/log-failed against GitHub Actions history, not a local gate run"
  - claim: line-454-dep-scan-error-is-unrelated-preview-package-noise-already-resolved-green
    state: FINDING
    commit: self
    check: "Full-log context around the 'Failed to scan for dependencies from entries' error (run 33705305262, timestamps 02:01:18.23-18.33): fires inside apps/preview's tests/palette-session-server.test.ts (its own vitest.config.ts documents it spins up a real Vite middleware-mode dev server per test), alongside 'WebSocket server error: Port 24678 is already in use' — a dev-server-restart artifact of running multiple tests that each start/stop a Vite server. That SAME test file's own run summary two lines later: 'Test Files 1 passed (1)', 'Tests 5 passed (5)', 5 tests in 539ms. It resolved green before packages/assets even started (packages/assets' RUN line is 02:01:23.17, ~5s after this noise). No shared state, process, or port between apps/preview and packages/assets/packages/cast-art-pipeline's vitest processes (npm run test -ws runs workspaces SEQUENTIALLY, confirmed by the per-workspace RUN/Test-Files blocks appearing one after another in the log, never interleaved). Characterized: real but self-tolerated Vite dev-server noise, unrelated to the later timeouts."
    gate: "none — full-log read, enumerated per CLAUDE.md full-log-enumeration doctrine"
  - claim: failing-assertions-are-real-cpu-bound-rasterization-not-a-hang
    state: FINDING
    commit: self
    check: "Read packages/assets/tests/cast-svg-promotion.test.ts:35-64 (the failing subtest): synchronous for-loop over every promoted-character SVG file, each iteration calling sharp(...).resize(128,128).ensureAlpha().raw().toBuffer() then a manual per-pixel alpha scan — real, serial, CPU-bound rasterization work, no polling/wait/retry construct that could spin. Read packages/cast-art-pipeline/test/catalogContactSheet.test.ts:17-44: both failing subtests call renderCatalogContactSheet(), asserted via expect(result.entryCount).toBeGreaterThan(100) — over 100 real cast-variant rasterizations composited into one contact-sheet PNG, per invocation (the second failing subtest calls it a second time before recordCatalogVerdict). CI's own per-file timing (10678ms/11381ms total vs 5000ms per-test budget, with several sibling subtests in the same file passing under budget in the same run) is consistent with 'more real work than budget allows on this runner,' not a stall — no error, exception, or unresolved-promise signature anywhere in the log for these two files, only the vitest-generated timeout message."
    gate: "none — source read + log cross-reference"
---

# RECON — attestation-v012-gate-failures SOW-1: v0.1.2 gate failure is environment/timing, not a genuine defect

## Charge

DuckTyper Master (dtm5) dispatched this stream after PR #114 (npm optional-deps repair, merged
`ducktyper@2b2f4cf8`) unblocked the engine-release attestation workflow enough to reach, for the
first time, the actual repository gate against tag `engine/v0.1.2` (`57e31206`). That gate then
failed: `make: *** [Makefile:1358: verify-ci] Error 1`, GitHub Actions run `33705305262`. Three
test failures, all timeouts near vitest's 5000ms default, all rasterization-heavy:

1. `packages/assets/tests/cast-svg-promotion.test.ts` — "keeps every promoted cast asset
   transparent after SVG rasterization" — **5009ms**.
2. `packages/cast-art-pipeline/test/catalogContactSheet.test.ts` — "rasterizes every reachable
   cast variant and precommits the eyes-review cell" — **5735ms**.
3. Same file — "records an explicit reviewer verdict for one exact registry key" — **5644ms**.

One question: is this a genuine defect in the released artifact, or an environment/timing artifact
of the CI runner? Answer, with evidence, then a verdict and a remedy that does not weaken the gate.

## Inbox check (RULING-078)

`sow-lint --inbox attestation-v012-gate-failures` returned 0 truly-open/answered/resolved rows for
this (new) stream, plus the fleet-wide `BINDING RULINGS` roster (asked-or-not). Of that roster,
**RULING-292** ("a citation that authorizes bypassing a gate must be read in full and quoted, not
numbered from memory") is the one closest to this stream's territory. Read in full. Not applicable
here in the operative sense — this stream authorizes and performs **no gate bypass** (no
`--no-verify`, no weakened check; the charge explicitly forbids that). Noted, not cited as a
binding constraint this SOW acts under, since there is no bypass act for it to govern. (`binds:`
itself is a RULING-authoring frontmatter field, not a SOW field — confirmed against
`authoring/ruling-authoring-SKILL.md:40`; a SOW acknowledges a ruling by citation in prose, which
this paragraph is.)

## Orientation (§0/§1)

No worktree existed for this stream (`sow-lint --locate attestation-v012-gate-failures` found no
chain dir). Provisioned two, per §9/§10, one step at a time, each verified before the next:
- `sow_repo` (org): `git worktree add /private/tmp/org-attestation-v012-gate-failures -b
  stream/attestation-v012-gate-failures/sow-01 origin/main` → landed at `0de20b29`.
- `work_repo` (ducktyper): the loose checkout at `/Users/rodbot/code/zeroemployeeorg/ducktyper`
  is a **bare repo** per the charge's own warning (confirmed: `git rev-parse
  --is-bare-repository` → `true`). Never read from it directly. Fetched fresh, then cut
  `git worktree add /private/tmp/ducktyper-attestation-v012-gate-failures 2b2f4cf8 --detach`
  from the bare repo's own refs. Confirmed `origin/main` = `2b2f4cf8...` and `engine/v0.1.2` →
  tag object `b075ef1f` → commit `57e31206...`, matching the charge exactly. Removed this
  worktree at the end of the session (`git worktree remove --force`) — read-only investigation,
  no ducktyper commits made, nothing to preserve there. The pinned production worktrees
  (`ducktyper-releases/engine-v0.1.0`, `engine-v0.1.2`) were never touched.

## Findings (evidence per ledger claim above)

**1 — Deterministic-vs-timing: no timeout override, vitest default (5000ms) governs both files.**
Neither `packages/assets/vitest.config.ts` nor `packages/cast-art-pipeline/vitest.config.ts` sets
`testTimeout`, and neither failing test sets a per-test timeout. Vitest's shipped default is
5000ms — this is not a repo-local convention I'm inferring, it's the library default, unmodified
here. Tellingly, **four other packages in this same repo already carry an explicit override with
a stated reason for CPU/IO-heavy work**: `packages/studio` (10s), `apps/preview` (30s, "spins up
a real Vite middleware-mode dev server"), `packages/office-hours-scenes` (30s), `packages/chiptune`
(30s, "Real synth-render + ... bakes ... genuinely take multiple seconds each"). `assets` and
`cast-art-pipeline` never got that treatment despite doing comparably or more CPU-heavy
rasterization work (see finding 5). This is Occam's first candidate confirmed, not a hypothesis
still in the air: a slow/contended shared runner pushing already-marginal real work past an
unmodified generic default, not an exotic failure.

**2 — Trunk does not "fail the same way" it just never diverged: byte-identical files, both refs
pass locally.** Ran both failing test files directly (not through `make`, to isolate signal) at
tag `57e31206` and at `origin/main` `2b2f4cf8`. Both pass on both refs, comfortably under 5000ms
per test (2626-2641ms and 1227-1435ms respectively — see ledger). `git diff 57e31206 2b2f4cf8 --
<both files>` is empty; 9 commits separate the two refs and none touch `packages/assets` or
`packages/cast-art-pipeline`. **They pass locally and fail in CI** — that is the finding the
charge asked me to state plainly if true. It is true.

Caveat, stated honestly: my local machine has 12 logical cores (`sysctl -n hw.ncpu`) against a
GitHub-hosted `ubuntu-latest` public runner's documented 4 vCPU. A same-hardware comparison was
not available to me (no way to provision a 4-vCPU box this session), so this is strong converging
evidence, not a controlled A/B on identical hardware. Flagged as the one open gap in an otherwise
tight case — see Restaufwand.

**3 — Not a classic regression; this is the FIRST completed run of this gate.** The tag-push
trigger of this workflow (`run 33660206926`, pre-PR#114) never reached these tests: it died at
`require`-time inside the vitest process itself with `Error: Cannot find module
@rollup/rollup-linux-x64-gnu` (the exact npm/cli#4828 bug PR #114 fixed), across `apps/preview`,
`apps/studio-web`, and `packages/assets` before a single assertion ran. `run 33705305262` (this
session's subject) is the first run whose dependency-install steps both went green and reached
"[4/6] test". Both failing test files are old and stable — introduced at `355a4bae` and
`743ea21e` respectively, both confirmed ancestors of the tag via `git merge-base --is-ancestor` —
not recent additions riding in with v0.1.2. So: **the tests are not new, but the gate reaching
them at all is new.** There is no prior green CI baseline for this exact gate to have regressed
from. "Has v0.1.2 ever passed" and "did something in v0.1.2 break this" are different questions;
the evidence answers the second NO and leaves the first as "never tested to completion until now."

**4 — Line-454 dependency-scan error: characterized, unrelated.** Pulled the full run log via
`gh run view 33705305262 --log` (2981 lines) rather than trusting the charge's own excerpt, per
full-log-enumeration doctrine. The "Failed to scan for dependencies from entries" error fires
inside `apps/preview`'s `tests/palette-session-server.test.ts`, which its own `vitest.config.ts`
documents spins up a real Vite middleware-mode dev server per test — the error is paired with
"WebSocket server error: Port 24678 is already in use," a dev-server-restart artifact from running
several such tests back to back. That same test file's own summary two lines later: "Test Files 1
passed (1)", "Tests 5 passed (5)." It resolved green ~5 seconds before `packages/assets` even
started; `npm run test -ws` runs workspaces sequentially (confirmed: RUN/Test-Files blocks appear
one after another in the log, never interleaved) — no shared process or port link to the later
timeouts. Real, but self-tolerated noise from a different package; **not** the cause of, or
correlated with, the three timeouts.

**5 — What the three assertions actually do: real, serial, CPU-bound rasterization, not a hang.**
Read both test files in full. `cast-svg-promotion.test.ts`'s failing case is a synchronous
for-loop over every promoted character's SVG files, each iteration calling
`sharp(...).resize(128,128).ensureAlpha().raw().toBuffer()` then a manual per-pixel alpha scan —
no polling, no retry, nothing that could spin indefinitely. `catalogContactSheet.test.ts`'s two
failing cases both call `renderCatalogContactSheet()`, asserted via
`expect(result.entryCount).toBeGreaterThan(100)` — **over 100 real cast-variant rasterizations**
composited into one PNG per call (the second failing case does this a second time before
`recordCatalogVerdict`). CI's own per-file totals (10678ms / 11381ms wall time, against a 5000ms
per-*test* budget, with several sibling subtests in the same files passing under budget in the
same run) read as "more real work than the budget allows on this runner," not a stall — no
exception, no unresolved-promise trace, nothing but vitest's own timeout message anywhere in the
log for these three cases. Slow-but-correct, not incorrect.

## Verdict

**ENVIRONMENT-TIMING.** Not GENUINE-DEFECT, not MIXED. Every failing test does real, verified-
correct, CPU-bound rasterization work; none has a timeout override while comparable-weight tests
elsewhere in the same repo do; both refs pass identically and comfortably under budget on a
stronger local machine; this is the first CI run to ever reach these tests at all (no baseline to
regress from); and the one nearby error in the log is independently characterized as unrelated
noise from a different package that already resolved green. The residual honest gap: I could not
run an apples-to-apples 4-vCPU comparison this session (see Restaufwand) — that is the one thing
that would move this from "very strong" to "closed," and I am naming it rather than papering over
it.

## Recommended remedy (NOT applied — Master's ruling, per the charge's hard constraint)

Do **not** touch the test bodies or their assertions — nothing here indicates the assertions are
wrong, too strict, or testing the wrong thing. The narrowest fix that matches existing repo
convention: add an explicit `testTimeout` override to `packages/assets/vitest.config.ts` and
`packages/cast-art-pipeline/vitest.config.ts`, sized and commented the same way `apps/preview`,
`packages/office-hours-scenes`, and `packages/chiptune` already do for their own CPU/IO-heavy
suites (30_000 is the repo's existing convention for "real rasterization/render/synth work,
genuinely slower than the 5s generic default," not a number invented for this case). This is a
budget correction for real work already proven correct, not a weakened invariant — no assertion
moves, no test is skipped, and the same pixel-level checks still have to pass, just with headroom
matching what six-and-more sibling test files in this repo already carry. I have not made this
change; it is a recommendation for Master to rule on, per the charge's explicit prohibition on
this stream weakening a gate unilaterally.

## Restaufwand (what is left)

- No same-hardware (4-vCPU) local reproduction was run — only a stronger 12-core machine. If
  Master wants the last percentage point of certainty before ruling, a throttled/nproc-limited
  local run (or a scratch CI job on the same runner class, outside the release workflow) would
  close that gap directly.
- The in-progress run `33706339959` (workflow_dispatch on `main`, started while this session was
  running) was observed but not waited on or interpreted — per RULING-404, a read before an input
  changes is not evidence about it after. Its outcome, whenever it lands, is a free additional
  data point for or against this verdict and should be checked before ruling if convenient.
- If Master rules for the `testTimeout` remedy, implementing and re-running the attestation
  workflow to confirm green is a fresh, separate act — not chartered to this stream, not done
  here.

done_when: Master reads this FINDING and either rules the recommended remedy (or an alternative),
or requests the same-hardware reproduction named above before ruling.
