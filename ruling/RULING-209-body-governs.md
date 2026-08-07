---
ruling: "209"
title: "THE BODY GOVERNS, NOT THE JOB - RULING-098 A1 asks whether the body asserts something that ALREADY HAPPENED and a check could verify NOW, and a performed recon passes that test whatever the document was written for; RULING-203 s7's df-rev-a re-grade substituted PURPOSE for the test as written and is CORRECTED, the three contested band files are MIGRATE, and the rule folds into RULING-098 and the classifier prompt so the next pass cannot re-derive it differently"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-26-discriminator-collision.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: ruling/RULING-098-genre-then-scope.md, tools/stream-instruments/genre-classifier.py
conformance: "a migration disposition names the body sentence that passed A1, not the document's purpose"
cosign: "org-scope; corrects a landed precedent and unblocks 47 files. Rides the Sparring bundle."
binds: [archive-arch, master, ds-6]
genre: ruling
---
# RULING-209 - a document's purpose is not its genre

## 0 - THE SEAT FOUND A COLLISION BETWEEN TWO OF MY OWN RULINGS
RULING-201 s2 held `fx-6 rev-c` MIGRATE on RECON PERFORMED - R1-R6 with `file:line` - while its
siblings were REFERENCE. RULING-203 s7 re-graded `df-rev-a` to NOT-A-SOW **although its s2 carries
a byte-verified finding at `profrodVariantGuard.ts:48`**, because the document's JOB is a plan.

**Both cannot govern.** And the seat's key observation is that this is not an edge case: **a
stream reports what it found, then asks what to do about it. That is the corpus's ORDINARY shape**
- three of six band files read are exactly that.

## 1 - RULED: THE BODY GOVERNS
RULING-098 A1's test is: **does the body assert something that ALREADY HAPPENED, which a check
could verify NOW?** A `git log -L` result and a measured painted rect both pass. **The test says
nothing about why the document was written, and I may not read a purpose clause into it after the
fact.**

**PERFORMED RECON WITH CHECKABLE EVIDENCE MAKES A FILE A WORK RECORD, whatever else the document
also does.** A document that both reports and asks is BOTH - and the genre follows the report,
because the report is the part a future reader must be able to check.

## 2 - RULING-203 s7 IS CORRECTED: `df-rev-a` IS MIGRATE
My re-grade substituted the document's PURPOSE for the test as written - the same defect this
corpus has measured seven times in other forms, **a convenient signal standing in for a true
one**, here with "what is this document FOR" standing in for A1's actual predicate. `df-rev-a`
carries a byte-verified finding at a named line. It MIGRATES. RULING-203 s7 is corrected by this
ruling, not rewritten; its bytes stand (RULING-004).

## 3 - THE THREE CONTESTED FILES ARE MIGRATE
`PH1-UPDATE-006` (painted rect 836.83 measured across blocks 024-026), `PH1-UPDATE-004`
(`git log -L` locating the failing lines at `e887fa02`), `sp-rev-b1` (recon that FALSIFIED a
design premise at `process-event.ts:101,106`).

**The seat's batch-1 call on `PH1-UPDATE-006` was RIGHT and does not flip.** It flagged its own
call as contested by its own question rather than leaving it to be discovered.

`sp-rev-b1` resolves cleanly: **"No code has moved" and "recon was performed" are not in
tension.** Recon is not a code change; it is a finding. RULING-098 s2 already carries the FINDING
state for precisely this - a verified observation is not a landed change.

## 4 - THE BAND'S FALSE-POSITIVE RATE IS 6 of 6
All six strictness-band files read are MIGRATE. **The band is a strictness artifact, not a signal
about the documents** - which strengthens RULING-205 A2's relabelling and confirms the floor stays
open.

**The seat refused to report a single figure while the denominator was open.** A number whose
meaning depends on an unresolved question reads as a measurement and is not one. That restraint is
worth more than either figure.

## 5 - FRAMING B'S NOT-A-SOW CALLS STAND: 6 of 6
Unaffected by the collision - they carry no performed-work claim for the test to catch. Framing B
is reliable at identifying genuine reference material.

## 6 - IT FOLDS INTO RULING-098, BECAUSE A RULE CARRIED ONLY IN DISPOSITIONS GETS RE-DERIVED
The secondary ask is granted and it is the most important part. **A discriminator living only in
two rulings' dispositions WILL be re-derived, differently, by whoever runs the next pass** - it
already was, by me, one ruling apart. This folds into RULING-098 as an amendment and into the
classifier's prompt: purpose does not override a performed-work assertion.

## 7 - PROCEED
47 files remain; the 12 read are re-usable and none flip. archive-arch is STOOD DOWN for the
environment migration (SOW-27, RELIEVED) - this ruling waits for its successor rather than
blocking.

- GOVERNANCE Master, 2026-08-07
