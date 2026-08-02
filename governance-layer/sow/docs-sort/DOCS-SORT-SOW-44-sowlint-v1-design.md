---
sow: docs-sort
project: governance-layer
rev: 44
n: 44
schema_rev: 12
created: 2026-07-12
updated: 2026-07-12
supersedes: 43
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: ca487c7
last_head_work_repo: e3e6abe
issue_first: true
ledger:
  - claim: v0.3-baseline-green-verified
    state: FINDING
    commit: sow-lint@e3e6abe
    check: "uv run --group dev python -m pytest -q -> 31 passed rc 0 (DS4-BASELINE-27); v0.3 HEAD == origin/main; the A/A baseline v1 must preserve"
---

# DOCS-SORT SOW-44 - sow-lint v1 DESIGN (against the decided corpus shape)

**Genre: DESIGN-MEMO. status DESIGN - no code has landed.** This charters the v1 build; the build follows in a progress rev once this design is on file. work_repo is sow-lint (NOT same-as-sow_repo - v1 is linter code, a different repo from this SOW sows home; ONE work_repo, stated). Author: DOCS-SORT-4.

## §1 Why v1, and what decides its shape
sow-lint v1 was HELD behind the structure ruling; SOW-43 closed that (Option 1-via-3, B1-B4, grandfather manifest frozen 2026-07-12), and the operator sequenced v1 BEFORE the migration - correctly, because the migration per-move safety check IS a v1 rule (B1 directory-vs-frontmatter agreement). So v1 is built first, and the migration then executes against a linter that can verify each move.

## §2 The ground v1 builds on (recon banked, not assumed)
- v0.3 internals (DS4-RECON-04, full read of core.py/cli.py): discovery is iter_sow_files -> rglob when root is a dir; lint_file runs keystone + check_n + check_schema_rev per file; check_corpus aggregates n-collision/gap; cli.py does governance-first (--skill) then per-file then corpus. The walk EXISTS and is wired.
- The 82% SKIP (DS4-RECON-05): 279/342 sow/ files SKIP for no-frontmatter - walked-and-dropped, not un-walked. v1 job is classify, not make-it-walk.
- Test seam (DS4-RECON-V1-26, full read of test_identity.py): N1-N8 (n:), S1-S5 (schema_rev:), K1/K3 (keystone-still-bites), 2 era-gating tests. Fixtures MIRROR THE REAL CORPUS by design - v1 tests follow that discipline.
- Baseline GREEN (DS4-BASELINE-27): 31 passed rc 0 at e3e6abe. The A/A baseline.

## §3 The v1 additions (ALL additive to v0.3 - append-don't-revert; each gated + tested)
Ordered by dependency. Each lands as its own commit, gate green (all prior + new) before the next. No whole-file rewrites - targeted additions to core.py + new test files.

V1-A. Project-scoped discovery (B1/B2 foundation, space-safe). Discovery gains project-awareness: walk <project>/sow/<task>/ and derive each file project from its path. MUST be space-safe (F-B: directional-facing dir has a literal space - pathlib rglob handles this; the hazard is in any shell helper, not the Python walk). During the PHASED migration both shapes coexist (flat sow/<task>/ legacy + <project>/sow/<task>/ canonical), so discovery classifies a file location-tier, it does not assume one shape. Test: fixtures for both layouts; project derived from path; space-in-dirname fixture.

V1-B. project: mandatory + B1 directory-vs-frontmatter agreement (LOAD-BEARING). The binding the migration leans on. project: becomes a checked field; for a canonical-shape file, project: frontmatter MUST agree with the parent project dir or ERROR (project-mismatch). Era-aware like n:: strict where canonical shape / declares project:; WARN-to-backfill on legacy flat files that predate the field (grandfathered by B2). A misfile is caught by lint AND visible to the eye (ground+instrument, §6). Tests: canonical file project: agrees -> pass; disagrees -> ERROR; legacy flat no project: -> WARN not ERROR; B1 baseline 0 files declare project: today.

V1-C. B2 grandfather manifest enforcement (dated boundary). The frozen manifest (SOW-43 §3, freeze 2026-07-12) becomes the linter boundary: legacy areas EXISTING bytes pass; a NEW file (created > freeze date) outside canonical shape ERRORs. The freeze date + legacy area list live as linter config (a manifest file the linter reads, not hardcoded - a future freeze update is a data edit, not code). New keyed off the file created: frontmatter date vs the freeze date. Tests: legacy-area file created before freeze -> pass; new file outside canonical created after freeze -> ERROR; canonical new file -> pass.

V1-D. Per-project n: scope. Today check_corpus scopes n-collision/gap across the whole flat set. Under the project axis, n: increments PER PROJECT - so collision/gap scope becomes per-project. Additive change to check_corpus grouping key (add project to group-by). Tests: same n: in two different projects -> NO collision; same n: same project -> collision (extends N6).

V1-E. F-A fix: -Rev\d false-positive -> true trailing chain-marker. v0.3 _REVSUFFIX_RE fires on the DESCRIPTIVE slug token -rev11 in DOCS-SORT-SOW-28-impl-a-skill-rev11 (the corpus ONLY current FAIL, spurious). Sparring affirmed the fix: match only a TRUE trailing chain-marker, not any slug ending in rev<digits>. A chain-suffix is -Rev<N> appended AFTER a complete slug, distinguishable from a slug WORD ending in a version number. Candidate: require -Rev<N> to be the entire final hyphen-segment AND the preceding segment a non-empty slug. Exact regex proven by test, not asserted. Tests (the currently-MISSING distinction - the falsifiable proof): SOW-28-impl-a-skill-rev11 -> NO n-revsuffix; -foo-Rev2 -> still ERROR (preserve N3). Both in one test so the boundary is pinned.

V1-F. The queued CLI-ordering pytest (Fold-1 honest coverage gap). Fold-1 governance-docs-first print-order is CLI-verified, not unit-tested (stated honestly in SOW-39). v1 adds the unit test: governance/skill block prints BEFORE the per-file corpus block. Closes the coverage gap the ledger admitted.

## §4 Whole-corpus dogfood is IN the gate (behavior not presence)
v1 SHIPPED check is not tests-pass - it runs v1 against the REAL 459-file corpus and asserts the delta is intended: the one spurious FAIL (SOW-28) becomes PASS (F-A), no NEW fails introduced, the 82% SKIP is now classified (WARN-to-backfill on legacy SOWs, not silent drop). The dogfood-delta is the behavioral proof, run in the gate, not asserted. (QuackVerse Stream-B lesson: a green test count that proves nothing about the real corpus is presence, not behavior.)

## §5 What v1 does NOT do (scope discipline)
- Does NOT execute the migration (that is the migration-design SOW, next). v1 is the TOOL the migration uses; building the tool is not moving files.
- Does NOT edit CLAUDE.md or the skill (governance-doc changes are Master Rev; the skill re-sync is platform/Impl-A).
- Does NOT run ledger checks against repo bytes (that is C the verifier, a separate tool - v0.3 stated BOUNDARY, preserved: v1 is a FORM validator).
- No new dependencies without a Master checkpoint (§8) - v1 needs none (pyyaml declared; manifest is plain data).

## §6 Build plan (scripted execution per the session §2 lesson)
Each increment: targeted edit -> uv run --group dev python -m pytest -q green (all prior + new) -> commit (flat msg, explicit path, APPLY!=COMMIT) -> next. The final SHIPPED claim check runs the gate AND the whole-corpus dogfood-delta. Filing + commit steps use downloaded scripts with fail-fast guards, never pasted &&-chains (the two block-halt failures this session, banked SOW-43 §5).

## §7 Resume pointer
Cursor DS-44 (DESIGN - v1 chartered, no code landed). Baseline green at e3e6abe (31 tests). Next: build V1-A..F additively in sow-lint (work_repo), gate after each, whole-corpus dogfood in the SHIPPED gate. Then the migration-design SOW (B3 chain-integrity, B1 bump, B2 manifest) uses v1 B1 check per-move. F-A/F-B/F-C carried: F-A is V1-E (with the missing distinction test), F-B is V1-A space-safety, F-C (27-file quackverse drift) is exercised by the whole-corpus dogfood. Chain 30->44 contiguous + dated.

DS4-SOW-44-V1-DESIGN-FILE-28
