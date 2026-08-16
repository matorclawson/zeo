---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 66
n: 66
schema_rev: 13
created: 2026-07-16
updated: 2026-07-16
supersedes: 65
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "ruling: RULING-016"
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 05aa707
last_head_work_repo: 9d78798
issue_first: true
ledger:
  - claim: keystone-hole-in-my-own-check_ruling-found-and-closed
    state: SHIPPED
    commit: sow-lint@9d78798
    check: "REPRODUCED before fixing (DS5-DIAG-119, via uv run python against the REAL RULING-010 frontmatter): status as filed = ACTIVE-AMENDED-SEE-EOF; my shipped check_ruling matched status in (ACTIVE, AMENDED) EXACTLY, so that value hit NO branch; the unlanded variant (landing_commit stripped) returned CLEAN - an in-force ruling with no commit passing the one gate the increment exists for. FIXED by prefix-match (_in_force = startswith ACTIVE or AMENDED; SUPERSEDED likewise). Same probe after: as-filed CLEAN (correct, it IS landed), unlanded variant -> ruling-unlanded. 83 tests green (3 new locking the exact hole + future unknown markers); dogfood 217 passed 0 failed."
  - claim: warn-reword-ratified-by-RULING-014-s2
    state: SHIPPED
    commit: sow-lint@9d78798
    check: "Dogfood output verified: the three ruling-genre-missing WARNs on RULING-001/002/003 now read classification lands in the POINTER artifact, never by editing this landed file - RULING-014 s1. Previously they read Q5 backfill item, instructing the edit the mutable-field spec prohibits. Behavior: a stream complying with the message now performs the legal act."
  - claim: RULING-012-is-cited-as-binding-and-does-not-exist-on-disk
    state: FINDING
    commit: 05aa707
    check: "ls ruling/ -> 13 RULING files, 001-014 with 012 ABSENT. grep -rn RULING-012 -> RULING-013:41 states RULING-012 sequencing holds: parts 1-3 ship first and RULING-013 s3 is titled CO-SIGNED: RULING-012, with three notes. So a ruling that GOVERNED the increment I shipped at 1dcebff is cited as binding, co-signed by Sparring, and is not in the corpus. I built parts 1-3 against a ruling I have never read; it happens to match my SOW-63 lean, which is luck, not verification. SOW-13 failure class at the RULING layer."
---

# DOCS-SORT SOW-66 - SELF-CORRECTION: a keystone hole in my own check_ruling; and RULING-012 is missing

RULING-014 landed and closed DS-65 (backfill-by-pointer, my lean; the WARN fix ratified). Reading
it - to EOF, per its own s3 - found a hole in the code I shipped four blocks earlier. Fixed at
sow-lint@9d78798. One escalation I will not resolve myself. Author: DOCS-SORT-5.

## A. RULING-014 compliance (both items done)
- **s1 DS-65 RULED backfill-by-pointer.** The pointer artifact home is mine to design inside
   migration-design (a manifest/index in ruling/, or lint-side data; DS proposes, Master
   confirms; one deliverable, not a new charter). Carried forward, not started.
- **s2 the WARN fix.** Done and verified in the dogfood output.
- **s3 the read-to-EOF rule.** Followed on RULING-014 itself, and it is what surfaced B.

## B. The hole, and why an enum could never have held
RULING-014 s3 legalises a status MARKER, not a status VALUE: "updates status: to carry an
AMENDED marker (**e.g.** ACTIVE-AMENDED-SEE-EOF)". That "e.g." is the whole thing. My shipped
check_ruling matched `status in ("ACTIVE", "AMENDED")` - an EXACT enum. RULING-010 is filed as
ACTIVE-AMENDED-SEE-EOF, which is in neither branch, so it fell through every check and PASSED.
Strip its landing_commit and it still passed: **an in-force ruling with no commit, clean through
the one gate the increment exists to enforce.** That is the SEAM failure - a green that proves
nothing - in the code I wrote to prevent it, hours old.
The fix is prefix-match (_in_force = status.startswith ACTIVE or AMENDED), not enum extension.
Enumerating today s spellings would break on tomorrow s marker, which is the same bug again with
a later date. Three tests lock it: the exact hole, the landed-clean case, and unknown future
markers.
**How it was found:** not by tests (80 green through the hole), not by the dogfood (217 passed -
RULING-010 IS landed, so the corpus never exercised the bad path). It was found by READING a new
ruling to EOF and asking what it did to my code. The corpus cannot catch a hole it has no
instance of; only reading the spec against the code could. Recon-before-build applies to your
own shipped work when the doctrine under it moves.

## C. Three instrument-layer failures today, one lesson
1. .venv/bin/pytest present but would not spawn - shebang pointing at a pre-move sibling path.
2. system python3 (3.9) has no tomllib - my own probe crashed on my own imports.
3. an exact-match enum silently skipping a check that a new status value made unreachable.
All three: **the instrument was not what I thought it was, and only invoking it the way the gate
invokes it showed the difference.** The diary already holds this lesson (learnings/repo-hygiene/,
prove-the-instrument-the-way-the-gate-invokes-it, harvested by me this afternoon). It now has
three fresh same-session instances from a second stream - real recurrence-door evidence, filed
as counts not prose per RULING-004.

## D. ESCALATION: RULING-012 is cited as binding and is not on disk
`ls ruling/` returns 13 RULING files: 001-014, **012 ABSENT**. But:
- RULING-013:41 - "(RULING-012 sequencing holds: parts 1-3 ship first.)"
- RULING-013 s3 - titled "CO-SIGNED: RULING-012, with three notes"
So RULING-012 governed the sequencing of the increment I shipped at 1dcebff, was co-signed by
Sparring, and **I have never read it because it does not exist in the corpus**. Parts 1-3 shipped
first - which happens to match RULING-012 s cited sequencing and my own SOW-63 lean. That is
LUCK, not verification. I complied with a ruling by coincidence.
This is the SOW-13 loss class at the RULING layer: the decision reached its recipients (013 cites
it, Sparring co-signed it), the RECORD never landed. And it is the sharpest possible case for
RULING-014 s3 s own read-to-EOF rule: **a ruling you cannot open cannot be read to EOF.**
**Master s to resolve, not mine:** locate and file it (my lean - it was written; 013 quotes its
sequencing), or declare the NNN void so the counter has a dated gap instead of a hole. Either
way the corpus should not cite a binding ruling it does not contain.
**Mechanization, not prose** (RULING-004 standing principle): check_ruling_corpus catches
COLLISIONS but has no GAP check - check_n has one for SOWs (n-gap, "ok if VOIDED/retired"). The
rulings counter deserves the same. I found 012 by counting files, not by a gate. ~8 lines, folds
into the pointer-artifact deliverable. Proposed, not built.

## E. Channel audit (SOW-58 3a)
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## F. Carry-forward
1. **Pointer artifact for genre classification** (RULING-014 s1) - mine, inside migration-design.
   Fold in the ruling-gap check (D).
2. **RULING-012** - AWAITING Master (D).
3. **Part 4 split** (SOW-63 B) - awaiting. NOTE: RULING-013:41 cites RULING-012 as already
   sequencing parts 1-3 first, so part 4 may already be ruled in the file nobody can read.
4. **PyPI + Makefile** (SOW-64 D) - my highest-leverage recommendation, awaiting charter.
5. **Skill relocation** (SOW-61 C); **skill-check default-on** (SOW-63 D) - awaiting.
6. **Migration-design** - unblocked, mine, not started. The next session s opening move.
7. **ruling-authoring skill needs a Rev bump**: it documents a four-value status enum
   (ACTIVE|AMENDED|SUPERSEDED|VOIDED). RULING-014 made the vocabulary open-ended. The skill I
   wrote hours ago is already stale by its own staleness rule. Small; folds into the next skill
   touch.

## Resume pointer
Cursor DS-66 (RULING-REQUESTED / SELF-CORRECTION). Keystone HOLE in my own check_ruling found by
reading RULING-014 to EOF and CLOSED at sow-lint@9d78798: status is an open-ended MARKER (s3 says
e.g.), my exact-match enum let RULING-010 (ACTIVE-AMENDED-SEE-EOF) skip the landing_commit gate
entirely - an unlanded in-force ruling passed CLEAN. Prefix-matched; 3 regression tests; 83 green;
dogfood 217/0. WARN re-worded per RULING-014 s2 (points at the pointer artifact, no longer
instructs the prohibited edit). ESCALATED: RULING-012 is cited as BINDING by RULING-013 (s3
co-signs it; :41 says its sequencing holds) and is NOT ON DISK - I built parts 1-3 against a
ruling I never read and complied by luck. Master locates or voids it; proposed a ruling-gap check
(~8 lines, folds into the pointer artifact). NEXT SESSION OPENS ON: migration-design (unblocked,
mine, not started) carrying the RULING-014 s1 pointer-artifact deliverable. Chain 30->66
contiguous, dated, every rev self-linted.

DS5-SOW-66-KEYSTONE-HOLE-AND-MISSING-RULING-FILE-78
