---
sow: typeface
project: profrod-site
rev: c
n: 3
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: b
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/profrodai/org
branch: main
last_host: matormini-01
last_head_sow_repo: 1148730a5f05adfa438715539c7e24624bbd42dc
last_head_work_repo: 1148730a5f05adfa438715539c7e24624bbd42dc
issue_first: true
resolved_by: "ruling: RULING-016"
ledger:
  - claim: routed-gothic-approved-and-fork-closed-in-its-favour
    state: FINDING
    commit: 255604b
    check: "grep -n 'THE CHECKPOINT IS DISCHARGED. ROUTED GOTHIC IS APPROVED' projects/profrod-site/ruling/RULING-016-routed-gothic-approved-and-the-silent-probe.md -> match at s0; TYPEFACE-SOW-2 s1 (landed 3830ae4) records the operator's verbatim verdict 'routed gothic looks great' and states the SOW-1 fork (Routed Gothic vs National Park) CLOSED in Routed Gothic's favour."
  - claim: font-binary-mechanics-settled
    state: FINDING
    commit: 2c8dd93
    check: "grep -n 'CONTOURS' projects/profrod-site/ruling/RULING-020-the-font-binary-mechanics.md -> A1(a) resolves RULING-012 s5's centerline fence at 13x the threshold; RULING-020 s2-s4 (landed 484a6a7) place the binary at vendor/fonts/ with FONTS.manifest and make check-fonts as build's gate; A1(b) (landed 2c8dd93) corrects the count to nine artifacts, nine manifest rows."
  - claim: stream-relieved-nothing-owed
    state: FINDING
    commit: 29899b9
    check: "grep -n 'typeface IS RELIEVED AND CLOSES OUT' projects/profrod-site/ruling/RULING-031-four-false-opens.md -> s3 (landed 29899b9): charter discharged, make check-fonts is build's by RULING-020 s4; this filing is the CLOSEOUT that section ordered."
  - claim: false-open-caused-by-clearing-act-assigned-to-the-relieved-seat
    state: FINDING
    commit: 1148730a5f05adfa438715539c7e24624bbd42dc
    check: "grep -n 'the clearing act does not belong to the relieved seat' ruling/RULING-038-the-migration-was-orderly-and-the-board-is-four-fifths-false.md -> s2a names the mechanism this filing repairs: RULING-031 relieved typeface in the same breath it assigned typeface the closing act, an unsatisfiable obligation, so RULING-038 reassigns the act to a spawned seat."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# TYPEFACE SOW-3 - closeout: Routed Gothic settled, the stream relieved, and the false-open explained

**Created:** 2026-08-07 - **Last-updated:** 2026-08-07 - **Status:** CLOSEOUT

> Filed by a short-lived seat spawned in the `typeface` stream, per `RULING-038 s2a/s6`:
> *"when a stream is relieved, resting or handed over, the MASTER spawns a short-lived
> seat in that stream to file its closing SOW."* This is that filing. The stream is not
> reopened by it and stands down again on the same terms `RULING-031 s3` set.

## 0 - WHY THIS FILING EXISTS, AND WHY IT IS NINE DAYS LATE

`RULING-031 s3` (landed `29899b9`, 2026-08-01) RELIEVED `typeface` and ordered a
CLOSEOUT citing `RULING-016` and `-020`. **The stream never filed one.** It sits `HELD`
at `TYPEFACE-SOW-2`. `RULING-038 s2a` (landed this session) diagnoses why: `RULING-031`
assigned the clearing act to the very seat it relieved in the same sentence. *"A relieved
stream has no next filing."* Three streams share this defect (`typeface`, `motion-elements`,
`build`); `RULING-038` rules the act belongs to whoever is running, not to the relieved
seat, and spawns this seat to perform it. **That is the whole of s0** - nothing here
reopens a decision; it closes a filing gap nine days old.

## 1 - THE SUBSTANCE, FOR THE RECORD (ledger claims 1-3)

**Routed Gothic is the approved face.** `RULING-016 s0` (landed `255604b`, 2026-08-01):
*"Operator, 2026-08-01: the face is Routed Gothic."* `TYPEFACE-SOW-1 s2` proposed it
against the National Park fallback; `TYPEFACE-SOW-2 s1` (landed `3830ae4`) records the
operator's verdict verbatim - *"routed gothic looks great"* - and states plainly: **the
SOW-1 fork is CLOSED in Routed Gothic's favour**, the fallback banked but reachable only
by a new approval.

**The binary mechanics are settled.** `RULING-020` (landed `484a6a7`, amended `2c8dd93`,
2026-08-02) places the font at `vendor/fonts/` - outside `publicDir` so never served,
outside `src/` so never accidentally bundled - with `OFL.txt` beside it and
`FONTS.manifest` colocated. The centerline fence `RULING-012 s5` opened resolved
**CONTOURS**, thirteen times the threshold, unanimous across all nine artifacts; the
release ships nine files (three widths x three postures), not one, and A1 corrects the
manifest to nine rows. `make check-fonts` is a new instrument and it is **`build`'s to
author and wire** (`RULING-020 s4`), folded into the `check-vendor` wiring `build`
already owed.

**Nothing remains that `typeface` owns.** `RULING-031 s3` states it directly: *"the nine
artifacts and the licence landed at `vendor/fonts/`, and `make check-fonts` - the last
thing its work implied - is `build`'s."* This filing changes no claim in `RULING-016`,
`-020`, or their amendments; it only records that the chain read them and closes on them.

## 2 - WHY THE BOARD CARRIED A FALSE OPEN FOR NINE DAYS (ledger claim 4)

**One honest paragraph, because it is the actual lesson.** `RULING-031` got the diagnosis
and the mechanism right - name the ruling, file a `resolved_by` in the stream's next
filing - and then handed that mechanism to a stream it simultaneously told to stand down.
A relieved seat has no next filing by construction, so the prescription could not execute:
it read as a decision and produced nothing, the `RULING-012` *"ruled, cited, never filed"*
pattern in administrative form. `sow-lint --triage` kept reporting `typeface SOW-1` as an
open question not because anyone disagreed with `RULING-016`, but because the one entity
capable of writing the closing bytes had already been sent home. The fix `RULING-038 s2a`
supplies is structural, not procedural: **the clearing act belongs to whoever is running**,
so a Master spawns a short-lived seat rather than leaving the obligation with a stood-down
one. This filing is that spawn's product.

## 3 - `resolved_by` PLACEMENT, AND THE APPEND-ONLY CONSTRAINT

`RULING-038 s2a` states the field's shape and home: *"the `resolved_by` line lives on the
ASKING SOW as a quoted `kind: target` pair ... Because a SOW is append-only (s5), the
closure is filed as a **successor SOW at a resting status carrying the line**, never as an
edit to the landed one."` `TYPEFACE-SOW-1` is landed and this stream may not edit it
(`CLAUDE.md s5`). Accordingly `resolved_by: "ruling: RULING-016"` is carried in **this**
file's frontmatter, not `SOW-1`'s.

**Read against the tool, not just the ruling, before claiming this closes the board row:**
`sow_lint/core.py:2132-2185` (`awaiting_ruling`) computes the OPEN bucket by scanning every
file whose OWN `status:` is `RULING-REQUESTED` and calling `check_resolved_by` on THAT
SAME file's frontmatter (`core.py:2172`) - it does not look at a successor. `TYPEFACE-SOW-1`
keeps `status: RULING-REQUESTED` forever (append-only) and carries no `resolved_by` of its
own, so **placing the line here does not, by the tool's present mechanics, remove
`typeface SOW-1` from `sow-lint --triage`'s OPEN list** - only from the separate NEEDS
MASTER stream-count and the NEEDS-A-SUCCESSOR bucket, both of which key off the stream's
**latest** status (`board_rows`), which this filing changes to `CLOSEOUT`. Measured
baseline before this filing, `sow-lint --triage`:

    NEEDS MASTER - a ruling is owed (1 streams, 4 open questions)
       profrod-site/copy SOW-6  (2026-08-07)
         OPEN  build SOW-16  asked 2026-08-05
         OPEN  copy SOW-5  asked 2026-08-07
         OPEN  motion-elements SOW-4  asked 2026-07-29
         OPEN  typeface SOW-1  asked 2026-08-01

**This is reported, not worked around**, per the spawning brief's own instruction. If the
Master wants `typeface SOW-1` to stop printing under OPEN specifically (as opposed to
merely leaving the `NEEDS MASTER` stream list, which this filing does clear), the tool's
`awaiting_ruling` needs the same CLOSEOUT-suppression `needs_successor` already applies -
a mechanism gap, not a filing gap, and outside this seat's charter (`src/` and tooling are
fenced; this seat files SOWs).

## 4 - `done_when:` / `restaufwand:` - NOT CARRIED, AND WHY

`RULING-038 s4` item 3 keeps `done_when:`/`restaufwand:` **required on a WORKING status**
(`DRAFT | DESIGN | PROGRESS | RULING-REQUESTED`). This filing's status is `CLOSEOUT` - a
RESTING status under the terminal-state rule - so neither field is carried here, matching
every other resting-status filing in this corpus (`TYPEFACE-SOW-2`, `BUILD-SOW-25`, none
of which carry them either). There is no working plan left in this stream to measure
distance-to-done against.

## 5 - CHANNEL AUDIT AND STAND-DOWN

All decisions and findings in this filing are recorded here, in the SOW chain - none in
chat. No exceptions. **The stream is relieved** (`RULING-031 s3`, unchanged by this
filing) and stands down again on the same terms: nothing is owed, no fence remains open,
and no successor act is implied. A future Claude landing in `typeface/` resumes: this
file, then `RULING-031 s3` for the relief, then `RULING-016`/`RULING-020`+A1 for the
substance. `RULING-038` itself, not this stream, owns the mechanical receipt of whether
`sow-lint --triage`'s OPEN bucket clears - s6 commits the spawning seat to running that
check across all three closures together.

- typeface (spawned closeout seat), for `RULING-038 s2a/s6`, 2026-08-07
