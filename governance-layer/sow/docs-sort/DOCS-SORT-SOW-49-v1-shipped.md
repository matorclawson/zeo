---
sow: docs-sort
project: governance-layer
rev: 49
n: 49
schema_rev: 12
created: 2026-07-12
updated: 2026-07-12
supersedes: 48
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: f99292a
last_head_work_repo: d566781
issue_first: true
ledger:
  - claim: v1-shipped-whole-corpus-zero-fails
    state: SHIPPED
    commit: sow-lint@d566781
    check: "uv run sow-lint on the FULL 9-area repo (491 files) -> 121 passed, 0 FAILED, 370 skipped, rc 0 (DS4-DOGFOOD-FULL-59). Behavioral proof on the real corpus, not a green count. The prior-only FAIL (SOW-28, F-A) and the 4 track-a n-pattern FAILs are cleared per Master per-project-arming ruling."
  - claim: v1-unit-suite-59-green
    state: SHIPPED
    commit: sow-lint@d566781
    check: "uv run --group dev python -m pytest -q -> 59 passed rc 0. 31 (v0.3) -> 59: V1-A(project_of)+V1-B(B1 checksum)+V1-D(per-project n:)+V1-E(F-A)+V1-F(CLI-order)+n-pattern-arming. Additive throughout; no prior test regressed; N4 updated per the ruling (not hidden)."
  - claim: npattern-arming-clears-track-a-live
    state: SHIPPED
    commit: sow-lint@d566781
    check: "uv run sow-lint on quackverse/track-a -> 0 failed, 4 n-pattern-premigration WARNs replaced 4 ERRORs (DS4-VERIFY-NPAT-58). Master ruling applied: unmigrated project WARN-to-backfill, canonical ERROR."
  - claim: v1c-b2-machinery-dormant-not-yet-built
    state: FINDING
    commit: sow-lint@d566781
    check: "V1-C (B2 grandfather-manifest enforcement) is chartered (SOW-44 §3) and its arming ruled (SOW-46, per-project), but NOT YET BUILT. Its ERROR cannot fire pre-migration by construction, so its absence causes ZERO current FAILs - v1 is behaviorally complete without it. V1-C is a clean dormant-until-migration increment, sequenced next."
---

# DOCS-SORT SOW-49 - sow-lint v1 SHIPPED (whole corpus 0 FAILs, behavior-verified)

**Genre: CLOSEOUT-RECORD.** sow-lint v1 is SHIPPED: five features + the n-pattern per-project arming, the full 9-area corpus dogfoods to 0 FAILs (rc 0), and the unit suite is 59 green. This is the behavioral endpoint SOW-44 set - proven on the real corpus, not a green count. V1-C B2 machinery is chartered-but-dormant (its ERROR cannot fire pre-migration; its absence causes no FAIL) and is the one clean increment sequenced next. Author: DOCS-SORT-4.

## §1 What SHIPPED (durable, sow-lint work_repo @ d566781)
Six increments, 31->59 tests, all additive/anchored (no whole-file rewrite of core.py):
- V1-A 64ec4d2 - project_of path-derivation (the project axis, ground not frontmatter).
- V1-B 28495de - B1 project: checksum, wired through lint_file+cli (the migration per-move check).
- V1-D 1fe4c8d - per-project n: scope (collision + gap keyed on project).
- V1-E aa9aeaa - F-A fix (n-revsuffix case-sensitive; SOW-28 cleared; 125 true suffixes kept).
- V1-F 2d92287 - CLI-ordering unit test (Fold-1 coverage gap closed).
- n-pattern arming d566781 - Master ruling SOW-46/47: unmigrated project WARN-to-backfill, canonical ERROR. Cleared the 4 track-a FAILs to WARNs. N4 updated to match the ruling.

## §2 The behavioral proof (SOW-44 §4 discipline, held)
Full 9-area repo (491 files): 121 passed, 0 FAILED, 370 skipped, rc 0 (DS4-DOGFOOD-FULL-59). The two FAIL sources are both cleared: SOW-28 (spurious -rev11, F-A) and the 4 track-a n-pattern (per-project arming). The prior-silent 82% is now CLASSIFIED - the WARN histogram: 121 project-backfill (B1 migration nudge) + 39 n-missing (legacy) + 19 schema-stale + 4 n-pattern-premigration (track-a nudges) + 1 n-gap. Every file passes or carries a non-failing, actionable WARN. That is the linter doing its job on the real corpus.

## §3 What v1 does, end to end
- Walks the corpus; classifies each file by tier (Rev-11-strict / legacy-grandfather / non-SOW-skip) AND by project-axis (canonical <project>/sow/ vs flat-legacy).
- Enforces the keystone (v0), n:/schema_rev: identity (v0.2), governance-docs-first (v0.3).
- NEW in v1: project derivation (V1-A), B1 directory-vs-frontmatter checksum (V1-B), per-project n: scope (V1-D), F-A revsuffix precision (V1-E), CLI-ordering coverage (V1-F), and per-project arming for name-strictness (n-pattern) - the migration-state-keyed grading Master ruled.
- Grades the corpus by EACH PROJECT'S real migration state: unmigrated -> WARN-to-backfill, canonical -> ERROR. The phasing made mechanical (Master framing).

## §4 The one dormant piece: V1-C (B2 shape-freeze), sequenced next
V1-C (B2 grandfather-manifest ERROR for post-freeze non-canonical files) is chartered (SOW-44) and its arming ruled (SOW-46, per-project), but NOT built. It is genuinely dormant: its ERROR cannot fire until a project migrates (the arming ruling), so v1 is behaviorally complete without it and the corpus is 0-FAIL. V1-C is a clean next increment - the B2 machinery (canonical detection reuse, manifest-as-data, date parsing, freeze-undated WARN, the per-project-armed post-freeze ERROR) + tests + re-dogfood. Not declaring it done: it is FINDING-noted as owed, not SHIPPED-claimed.

## §5 What is NOT done (honest boundaries)
- V1-C B2 machinery: chartered, dormant, owed (§4).
- The migration-design SOW (Option 1-via-3 execution): owed after v1, uses v1 B1 check per-move, carries F-D (live-manifest-regeneration) + F-E (relay-notes-are-not-SOWs).
- v1 is a FORM validator (v0.3 boundary preserved): it does NOT run ledger checks against repo bytes - that is C the verifier, a separate tool.
- No renames of track-a files (not my work_repo; active chain).

## §6 Resume pointer
Cursor DS-49 (SHIPPED). sow-lint HEAD d566781, 59 green, whole-corpus 0 FAILs. v1 behaviorally complete. Next (sequenced): V1-C B2 machinery (dormant-until-migration, §4), THEN the migration-design SOW (B3 chain-integrity + F-D + F-E) which makes Option 1-via-3 executable using v1 B1 checksum per-move. Also open: SOW-48 learnings-diary (approved to build) + SOUL.md (research-gated, Sparring authors prompt). Rev-13 amendment set convergent across SOW-40/42 (+ Master charter-cause-is-instrument + exhaustiveness-at-boundaries additions). Chain 30->49 contiguous + dated.

DS4-SOW-49-V1-SHIPPED-FILE-60
