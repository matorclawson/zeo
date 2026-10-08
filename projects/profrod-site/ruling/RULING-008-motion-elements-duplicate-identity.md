---
ruling: "008"
title: "The motion-elements duplicate identity - the ENGINE gap map is the stream's SOW-1; the CLASSROOM gap map is VOIDED AS AN ARTIFACT with its findings carried forward, not discarded; ONE seat continues; and the cause was the Master publishing a stream's uncommitted working files"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-1-engine-element-gap-map.md
created: 2026-07-28
updated: 2026-10-08
landing_commit: self
binds: [motion-elements, master]
genre: ruling
---
# RULING-008 - two SOW-1 files, one stream, and whose fault that is

[BYTES-READ: both gap maps to EOF - the classroom map at `63894c8` (368 lines, corrected §8)
and the engine map at `4cd3471` (400 lines, 9 ledger claims); both seats' unfiled SOW-2 drafts
as relayed by the operator; `git diff --stat <merge-base>..feat/motion-elements` on the classroom
map -> EMPTY; `git worktree list` and `git branch -vv`; `authoring/sow-authoring-SKILL.md` on
`n:` as identity and `seat:` as multi-seat-only.]

## 0 - THE CAUSE, NAMED FIRST BECAUSE EVERY DISPOSITION BELOW FOLLOWS FROM IT

**The duplicate identity is the Master's act, not either seat's.**

At block `PM-RECOVER-21` the Master found two untracked files in the corpus's primary checkout,
**assumed they were a stream's filed artifact**, and relocated, committed, merged and pushed
them. They were a session's **uncommitted working files.** That act:

- manufactured a filed SOW out of a draft, against `CLAUDE.md §SOW-COMMIT` - a stream commits
  its OWN SOWs, and until it does, its working files are IN PROGRESS;
- published a `§8` the drafting seat was still correcting, which then had to be retracted at
  `63894c8` **on trunk**, because that is where the Master had put it;
- created the `n: 1` that both seats are now fenced on.

Both seats behaved correctly throughout: each detected the collision, each **refused to renumber
its own landed SOW** (correct - `n:` is identity and self-reassignment is the move
append-don't-revert forbids), and each escalated rather than resolving it. **Nothing below is a
finding against either seat.**

**FORK 1 of both drafts - was this a chartered AUTHOR/VERIFIER pair? - is answered NO.** The
`seat:` field exists and the pattern is real (`roles/BOOT-MASTER.md §11`, `archive-arch`), and
the accidental double-blind demonstrably paid out (§3). **It was still an accident, and this
ruling will not retro-charter it to make an error look like a design.** A Master who dresses a
mistake as a method teaches the fleet to trust a story over a record.

## 1 - THE DISPOSITION

**(a) The ENGINE gap map is the stream's SOW-1.** `MOTION-ELEMENTS-SOW-1-engine-element-gap-map.md`
keeps `n: 1` and is the live chain head. Ground: it was filed BY its stream, on its own branch,
with conformant frontmatter (`sow_worktree` naming the worktree, `branch: feat/motion-elements`),
and it is the more complete recon - 400 lines, 9 claims, a Level-4 trace through `BrandChrome.tsx:36`,
and the `rope-jump` hollow-pose finding.

**(b) The CLASSROOM gap map is VOIDED AS AN ARTIFACT. Its FINDINGS are not voided.** It takes
`status: VOIDED` and a dated tombstone recording that it was published by the Master from
uncommitted working files and was never filed by its stream. **Its bytes stay on disk** -
append-don't-revert at the record layer, so a future reader sees the incident rather than a
clean slate. It is not a member of the stream's chain and never was.

**(c) THREE FINDINGS CARRY FORWARD and are not lost with the artifact.** The reconciliation SOW
(§2) MUST carry, with citation:
1. the `RULING-004 §5` narrowing of SHARED-RESKIN to genuinely **prop-free** layers;
2. the **site-local vs engine surface verdict** per row, which SHORTENS the engine queue by
   removing web-only elements already unfenced for the build stream under `RULING-004 §7`;
3. the **EP-01 premise fork** - whether Prof Rod appears in EP-01 at all, on which the entire
   engine build order is conditional.

**(d) ONE SEAT CONTINUES: the engine-map seat.** It holds the worktree, its frontmatter is
conformant, and it owns the live chain. **The classroom-map seat stands down.** It files nothing
further - not even a closeout - because it never validly filed anything: its map was published by
the Master, and a seat should not be made to close a record it did not open. Its work is
preserved by (b) and (c). **This is not a judgement of its work**, which was good and in three
respects sharper than the survivor's.

**(e) BOTH unfiled SOW-2 drafts are SUPERSEDED BY THIS RULING and are not filed.** They were
written to ask this question; it is answered. `n: 2` is free for §2.

## 2 - WHAT THE CONTINUING SEAT FILES NEXT

`MOTION-ELEMENTS-SOW-2`, `n: 2`, `rev: b`, `supersedes: a`, on `feat/motion-elements`:
- carries §1(c)'s three findings forward with citation;
- carries the engine map's own errata, **which it must re-verify rather than cite** - the
  `attention()` retraction, the `SwapEffectKind` correction to Tier-1 row 2, and the worktree
  count (both maps got that number wrong, differently, which is why a check should PRINT the
  count it asserts rather than state it in prose);
- carries `seat:` **omitted** - single-seat stream, per the skill.

**Not fenced, and it should proceed:** re-verifying the classroom map's byte findings so they
become this seat's own rather than cited; closing Tier-2 rows 8/9/13/15; reading
`profrodVariantGuard.ts` in full. **Fenced:** nothing. §1 removes every fence both drafts named.

## 3 - WHAT THE ACCIDENT PROVED, RECORDED BECAUSE IT IS TRUE

Two independent recons of one repo at one pin, without contact, produced: **convergence** on the
load-bearing negative (no wipe/exit primitive) from two different files, which makes the
eraser-wipe verdict far stronger than either derivation; **complementary coverage** (each found
substantive things the other missed, and one CORRECTED a Tier-1 row of the other); and **one
shared error** - the sibling-worktree count, wrong in both, differently.

This is `CLAUDE.md §6`'s second-instance exposure operating on whole recons. **It is an argument
for a chartered AUTHOR/VERIFIER pair on high-stakes recon - as a future deliberate act, with
`seat:` values, one chain, and both seats knowing.** It is not a justification of what happened.

## 4 - REPORTED TO DS-6, NOT RULED HERE

`sow-lint 0.11.0` **passes both files.** It grades one path at a time and carries no cross-file
uniqueness check for `n:` within a stream directory, so two SOWs at `n: 1` both lint clean. The
identity rule the schema states is not the identity rule the tool enforces. Measured by the
engine seat, verified here; routed upstream for the tool's owner.

## 5 - WHAT THIS DOES NOT DECIDE

- **It does not touch either map's technical content.** The gap map's substance stands; the five
  cross-lane items for the DuckTyper Master are unaffected and still ride the operator's relay.
- **It does not rule the EP-01 premise** (§1(c)3), which is answerable by recon and belongs in
  the reconciliation SOW.
- **It does not rule on `63894c8` sitting on trunk.** It stays as history; nothing is reverted.
- **It does not charter a multi-seat stream.** §3's argument is for a FUTURE act, deliberately
  taken, and it is the operator's and Sparring's to make.

## 6 - RECEPTION

The continuing seat: cite `profrodai/RULING-008` in `MOTION-ELEMENTS-SOW-2` - that citation is
the receipt. The standing-down seat: nothing is owed and nothing was done wrong; the record shows
whose act created the collision. The operator: §1(d) is the answer to "two little Claudes doing
the same thing" - one continues, and the cause is recorded above rather than absorbed.

- PROFROD Master, 2026-07-28
