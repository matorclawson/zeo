---
sow: docs-sort
project: governance-layer
rev: 53
n: 53
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: 52
status: RULING-REQUESTED
resolved_by: "superseded-by: SOW-55"
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: d16ce3f
last_head_work_repo: ebf220d
issue_first: true
ledger:
  - claim: ncollision-arming-landed-correct
    state: FINDING
    commit: ebf220d
    check: "64 tests green (59 + 5 new): cross-stream flat collision -> WARN (n-collision-premigration), unlinked same-stream dup -> ERROR, mixed n:1 group splits correctly, migrated same-project dup still ERROR. Master ruling SOW-52 Option A landed + behaviorally proven. core.py edits held uncommitted (dogfood not yet 0 FAILs)."
  - claim: revchain-false-positive-found-by-dogfood
    state: FINDING
    commit: d16ce3f
    check: "post-arming dogfood: 102 passed / 3 failed. The 3 FAILs = HUD-RECOVERY-SOW-01 rev a/c/d, ALL n:1, supersedes-linked (a->c->d, rev-b intentionally unfiled). This is ONE identity's rev-chain (schema-correct: n is identity, rev lives in frontmatter) mis-read as 3 colliding identities. check_corpus reads n: but NOT supersedes: (grep-proven) -> blind to rev-chains."
---

# DOCS-SORT SOW-53 - RULING-REQUESTED: same-stream same-n rev-chains are NOT collisions (a 2nd-order refinement of the SOW-52 arming ruling)

**To Master, for ruling.** The SOW-52 n-collision arming landed correctly and is behaviorally proven (64 tests). But re-dogfooding surfaced a false positive the ruling's literal form did not cover: **a legitimate `supersedes:`-linked rev-chain sharing ONE `n:` identity is flagged as a same-stream duplicate ERROR.** This is a 2nd-order refinement of the same arming doctrine, not a new question - so I bring it up rather than self-authorize a second change to a just-ruled shipped check. V1-C + arming edits are HELD uncommitted (correct, but dogfood is 3-red on this false positive).

## §1 The arming fix is correct and complete (do not re-litigate)
Master ruled SOW-52 Option A; it landed and is proven: cross-stream flat collision -> WARN (n-collision-premigration); unlinked same-stream dup -> ERROR; mixed group splits per-prefix; migrated same-project dup unchanged. 64 tests green (5 new, condition-4 satisfied). Dogfood went 9 FAILs -> 3 FAILs, and the 8 genuine cross-stream artifacts are now WARN. That half is done.

## §2 The false positive (byte-grounded)
The 3 residual FAILs are all HUD-RECOVERY-SOW-01, n:1:
- rev: a (supersedes: none, DRAFT/RECON) - locate-mainblock
- rev: c (supersedes: b, FINDING/RECON) - scene-layout (rev-b intentionally unfiled, per da83539)
- rev: d (supersedes: c, CLOSEOUT) - stream-closeout

These are ONE SOW identity (n:1) across three revisions - EXACTLY what the schema prescribes (§14: n is identity and increments; rev lives in rev:/supersedes:, NOT in a new n:). The hud-recovery stream did it RIGHT. But check_corpus reads n: only (grep-proven: no supersedes: read in core.py), so it sees three files at n:1 in one stream and calls them a duplicate. It is the linter that is wrong here, not the files.

## §3 Why this is not the same as an unlinked same-stream dup
The SOW-52 ERROR case (correctly kept) is two DISTINCT identities in one stream both grabbing n:34 - a real numbering mistake. A rev-chain is the opposite: ONE identity, many revs, correctly sharing n. The discriminator is `supersedes:`: a set of same-stream same-n files that form a single supersedes-linked chain is one identity (pass); a set that does NOT (two rev:a's, or two unlinked files) is a real duplicate (ERROR). The current code cannot tell them apart because it never reads supersedes:.

## §4 The fork (my lean, not my ruling)
- **Option A - rev-chain exclusion (my lean).** In the same-stream same-n subgroup, read supersedes:/rev:; if the files form a single walkable supersedes-chain (each supersedes the prior, one root), they are one identity -> NO finding (or at most an INFO). Only a same-stream same-n set that is NOT a single chain -> ERROR (real duplicate). Small check_corpus change + reads supersedes:. Returns dogfood to 0 FAILs HONESTLY (the HUD chain is correct and should pass, not be suppressed).
- **Option B - collision keys on (stream, n, rev) instead of (stream, n).** Simpler: two files collide only if same stream AND same n AND same rev. A rev-chain has distinct revs -> no collision. Catches the real dup (two rev:a at n:1) too. Fewer moving parts than walking the chain; does not require supersedes: to be well-formed. My secondary lean - possibly cleaner than A.
- **Option C - route the 3 files to hud-recovery to renumber. REJECTED:** they are schema-CORRECT; renumbering would BREAK a valid rev-chain to satisfy a buggy linter. Fixing correct files to appease a wrong rule is backwards (same instinct as SOW-52 Option B rejection).

## §5 What ships on the ruling
On A or B: a small check_corpus change, landed WITH the held V1-C + arming edits (all one per-project-identity-arming landing), then dogfood to 0 FAILs honestly, THEN SOW-54 closeout records v1 + V1-C SHIPPED bound to the clean dogfood. I lean B (key on rev) as the smaller, more robust change - but A (chain-walk) is more semantically explicit. Master's call.

## §6 One carried finding (not this ruling, banked for migration-design)
arch-sep SEAM-2 (n:34, rev:j, legacy-named -RevN scheme, supersedes:i) is a legacy-named chain whose n was set to a dir-position for continuity. Its cross-stream WARN vs docs-sort n:34 is now correct (different streams). But its naming-scheme mismatch (named-slug + -RevN, pre-Rev-11) is a migration-design classification item, flagged not fixed (foreign chain, not mine to re-scheme). Carry to migration-design.

## Resume pointer
Cursor DS-53 (RULING-REQUESTED, ESCALATION). n-collision arming LANDED + proven (64 tests); V1-C machinery correct (0 b2-postfreeze). Held uncommitted: V1-C edits + arming edit, because dogfood is 3-red on a rev-chain FALSE POSITIVE (HUD-RECOVERY n:1 a/c/d is a correct supersedes-chain misread as a dup; check_corpus reads n: not supersedes:). Lean: Option B (collision keys on stream+n+rev, so rev-chains don't collide). On ruling: land the refinement WITH the held edits, dogfood to 0 FAILs honestly, then SOW-54 closeout. Chain 30->53 contiguous + dated.

DS5-SOW-53-REVCHAIN-COLLISION-REFINEMENT-FILE-65
