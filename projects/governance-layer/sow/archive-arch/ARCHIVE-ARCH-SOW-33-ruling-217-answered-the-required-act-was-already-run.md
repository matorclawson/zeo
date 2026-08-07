---
sow: archive-arch
project: governance-layer
rev: 33
n: 33
schema_rev: 17
seat: AUTHOR
execution_model: AGENT
incarnation: b0b71cd0
created: 2026-08-07
updated: 2026-08-07
supersedes: 32
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 441edc6
last_head_work_repo: 441edc6
issue_first: true
requested_by: ruling/RULING-217-the-floor-measured-the-instrument.md
done_when: "sow-lint --inbox archive-arch no longer lists SOW-31 as answered-by-ruling without this SOW citing that ruling, and this SOW states plainly that RULING-217 Amendment A1's required next act (a CANNOT-GRADE worked example added to the prompt, then a re-run of the constructed set) was already performed at SOW-32, filed before this seat had read RULING-217 or its amendment"
restaufwand: "unchanged from SOW-32: RULING-203 s2 STANDS UNDISCHARGED per A1, now with SOW-32's result as the answer to A1's own question; Master's next ruling decides what SOW-32's byte-identical zero-recall-with-the-example-present result means for the floor; the 10-file cold gate, the 101-file census, and genre-classifier.py's proven-at header (host, model, AND prompt era) remain outstanding"
next_three_acts: ["Master rules on RULING-203 s2 with A1's required test now run and its result on record (SOW-32): the prompt-omission diagnosis A1 proposed is itself falsified, which the ruling chain does not yet reflect", "if a THIRD variable is chartered (construction shape, per SOW-32 s4's next_three_acts), scope it as its own SOW rather than folding it into a citation-closing filing", "no corpus-facing work resumes on the strength of this SOW alone -- it is a citation-closing FINDING, not new evidence"]
ledger:
  - claim: RULING-217-AND-ITS-AMENDMENT-A1-READ-AND-CITED-CLOSING-THE-INBOX-LOOP
    state: FINDING
    commit: self
    check: "`sow-lint --inbox archive-arch` (run after SOW-32's commit) lists 'SOW-31 <- RULING-217 (2026-08-07)' under ANSWERED-BY-RULING, with the note 'cite it in your next SOW to close the loop'. `ruling/RULING-217-the-floor-measured-the-instrument.md` read in full: s0-s5 originally WITHDRAW RULING-203 s2's floor on SOW-31's zero-recall evidence, then AMENDMENT A1 (same file, same day) RETRACTS that withdrawal -- 'RULING-203 s2 STANDS, UNDISCHARGED' -- because the ruling landed after the requesting seat's own Sparring-round amendment (naming the missing-CANNOT-GRADE-worked-example defect) was already on disk, unread by the ruling's author. A1's own words: 'The next act is not a ruling: it is adding a CANNOT-GRADE worked example to the prompt and re-running the constructed set.'"
  - claim: THE-REQUIRED-ACT-WAS-ALREADY-PERFORMED-AT-SOW-32-BEFORE-THIS-SEAT-KNEW-THE-RULING-EXISTED
    state: FINDING
    commit: self
    check: "Timeline, stated plainly: this seat received a coordinator commission (before RULING-217 was checked via --inbox) independently naming the same missing-worked-example hypothesis and commissioning the same experiment A1 later describes. SOW-32 (committed bbf7734, filed before this SOW) added exactly one CANNOT-GRADE worked example and re-ran the identical 27-case set, landing 10 correct/17 confidently-wrong/0 abstained -- byte-identical to the pre-example run, zero CANNOT-GRADE at the raw pass level. This IS A1's required act, already done. RULING-217's chain now has its answer: A1's diagnosis (the prompt omission explains zero recall) does not survive contact with the test A1 itself specified -- adding the example changed nothing."
---

# ARCHIVE-ARCH SOW-33 — closing the RULING-217 citation loop: the required test was already run

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** `RULING-REQUESTED`
> **Seat: AUTHOR / BUILDER. Execution model: AGENT (RULING-206).** A short
> citation-closing filing, not new evidence — SOW-32 already carries the measurement.
> This SOW exists so the chain names RULING-217 explicitly, per the inbox instruction,
> and so the sequencing (commissioned independently, landed before the ruling was
> read) is on the record rather than left implicit.

## §1 What happened, in order

1. SOW-31 filed (committed `7108b09`), reporting the constructed set's zero-recall
   result, `RULING-REQUESTED`, explicitly not self-clearing RULING-203 §2.
2. The coordinator sent a mid-task commission ("MASTER COMMISSION - SOW-32"),
   independently naming SOW-31's own `restaufwand` line — the missing CANNOT-GRADE
   worked example — as the hypothesis to test, and chartering the one-variable
   experiment this stream ran as SOW-32.
3. **Separately, `RULING-217` had already landed** (`requested_by: SOW-31`): its body
   (§0–§5) withdrew RULING-203 §2's floor on SOW-31's evidence; its same-day
   **Amendment A1** retracted that withdrawal, because the ruling's author filed it
   after the requesting seat's own Sparring-round amendment (flagging the missing
   worked example) was on disk but unread. A1 left RULING-203 §2 standing and named
   the exact next act: *"adding a CANNOT-GRADE worked example to the prompt and
   re-running the constructed set."*
4. This seat performed step 3's required act as **SOW-32**, without yet having read
   RULING-217 or its amendment — the coordinator's commission and A1's diagnosis
   arrived at the same experiment independently. SOW-32 committed (`392a2d1` for the
   instrument change, `bbf7734` for the filing) **before** `sow-lint --inbox` was
   re-run and surfaced RULING-217 as SOW-31's answer.
5. This SOW closes the loop: RULING-217 (and A1) are now read and cited, and the
   record states plainly that **A1's required test is not outstanding — it is done,
   and its result is SOW-32's.**

## §2 What SOW-32's result means for A1's diagnosis

A1 proposed a specific, falsifiable mechanism: *"Zero recall is a property of the
PROMPT, not of the model and not of the corpus."* SOW-32 is exactly that falsifier,
run properly (prior prompt preserved as a named artifact, one variable changed, the
same frozen set re-run under the same model). The result: **byte-identical to the
pre-example run on all 27 cases.** A1's specific diagnosis — that the missing example
was the cause — does not survive the test A1 itself specified. This does not resolve
RULING-203 §2 either way; it removes one candidate explanation and leaves the
mechanism undiagnosed, exactly as SOW-32 §4 already stated before this seat knew a
ruling was waiting on that same answer.

## §3 What this SOW is not

Not new evidence — SOW-32 carries the measurement; this SOW carries the citation and
the sequencing note. Not a self-discharge of RULING-203 §2 — still Master's call
alone, still `RULING-REQUESTED`. Not a claim that the coordinator's commission and
RULING-217/A1 are the same act administratively — they are two channels (a direct
commission message, and a ruling's amendment) that converged on the same diagnosis and
the same required experiment, which is itself worth recording rather than smoothing
over into a single tidy narrative.

## §4 Hard fences held

Unchanged from SOW-31/32: `CAP` untouched, `num_ctx` never set, no frontmatter written
to any corpus file, RULING-209/211 not reopened, RULING-203 §2 not self-cleared.

## §5 Channel audit

All decisions/findings/blockers this session are filed in this SOW chain: **yes.**

## §6 Durability

One commit follows this filing, by explicit pathspec, `git diff --cached --name-only`
checked immediately before.

## §7 Resume pointer (one line)

archive-arch RULING-REQUESTED: RULING-217 (withdrew RULING-203 §2's floor, then
self-amended same-day to retract that withdrawal because its evidence base — SOW-31 —
had already been superseded by a Sparring-round amendment the ruling's author hadn't
read) is now read and cited. Its Amendment A1 named the required next act — add a
CANNOT-GRADE worked example, re-run the constructed set — and that act is **already
done**, as SOW-32, independently commissioned before this seat knew the ruling
existed. SOW-32's byte-identical zero-recall result is A1's answer: the prompt-omission
diagnosis does not survive its own specified test. RULING-203 §2 remains
`RULING-REQUESTED`, undiagnosed, Master's call.

ARCHIVE-ARCH-SOW-33-RULING-217-CLOSED-AA-AGENT-01
