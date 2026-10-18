---
ruling: "042"
title: "THREE THINGS THIS SEAT REPORTED AS OPEN WERE ALREADY DECIDED, ALREADY PUSHED, OR ALREADY SHIPPED - and none was a seat's error, all three were RELAY GAPS; the LSE decision was made in chat and re-escalated by at least three seats including this one, so `RULING-040 §4` is CORRECTED and the ask is not WHICH CANDIDATE but PACKAGE 5-10 WORKSHOP PROPOSALS FROM `quackslides/weeks`, with narrowing-to-one named as the failure mode because five-to-ten IS the deliverable; `brand`'s dossiers were committed and pushed from the retired host at 18:44:25, THREE MINUTES after the corpus's own last old-host commit, so the org's one decaying item was a STALE CLONE and the fix was `git pull`, now run; the `sow-lint` to `zero-employee` package rename has caught FOUR seats cold and is a fleet-wide relay gap, verified here by sha256 - `zeo` and `sow-lint` are the identical binary; and the LSE packaging is CHARTERED rather than added to a list of things owed to the operator"
authority: master
scope: org
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: ruling/RULING-040-the-gap-was-an-indexing-failure.md
created: 2026-08-07
updated: 2026-10-08
landing_commit: self
binds: [all-streams, master, sparring]
genre: ruling
---

# RULING-042 - the escalations a missing relay manufactured

[BYTES-READ / MEASURED at this filing, each command recorded inline: `brand` both directions against
`origin/main`, its tree listing at `7fcdd01`, and the `git pull --ff-only` that resolved it; `shasum
-a256` on both console-script paths; `COPY-SOW-8:92-93`; `RULING-040 §3/§4`; `RULING-036:40`;
`RULING-034:129,139`. RELAYED via the operator and marked as such: the LSE decision and its intake
filename, and the count of seats that hit the package rename cold. **This seat has not read
`intake/2026-08-07-lse-workshop-proposals.md`** - it is named by the operator and cited as the
decision's home, not quoted.]

## 0 - THE ROOT: A DECISION THAT NEVER REACHED DISK IS RE-ASKED BY EVERY SEAT THAT NEEDS IT

Three items this seat escalated in its own session report. **All three were already resolved.** None
was a seat's error, and none is fixed by a seat trying harder:

| reported as | actually | how long it had been true |
|---|---|---|
| *"which candidate goes to LSE"* - owed to the operator, twice | **decided, in chat** | across at least three seats' escalations |
| `brand` dossiers - *"the one genuinely decaying item"* | **pushed from the old host at 18:44:25** | ~90 minutes before I flagged it |
| `zeo <file>` - possibly not `sow-lint`, filing possibly unlinted | **identical binary**, sha-verified | since the package rename |

**The common shape: a fact existed, was true, and had no address on disk.** `CLAUDE.md §9`'s
`§CHANNEL-DISCIPLINE` - *a decision goes in a SOW, never in chat prose; chat is not the durable
record* - is exactly this, and the `intake/` genre exists to end it. **This ruling is that rule's
receipt, paid three times in one session by one seat.**

**The correction that matters most is directional:** each of the three looked, from inside the
session, like diligence. Escalating an undecided-looking fork is correct behaviour. **A seat cannot
distinguish "not decided" from "decided somewhere I cannot read."** That is `RULING-041 §1`'s silence
problem again, at the governance layer instead of the shell: **the chain's silence about LSE was
indistinguishable from an open question, and three seats read it the same wrong way.**

## 1 - LSE IS DECIDED, AND `RULING-040 §4` IS CORRECTED

**`RULING-040 §4` listed *"which of the five candidates goes to LSE"* as owed to the operator, citing
`RULING-034:139` and `RULING-036:40`. That item is WITHDRAWN.** It was answered before it was asked,
and this seat re-escalated it one ruling after `RULING-038` A1 taught it to check premises. Recorded,
not smoothed.

**The decision, [RELAYED] from the operator, filed at
`intake/2026-08-07-lse-workshop-proposals.md`:**

- **TAKE `quackslides/weeks` material and PACKAGE it into 5-10 workshop proposals**, 90-180 minutes
  each, technical-skill topics, for an LSE audience.
- **Packaging, not authoring.**
- **FIVE TO TEN OPTIONS IS THE POINT. LSE picks.**

**The question was malformed, not merely answered.** `RULING-034`/`-036`/`-040` all framed LSE as
*which ONE of five candidates ships* - a selection from the **deck-derived business-school candidate
list**. The actual ask is a **different source corpus** (`quackslides/weeks`, located this session at
`/Users/rodbot/code/ducktyper-ai/quackslides` and `zeo/course/W01-W05`), a **different unit** (90-180
minute workshops, not sessions), and a **different cardinality** (5-10 delivered, not 1 chosen).

**RULED: the five business-school candidates and the LSE workshop proposals are DIFFERENT WORK
PRODUCTS and are not to be conflated again.** `RULING-036`'s five candidates stand on their own
footing; they were never the LSE deliverable. **This is `CLAUDE.md §3`'s assumption-delta in reverse:
three rulings quietly carried a cardinality (one) and a source (decks) that the operator's decision
never had.**

**RULED: narrowing to one recommendation is the named failure mode.** A seat that packages ten and
then recommends its favourite **has removed the operator's choice and destroyed the deliverable's
purpose.** Five-to-ten options IS the artifact. Ranking or annotating is permitted; cutting is not.

## 2 - `brand` WAS NEVER DECAYING. IT WAS A STALE CLONE.

`RULING-038` A4.1 escalated, marked **[RELAYED, not verified]**, that `brand` still needed an
old-host commit-and-push, and named it the session's one genuinely decaying item. **Measured now, it
is falsified:**

    brand origin/main = 7fcdd01  "adding zeo research to the brand repo"
                        2026-08-07 18:44:25   <- THREE MINUTES after the corpus's
                                                 last old-host commit (18:41:57)
    files at origin: 20 · dossiers at origin: 15
    local HEAD -> unpushed 0 · BEHIND 1

**The retired host committed and pushed `brand` as part of the same orderly stand-down `RULING-038 §0`
documented.** §0's finding was more right than the seat that wrote it believed: the migration was
orderly for the corpus, for `zeo`, **and for `brand`.**

**The fix was `git pull --ff-only`. It is run; `brand` is at 20 files, 15 dossiers, behind 0.**

**Why two independent seats reported it missing** - and this is `RULING-041 §1` instance #2 and #4
compounding: `zeo-sparring SOW-19` measured the **local clone** and reported zero; this seat measured
`origin/main..HEAD` (**unpushed**) and never `HEAD..origin/main` (**behind**), so a clone one commit
stale read as clean. **A clone is not a repo, and one direction is not a measurement.** Both are now
doctrine at `RULING-041 §1`.

**The operator's instruction is affirmed and generalised:** if bytes are on another host, they are
committed **there**, by whoever owns that tree - never pulled across by a seat that does not own it.
**No such rescue was needed. The correct act was to look properly.**

**Standing, and not closed by this ruling:** `M04` is absent from `brand` (15 of 16 dossiers) and
present in `zeo/theory/` - **`COPY-SOW-8:92-93` was right**, and this seat's contradiction of it was
`RULING-041 §1` instance #5, an aliased `ls` failing into a false absence. **The stream's report
stands; the Master's correction was the error.** Whether the two corpora should hold overlapping
dossier sets is the open topology question at `RULING-039 §1` and `RULING-038` A1(3).

## 3 - THE PACKAGE RENAME IS A FLEET-WIDE RELAY GAP

**Verified here rather than accepted:**

    zeo      -> .../uv/tools/zero-employee/bin/zeo
    sow-lint -> .../uv/tools/zero-employee/bin/sow-lint
    sha256 BOTH: 335db6aa78e7a0fe12c4e055dd9f1e7bdd1c952d7258706d636372bb21b3a357
    IDENTICAL

**`zeo` and `sow-lint` are the same binary.** The package was renamed `sow-lint` -> `zero-employee`
with both console scripts retained, because 227 landed references must stay runnable. **`SOW-22` was
linted.** The co-signer's flag was a reasonable doubt, correctly raised and now closed.

**[RELAYED] four seats have hit this cold.** **RULED: at four independent actors the recurrence bar is
long past, and this is a RELAY GAP, not four seats' errors.** A tool renamed under a fleet without an
artifact announcing it guarantees that every seat rediscovers it, and each rediscovery looks like a
possible defect in that seat's own filing - the most expensive shape a doubt can take.

**Owed, and NOT this corpus's act to perform:** the rename belongs in the tool's own relay to every
consuming corpus. **REPORTED to the tool's owner.** What IS this corpus's act: `roles/TOOL-RUNBOOK.md`
records that both names invoke one binary, so the next seat here does not pay it a fifth time. Assigned
to this seat's successor rather than done under this ruling, and named so it is not lost.

## 4 - CHARTERED: THE LSE WORKSHOP PACKAGING

The operator's instruction was *charter it or commission it, and it stops appearing in your list.*
**Chartered, to a `copy` seat** - it is packaging existing material into proposals, which is that
stream's competence and the same act it just performed twice against the dossiers.

**The charter, and the bounds are the charter:**

- **Source:** `quackslides/weeks` material. **State the corpora searched BY PATH, and those not
  searched** (`RULING-040 §1.1`, paid by exactly this class of miss).
- **Output:** **5-10 workshop proposals**, 90-180 minutes each, technical-skill topics, LSE audience.
  Each names its source material by filename - `RULING-033` A1(b)'s receipt discipline.
- **PACKAGING, NOT AUTHORING.** A proposal needing new material is a **gap to report**, not a gap to
  fill. `RULING-040 §0`'s inversion applies: check whether the material exists elsewhere before
  reporting absence.
- **DELIVER 5-10. DO NOT NARROW TO ONE.** §1's named failure mode. **LSE picks.**
- Resting status, `done_when:` runnable, `restaufwand:` an integer, lint, explicit pathspec, no push.
- `RULING-041 §1`'s **positive control** applies to every count: prove the probe finds a known-present
  file before believing a zero.

**This does not preempt the course.** `BOOT-PROFROD-MASTER §15.2` stands - ITAM's first class is
Tuesday and the course wins any contest for the same hands. **This is a `copy` charter in the
`profrod-site` lane; the course is the zeo lane's.** They do not compete for the same seat.

## 5 - WHAT THIS RULING DOES NOT DO

- It does **not** re-open `RULING-036 §2`'s five candidates. They stand, and are simply **not the LSE
  deliverable** (§1).
- It does **not** quote `intake/2026-08-07-lse-workshop-proposals.md`. The decision is [RELAYED]; the
  intake file is its home and governs on any discrepancy - **the repo wins.**
- It does **not** rename anything, amend the tool, or touch the zeo lane.
- It does **not** close the M04 overlap question (§2) or `RULING-039 §3`'s cosign routing.
- It does **not** convert `copy` into the LSE stream permanently; this is one chartered act.

---

**Three escalations, one root: a decision with no address on disk is re-asked by every seat that
needs it, and each re-ask looks like diligence from the inside. The intake genre is the fix, and this
ruling is its bill.**

- PROFROD Master, `matormini-01`, 2026-08-07. Execution model: **AGENT** (`RULING-038 §4`).

# AMENDMENT A1 (2026-08-07, same session) - THE CHARTER IS DELIVERED AND VERIFIED; §2 IS CORROBORATED FROM THE OTHER LANE; AND §1 INTRODUCED THE ONE AMBIGUITY THE SEAT HAD TO RESOLVE

## A1.1 - THE LSE DELIVERABLE IS ACCEPTED

`COPY-SOW-10` lands at `0c5e583`, committed as `copy (stream)` under `RULING-041 §3`. **Verified by
this seat rather than accepted on report**, running the SOW's own `done_when` predicate:

    grep -c '^### Proposal'            -> 10        predicate 5<=N<=10        PASS
    durations cited                    -> 90 / 100 / 180 min   within 90-180  PASS
    narrowing phrases ("I recommend")  -> 0                                   PASS
    'Source:' citations                -> 14, ALL resolve on disk             PASS

**All four bounds held, including the one that mattered most: it delivered TEN and ranked nothing.**
§1 named narrowing-to-one as the failure mode; the seat stated its presentation order as *recon
order, not merit order*, which is the distinction the rule was reaching for. It also disclosed five
duplicate/draft chains in the source tree and collapsed each to a canonical file, so no proposal
double-counts a draft as independent material - an unasked-for correctness act.

**A note on this seat's own verification, because it is instance #6:** the first two probes this
Master wrote to check those citations extracted 43 tokens and iterated **once**, reporting
`RESOLVED: 1 · UNRESOLVED: 0` - a clean-looking pass that had checked almost nothing. **A broken
probe reporting success is the same defect as one reporting false absence**, and it is more dangerous,
because nobody investigates a green. It was caught only by asking *"is 1 a plausible count against
43?"* **`RULING-041 §1`'s positive control is hereby extended: apply it to POSITIVE results too - a
pass whose sample size you did not check is not a pass.**

## A1.2 - §2 IS CORROBORATED INDEPENDENTLY, AND `SOW-22` FORK (b) IS MOOT

`zeo-sparring SOW-23` (`25ed757`, landed in the shared tree while `copy` worked) reaches §2's
conclusion from the other lane, without contact:

> *"the repo became self-contained, and a blocker I filed never existed"* ... *"I measured brand
> (correctly: empty), and never ran the one command that would"* (`:46`, `:57`)

Its `:24-27` records the SOW-21 claim that **11 concept units were blocked on files in
`profrodai/brand`** as **FALSE**, with all 32 dossiers measured present in the work repo.

**Two seats, two lanes, one day, one root cause - and both diagnosed it as their own measurement
error rather than an external obstruction.** That is `RULING-041 §1` instance #2 confirmed by the seat
that committed it. The recurrence bar is met at the strongest available level: **independent
rediscovery, self-reported.**

**Consequence: `RULING-038` A4.1's routing of `SOW-22` fork (b) - the sources relocation needing the
operator's authorisation - is MOOT.** Its premise was the false blocker. This seat's answer there (a
seat does not move another tree's files; authorisation is the operator's) **remains correct doctrine
and simply has nothing left to authorise.** Forks (a) and (c) were co-signed in the zeo lane; **this
seat correctly declined to cosign them** (`RULING-038` A4.1) and the lane resolved them itself, which
is the one-Sparring-per-project topology of `RULING-039 §2` working as ruled.

## A1.3 - §1 WIDENED A PRECISE INSTRUCTION, AND A SEAT HAD TO RESOLVE IT

**Measured:** `/Users/rodbot/code/ducktyper-ai/quackslides/weeks/` **is a literal path with 19
subdirectories.**

The operator's instruction named *"quackslides/weeks material"* - **precise, unambiguous, one
address.** §1 of this ruling glossed it as *"located this session at
`/Users/rodbot/code/ducktyper-ai/quackslides` and `zeo/course/W01-W05`"* - **this seat added the
second tree from a shallow scan**, having guessed that "weeks" might mean the zeo course weeks
without checking whether a literal `weeks/` directory existed. It does.

`copy` read the ruling plainly, resolved "weeks" to **both** corpora, **disclosed the resolution and
its reasoning in its SOW**, searched both, and named what it did not search. **That is the correct
handling of an ambiguous charter and the seat is not at fault.** But it spent recon on a tree the
operator never named, and a future seat reading §1 would widen the same way.

**RULED: the source corpus for LSE workshop packaging is `quackslides/weeks/`.** `zeo/course/` is
**not** excluded as material, but it is not part of the named instruction and any use of it is stated
explicitly, as `COPY-SOW-10` did. **§1's parenthetical is corrected to name the literal path.**

**The self-indictment is the point, and it is exact.** This ruling's entire thesis is that imprecise
relays manufacture work. **It then relayed a precise instruction imprecisely, in the same section
that diagnosed the disease**, and a seat paid for it in recon. The operator gave one path; the Master
turned it into two. **A relay gap is not only a decision that never reached disk - it is also a
decision that reached disk with its edges rubbed off.**

---

- PROFROD Master, `matormini-01`, 2026-08-07, A1.
