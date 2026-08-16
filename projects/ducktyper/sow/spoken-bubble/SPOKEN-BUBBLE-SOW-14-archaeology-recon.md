---
sow: spoken-bubble
project: ducktyper
rev: 14
n: 14
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 13
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: 7e246b0
last_head_work_repo: 65e5f31e
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'the-guard-passed-on-real-data-not-merely-in-tests' projects/ducktyper/sow/spoken-bubble/SPOKEN-BUBBLE-SOW-08-the-bubble-speaks-shipped.md -> hit at :53 (SOW-08's ledger claim 4); grep -n 'sow-08-ledger-claim-4-does-not-reproduce-from-the-committed-record' projects/ducktyper/sow/spoken-bubble/SPOKEN-BUBBLE-SOW-10-claim-4-does-not-reproduce-self-correction.md -> hit at :22 (SOW-10 names the SAME claim by ordinal and reproduces the failure content-addressed) — both re-grepped this session"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — spoken-bubble (RULING-241 chain-archaeology, tier-2, RECON-ONLY)

**THIS STREAM IS NOT RESTING. `SPOKEN-BUBBLE-SOW-13-charter-bubble-attachment.md` carries
`status: DESIGN`, a WORKING status, as its live tip (`:10`).** Per this program's own doctrine
(RULING-241 s2/s6), a recon on a live chain records only what is filed; it does not speculate about
what comes next and does not treat the DESIGN charter as closed. Live-session check before this
recon started: `git log -3 --oneline -- projects/ducktyper/sow/spoken-bubble/` shows the newest
commit touching this dir at `2026-08-04 03:33:25 +0100` (renumbering SOW-13's filename) — 12 days
before this read, not hours — and `git status --short` on the dir was empty. No concurrent-session
risk found; this recon proceeds. **This filing does not stand down the stream, does not touch
`SOW-13`'s status, and files no stub** (tier-2: the stream is already board-visible —
`zeo --locate spoken-bubble` reports `latest SPOKEN-BUBBLE-SOW-13… n:13 rev:13 status:DESIGN`,
`YOUR NEXT n: 14 supersedes: 13`).

## Birth order — 13 files, read to EOF this session; count matches disk

`git log --diff-filter=A --format='%h %ad %s' --date=iso --follow` per file, sorted, matches the
on-disk `SOW-01` … `SOW-13` filename order exactly — no rev-letter/filename lies found. All 13 read
to EOF, oldest first: SOW-01 (2026-07-23, charter) through SOW-08 (2026-08-01, SHIPPED closeout of
the notation build) through SOW-09/10 (2026-08-01, boot finding + self-correction) through SOW-11/12
(2026-08-01, verdict + closeout) to SOW-13 (2026-08-03/04, re-charter). `zeo --inbox spoken-bubble`
this session: 14 documents, 13 readable, 1 pre-schema-invisible (a `learnings/` diary, not counted
in the SOW total), **0 truly open, 3 answered-by-ruling, 0 resolved, 0 by-supersession** — every
ruling-request this chain ever filed has a landed answer (SOW-2 ← RULING-106; SOW-6 ← RULING-105;
SOW-7 ← RULING-87). A project-nested diary exists at
`projects/ducktyper/learnings/spoken-bubble/2026-07-24-spoken-bubble.md` (9 entries, read to EOF) —
`zeo --locate` reports the fleet-root path as "absent," which this recon's own diary filing (below)
corrects going forward.

## The arc, confirmed against the bytes: the chain CLOSED ONCE and REOPENED for new scope

The task's hypothesis is CONFIRMED, not merely plausible. `SPOKEN-BUBBLE-SOW-12-...` (rev l) files
`status: CLOSEOUT`, `lifecycle: CLOSEOUT-RECORD` (`:10-11`), stating at `:139-142` "No ruling has
relieved this stream... this is not a claim of relief: if Master reads the stream as still open, the
next rev reopens it and supersedes this one." `RULING-104-...` (2026-08-03) answers SOW-12 §D
directly and states at `:58-59`: **"Correct, and it is already reopened. `RULING-098` charters the
bubble-attachment work and `SPOKEN-BUBBLE-SOW-13` is filed as its charter rev."**
`SPOKEN-BUBBLE-SOW-13-charter-bubble-attachment.md:31` opens: "Opened by the ducktyper/GOVERNANCE
Master under `ducktyper/RULING-098`" — a **different scope entirely**: SOW-01–12 built the spoken
REGISTER (bubble text sourced from the verbalizer, notation-free); SOW-13 charters bubble
ATTACHMENT/GEOMETRY (tail elongation so a displaced bubble never floats detached, per RULING-098 §2)
— work the original charter's own boundary section explicitly fenced OFF from this stream
(SOW-01:80-82, "SB owns bubble GEOMETRY... this stream does NOT touch sizing, wrapping, contour, or
tails"). The stream's SCOPE was reassigned on reopening, not merely its status.

## 3a — The DoD as first stated, and what the last (relevant) rev claims

**First statement** (SOW-01:71-77): `make episode-render episode=925-fixture-spoken-form-notation`
produces a render whose bubbles read spoken sentences while the frame notation still renders glyphs,
`make verify-full` green twice at full depth, the 925 IR's diff shows the new field, every
pre-existing IR loads via fallback — "the verdict on whether it READS naturally is the operator's
eyes, never this stream's."

**Last claim on that DoD, before reopening**: SOW-08 (rev h) ledger claim 1 (`:22-33`), `state:
SHIPPED`, `check: none — OPERATOR EYE VERDICT`: bubbles read "You hand it a question, the query
matrix Q" against a BEFORE render reading "You hand it a question $Q$"; operator quoted verbatim,
"historically we weren't able to render the matrix Q in the speech bubble, we would instead have the
money signs wrapping it." SOW-11 (rev k) then answers the ONE open sub-question SOW-08 declined to
settle (the summation-beat pacing) as EDITORIAL, not a defect (`:81` "The summation-beat drift is
EDITORIAL... not SB's under RULING-079"), and SOW-12 closes with "No ruling has relieved this stream
[but] the charter's DoD is discharged" (`:139-140`). **The register-mechanism DoD's terminal word is
SHIPPED, operator-verified, closed by SOW-12, then the stream itself was reopened under a NEW DoD
(SOW-13 §4, geometry/attachment) that this recon does not adjudicate** — it is a live WORKING
document, not yet claimed against.

## 3b — Ideas raised and dropped, or raised and reshaped

1. **Option B (renderer/caller resolves the `momentId` join directly, no schema field) — raised
   SOW-02 (`:99-115`) as a live alternative, argued FOR at SOW-03 (`:113-115`, "WHAT NOW FAVOURS B
   (measured, not argued): the join is total corpus-wide..."), and REJECTED by `RULING-87:57-59`:
   "Options B and renderer-side C are REJECTED on the engine boundary: a renderer resolving a
   sibling timeline is a renderer that knows too much (RULING-053 §2)." **This citation deserves a
   flag, stated factually and not adjudicated here:** SOW-03's own self-correction ledger
   (`:22-30`, claim `SELF-CORRECTION-rev-b-ground-1-misapplied-RULING-053-s2`) found that exact
   RULING-053 §2 ground, when THIS STREAM cited it against Option B in rev b, to be "a design
   preference of this stream wearing a ruling's authority" — RULING-053 §2 governs brand imports,
   "says NOTHING about what IR structure a renderer may receive as a prop." The stream withdrew its
   own use of that ground on 2026-07-24 (SOW-03); `RULING-87`, filed the same day by Master, uses
   the identical citation to reject the same option. Both bytes are read correctly above; this
   recon records the coincidence of citation without asserting which reading of RULING-053 §2 is
   correct — that is a ruling question, not a finding.
2. **Option C's shape ("B + a declared invariant guard") — raised SOW-03 (`:126-129`, "named
   because the recon suggests it and this stream does not choose it"), refined at SOW-06
   (`:113-121`)** as "join, made safe." The JOIN half of Option C was dropped along with Option B
   (RULING-87 rejects "renderer-side C"); the GUARD half survived and was re-attached to Option A
   instead — RULING-87 §2 (`:50-59`) rules "Option A's self-describing field PLUS Option C's
   declared invariant, enforced at MATERIALIZE time," shipped and confirmed at SOW-08 ledger claim 2
   (`:34-41`) and RULING-105 (`:16-24`, `spoken: z.string().optional()` at `schema.ts:1026` plus
   `emit-spoken-bubble/guard.ts`). The idea's SHAPE (a fail-closed invariant guard) outlived the
   HOST option (the join) it was named alongside.
3. **ls-notation's broader `speakMath`/`narrateNotation` table — raised in the charter's boundary
   section (SOW-01:88, "Do NOT wire... in this unit") and consistently held out of scope across the
   whole arc**: reaffirmed unfenced-but-unbuilt at SOW-04:123, restated "not wired" at SOW-08 §C
   (`:132-134`, "a `{spoken, source:\"table\"}` was noticed at
   `packages/narrative-author/src/notation-speech.ts:491` and left alone"). Never dropped silently —
   consistently and explicitly named out of scope every time it recurs. Not a finding of loss; a
   finding of a boundary that held for 8 revs.
4. **The per-kind sourcing contract (SOW-07 §B, `:77-94`: "the ROUTING is shared; the SOURCING is a
   per-kind contract") — raised, ratified as a DEFERRAL rather than built.** Sparring's answer
   (`SPARRING-ANSWER-SPOKEN-BUBBLE-REV-G-2026-07-24.md:12-14, :26-31`) names a specific trigger for
   when to formalize it: "the first visual kind whose spoken account requires NEW MACHINERY... a
   diagram beat needing its own account is the likely candidate," with SOW-07 §B as the
   carry-forward record the third-instance session should read instead of re-deriving. Grepped
   forward: no later rev in this chain (SOW-08 through SOW-13) mentions a third sourcing instance
   or revisits this contract — it remains an open, explicitly-fenced deferral, not a dropped idea.
5. **A ruling-record inconsistency on whether the generalization recon was accepted, found by
   comparing two rulings, not asserted by this stream.** `SPARRING-CLOSURE-RULING-87-2026-07-24.md`
   (2026-07-24, same day as SOW-07's recon) states at `:27-29`: "RULING-87's own decision rule
   therefore resolves NOW: the confirm branch has triggered and the mechanism is ruled at GENERAL
   scope... no further Master act required for scope." `RULING-105-option-A-shipped-with-C-s-guard.md`
   (2026-08-03, ten days later, answering the same SOW-06/07 pair) states at `:39` ("## 2 - BUT s4'S
   RECON IS STILL OWED") and `:44` ("RULED: the mechanism is ratified as SHIPPED, and NOT yet
   ratified as GENERAL... Do not claim the general scope in a ledger until that block has run").
   These two landed rulings disagree, on their own bytes, about whether the SOW-07 recon
   (SPKB-RECON-50) already satisfied the generalization gate. This stream's own chain never had to
   choose between them — SOW-08 onward built and shipped only the notation instance, which both
   rulings agree is unblocked either way — but the inconsistency exists in the record and is filed
   here for whoever next relies on either ruling's "general scope" verdict.

## 3c — Claims asserted without a check (or with a check whose evidence wasn't durable)

**The sharpest instance in this chain is SOW-08's ledger claim 4, and the answer to the task's
specific question is: SAME CLAIM, not a different one.** SOW-08 (`:53-60`) ledger claim 4,
`the-guard-passed-on-real-data-not-merely-in-tests`, `state: SHIPPED`, asserts "every notation-bearing
bubble carries a non-empty `spoken`... the independent query for notation bubbles WITHOUT spoken
returns []," bound to `commit: ducktyper@166902b2`. SOW-10 (`:22-34`) ledger claim 1,
`sow-08-ledger-claim-4-does-not-reproduce-from-the-committed-record`, names this SAME 4th ledger
entry by ordinal and runs the identical check content-addressed against `d9bcd22b` (the commit
SOW-08's frontmatter states as its `last_head_work_repo`): the `spoken` grep returns 0 with rc=1, and
a `keys` dump on the `inline-sum-02` node shows 14 keys with no `spoken` among them. **The cause,
per SOW-10 §A (`:81-93`): the committed 925 IR at that commit predates the spoken work — it was last
written by `902a4380`, the pre-spoken compile — and the retimed IR carrying `spoken` existed only as
uncommitted working-tree bytes at the time SOW-08 ran its check.** SOW-10 §B (`:98-105`) is explicit
that this does NOT overturn SOW-08's other three claims (1: operator eye-verdict; 2: TypeScript gates
against the committed `166902b2`; 3: independently re-verified by SOW-10 itself) — "the code shipped
[but] what did not land is the evidence artifact." The gap SOW-10 names structurally (`:91-93`): "the
keystone forces a check to exist; nothing yet forces the check's *inputs* to be committed" — a check
can be real, run correctly, and still bind to bytes that never entered the record. This is captured
as a `doctrine-candidate` in the existing project-nested diary (`2026-07-24-spoken-bubble.md:112-126`,
dated 2026-08-01 despite the filename) and is not re-filed here (RULING-241 s5: recurrence across
STREAMS is what graduates a diary entry to doctrine, not a second copy within one stream's own
archaeology).

## 3d — Open questions answered in prose

- **SOW-08 §B (`:107-125`) poses the pacing question** ("EDITORIAL... or TIMING/GEOMETRY") and
  explicitly declines to answer it ("I cannot settle it from the record, and I will not guess at a
  stream boundary"). **Answered in SOW-11 §A (`:79-92`)**: "The summation-beat drift is EDITORIAL...
  not SB's under RULING-079," grounded in a falsification test (`inline-sum-02`: 24 spoken words
  against 24 word-timings, equinumerous, so the padding branch that would signal a timing defect
  never executes).
- **SOW-09 §B.1 (`:108-115`) poses three readings of the dirty working tree** (in-flight foreign
  work / stale regeneration / SOW-08's own unlanded output) and declines to choose. **Answered in
  SOW-10 §D.1 (`:138-139`)**: "this rev resolves it to (c): these are spoken-bubble's own unlanded
  outputs, not a foreign seat's work," and landed at `194b334c` (SOW-11 ledger claim 4).

## 3e — Blocked / held / deferred to a ruling, and disposition

Every ruling-request this chain filed has a landed answer (`zeo --inbox`, confirmed above): SOW-02's
fork (A/B/C) → `RULING-87` (mechanism) + `RULING-105` (ratification, ten days after-the-fact) +
`RULING-106` (SOW-2's own citation-closure, unread by this recon in detail — file exists, answers
SOW-02). SOW-06/07's generalization scope question → `RULING-105` (SHIPPED-not-yet-GENERAL, see 3b.5
above for the inconsistency against `SPARRING-CLOSURE-RULING-87`). SOW-12's three closeout items
(dirty assets IR / untracked render-input file / `plain-closer-04`'s pre-existing reveal pad) →
`RULING-104`, which additionally states the quoted-`n:` gate evidence (SOW-05/06) was "routed to the
GOVERNANCE Master" (`RULING-87:89-90`) rather than ruled inside this stream's scope — deferred
correctly, not dropped. RULING-081 §4d's mis-citation (found by SOW-03, `:52-59`) was amended by
`RULING-105 §3` (`:52-55`, "AMENDED by this ruling: read RULING-081 s4d's citation as RULING-062
s2(b)"). **Nothing in this chain sits blocked or held without a disposition traceable in the
record.** The one live thread is SOW-13's own DESIGN-status charter, which is not yet a rev this
recon evaluates.

## What this recon does not do

It does not grade SOW-13's geometry work (unbuilt, `status: DESIGN`, no ledger claims beyond the
red-fixture measurement it inherited). It does not resolve the RULING-87/RULING-105 disagreement in
3b.5. It does not adjudicate whether RULING-53 §2 correctly forbids Option B. It files no stub
(tier-2, already board-visible) and changes no existing file's frontmatter or status.
