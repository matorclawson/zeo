---
sow: docs-sort
project: governance-layer
rev: 62
n: 62
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: 61
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 50df663
last_head_work_repo: 50df663
issue_first: true
ledger:
  - claim: ruling-authoring-skill-v1-shipped
    state: SHIPPED
    commit: 6d31f39
    check: "authoring/ruling-authoring-SKILL.md tracked, 107 lines, elision-clean. Teaches the four genres + seam rule, the harvested frontmatter (11 fields present in all 6 live rulings), the landing_commit in-force gate (ACTIVE requires non-empty; self valid), the BINDING mutable-field spec (only status/superseded_by/updated/landing_commit mutate in place; all else append-only; violation FAILS), amend-vs-supersede, the enums, and a before-you-file gate carrying self-lint + channel audit. Behavior: the convention was HARVESTED from RULING-001..006 by reading all six frontmatter blocks, not authored from the design doc alone - so the skill teaches what the corpus actually does."
  - claim: six-drift-findings-in-live-ruling-corpus
    state: FINDING
    commit: 50df663
    check: "Read of all 6 RULING frontmatter blocks (DS5-RECON-88): (1) genre: ruling present in 004/005/006, ABSENT in 001/002/003 - the discriminator field is already inconsistent, confirming SOW-59 5e.2 that genre must be EXPLICIT and needs backfill; (2) status: AMENDED in live use (002, 005) - no enum documented it; skill now does; (3) RULING-003 records its amendment as a YAML COMMENT on updated:, not structured data - the exact case the mutable-field spec governs; (4) scope: has an undeclared 3-tier vocabulary stream:<id>/program:<name>/org; (5) requested_by: mixes paths (001,002,004) and prose (005,006); (6) ruling/ holds 4 NON-ruling genres (DIRECTIVE, SPARRING-COSIGN, LANDING-NOTE, a Motion-Grammar Lexicon) - discriminator input. All FROZEN and flagged; foreign authors bytes untouched (circle of control)."
---

# DOCS-SORT SOW-62 - CLOSEOUT: ruling-authoring skill v1 shipped; six drift findings in the live ruling corpus

Chartered by Master (my SOW-60 E.3 raise, accepted). The operator saw the gap first: a Master
took the initiative and authored six rulings with no skill to author them against. So the skill
was HARVESTED from those six, not invented from the design doc - the corpus is the ground.
Author: DOCS-SORT-5. Skill at 6d31f39.

## A. What shipped
authoring/ruling-authoring-SKILL.md (107 lines), in the SOWS repo beside ruling/ and claude-md/ -
governance lives with governance. NOTE: this is a NEW artifact, so placing it here does not
front-run the OPEN relocation ruling (SOW-61 C) about MOVING the sow-authoring skill out of the
platform repo - that question is still Master + Sparring s. If they rule the sows repo is the
governance-skill home, this skill is already there and sow-authoring joins it.
It teaches: the four genres + the cross-reference-never-duplicate seam; the harvested frontmatter;
the landing_commit IN-FORCE GATE (ACTIVE requires non-empty; self valid); the BINDING mutable-
field spec; amend-vs-supersede; the enums incl. AMENDED (live, previously undocumented); what a
ruling BODY must carry (the ground, not just the verdict); naming; and a before-you-file gate
carrying SELF-LINT + the channel audit.

## B. The harvest (why recon-before-build was not ceremony here)
Reading all six frontmatter blocks found a real convention AND six drifts the design doc could
not have told me. If I had authored the skill from RULING-004 alone, it would have taught a
convention the corpus does not follow and would have missed every finding in section C.
The convention, present in all six: ruling / title / authority / scope / status / supersedes /
requested_by / created / updated / landing_commit / binds. landing_commit is in ALL six - the
in-force gate is already honored in practice; the skill and check_ruling only make it explicit.

## C. Six drift findings (FROZEN and flagged - foreign bytes, never rewritten)
1. **genre: ruling present in 004/005/006, ABSENT in 001/002/003.** The discriminator field is
   already inconsistent. Confirms SOW-59 5e.2 (explicit-not-inferred) and is a backfill item for
   the v2 increment (Q5-class: backfill by pointer, never move bytes).
2. **status: AMENDED is in live use (002, 005) and no enum documented it.** The skill now does.
3. **RULING-003 records its amendment as a YAML COMMENT** on updated:, not as structured data.
   Precisely the case the mutable-field spec governs. Skill says: do not copy this shape.
4. **scope: has an undeclared 3-tier vocabulary** - stream:<id> | program:<name> | org. Now
   documented. (org appears on 004/005 - the scope: org seam Master flagged is already LIVE, not
   hypothetical: two org-scope rulings exist in THIS repo that other projects cannot see.)
5. **requested_by: mixes paths and prose** (paths in 001/002/004; prose in 005/006). Skill says
   by PATH; a prose requested_by is not machine-followable.
6. **ruling/ holds four NON-ruling genres** - Sparring directives (1, 2, 2a), SPARRING-COSIGN-002-
   005, LANDING-NOTE, and a Motion-Grammar Consolidated Lexicon. Per RULING-004 directives and
   relay traffic are coordination, not decisions. This is direct discriminator input: the
   dispatcher cannot assume everything in ruling/ is a RULING. Classification is Master s.

## D. Channel audit (SOW-58 3a)
All decisions/ruling-requests this session are filed in the SOW chain: YES. The six drift
findings are filed HERE rather than mentioned in chat - they are findings about Master s own
artifacts and belong in the record where Master byte-reviews them.

## E. Carry-forward
1. **v2 lint increment** - CHARTERED (RULING-004; my SOW-59 5b spec). NEXT, and now better
   specified by section C: the discriminator must handle ruling/ containing non-rulings (C6), the
   genre: backfill for 001-003 (C1), and check_ruling s append-only half is GIT-AWARE (diff
   against the landing_commit blob) - unlike every v1 check, which is single-file. That is the
   load-bearing architecture fact for the build.
2. **OPEN: skill relocation ruling** (SOW-61 C) - and C4 sharpens it: org-scope rulings ALREADY
   exist, so where cross-project artifacts live is a live problem, not a future one.
3. **Migration-design.** learnings/, ruling/, authoring/ are GENRE-dirs, not projects.
4. **Q5 ruling-backfill** - waits on the discriminator (RULING-004) so it lands quiet; C1 gives
   it its first concrete work item (genre: on 001-003).

## Resume pointer
Cursor DS-62 (SHIPPED / CLOSEOUT-RECORD). ruling-authoring skill v1 at 6d31f39 (sows repo,
authoring/), harvested from RULING-001..006. Six drift findings filed (genre missing on 001-003;
AMENDED undocumented; comment-amendment; scope 3-tier; requested_by mixed; ruling/ holds 4
non-ruling genres) - all frozen, none rewritten. NEXT: v2 lint increment (chartered) - spec
sharpened by C: discriminator handles non-rulings in ruling/, genre backfill for 001-003, and
check_ruling append-only is GIT-AWARE (landing_commit blob diff), not single-file. Chain 30->62
contiguous + dated.

DS5-SOW-62-RULING-SKILL-AND-DRIFT-FILE-74
