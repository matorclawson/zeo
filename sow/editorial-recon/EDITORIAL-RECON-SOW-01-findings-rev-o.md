---
sow: editorial-recon
rev: o
n: 1
schema_rev: 13
project: editorial-recon
created: 2026-07-15
updated: 2026-07-15
supersedes: n
status: SHIPPED                # checkMatrix built + gated green + committed c74ac8c3; awaiting Master merge
lifecycle: CLOSEOUT-RECORD     # closes the second increment; binds the claim to the commit + behavioral check
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-density-matrix
last_head_sow_repo: 9d8dc46      # sows HEAD at filing (durability tripwire)
last_head_work_repo: c74ac8c3    # THE MATRIX COMMIT (local on feat/editorial-design-density-matrix)
last_host: riverar
issue_first: true
ledger:
  - claim: "MATRIX-DENSITY RULE [SHIPPED — second rule on the merged spine] — checkMatrix walks a moment's matrix diagram and reds on rows / cols / total cells over DENSITY_BUDGETS (8 / 6 / 40, operator-tunable taste defaults). Three new codes: matrix-rows/cols/cells-over-budget. CELLS is its own budget because a matrix can sit inside BOTH axis caps and still be unreadable by area. Wired INTO the fold (invoked alongside checkBullets, not merely defined). Committed c74ac8c3 on feat/editorial-design-density-matrix off the merged tip 4a54e67b (2 files, +111/-4)"
    state: SHIPPED
    commit: c74ac8c3
    check: "BEHAVIOR (not presence): make verify GREEN on the merged tip (VERIFY_RC=0, ER2-MAKEVERIFY-MATRIX-01, 6/6 stages, 0 TS errors, densityReport.test.ts in the run) + fixture pair, 11 tests (ER2-VERIFY-MATRIX-01, isolation test+typecheck+lint:ci rc 0): known-good 6x5=30 -> 0 findings/gate 0; KNOWN-BAD 8x6=48 -> exactly 1 ERROR finding matrix-cells-over-budget/gate 1 (rows 8 and cols 6 are EACH exactly on budget, so it isolates the cells rule); boundary 8x5=40 passes; rows-only 9x2 and cols-only 2x7 fire their own codes; point-cloud diagram skipped; bullets+matrix fold to 4 findings on ONE episode (the spine COMPOSES)"
    gate: "make verify"
  - claim: "MERGE [HELD — Master's clearance] — c74ac8c3 is LOCAL on feat/editorial-design-density-matrix; not pushed (§4). Cut fresh off the merged tip 4a54e67b, one concern, nothing stacked. Base was certified twice at the spine merge, my 2 files are the only delta => the gated green is attributable"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY Master clearing feat/editorial-design-density-matrix -> main (rebase-then-no-ff, §4)"
  - claim: "MERGED-TIP CONTENT-ADDRESS [FINDING — the decided state verified, not assumed] — Master ruled the spine merge done while rev-m was in flight; I did NOT re-litigate (Rev 13 Fold 2 orient-in-the-decided-state), I content-addressed to LAND on it correctly (§SHARED-MAIN). Confirmed: origin/main = 4a54e67b; the rebased spine bc45286d IS an ancestor; my old 75649c39 is NOT (rebase rewrote it — that feat is obsolete); and the rebased blob is BYTE-IDENTICAL to what I proved green (8e60b38de66d5aa8d7cb44eb435fc190bc348f6e local == origin) — the spine that shipped is the spine I gated"
    state: FINDING
    commit: 4a54e67b
    check: "ER2-CONTENTADDR-MERGE-01: git rev-parse origin/main -> 4a54e67b; merge-base --is-ancestor bc45286d origin/main -> YES; 75649c39 -> NO; git hash-object local densityReport.ts == git rev-parse origin/main:<path> -> 8e60b38d... identical; no commits touched densityReport since the merge"
  - claim: "APPLY SAFETY [FINDING — how the full-file write was made safe] — checkMatrix EDITS an existing file. Rather than line-anchored edits or a blind overwrite, the apply HASH-GATED on the prior blob (8e60b38de66d5aa8d7cb44eb435fc190bc348f6e): if the spine were not byte-identical to the state I verified, the script aborts instead of clobbering. §4's full-file rule satisfied by content-addressing, not by trust"
    state: FINDING
    commit: c74ac8c3
    check: "ER2-APPLY-MATRIX-01 §2: git hash-object densityReport.ts -> 8e60b38d... MATCH gate before write; §5 asserts checkMatrix present AND wired (grep 'findings.push(...checkMatrix(m));'); §6 diff --stat -> only my 2 files"
  - claim: "CARRY-FORWARD [HELD — named, not implied] — (a) glossary/citation density rules on the same spine (budgets glossaryEntries 6 / citationLines 8 already reserved in DENSITY_BUDGETS; each is a checkX() helper + its own fixture pair); (b) THE REAL GAP: the compile-time gate CLI / make target that runs densityGate over an authored .ir.json and exits non-zero. Today the walker's gating behavior is proven and rides make verify via vitest; nothing yet runs it over a real authored episode. A NEW target, not retrofitting the warn-only episode-lint"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY: each increment landed separately with its own fixture proof + gated SOW. (b) is the honest distance between 'the rule gates in tests' and 'an over-dense authored episode cannot ship'"
  - claim: "RULING-003 ACTION 2 [HELD — one ears item, carried from rev-n] — bed AUDIBLE instrument-proven on post-MS-09 renders (zero render cost); NO dynamic ducking exists on the episode render path (musicPlan never reads voice events; BGM_DUCK 0.7 is a static gain) — a design state, not an MS-09 regression. Routed to Rod: listen to 925-fixture-spoken-form-notation_9x16_social.mp4"
    state: HELD
    commit: n/a
    check: "none — operator listen verdict. Fine => action 2 closes green with a known design state. Muddy => dynamic ducking on the render path is a NEW charter (Master's to route)"
  - claim: "REV 13 READ [FINDING — schema_rev 13 carried because READ, not to silence a WARN] — Rev 13 (2026-07-14) adds three PROMOTE folds and NO schema change: §3 charter-cause-is-an-instrument (a charter's PROBLEM is real, its CAUSE is a hypothesis — falsify it against live bytes; this stream did exactly that 3x); §0 orient-in-the-decided-state; §2 §DELIVERY-CHANNEL interim (fingerprint-gated downloads, carries its own valid_to). Fields unchanged: n/schema_rev/project"
    state: FINDING
    commit: 4a54e67b
    check: "ER2-READ-REV13-01: claude-md/CLAUDE.md header (Rev 13, 2026-07-14); commit 7820bba diff = three folds + CLAUDE-Rev13.md snapshot; §14 field list unchanged (n:/schema_rev: are Rev 11's)"
  - claim: "FLAT-LEGACY SHAPE [HELD — DOCS-SORT/DS-5 owns; Master confirmed hold] — this chain is one file n:1 with letter-revs a..o; canonical is one file per incrementing n (docs-sort SOW-49 = n:49, supersedes:48). sow-lint WARNs [b2-premigration] (WARN-to-backfill, disarmed pre-migration) — non-blocking. I do NOT rename mid-chain or jump to SOW-02: that IS the migration act, and it would break the walkable chain"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY DS-5's migration ruling for the editorial-recon chain. Until then rev-o+ hold this shape (Master confirmed)"
---

# EDITORIAL-DESIGN — Rev O: matrix-density rule SHIPPED on the merged spine (CLOSEOUT-RECORD)

> rev-o supersedes rev-n. The spine merge landed while rev-m was in flight (Master ruled and executed:
> rebased `bc45286d`, merged `--no-ff` at `4a54e67b`, certified twice). I did not re-litigate it — I
> content-addressed the decided state, confirmed my spine survived the rebase **byte-identical**, cut a fresh
> branch off the merged tip, and landed the second rule. `checkMatrix` is committed at **`c74ac8c3`**, gated
> green. Awaiting merge clearance.

## What shipped

`checkMatrix` — the second rule on the density spine, walking a moment's matrix diagram against
`DENSITY_BUDGETS` (`matrixRows 8` / `matrixCols 6` / `matrixCells 40`, operator-tunable taste defaults),
emitting three error-severity codes and folding in beside `checkBullets`.

**Cells is its own budget, and the known-bad fixture is designed to prove why:** a matrix can obey *both*
axis caps and still be unreadable by area. **8×6 = 48 cells reds on the cells rule alone** — rows (8) and
cols (6) each sit *exactly* on budget, so nothing else can fire. That single case is the argument for the
rule's existence, stated as a test rather than as prose.

**Proven, not asserted** — 11 tests (5 bullet + 6 matrix), isolation green (test + typecheck + strict
lint:ci), `make verify` GREEN on the merged tip (`VERIFY_RC=0`, 6/6 stages, 0 TS errors):
6×5=30 passes · **8×6=48 reds cells-only** · 8×5=40 boundary passes · rows-only 9×2 and cols-only 2×7 fire
their own codes · point-cloud diagrams skipped · **bullets + matrix fold to 4 findings on one episode** —
the spine *composes*, which is the property that makes it a spine and not two scripts.

## Two disciplines worth recording (both content-addressing, one layer apart)

- **Landing on the decided state.** The merge was ruled done while my status rev was in flight. Re-verifying
  is not re-litigating: I content-addressed and found `origin/main = 4a54e67b`, `bc45286d` an ancestor, my
  old `75649c39` **not** one (rebase rewrote it), and the rebased blob **byte-identical** (`8e60b38d…`) to
  what I gated. The spine that shipped is the spine I proved.
- **Making a full-file write safe.** `checkMatrix` edits an existing file. The apply **hash-gated on the
  prior blob** — mismatch aborts rather than clobbers. §4 satisfied by content-addressing, not trust.

## The honest gap (carry-forward, named not implied)

The walker's gating behavior is proven and rides `make verify` **via vitest**. **Nothing yet runs it over a
real authored `.ir.json`.** That compile-time gate CLI / make target — a NEW target, not a retrofit of the
warn-only `episode-lint` — is the distance between *"the rule gates in tests"* and *"an over-dense authored
episode cannot ship."* It is the next increment worth having, ahead of more rules. Glossary/citation rules
(budgets reserved) are the cheap follow-ons.

## RESUME POINTER

`c74ac8c3` local on `feat/editorial-design-density-matrix` off `4a54e67b`, gated green, awaiting Master's
merge (rebase-then-`--no-ff`, §4). On merge: land the compile-time gate CLI over a real IR (my lean) or the
glossary/citation rules — each one concern, own fixture proof, self-linted SOW. Open for the operator:
RULING-003 action 2's listen on `925-fixture-spoken-form-notation_9x16_social.mp4` (audible proven; the
ducking half is a design-state taste call). Chain shape holds flat-legacy until DS-5 rules the migration.
rev-a..rev-n remain the chain; rev-o closes the matrix increment.
