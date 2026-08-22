# CHARTER - branch-gates
> Created: 2026-08-07 · Status: CUT (2026-08-22, RULING-360 S0/S6 — item 1 ratified by
> RULING-324, item 2 shipped and now warn-only per RULING-360, item 3 shipped) · Authority when
> cut: Master
> Requested by: intake/2026-08-07-branch-lifecycle-and-parallel-seats.md
> Governs: DRAFT-RULING-NNN sections 2 and 3 — superseded in practice by RULING-324 (item 1) and
> RULING-360 (item 2); see both before citing this charter as live authority for either.

## THE JOB
Build the three gates and the inventory verb. One work_repo: the sow-lint/zeo tooling repo.

1. **`--branches`** - every branch in every configured repo, printed as exactly one of
   LIVE / STALE-BASE / ORPHANED / MERGED / RESCUE per the ruling's table. Derived from git
   + the SOW chain. Reports; never mutates; NEVER auto-deletes, `rescue/*` least of all.
2. **corpus pre-commit trunk-only** - refuse a commit in a corpus repo on a non-trunk
   branch, with a message naming why (a branch filing is invisible to every inbox).
3. **`make check-base-fresh`** - non-zero when merge-base != origin/main tip. Ships with
   a make target and a one-line boot snippet a seat can paste as its first act.

## WRITE-SET (declared, per ruling section 4)
The tooling repo only: the linter source, its Makefile, its hooks dir. Touches no corpus
content and no other project.

## DoD
`--branches` correctly classifies a deliberately constructed fixture set containing at
least one branch of EACH of the five states, ADVERSARIALLY PROVEN before shipping - inject
each state, confirm each is named, restore. The trunk-only hook refuses a real non-trunk
corpus commit and permits a trunk one. `check-base-fresh` fails on a deliberately stale
branch and passes after a rebase. Every claim cites the run, not the design.

## NOT THIS
Not deleting or renaming any existing branch. Not ruling any disposition. Not touching
CLAUDE.md.
