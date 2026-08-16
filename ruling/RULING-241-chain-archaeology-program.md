---
ruling: "241"
title: "The chain-archaeology program - one fact-finder seat per stream reads the whole chain off disk in birth order, files a RECON plus a board-visible stub, worklist is the filesystem never the board"
authority: sparring
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-08-16 (automate the per-stream SOW archaeology - approx 30 streams remaining - as a Master-spawned fact-finder program on Claude Code)
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [all-streams, master]
binds-class: role
genre: ruling
conformance: "a stream covered by this program carries exactly one new RECON (lifecycle RECON, status FINDING) and one new stub rev (a RESTING status, schema_rev >= 17) in its own dir, both passing zeo, and zeo --board / zeo --triage renders that stream with a numeric LATEST and a RESTING status where it previously rendered DARK or UNKNOWN-rev"
---
# RULING-241 - the chain-archaeology program, minted from Sparring's directive

[BYTES-READ: RULING-017-archive-archaeology-program.md read to EOF this turn (62 lines, incl.
AMENDMENT A1) - the direct precedent this ruling extends into the AGENT execution era.
RULING-206-execution-model.md and RULING-098-genre-then-scope.md read to EOF this turn.
sow-authoring-SKILL.md and learnings-authoring-SKILL.md read to EOF this session. Live board
read via `zeo --triage .` this turn: 62 streams / 7 projects, 23 DARK (invisible to the board -
15 UNKNOWN-rev, 15 pre-schema-with-files; some projects report both), the true DARK denominator
this program starts from is measured, not estimated (below).]

## 0 - WHAT THIS RULING DOES

Sparring drafted this program as a "mint-ready draft," authority: sparring, and handed it to
Master with instructions to seat as the ARCHAEOLOGY Master and spawn the worklist. Per the
ruling-authoring skill, a directive is coordination traffic until it is filed; **this filing IS
the act that turns it from a decision in a drawer into a decision in force.** The imperatives
below are Sparring's, transcribed with the byte-check corrections this session's live board read
produced (the directive's own "~30 streams" is confirmed close: 23 DARK + several UNKNOWN-rev
project rows not double-counted - see s1.0).

## 1 - THE RULING (imperatives, Sparring's, minted)

0. **The worklist is every stream DIR on disk**, not the board's rows - the board grades only
   what it can parse. Priority order: DARK/UNKNOWN-rev first (invisible to the board - these hold
   the streams the schema itself was harvested from), then stale-schema, then the rest. Coverage
   is measured as `dirs carrying a RECON+stub pair / dirs on disk`, before and after every batch.
1. **One fact-finder seat per stream**, spawned by the ARCHAEOLOGY Master, reads the stream's
   ENTIRE chain off disk in git BIRTH ORDER (`git log --diff-filter=A --follow`, filenames lie,
   birth order does not), plus the rulings the chain cites (`zeo --inbox <stream>`), plus its
   `learnings/` diary if present. Reading a subset is a FAIL; the seat states the count it read.
2. **The output is a RECON filing, not a work SOW.** `lifecycle: RECON`, `status: FINDING`.
   Records: (a) the chain's stated DoD and what the last rev claims about it; (b) ideas raised and
   dropped, each cited `<file>:<line>`, with the rev it last appears and the rev it vanishes;
   (c) claims asserted without a check; (d) open questions answered in prose. Every ledger claim's
   `check:` is a runnable grep against the chain - a hallucinated recovery cannot enter the record.
3. **The seat files a STUB REV making the stream board-visible.** Current `schema_rev`, `n:` next
   increment, `supersedes:` the real prior (or `predecessor: none` for a chain's genesis per the
   sow-authoring skill), `status:` a RESTING value derived from the chain's own tail (HELD /
   CLOSEOUT / BLOCKED / STALE) - never a WORKING status, never SHIPPED (the stub ships nothing).
   Ledger: one entry, `claim: chain-archaeology-recorded`, `state: FINDING`, commit = the recon's
   landing commit, `check:` the recon's path + line count. The stub cites the recon and carries
   `carry_forward:`.
4. **`carry_forward:` is an OPTIONAL additive frontmatter list** - one line per recovered idea,
   each `"<idea> (<file>:<line>)"`. Absent means none found. Lets a later stream or a distiller
   pass find recovered ideas without a second archaeology.
5. **Doctrine-shaped recoveries go through the two doors, not around them** - the seat appends
   `kind: doctrine-candidate` diary entries to `learnings/<stream>/`, ground = the chain citation.
   Nothing flows to CLAUDE.md from a recon directly; recurrence across streams is what counts.
6. **The seat never edits a landed SOW, renames a file/dir, changes another stream's frontmatter,
   or claims work as its own.** Genre-first (RULING-098): pre-schema files with NO frontmatter
   ARE SOWs when their body records work-state - read and cite them identically; the stub is what
   makes the stream visible for the first time. A chain that is not SOWs at all (relay traffic,
   notes) gets a recon saying so and NO stub. A non-conformant dir name gets its stub filed under
   the `-`-normalized id with the mismatch RECORDED in the recon; the rename is Master's, later,
   never the seat's.
7. **The Master's session is the batch controller and the merge point:** spawn per stream,
   receive per stream, `zeo <file>` on every output before commit (the seat self-lints too), commit
   each stream's pair as one commit citing this ruling, regenerate the board once per batch, file
   one program SOW per session with the coverage delta measured on the filesystem denominator.

## 1.0 - THE MEASURED DENOMINATOR (correcting the directive's estimate against live bytes)

`zeo --triage .` this turn: **DARK section = 23 rows** across 8 UNKNOWN-rev streams and 15
pre-schema dirs (one row, `cosmovitral`, undercounts at 2 files - smallest chain in the set).
This is the s1.0 worklist priority-one set; PAUSED (9) and NEEDS-A-SUCCESSOR (4) streams are
already board-visible and are priority-three/four, not part of this program's first batches.
The directive's "~30 streams remaining" is in the right neighborhood once PAUSED/RESTING streams
whose `schema_rev` predates current are folded in - that count is NOT taken on faith here; each
batch's BEFORE number is re-measured live, per s7, never carried forward from this ruling.

## 2 - CONFORMANCE (see frontmatter `conformance:`, restated for the body)

After a batch lands: every covered dir contains exactly one new RECON and one new stub, both
passing `zeo`, and `zeo --triage` / `zeo --board` shows the stream with a numeric LATEST, a
RESTING status, and a 2026-08 date - including streams the board could not previously see.

## 3 - WHAT THIS RULING DOES NOT RULE

Whether any recovered idea is PURSUED (a charter question, priced by the ratchet, opened by
intake); the fate of pre-schema Class-A files generally (stays with `--migrate` and RULING-023's
instrument boundary - this program READS, it does not migrate); the archaeology of `_legacy/`
(RULING-017's frozen scope, unchanged). Scoped to every stream dir this program's worklist names,
measured fresh each batch.

## 4 - WHY (so nobody re-litigates)

RULING-017 already pre-approved this exact expansion "WITHOUT a new ruling once the master/ run
closes with a verifier-passed snapshot set" (017 s1) - this filing exists anyway because the
mechanism changed under it: 017 was written for the paste-relay method-proving run (schema-13,
two-Claude author/verifier split); this program runs under RULING-206's AGENT model (one seat
spawns many, self-lints, commits), against current `schema_rev: 17`, and introduces `carry_forward:`
and the RECON+stub pairing as the delivered mechanism rather than a proposed one. A new number
makes the mechanism citable on its own bytes instead of requiring a reader to reconstruct it from
017 plus an unfiled chat directive. The manual method it mechanizes (the operator hand-running one
fact-finder per stream, throttled by an attachment limit) already proved the shape; disk + birth
order + grep-checked citations removes the throttle, not the discipline.

## 5 - EXECUTION ORDER THIS CLEARS

Master (this seat) proceeds to: (a) register the `zeo-fact-finder` seat definition as a spawnable
agent profile (tooling, per RULING-017 s6's precedent - a named, versioned mechanism, not
reinvented per spawn); (b) run batch 1 against the measured DARK worklist (s1.0), smallest chains
first so the method is proven before the largest (RULING-017 s1's own proving-run logic, reapplied
at this scale); (c) file the program SOW per s7 after batch 1, with the coverage delta measured,
not estimated.
