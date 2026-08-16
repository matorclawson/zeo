---
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: a629e74
last_head_work_repo: 974fce4
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 19
created: 2026-07-10
updated: 2026-07-10
supersedes: 18
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "superseded-by: SOW-49"   # CORRECTED 2026-08-16: prior dd71fd0 unrelated; v1 whole-corpus scope shipped and recorded at DOCS-SORT-SOW-49-v1-shipped.md, sow-lint@d566781
lifecycle: DESIGN-MEMO
issue_first: true
ledger:
  - claim: v0-proven-at-corpus-scale-but-insufficient
    state: SHIPPED
    commit: sow-lint@974fce4
    check: "uv run sow-lint <sows>/sow/ → 20 passed, 0 failed, 274 skipped, exit 0, NO crash across 294 files. Parser robust at scale; BUT 94% skipped = v0 alone answers nothing about the bulk of the corpus."
  - claim: v1-design-proposed-not-built
    state: RULING-REQUESTED
    commit: none
    check: "none — Master rules v1 scope + the ast-grep dependency (§8 checkpoint) before any code. prove-first."
---

# DOCS-SORT · SOW-19 · linter v1 — whole-corpus assessment (proposal for Master)

## THE HONEST v0 RESULT (correcting my own overclaim)
I called v0 "done" prematurely. The real result, run against the FULL corpus (not just docs-sort): 20 passed · 0 failed · 274 SKIPPED · exit 0, no crash across 294 files. Two honest halves:
- GOOD: v0's logic is sound and its parser is ROBUST at corpus scale (didn't choke on 15 streams' worth of real, messy, pre-schema files). The keystone check works.
- INSUFFICIENT: it SKIPS 94% of the corpus (no YAML frontmatter → v0 has nothing to read). "274 skipped" tells the operator NOTHING about 274 files. A linter that abstains on the bulk of the corpus does not save the operator time — it leaves them to eyeball 274 files by hand. That is the opposite of the goal.

## THE GOAL (why this matters, stated plainly)
The point of the linter is to SAVE OPERATOR TIME so the little Claudes hum non-stop while the operator does creative work + publishing. A tool that reads 5% of the corpus doesn't do that. v1 must assess 100% — YAML where present, PROSE where not.

## v1 PROPOSAL — whole-corpus structural assessment (power over portability, per operator)
The 274 skipped files are NOT empty — they are full of assessable content in PROSE: status lines (🟢 ACTIVE), ✅ ledgers, DoD/Acceptance sections, commit refs, SHIPPED claims. v0 is blind to it because it only speaks YAML. v1 reads the prose structurally:
1. TIER CLASSIFICATION (every file): pre-§14 (no frontmatter) | frontmatter-no-ledger | §14-conforming-pre-§15 | fully-conforming | malformed. Turns 274 unknowns into a graded backlog.
2. PROSE STRUCTURAL ASSESSMENT via ast-grep (operator's call — POWER over portability): for the 274 non-YAML files, structurally detect status lines, DoD/acceptance headings, ✅/SHIPPED completion markers, commit references. Classify prose SOWs by what they CONTAIN (has-completion-claim vs pure-planning vs stale) so the operator sees which legacy SOWs carry claims worth verifying vs which are just history.
   NOTE: ast-grep is a NEW EXTERNAL DEPENDENCY → §8 dependency checkpoint is MASTER'S to clear (name: ast-grep; https://github.com/ast-grep/ast-grep\; Track C flagged the same dep). Portability cost accepted per operator: a tool that reads 100% of the corpus is worth a dependency; 5% is not.
3. GIT STALENESS (§13, every file): git log -1 per SOW → last-touched date. Flag stale SOWs (untouched for N months) — the §13 discipline, mechanized. (Read-only git log; still FORM/assessment, not truth-verification — that's C.)
4. FILENAME CONVENTION ENFORCEMENT (new, operator-caught live): flag files violating <STREAM>-SOW-<NN>-<slug>.md. LIVE EXAMPLE: a stream just created EDITORIAL-RECON-SOW-01-findings-rev-b.md as successor to ...findings.md — "-rev-b" in the filename is exactly the noise the Rev8 naming convention kills (revisions live in frontmatter rev:/supersedes:). The corpus is GENERATING non-conforming names faster than migration; catch it mechanically.

## THE BOUNDARY (still held — what keeps it buildable + trustworthy)
v1 ASSESSES structure and staleness (read-only, form). It does NOT verify truth — "is that claimed commit real, does that check pass" is C (the verifier), separate tool. ast-grep = structural assessment (B). git-log-of-a-claimed-sha to check existence = starts crossing into C; v1 uses git ONLY for staleness (last-touched), NOT for claim-verification. Keep B (form) and C (truth) separate or the linter becomes un-trustable.

## BUILD SEQUENCE (prove-first, unchanged discipline)
v1a: tier classification (pure-Python, no new dep) — proven against the 289 + the docs-sort ladder. v1b: ast-grep prose assessment (AFTER Master clears the §8 dep) — proven on known prose SOWs. v1c: git staleness + filename check. Each proven before the next. NOT a cathedral.

## OPEN FOR MASTER (rule before build)
1. Clear the ast-grep §8 dependency checkpoint? (power-over-portability, operator's call — but the dep is yours to approve.)
2. Ratify v1 scope: tiers + prose-structural-assessment + git-staleness + filename-enforcement.
3. Confirm the B/C boundary holds (git for staleness only, NOT claim-verification).
4. Cleared to build v1a (tiers, no dep) now, v1b (ast-grep) on dep-clearance?

## THE THROUGH-LINE
v1 is what makes the linter actually save operator time — reading 100% of the corpus, not 5%. Real leverage. STILL not issue #1; the number moves with S1 → P1. But this is the leverage that lets the operator STAY on the number instead of eyeballing 274 SOWs.

## STATE
sow-lint@974fce4 on origin (v0, proven-robust-but-insufficient). sows chain a629e74 + this. §15 tripwire: last_head_sow_repo=a629e74. Cursor DS-19.

DS-SOW19-73
