---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 65
n: 65
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: 64
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "ruling: RULING-014"
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 18b868f
last_head_work_repo: 1dcebff
issue_first: true
ledger:
  - claim: q5-genre-backfill-collides-with-the-mutable-field-spec
    state: FINDING
    commit: sow-lint@1dcebff
    check: "Read of the two ruled things against each other. (a) RULING-004 + Sparring binding append: on a LANDED ruling only status/superseded_by/updated/landing_commit mutate in place; everything else append-only; violations FAIL. (b) SOW-62 C1 + my own SOW-64 F.3 sequence a genre: backfill onto landed RULING-001/002/003. genre is NOT in the mutable four. So the backfill as sequenced is a spec violation. Verified in my own shipped code: check_ruling emits ruling-genre-missing whose message reads Q5 backfill item - the linter INSTRUCTS the prohibited action. Not a wording nit: a gate that advises its own violation."
---

# DOCS-SORT SOW-65 - RULING-REQUEST: the Q5 genre backfill is illegal under the mutable-field spec

Found while writing SOW-64s resume pointer. Filed rather than resolved: two RULED things collide
and reconciling them is not mine. Author: DOCS-SORT-5.

## A. The collision
- **Binding spec** (RULING-004 + Sparrings append): a landed ruling mutates ONLY status,
  superseded_by, updated, landing_commit. All else append-only. **Violations FAIL.**
- **Sequenced work** (SOW-62 C1, SOW-63 C, SOW-64 F.3): backfill genre: ruling onto landed
  RULING-001/002/003 once the discriminator ships.
- `genre` is not in the mutable four. **The backfill is the violation.**

## B. My own bug: the linter instructs it
check_ruling (sow-lint@1dcebff) emits: "RULING-001 has no explicit genre: ruling - classified by
filename shape (Q5 backfill item, RULING-004)". A stream reading that WARN and complying would
violate the spec the same linter is meant to enforce. I wrote the spec into the skill and the
message into the code within the same hour and did not see it.

## C. Why nothing may be needed at all
The discriminator already classifies 001/002/003 correctly by FILENAME SHAPE. They grade clean
(zero ERRORs). The genre: field is a convenience for explicitness, not a correctness requirement
for these three. So the WARN may be advising cosmetic work that is also prohibited.

## D. The forks (Master + Sparring)
1. **BACKFILL-BY-POINTER** - the Q5 shape Sparring already ruled for arch-sep: freeze the bytes,
   record classification in a pointer/manifest, never edit a landed ruling. Consistent; needs a
   pointer home. **My lean** - it is the answer already given for the same problem class.
2. **CARVE-OUT** - genre: is metadata, not decision content; permit a one-time backfill as an
   exception. Cheapest, but it puts the first hole in a spec that is one day old.
3. **DO NOTHING + DROP THE WARN** - the discriminator handles them; delete the advisory. Smallest
   footprint, and it stops the linter recommending a violation.
4. **SUPERSEDE** - refile 001-003 as new NNNs with genre:. Correct by the spec and absurdly
   heavy for a metadata field. Named for completeness; I do not recommend it.

## E. What I will do on ANY ruling
Fix the WARN message (B) regardless - the linter must not advise a violation. Whether the message
points at a pointer-backfill, says nothing, or disappears depends on the ruling.

## F. Channel audit (SOW-58 3a)
All decisions/ruling-requests this session are filed in the SOW chain: YES. This finding surfaced
while writing a resume pointer and is filed here rather than mentioned in chat.

## Resume pointer
Cursor DS-65 (RULING-REQUESTED / ESCALATION). Q5 genre-backfill onto landed RULING-001/002/003 is
ILLEGAL under the mutable-field spec (genre is not in the mutable four); my own check_ruling WARN
instructs it. Four forks in D, lean = backfill-by-pointer (the shape Sparring already ruled for
arch-sep). AWAITING Master + Sparring. Fix the WARN on any outcome (E).
FIVE ITEMS NOW WITH MASTER: (1) part-4 split (SOW-63 B); (2) PyPI + Makefile friction-fix (SOW-64
D) - my highest-leverage recommendation; (3) skill relocation (SOW-61 C); (4) skill-check
default-on (SOW-63 D); (5) this. UNBLOCKED AND MINE: migration-design - not started, a fresh
substantial design task, correctly the next sessions opening move.
SESSION STATE: v1 SHIPPED (sow-lint@d4b22c8, on origin). v2 parts 1-3 SHIPPED (sow-lint@1dcebff,
80 tests, dogfood 203/0 honestly). Diary BUILT (fee4fb4, 18 entries, 5 streams). postmortem/
tombstoned frozen. Both skills in sows authoring/ (sow-authoring synced Rev 11->13 at
platform@c029265f; ruling-authoring v1 at 6d31f39, harvested from RULING-001..006). Rev-13 folds
verified on origin (7820bba). Chain 30->65 contiguous, dated, every rev self-linted.

DS5-SOW-65-Q5-MUTABLE-FIELD-COLLISION-FILE-77
