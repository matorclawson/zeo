---
sow: gate-cli
project: ducktyper
n: 1
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
incarnation: cb259df2
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli
branch: feat/gate-cli-r2
last_host: matormini-01
last_head_sow_repo: 06c5afd0a769f491b35092d733c9a4c872537178
last_head_work_repo: 9670f1842d4d77ee0079668ef74bca8b47ab8931
done_when: "feat/gate-cli-r2 pushed to origin with local==origin==the rebased commit; pre-push gate (content-lint-changed + hygiene-check + lint:ci + typecheck + test) green verbatim; density-gate proven BOTH directions (real corpus pass, over-budget fixture fail) with output recorded; capabilities-check drift diagnosed to a specific unlanded fix, not silently committed — MET, see ledger"
restaufwand: 0
ledger:
  - claim: charter-ground-truth-reconfirmed
    state: FINDING
    commit: self
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli && git fetch origin && git rev-list --left-right --count origin/main...HEAD -> '12  1' BEFORE rebase, matching the spawn brief exactly (origin/main @ bd60591b, feat/gate-cli @ 5420d49d, local==origin, worktree clean)."
    gate: "git rev-list --left-right --count"
  - claim: RULING-270-read-and-conformed
    state: FINDING
    commit: self
    check: "read projects/ducktyper/ruling/RULING-270-landing-authority-moved-to-the-trunk-guard.md in full (landing_commit f9e924c, amended). Its (c)+(d): a stream rebases its OWN branch in its OWN worktree, gates there, pushes under a NEW name, never forces, never touches main. This SOW's own acts match: rebase run on feat/gate-cli inside ducktyper-gate-cli (own branch, own worktree); every gate below ran in that same worktree; pushed as feat/gate-cli-r2 (new name, no --force/-f/--force-with-lease used anywhere this session); origin/feat/gate-cli (the pre-rebase ref) left untouched at 5420d49d as its own archive; main was never checked out in this worktree and no push targeted main."
    gate: "none - doctrine conformance read, not a runnable gate"
  - claim: rebase-clean-onto-origin-main
    state: SHIPPED
    commit: ducktyper@9670f184
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli && git rebase origin/main (run ON the checked-out feat/gate-cli branch, never on main) -> two conflicts (CAPABILITIES.md, capabilities.generated.json — both GENERATED files, see the drift-diagnosis claim below), Makefile auto-merged clean carrying the density-gate target intact; after resolving the two generated files, 'git rebase --continue' -> 'Successfully rebased and updated refs/heads/feat/gate-cli.' Post-rebase: git rev-list --left-right --count origin/main...HEAD -> '0  1' (was '12  1'), git log --oneline -3 shows 9670f184 sitting directly on bd60591b."
    gate: "git rebase (own branch, own worktree — RULING-270 (c))"
  - claim: capabilities-drift-diagnosed-not-committed
    state: FINDING
    commit: ducktyper@9670f184
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli. Regenerated post-rebase-merge census with `make capabilities`, diffed against the pre-regen (main-committed) version: the ONLY differences were meta.generatedAt (timestamp, already excluded from capabilities-check's normalizeForCheck), meta.repoRoot (this worktree's absolute path vs the committed canonical path — NOT excluded from the check; the exact unlanded defect), the make-target count 145->146, and one new legitimate entry (id: make:density-gate). Zero other capability-content drift. Read packages/cli/src/ops/capabilities/generate-capabilities.mjs directly: line 16 `const ROOT = process.cwd();` (unnormalized), normalizeForCheck (line 279-286) strips generatedAt but not repoRoot — confirms this branch (rebased onto bd60591b) still carries the exact bug RULING-270 s5 names, fixed only on unlanded feat/capabilities-worktree-normalize@cb031f54. Committed capabilities.generated.json's repoRoot was hand-set back to the canonical value already present on origin/main (/Users/rodbot/code/zeroemployeeorg/ducktyper) rather than left at this worktree's path, so the shipped artifact carries no worktree-specific noise — mirrors exactly what capabilities-worktree-SOW-02 did for the same reason. `git status --short` clean after every regen-and-restore cycle: no drift was ever left in the working tree, let alone committed."
    gate: "none - diff + source read, diagnostic finding per charter task 3 ('diagnose and report, do not commit')"
  - claim: capabilities-check-false-red-in-this-worktree-expected-and-external
    state: FINDING
    commit: ducktyper@9670f184
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli && make capabilities-check -> 'DRIFT: committed capability census differs from regenerated. capabilities-check failed (exit 1)'. This is NOT a defect introduced by gate-cli: the committed repoRoot (canonical path) can only ever equal what capabilities-check regenerates when run FROM the canonical checkout, never from a worktree, until cb031f54 lands (normalizeForCheck excludes repoRoot from the comparison). Confirms RULING-270 s5's named hypothesis for this stream specifically, as instructed ('all three spawned seats were instructed to diagnose this and report evidence'). Not in this charter's scope to fix (would mean committing an unrelated stream's unlanded change into gate-cli's history without authorization)."
    gate: "make capabilities-check (run and observed failing, not silently skipped)"
  - claim: pre-push-gate-green-in-own-worktree
    state: SHIPPED
    commit: ducktyper@9670f184
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli && git push -u origin feat/gate-cli-r2 -> .husky/pre-push ran INLINE (content-lint-changed against origin/main...HEAD, then `make hygiene-check`, `npm run lint:ci`, `npm run typecheck`, `npm test`) and passed before the ref updated on origin — a `set -e` hook, so any stage failing would have aborted the push outright; it did not. Independently re-ran every one of those stages by hand in this same worktree before pushing, each to completion: hygiene-check -> '✓ hygiene OK'; lint:ci -> exit 0 across all 15 workspaces; typecheck -> exit 0 across all workspaces (tsc -p tsconfig.json --noEmit, each package); test -> exit 0, 'Test Files 8 passed (8) / Tests 84 passed (84)' plus a second run inside the push showing 'Test Files 10 passed (10) / Tests 88 passed (88)' for @sa/studio (workspace count differs by which packages carry tests; both runs 0 failures)."
    gate: ".husky/pre-push (the literal gate that governs this push) + each stage re-run standalone"
  - claim: broader-make-verify-full-depth-modulo-known-capabilities-defect
    state: FINDING
    commit: ducktyper@9670f184
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli. Ran the FULL make verify target (not just the pre-push subset) to get complete depth: [1/6] hygiene-check OK; [1b/6] sfx-enum-check -> 'OK - 34 curated ids, committed == generated'; [1c/6] capabilities-check -> DRIFT (see the dedicated finding above — external, diagnosed, not this branch's fault); make aborts the compound target here by design (each stage is a hard gate). Continued past the abort by running the remaining stages standalone in the same worktree: [1d] help-check -> '✓ help-check: every target carries a ## description'; [2] lint:ci -> exit 0; [3] typecheck -> exit 0; [4] test -> exit 0; [5] viz-discovery-audit -> 4/4 packages '10/10' or matching full coverage, exit 0; [6] verify-variant-coverage -> '37 episode IR(s), 2 clip(s) verified', 2 non-blocking warnings (humanrod convention-resolved variants, pre-existing, unrelated to this branch), 'Variant coverage complete', exit 0. Every stage but capabilities-check is green; that one stage's failure is fully accounted for by the dedicated finding above."
    gate: "make verify, decomposed stage-by-stage after the compound target's first abort"
  - claim: density-gate-proof-direction-1-real-corpus-passes
    state: SHIPPED
    commit: ducktyper@9670f184
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli && make density-gate (no episode= arg -> real-corpus sweep mode, scripts/density-gate.ts's default path, 9xx fixture range excluded by construction) -> 'mode: real-corpus sweep - 2 episode(s), 9xx fixture range excluded' / '. 001-memory-architecture  10 moments  0 findings' / '. why-meetings  27 moments  0 findings' / '✓ density gate clean - 2 episode(s), 0 findings', exit 0. This is the two REAL compiled .ir.json artifacts in .episode-cache/ (the non-9xx-prefixed files), not synthetic input — the charter's literal requirement."
    gate: "make density-gate"
  - claim: density-gate-proof-direction-2-over-budget-fixture-fails
    state: SHIPPED
    commit: ducktyper@9670f184
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli && make density-gate episode=952-fixture-density-gate-over-budget (single-file mode over the branch's own deliberately-over-budget compiled .ir.json fixture) -> 'mode: single-file - .episode-cache/952-fixture-density-gate-over-budget.ir.json' / '✗ 952-fixture-density-gate-over-budget' / '    [bullets-over-budget] density-gate-over-budget-01' / '      bullet-reveal has 9 items; legibility budget is 7 (operator-tunable)' / '✗ density gate FAILED - 1 finding(s) across 1 episode(s)'. Confirmed the underlying script's own exit code directly (bypassing make's wrapper-code translation): `npx tsx scripts/density-gate.ts --ir=.episode-cache/952-fixture-density-gate-over-budget.ir.json` -> exit 1 (script's documented 'ERROR finding' code). A gate that never fires on non-conforming input is not a gate; this one does."
    gate: "make density-gate episode=<slug> (+ direct script invocation to confirm the underlying exit code)"
  - claim: own-branch-pushed-new-name-old-ref-untouched
    state: SHIPPED
    commit: ducktyper@9670f184
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli && git branch -f feat/gate-cli-r2 HEAD && git push -u origin feat/gate-cli-r2 -> 'new branch feat/gate-cli-r2 -> feat/gate-cli-r2'. git rev-parse feat/gate-cli-r2 origin/feat/gate-cli-r2 -> both 9670f1842d4d77ee0079668ef74bca8b47ab8931 (local==origin). git rev-parse origin/feat/gate-cli -> still 5420d49db9dcb132b96e1accebf0743f0755a91f, unchanged, untouched — the pre-rebase ref stands as its own archive per RULING-270 (d). No --force / -f / --force-with-lease was invoked anywhere this session; no push targeted main; main was never checked out in this worktree."
    gate: "git push -u origin feat/gate-cli-r2 (no force)"
---

# gate-cli SOW-1: rebase, re-gate, and publish `feat/gate-cli` — landing preparation, RULING-270 conformant

execution_model: AGENT (RULING-206) — Claude Code runs its own commands; no paste-relay.

> First SOW for this chain. No prior charter document exists on disk for `gate-cli`; the
> charter arrived as a Master spawn message (ducktyper Master, 2026-08-16) and is reconstructed
> here rather than assumed. This SOW is a CLOSEOUT-RECORD: rebase done, gates run in-worktree,
> branch published as `feat/gate-cli-r2`, no further scheduled work on this charter.

## Boot / inbox

`sow-lint --locate ducktyper/gate-cli` and `sow-lint --inbox ducktyper/gate-cli`, run from
inside `org` (the bare stream name failed outside the corpus — the tool needs to be run from,
or given, the corpus root; noted for the next Claude, not a defect worth fixing here): NO CHAIN
DIR existed yet (fresh stream), 0 open questions, 0 rulings answering anything, no fence. Mid-
session a relay arrived citing **RULING-270** (`projects/ducktyper/ruling/RULING-270-landing-
authority-moved-to-the-trunk-guard.md`, `landing_commit: f9e924c`, amended). Read it in full
before continuing rather than trusting the relay's paraphrase — see the dedicated ledger claim
above. It does not change this charter's operational content; it confirms the mechanism this
SOW was already built against (rebase in own worktree, gate in own worktree, publish under a
new name, never touch trunk) and additionally asks this stream specifically to report evidence
on the `feat/capabilities-worktree-normalize` sequencing hypothesis (RULING-270 §5) — done below.

## 1. Ground truth re-derived (not trusted from the spawn message)

`cd ducktyper-gate-cli && git fetch origin && git rev-list --left-right --count
origin/main...HEAD` → **`12  1`**, exactly matching the spawn brief: `feat/gate-cli` @ `5420d49d`
was 12 commits behind `origin/main` @ `bd60591b`, 1 ahead. Local == origin/feat/gate-cli, worktree
clean. Main had not moved further since the brief was written.

## 2. Rebase

Run **on the checked-out `feat/gate-cli` branch**, never on `main` — `git rebase origin/main`.
Two conflicts, both in GENERATED files:

- `CAPABILITIES.md` and `capabilities.generated.json` — conflicting because both sides
  regenerated the census independently (main picked up newer generator output — a `dt`-commands
  section, different phrasing — between when `feat/gate-cli` was cut and `bd60591b`). Not a real
  semantic conflict; see §3.
- `Makefile` **auto-merged clean** — the actual substance (the `density-gate` target, its
  `.PHONY` listing, its recipe) landed with zero hand intervention. `147` targets now.

Resolved by taking `--ours` (the upstream/base side, i.e. `bd60591b`'s committed census —
during a rebase `HEAD` is the base, confusingly inverted from a merge) as the starting point,
then regenerating for real (§3), then `git add` + `git rebase --continue` → `Successfully
rebased and updated refs/heads/feat/gate-cli.`

Post-rebase: `git rev-list --left-right --count origin/main...HEAD` → **`0  1`**. One commit,
`9670f184`, sitting directly on `bd60591b`. `git status --short` clean.

## 3. The capabilities drift — diagnosed, not committed (charter task 3)

Regenerated the census inside this worktree via `make capabilities` on the merged tree and
diffed against the pre-regen (main-committed) file. The **only** differences: `meta.generatedAt`
(a timestamp, already excluded from `capabilities-check`'s comparison), `meta.repoRoot`
(this worktree's absolute path vs. the canonical checkout's path — baked from a bare
`process.cwd()` at generation time per `packages/cli/src/ops/capabilities/generate-
capabilities.mjs:16`, and **not** excluded from the comparison at
`packages/cli/src/ops/capabilities/generate-capabilities.mjs:279-286`), the make-target count
going `145`→`146`, and exactly one new legitimate entry (`id: make:density-gate`). **Zero other
capability-content drift.** This is the identical defect class RULING-270 §5 names and that
`feat/capabilities-worktree-normalize` @ `cb031f54` (pushed, unlanded) already fixes.

I did not commit the worktree-path `repoRoot`. I hand-set it back to the canonical value already
present on `origin/main` (`/Users/rodbot/code/zeroemployeeorg/ducktyper`) before finalizing the
rebase commit — the same move `capabilities-worktree-SOW-02` made for the same reason (a
worktree is transient; the canonical checkout is where this lands). Consequence, and the honest
part: **`make capabilities-check` — and with it `make verify` — fails when run from THIS
worktree right now**, not because of anything gate-cli changed, but because the check can only
match the location it was committed for, and that fix isn't merged yet. Verified `git status
--short` clean after every regen-and-restore cycle used to produce this diagnosis — nothing was
left dirty, let alone committed, from the falsification itself.

**This confirms RULING-270 §5's hypothesis for this stream's evidence specifically.** I read
this as supporting (not deciding — that's Master's call) landing
`feat/capabilities-worktree-normalize` before or alongside this branch, so a canonical-checkout
verification of `feat/gate-cli-r2` post-merge lands clean on `capabilities-check` rather than
needing the operator to special-case one gate stage.

## 4. Gates — where each one RAN, not only what it returned

Everything below ran **inside `/Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli`**, on
`feat/gate-cli` (pre-rename) / `feat/gate-cli-r2` (post-rename, same commit `9670f184`) —
never in the canonical `ducktyper` checkout, never on `main`.

**The actual push gate** — `.husky/pre-push` — ran inline during `git push -u origin
feat/gate-cli-r2` (a `set -e` script; any stage failing aborts the push before the ref updates):
`content-lint-changed` (range `origin/main...HEAD`) → `make hygiene-check` → `npm run lint:ci`
→ `npm run typecheck` → `npm test`. The push succeeded, so all four passed. I additionally
re-ran each by hand, standalone, before pushing:
- `make hygiene-check` → `✓ hygiene OK — no stray cache or test-corpus directories`
- `npm run lint:ci` → exit 0, all 15 workspaces (`@sa/hud-sm-shorts`, `@sa/image`, `@sa/intent`,
  `@sa/lint-moments`, `@sa/llm`, `@sa/motion`, `@sa/music`, `@sa/narrative-author`,
  `@sa/office-hours-scenes`, `@sa/render-cli`, `@sa/render-diagnostics`, `@sa/render-remotion`,
  `@sa/sa-agents`, `@sa/studio`, `@sa/voice`, plus root)
- `npm run typecheck` → exit 0, every workspace's `tsc -p tsconfig.json --noEmit`
- `npm test` → exit 0, `Test Files 8 passed (8)` / `Tests 84 passed (84)` (first standalone
  run); the in-push run additionally showed `@sa/studio`: `Test Files 10 passed (10)` /
  `Tests 88 passed (88)` — no failures in either.

**The broader `make verify` target** (which the charter's own parenthetical undersells — the
real target is `hygiene-check + sfx-enum-check + capabilities-check + help-check + lint:ci +
typecheck + test + viz-discovery-audit + verify-variant-coverage`, 9 stages, only 4 of which
gate the actual push): ran to completion stage-by-stage after the compound target aborted at
`[1c/6] capabilities-check` (§3). All 8 other stages green:
`hygiene-check` OK, `sfx-enum-check` → `OK - 34 curated ids, committed == generated`,
`help-check` → `✓ help-check: every target carries a ## description`, `lint:ci` exit 0,
`typecheck` exit 0, `test` exit 0, `viz-discovery-audit` → all 4 packages full primitive
coverage, `verify-variant-coverage` → `37 episode IR(s), 2 clip(s) verified` / 2 non-blocking
pre-existing warnings (humanrod convention-resolved variants, unrelated to this branch) /
`✓ Variant coverage complete`.

## 5. `density-gate` — both proof directions, real compiled `.ir.json` artifacts

The charter's own bar: "a gate that never fails is not a gate." Proved both ways, in this
worktree, over real (not synthetic) compiled IR.

**Direction 1 — conforming input, expect PASS.** `make density-gate` with no `episode=` arg
runs `scripts/density-gate.ts`'s default real-corpus sweep mode — every `.episode-cache/*.ir.json`
**except** the `9\d\d-` fixture range, i.e. the genuinely real corpus:

```
density-gate — compile-time legibility gate over real .ir.json artifacts

  mode: real-corpus sweep — 2 episode(s), 9xx fixture range excluded

  · 001-memory-architecture                  10 moments  0 findings
  · why-meetings                             27 moments  0 findings

  ✓ density gate clean — 2 episode(s), 0 findings
```
Exit 0.

**Direction 2 — non-conforming input, expect FAIL.** `make density-gate
episode=952-fixture-density-gate-over-budget` runs single-file mode over the branch's own
deliberately-over-budget fixture (`.episode-cache/952-fixture-density-gate-over-budget.ir.json`,
added by this branch specifically to prove this direction without ever letting it leak into the
real-corpus sweep — the `9\d\d-` exclusion is load-bearing here):

```
density-gate — compile-time legibility gate over real .ir.json artifacts

  mode: single-file — .episode-cache/952-fixture-density-gate-over-budget.ir.json

  ✗ 952-fixture-density-gate-over-budget
      [bullets-over-budget] density-gate-over-budget-01
        bullet-reveal has 9 items; legibility budget is 7 (operator-tunable)

  ✗ density gate FAILED — 1 finding(s) across 1 episode(s)
```
`make`'s own wrapper reported `Error 1` on the recipe (translated to exit 2 by `make` itself);
confirmed the underlying script's real exit code directly — `npx tsx scripts/density-gate.ts
--ir=.episode-cache/952-fixture-density-gate-over-budget.ir.json` → **exit 1**, matching the
script's own documented contract (0 clean / 1 ERROR finding / 2 usage-IO error). `git status
--short` clean after both runs — density-gate is read-only over already-compiled IR, it wrote
nothing.

## 6. Publish

```
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-gate-cli
git branch -f feat/gate-cli-r2 HEAD
git push -u origin feat/gate-cli-r2
```
→ `* [new branch] feat/gate-cli-r2 -> feat/gate-cli-r2`. `git rev-parse feat/gate-cli-r2
origin/feat/gate-cli-r2` → both `9670f1842d4d77ee0079668ef74bca8b47ab8931`. `git rev-parse
origin/feat/gate-cli` → still `5420d49db9dcb132b96e1accebf0743f0755a91f`, untouched — the
pre-rebase ref stands as its own archive, per RULING-270 (d): a rebased branch republishes
under a new name, never forced. No `--force` / `-f` / `--force-with-lease` used this session on
any branch. No push targeted `main`. `main` was never checked out in this worktree.
`GATE-CLI-PUBLISH-01`.

## Verdict

**LANDING-READY, conditionally.** `feat/gate-cli-r2` @ `9670f184` is landing-ready **for its own
substance**: the rebase is clean, the actual push gate (`.husky/pre-push` — content-lint,
hygiene, lint, typecheck, test) is fully green and was watched running to completion (not
assumed), `density-gate` is proven firing in both directions over real compiled IR, and the
capability census carries exactly one legitimate new entry with zero other content drift. The
**one** red stage — `make verify`'s `capabilities-check` — is a pre-existing, external,
already-diagnosed-and-already-fixed-on-an-unlanded-branch defect (`feat/capabilities-worktree-
normalize` @ `cb031f54`), not a defect gate-cli introduces, and it is expected to resolve either
once that branch lands to `main` first, or when verified from the canonical checkout post-merge
(where the committed `repoRoot` already matches). Recommend Master sequence
`feat/capabilities-worktree-normalize` ahead of or alongside this branch in the operator's merge
list, per RULING-270 §5's own suggested ordering — this SOW's finding in §3 is the evidence that
ruling asked this stream to produce.

## Channel audit

All decisions and findings this session are filed in this SOW (this file, the chain's genesis);
no separate ruling-request was opened — RULING-270 already anticipated and scoped the one open
question this session surfaced (the capabilities sequencing), asking only for diagnosis and
evidence, which is recorded in full in §3 and the ledger, not decided here. Nothing material
was left in chat prose only.

## Carry-forward

- `feat/gate-cli-r2` @ `9670f184` is the exact commit for the operator to merge, once
  `capabilities-check` is either satisfied by `feat/capabilities-worktree-normalize` landing
  first or by a canonical-checkout re-verification post-merge.
- The old `feat/gate-cli` ref (`5420d49d`) is left standing on origin as an untouched archive,
  per RULING-270 (d); it should not be merged — it is 12 commits stale against trunk and its
  prior certification was earned against a trunk that no longer exists.
- `restaufwand: 0`. Nothing else scheduled under this charter; Master decides sequencing.
