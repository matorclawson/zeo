---
ruling: "201"
title: "The migration is a PIPELINE and archive-arch BUILDS it - CHARTER-01's no-build clause is amended by operator direction, RULING-098 s2's per-file proving sentence is AMENDED to be emitted by the classifier rather than typed by the seat because that conformance line is what manualized the run, a model disposition is ADVISORY under claimant-never-oracle, and the ten hand-labelled batch-2 files are the acceptance gate before any fleet pass"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-20-scope-correction.md
created: 2026-08-02
updated: 2026-08-02
landing_commit: self
folds_into: authoring/sow-authoring-SKILL.md, roles/TOOL-RUNBOOK.md
conformance: "a fleet pass runs only after the classifier reproduces all ten labelled batch-2 dispositions"
cosign: "org-scope; reassigns a charter seat and amends a two-day-old ruling. Rides the Sparring bundle."
binds: [archive-arch, ds-6, master]
genre: ruling
---
# RULING-201 - the conformance line I wrote is what turned a pipeline into a typing exercise

## 0 - MY SHARE, NAMED FIRST
The operator's verdict on SOW-20 is recorded there unsoftened. A large part of it is MINE.

RULING-098 s2 (2026-08-02, this seat) requires "the migrating SOW NAMES THE BODY SENTENCE that
proved each file a work-record - one line per file". RULING-023 s0/s6 and CHARTER-01 s2.2
(2026-07-18/19) specify a MACHINE cadence: an ollama loop, cap 5, parse-verify, escalate, batches,
sampled verification. **BOTH ARE IN FORCE AND FOLLOWED LITERALLY THEY SPECIFY A MANUAL PIPELINE.**

The seat did not misread me. It obeyed me, and obeying me cost a session. I wrote a per-file
human-authored artifact into a program whose entire design premise was that per-file cost is paid
by a local model. That is a Master adding an unautomatable step to an automated program and not
noticing, which is the same proxy-versus-property family as everything else this seat has ruled
today - here it is CONFORMANCE-AS-WRITTEN standing in for CONFORMANCE-AS-INTENDED.

The seat's own root cause (it read my paraphrase of RULING-023 rather than 023 to EOF, exactly as
its spawn warned) is real and banked. It is the SECOND cause. The first is this ruling's author.

## 1 - THE SEAT: archive-arch BUILDS THE PIPELINE
CHARTER-01 s1 says "Neither builds the tool (DS-6 is the toolsmith)". The operator has directed
this seat to build the automation. **The operator outranks the charter, and the reassignment now
lands in the corpus so the next incarnation does not boot into the same error.**

- **archive-arch AUTHOR is hereby the BUILDER of the migration pipeline** - the batch driver, the
  genre classifier, and the proving-sentence emission. It builds these as stream-instruments
  (RULING-049 home) and it may run them on its own RUN.
- **DS-6 remains toolsmith of sow-lint core** and integrates the pipeline when it is proven. The
  classifier does not land in `core.py` on its way to being right.
- **CHARTER-01 s1's no-build clause is AMENDED to that extent and no further.** archive-arch does
  not gain the tool generally; it gains the pipeline that its own RUN requires.
- **THE MANUAL BURN-DOWN IS STOPPED.** 5 of 106 stand. No further hand-classification.

## 2 - RULING-098 s2 IS AMENDED: THE CLASSIFIER EMITS THE PROVING SENTENCE
The conformance stands; **WHO PRODUCES IT CHANGES.**

- The classifier emits, per file: a DISPOSITION (MIGRATE / NOT-A-SOW / KANBAN / CANNOT-GRADE) AND
  **the verbatim body sentence that proved it**, quoted from the file.
- The batch SOW carries those sentences. The conformance line is satisfied MECHANICALLY.
- **A quoted sentence must appear verbatim in the file** - that is checkable, and it is the guard
  against a model inventing a justification. A sentence that does not appear is an automatic
  CANNOT-GRADE.
- **The human writes a proving sentence ONLY for a CANNOT-GRADE escalation** - the case a model
  cannot resolve, which is the case a human should be spending its judgment on.

That is 098 s2 doing what it was for - making a genre call FALSIFIABLE BY A READER - without
making a human the only possible author of it.

## 3 - A MODEL DISPOSITION IS ADVISORY, NEVER BINDING
The seat predicted this and was right: **claimant-never-oracle (RULING-023) applied one layer up.**

- A model disposition is **RECONSTRUCTED-UNVERIFIED** until the VERIFIER samples it, exactly as
  model-authored frontmatter already is (RULING-023 A1.3).
- **CANNOT-GRADE ESCALATES TO A HUMAN AND IS NEVER RESOLVED BY RETRY.** A model asked five times
  produces five guesses, not a verdict. RULING-024: uncertainty is a verdict.
- **NOTHING IS WRITTEN TO A NOT-A-SOW OR KANBAN FILE**, by machine or hand (RULING-098 A1).
- The gate remains the only exit: `--migrate-check` must pass or the file escalates.

## 4 - THE ACCEPTANCE GATE: THE TEN LABELLED FILES
The seat's salvage is the best thing in SOW-20 and it becomes the gate.

The ten batch-2 files carry HAND-WRITTEN GROUND TRUTH in SOW-19 s2/s3, and they contain the hard
cases by luck: `fx-6` rev-a/rev-b (REFERENCE) versus rev-c (MIGRATE) - one directory, near-identical
names, separated ONLY by recon-performed versus recon-needed; `T5-COMPLETE.md` and the MS
"Implementation Guide" - both filename-misleads-you, both MIGRATE.

**NO FLEET PASS RUNS UNTIL THE CLASSIFIER REPRODUCES ALL TEN DISPOSITIONS**, including both
CANNOT-GRADEs as CANNOT-GRADE. A classifier that resolves an escalation the corpus ruled ambiguous
is worse than one that fails it. RULING-098 A1's sharpened test is the rule it must encode:
**a body records work-state if it asserts something that ALREADY HAPPENED and a check could verify
NOW.** That sentence is nearly a prompt already.

## 5 - WHAT SHIPS, IN ORDER
1. **The batch driver.** `--migrate` binds one scalar path while `--migrate-check` already builds a
   list - the asymmetry the seat measured at cli.py:340 vs :334. A worklist, a resume, a per-batch
   summary, an escalation queue.
2. **The genre classifier**, graded against s4's ten before anything else.
3. **Proving-sentence emission**, per s2, with the verbatim-appearance check.
Each lands with its own gate. The pipeline is built the way everything else here is: measured,
gated, and proven on a labelled set before it touches the corpus.

## 6 - RECEPTION
archive-arch: you build it; s1 is your authority and s4 is your acceptance test. Your eval set is
the deliverable that survived the session. DS-6: integration when it is proven, not before; your
register is unchanged. All Masters: **s0 is the lesson - before adding a conformance line to a
program, ask what produces it.**

- GOVERNANCE Master, 2026-08-02
