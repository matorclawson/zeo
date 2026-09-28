---
sow: ruling422-testtimeout-budget
project: ducktyper
rev: a
n: 1
schema_rev: 17
incarnation: 0fe7260c
created: 2026-09-03
updated: 2026-09-03
supersedes:
requested_by: "RULING-422 (projects/ducktyper/ruling/RULING-422-a-vitest-timeout-budget-correction-is-not-a-gate-weakening-and-a-config-fix-needs-a-new-tag.md) s6 step 1, dispatched by Master (dtm5) relay message naming this stream as the separate implementing seat - attestation-v012-gate-failures diagnosed and stood down at its own SOW-2 CLOSEOUT without implementing, precisely so the diagnosing seat is not also the seat grading its own remedy; no asking SOW of this stream's own exists to cite, per RULING-117 s5's precedent for a stream spawned directly off a ruling's ordered steps"
resolved_by: "ruling: RULING-422"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-ruling422-testtimeout-budget
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-ruling422-testtimeout-budget
branch: stream/ruling422-testtimeout-budget/sow-01
last_host: rodbot
last_head_sow_repo: ded5fc7f
last_head_work_repo: 2b2f4cf8
ledger:
  - claim: ruling422-3a-timeout-declared-no-assertion-touched
    state: SHIPPED
    commit: "ducktyper@2b645188"
    check: "git diff 2b2f4cf8..2b645188 -- packages/assets/vitest.config.ts packages/cast-art-pipeline/vitest.config.ts -> 2 files changed, 15 insertions(+), 0 deletions(-); both hunks are testTimeout: 30_000 plus a comment naming the rasterization workload and the sibling convention, nothing else touched"
    gate: "git diff --stat, human diff review against RULING-422 3a/3b scope"
  - claim: both-previously-failing-tests-pass-under-corrected-budget
    state: SHIPPED
    commit: "ducktyper@2b645188"
    check: "cd packages/assets && npx vitest run tests/cast-svg-promotion.test.ts -> 6 passed, slow subtests at 2889ms/1697ms; cd packages/cast-art-pipeline && npx vitest run test/catalogContactSheet.test.ts -> 2 passed, slow subtests at 1601ms/1251ms - both comfortably inside the 30s budget and consistent with RULING-422's own local measurement (1.2-2.6s)"
    gate: "vitest run, targeted file"
  - claim: full-verify-ci-gate-green-on-fresh-worktree
    state: SHIPPED
    commit: "ducktyper@2b645188"
    check: "make verify-ci run to completion on a freshly npm-ci'd worktree (not borrowed node_modules) -> EXIT_CODE=0. All 6 stages passed: hygiene-check, sfx-catalog-structure-check, capabilities-check, help-check, dep-lint-gate, media-root-lint, lint:ci (every workspace), typecheck (every workspace), test (every workspace, both target files included), composition-verify (matrix + browser screenshots), verify-variant-coverage --source-only (3 non-blocking convention warnings, unrelated to this change, pre-existing), viz-discovery-audit. Full log at /tmp/verify-ci-out.log this session."
    gate: "make verify-ci"
done_when: "PR against ducktyper main is open, its own CI runs the corrected gate independently, and Master gates/merges - this stream does not merge its own PR"
restaufwand: 1
---

# ruling422-testtimeout-budget — SOW 1: correction shipped, gate green, PR open

## What this stream was authorized to do, and did

`RULING-422` s3a authorized exactly one change: an explicit `testTimeout: 30_000` on
`packages/assets/vitest.config.ts` and `packages/cast-art-pipeline/vitest.config.ts`, each with a
comment naming why, matching the convention already carried by `packages/studio` (10_000),
`packages/chiptune` (30_000), `apps/preview` (30_000), and `packages/office-hours-scenes`
(30_000). s3b forbade touching any assertion. s3c required an honest red if the corrected budget
did not fix the failures.

The diff, read from a fresh `origin/main` worktree at `2b2f4cf8` to the fix commit `2b645188`, is
exactly that: **2 files changed, 15 insertions(+), 0 deletions(-)**. No assertion, no test body,
no other config key touched.

## Behavioral proof, not textural

Both previously-failing files were run standalone first, then again inside the full gate, and both
times passed well inside the corrected budget:

- `packages/assets/tests/cast-svg-promotion.test.ts` — 6 tests passed, the two heavy subtests at
  2889ms and 1697ms (standalone run) / 2908ms and 1697ms (inside the gate).
- `packages/cast-art-pipeline/test/catalogContactSheet.test.ts` — 2 tests passed, the two heavy
  subtests at 1601ms and 1251ms (standalone run) / 1593ms and 1261ms (inside the gate).

Both land comfortably inside 30s and match RULING-422's own local measurement (1.2-2.6s at both
the tag and trunk). The original CI failures (5009ms, 5644ms, 5735ms — all past the 5000ms
default) are consistent with the same tests running slower on the CI runner than on this machine,
which is exactly the asymmetry the ruling diagnosed. This stream found nothing that contradicts
the ruling's premise: no assertion failure surfaced at the corrected budget, no hang, no unrelated
regression.

## The gate: `make verify-ci`, run in full, on a genuinely fresh install

Per the task's explicit warning about a prior seat's retracted green bought on borrowed
`node_modules`: this stream cut its own worktree from `origin/main` (`git worktree add
/private/tmp/ducktyper-ruling422-testtimeout-budget -b stream/ruling422-testtimeout-budget/sow-01
origin/main`, base `2b2f4cf8` — confirmed matching the ruling's own stated trunk hash), ran a real
`npm ci` in it, verified `sharp` loaded its native binary correctly, ran the type producers
(`make link-fonts`, `make content-gen build-brand` — this repo's Makefile has no `prisma-generate`
target; CLAUDE.md's ritual step 5 is stale for this particular work_repo, repo wins per CLAUDE.md's
own rule), copied the operator's real `.env` (checked for the empty-later-line shadow hazard named
in CLAUDE.md's worktree ritual — none present; the four duplicate keys found were non-empty
local-vs-production overrides, not the pathological case), and confirmed `SA_MEDIA_ROOT` resolves
to a real, populated directory on this machine.

`make verify-ci` — the exact command name in this repo's Makefile for "the complete repository
gate WITHOUT machine-local vault checks (what CI can honestly run)", matching what the release
workflow's own CI step runs — completed to full depth with `EXIT_CODE=0`. All six stages passed:

1. `hygiene-check`
2. `sfx-catalog-structure-check`, `capabilities-check`, `help-check`, `dep-lint-gate`,
   `media-root-lint`
3. `lint:ci` — every workspace, zero warnings (`--max-warnings=0`)
4. `typecheck` — every workspace
5. `test` — every workspace, including both target files
6. `composition-verify` (matrix + real browser screenshots via a headless Chromium),
   `verify-variant-coverage --source-only` (3 non-blocking, pre-existing convention warnings about
   `humanrod`/`hudclip` variants resolving by convention rather than registry — unrelated to this
   change, not introduced by it), `viz-discovery-audit` (10/10, 10/10, 2/2+2/2, 7/7 primitives
   covered across both packages)

Full raw log captured this session at `/tmp/verify-ci-out.log` (85KB, this machine, this session
only — not committed, cited here for the record).

**What this stream could NOT independently verify:** whether the *hosted* CI runner (the actual
GitHub Actions macOS/ubuntu runner class the release workflow uses) reproduces this same green —
that is what the PR's own CI check is for, and Master's own re-verification precedent (the A/A
re-dispatch in `attestation-v012-gate-failures`) is the standing method for that class of claim.
This stream's local gate is real and complete for what a local machine can prove; it is not a
substitute for the hosted runner's own attestation.

## Sequence-4 note (not this stream's scope, stated so it isn't silently dropped)

RULING-422 s4 requires a **new tag**, cut from trunk after 3a lands, because `actions/checkout`
materializes the tag and a trunk-only fix does not repair `engine/v0.1.2`. This stream's charter
was 3a only (land the config fix, open the PR, report). Cutting `engine/v0.1.3` and re-attesting
is explicitly Master's sequenced next step (RULING-422 s6, steps 2-4), not this stream's. Naming
it here so the record shows the sequence is understood, not forgotten.

## What's left (`restaufwand: 1`)

One item: Master's gate + merge of the PR. Nothing else is owed from this stream. This SOW is
`status: SHIPPED` (the code change), not `CLOSEOUT` — this stream is not relieved of watching its
own PR through review; it stands by for Master's disposition.

## Anchoring block-ids

- `RTB-BOOT-01` — worktree cut + base-hash assertion, both repos
- `RTB-EDIT-01` — the two vitest.config.ts edits, wc -l before/after, diff review
- `RTB-TEST-01` — standalone runs of the two target files
- `RTB-GATE-01` — full `make verify-ci` run, EXIT_CODE=0
- `RTB-COMMIT-01` — explicit-pathspec commit `2b645188`
- `RTB-PUSH-01` — branch push (this stream's own pre-push hook re-ran the full gate a second time
  before allowing the push through — confirms the green is not a fluke of one run)
- `RTB-PR-01` — PR opened against ducktyper `main`
- `RTB-SOW-01` — this filing
