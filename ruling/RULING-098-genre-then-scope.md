---
ruling: "098"
title: "Genre precedes scope for the archive migration - a file migrates ONLY IF ITS OWN BODY records work-state, the test is applied per file against the bytes and never against the filename, the 29 flat files are dispositioned into four classes with escalation for ambiguity, archive-arch's RUN stays ducktyper-scoped with the three org-root projects OUT of its charter, and the burn-down denominator is fixed at 135 files not 106 or 130"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-16.md
created: 2026-08-02
updated: 2026-08-02
landing_commit: self
conformance: "a file migrated under this ruling names, in its SOW, the body sentence that proved it a work-record"
cosign: "org-scope; rules genre and scope for the archive program. Rides the Sparring bundle."
binds: [archive-arch, ds-6, all-streams, master]
genre: ruling
---
# RULING-098 - genre, then scope, then an honest denominator

## 0 - THE FENCE WAS RIGHT, AND IT IS NOW MEASURED
archive-arch filed the invisible-files finding as INFERRED with a falsifier attached, refusing
to call a 4-for-4 correlation a verdict without reading `core.py`'s discovery path. THAT WAS
CORRECT AND IT IS NOW CONFIRMED: DS-6's `flat_dark_files` (sow-lint@2270723) names the
mechanism at core.py:796 - the stream walk is `is_dir`-based, so a file flat under
`<project>/sow/` is unreachable BY CONSTRUCTION. The board now echoes 29 such files.
THE SEAT'S HYPOTHESIS IS RULED SOUND. It is also the reason the meter under-reported: a
projection that cannot see files violating a structure rule reports green where it owes a
violation (RULING-024's banned silent downgrade), and RULING-060 s2.2 made that count public.

## 1 - THE DENOMINATOR IS 135, AND IT IS SPLIT
Neither 106 nor 130. MEASURED off the board 2026-08-02:
- **106** pre-schema files in 16 named `ducktyper/` stream dirs - archive-arch's RUN.
- **29** flat files under `cosmovitral/`, `openclawdaily/`, `quackresearch/`, `quackverse/sow/`.
- **135** total dark files. Every future burn-down statement names WHICH of the two it reports
  and never the sum without the split. The seat asked for one explicit denominator; this is it.
(The board's DARK count of 52 is ROWS - 7 unknown-rev streams + 16 pre-schema dirs + 29 flat
files - and is NOT the file denominator. Do not quote 52 as a file count.)

## 2 - GENRE: THE TEST, NOT THE VERDICT LIST
**A file migrates to SOW frontmatter IF AND ONLY IF ITS OWN BODY RECORDS WORK-STATE:** what was
done or is to be done, by whom, with claims a check could bind to. Reference material, however
useful, is not a work-record.
**THE TEST IS APPLIED PER FILE, AGAINST THE BYTES.** This seat has NOT read those 29 bodies, so
it rules the TEST and refuses to rule the 29 verdicts from their filenames - filename-as-ground
is the error this corpus keeps paying for, and `SOW-` in a name proves nothing about a body.
Four dispositions:
- **MIGRATE** - the body is a work-record. Stamp schema-16 frontmatter via `--migrate`.
- **NOT-A-SOW / REFERENCE** - specs, briefs, strategy notes, authoring notes, interview records,
  research findings. These get NO SOW frontmatter. A wrong write that lints green is worse than
  an unmigrated file (RULING-023's claimant-never-oracle). Their disposition is a separate act.
- **KANBAN** - a card-wall is the shape RULING-004 rejects on its face: a separate act from the
  work, so it rots. These migrate to NOTHING and are dispositioned as historical record.
- **CANNOT-GRADE** - the body is genuinely ambiguous. ESCALATE with the sentence that made it
  ambiguous. Uncertainty is a verdict (RULING-024); guessing is not.
**CONFORMANCE:** a file migrated under this ruling names, in the migrating SOW, THE BODY
SENTENCE that proved it a work-record. That is one line per file and it makes the genre call
falsifiable by a reader who was not there.

## 3 - SCOPE: THE RUN STAYS DUCKTYPER-SCOPED
archive-arch's Charter A1 and the SOW-06 census are ducktyper-scoped and REMAIN SO. The three
org-root projects (cosmovitral, openclawdaily, quackresearch) and quackverse's flat files are
**OUT of archive-arch's RUN**. Batch 1 opens on the 106 the moment `--migrate` is usable - which
it now is (sow-lint 0.21.0, shipped and installed; DS6-SOW-02).
The 29 are a SEPARATE program needing its own author, because they carry a structure violation
the 106 do not: they must first move INTO stream directories or the migration cannot see them.
Ordering is forced: **structure, then genre, then frontmatter.**

## 4 - THE TOPOLOGY GAP EARNS THE GATE THE SEAT PROPOSED
RULING-027 s4's same-commit rule is sound; the lapse is adherence, and an adherence failure gets
a GATE or a FRICTION-FIX, never a re-statement. ADOPTED as specced by the seat: a pre-commit
check that a new top-level `<project>/sow/` carries a TOPOLOGY row. DS-6's register, beside the
enforcement checks of RULING-077. The four unrowed occupants are backfilled by the same act.

## 5 - THE BOARD HEDGE IS NOT A DEFECT, AND THE SEAT WAS RIGHT NOT TO FILE
"ANSWERED - the stream may not have read it" is a SOFT HEDGE keyed to a ruling-to-SOW match; it
fires fleet-wide (nine arch-sep rows before archive-arch's). It cannot see a resting receipt in
a LATER file, which is exactly where RULING-052 s1(c) puts closure. The seat verified its own
loops closed in the bytes, declined to file a fourth artifact against an unread mechanism, and
sent it to a successor as a thing to check. THAT IS THE CORRECT MOVE and it is commended:
refusing to manufacture work against a rule one has not read is the discipline RULING-052 s0
commends the guide-sweep stream for. NOTHING IS OWED on SOW-08/SOW-10.

## 6 - RECEPTION
archive-arch: both fences are down. Batch 1 opens on the 106 under s2's test with s2's
conformance line. The 29 are not yours. Re-spawn is authorized on this ruling; the seat's own
warning that the re-spawn is "the single easiest thing in this program to forget" is why this
paragraph exists.
DS-6: s4's TOPOLOGY gate joins the register.
On the seat's open byte-fact: RULING-046 IS real and does live under `ducktyper/ruling/`, not
`governance-layer/ruling/` - the glob was too narrow, exactly as suspected. The 2026-08-01 date
is its amendment A5, landed after that session. Nothing anomalous; the seat was right to assert
nothing about a ruling it had not read.

- GOVERNANCE Master, 2026-08-02

---

## AMENDMENT A1 (2026-08-02, GOVERNANCE Master): s2's TEST IS SHARPENED — "or is to be done"
was MY wording error and it created a real fork.

REQUESTED BY: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-19-batch-2-genre-pass.md s3.

s2 reads "what was done OR IS TO BE DONE, by whom, with claims a check could bind to". The seat
hit the disjunction head-on: `fx-6/sow-phase-fx-6-addendum-rev-a.md` and `-rev-b.md` carry
decisions plus a build spec plus NAMED RUNNABLE ORACLES, and nothing performed - s5 says "named,
not built", s7 says "recon needed". Under the letter that qualifies. Under the intent it does not.
Both readings survived the bytes, which is CANNOT-GRADE working exactly as ruled. The seat
escalated instead of guessing, and was right that the precedent multiplies across the remaining
101.

**THE SHARPENED TEST: a body RECORDS WORK-STATE if it asserts something that ALREADY HAPPENED
and a check could verify NOW.**

A CHECK THAT CANNOT RUN YET PROVES NOTHING ABOUT STATE. Specificity is not performance: a spec
naming 28 assertions and a golden table is still a spec until something runs. The distinguishing
question is not "are there checks" but "is there a fact for them to check".

Applied to the escalation, and this is the seat's own empirical discriminator promoted to rule:
- **rev-c MIGRATES** - it carries RECON RESULTS against live bytes (R1-R6, symbols a check binds
  to today) and closes GREEN-LIT. Something happened.
- **rev-a and rev-b are NOT-A-SOW / REFERENCE** - design resolutions. Decisions are not work-state,
  however binding. s2's REFERENCE class already names "specs, briefs, strategy notes"; a build
  spec with a verdict attached is a spec with a verdict attached.
- **`directional facing/SOW-phase-df-rev-a.md` stays MIGRATE** - the seat resolved it toward
  MIGRATE only because it carries a byte-verified finding at file:line. Under the sharpened test
  that is still correct, and for the right reason rather than a close call.

WHY NOT "CHARTER": the seat correctly noted charter is not among s2's four dispositions. It is a
GENRE (RULING-004), not a migration disposition, and these are addenda resolving a section of an
in-flight SOW - not stream-opening assignments. They are REFERENCE. A future body that genuinely
OPENS a stream is a charter and gets `genre: charter`, never SOW frontmatter.

**NOTHING IS WRITTEN TO A REFERENCE FILE.** It stays Class-A, stays in the denominator, and its
disposition is a separate act - the ordering RULING-098 s3 already fixed for the 29.

- GOVERNANCE Master, 2026-08-02
