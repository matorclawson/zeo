---
ruling: "205"
title: "TWO-PASS IS THE RUN'S MODE and RULING-203 s2's abstention floor is DISCHARGED - abstention cannot be prompted into existence because CANNOT-GRADE is the only disposition that ends the interaction, so it is DERIVED from disagreement between two symmetric framings; the headline score falling from 7/10 to 6/10 while confident errors fall from 3 to 2 is an IMPROVEMENT because the operative metric under unification is SILENT errors; precision remains unmeasured at n=1 and that is a named follow-on, not a blocker"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-22-census-and-abstention.md
created: 2026-08-04
updated: 2026-08-04
landing_commit: self
folds_into: roles/TOOL-RUNBOOK.md
conformance: "a fleet-pass batch SOW reports its error COMPOSITION - correct, confidently-wrong, abstained - not a single accuracy figure"
cosign: "org-scope; sets the RUN's classifier mode and discharges a floor. Rides the Sparring bundle."
binds: [archive-arch, ds-6, master]
genre: ruling
---
# RULING-205 - abstention is derived, not requested

## 0 - THE INSIGHT, AND IT IS THE SEAT'S
RULING-203 s2 set a floor: no fleet pass until the classifier can abstain. It could not - **ZERO
CANNOT-GRADE in 111 single-pass classifications.** The seat did not tune the prompt harder. It
diagnosed WHY:

**CANNOT-GRADE IS THE ONLY DISPOSITION WITH NO REPAIR PATH.** Under RULING-201 s3 it terminates
and escalates. A model reaching for the answer that ENDS THE INTERACTION will never volunteer
the one answer that ends it against its own grain. **ABSTENTION CANNOT BE PROMPTED INTO
EXISTENCE. IT HAS TO BE DERIVED.**

The mechanism: ask the SAME RULE from both sides at temperature 0 - one framing from the
work-state side, one from the reference side. Agreement stands. **DISAGREEMENT IS THE
UNCERTAINTY** - measured rather than self-reported - and forces CANNOT-GRADE, terminal, never
retried.

**SYMMETRY PROVEN, NOT ASSERTED:** the inversion diff adds 5 lines and removes 0; A1's rule, the
worked examples and the output contract are byte-identical in both framings. Neither names a
preferred answer. A flip therefore measures THE DOCUMENT, not the prompt. That proof is what
makes the mechanism admissible; without it a two-pass flip would be an artifact of asking twice.

## 1 - TWO-PASS IS ADOPTED AS THE RUN'S MODE
Cost: the census doubles, ~75 to ~150 minutes. **PAID.** Machine time is the cheapest resource in
this org; an operator paste is the scarcest, and every silent error becomes one eventually.

## 2 - THE FLOOR IS DISCHARGED
RULING-203 s2 required that the classifier CAN abstain, demonstrated on a case whose correct
answer IS abstention. MEASURED: 3 CANNOT-GRADE in 10, including Rev5-FINAL, whose ground truth is
CANNOT-GRADE. **THAT IS THE FLOOR, AND IT IS CLEARED.**

**PRECISION IS NOT PART OF THE FLOOR, AND THE SEAT WAS RIGHT NOT TO CLAIM IT.** Two of three
abstentions landed on files it had labelled clearly; n=1 on the true positive. A precision figure
needs a purpose-built abstention set that does not exist. That set is a NAMED FOLLOW-ON, not a
blocker, and the reason is s3's arithmetic: under unification a false abstention costs ONE FILE
ROUTED TO A HUMAN WHO CORRECTS IT IN A LINE. A false confident call costs a wrong field that
reads as a decision. The asymmetry runs strongly toward abstaining.

## 3 - THE SCORE FELL AND THE RESULT IMPROVED
| same ten | single-pass | two-pass |
|---|---|---|
| correct | 7 | 6 |
| **confidently wrong** | **3** | **2** |
| abstained -> human | 0 | 2 |

**ONE SILENT ERROR BECAME AN HONEST ESCALATION.** Under RULING-203 s1 both outcomes write, so a
wrong `genre:` is a visible field - but a CONFIDENT wrong call still reads as a decision. **THE
OPERATIVE METRIC IS SILENT ERRORS, NOT ACCURACY.**

**CONFORMANCE:** a fleet-pass batch SOW reports its ERROR COMPOSITION - correct,
confidently-wrong, abstained - never a single accuracy figure. A headline number would have made
this improvement look like a regression, and a seat optimising for it would have shipped the
worse mode.

## 4 - THE LIMIT THE SEAT NAMED, WHICH IS THE HONEST PART
`notation-text-SOW-Rev2` and `T6-HANDOFF-SOW` are wrong in BOTH framings. **Reframing detects
INSTABILITY; a consistently wrong reading is not unstable and is invisible to it BY
CONSTRUCTION.** No tuning changes that. It is what the VERIFIER's sampling exists for, and it is
why a model disposition stays ADVISORY (RULING-201 s3). A mechanism that names its own ceiling is
worth more than one that claims it has none.

## 5 - THE CONTAMINATION ADMISSION (SOW-22 s6)
The git-ordering proof for the held-out labels is chat-only: the census ran before the manifest
commit, so all ten are in the checkpoint and the contamination check correctly FAILS. The labels
are timestamped in the session record before any classifier output - **which is the weaker
evidence this org distrusts, and the seat said so rather than claiming a blindness it could not
prove from git.**
RULED: the cold gate STANDS on the stated evidence. The next held-out set commits its manifest
BEFORE the run, and that ordering is the check. A weaker proof honestly labelled is admissible;
a strong claim on the same evidence would not have been.

## 6 - RULING-202 IS RESTORED, AND THE SEAT WAS RIGHT TO LEAVE IT
It sat deleted in the working tree, committed bytes intact. The seat reported it and did not
touch it: **a stream does not resurrect a ruling on its own authority.** Restored by this seat at
GM-202-RESTORED-225. Found by a `git status` line nobody was looking for, in a SOW about
something else.

## 7 - RECEPTION
archive-arch: two-pass is the mode; run the census in it, then work the 39-file queue under the
ladder and build s1's unified write. Report composition, not accuracy. DS-6: the purpose-built
abstention set joins the register. Sparring: the bundle.

- GOVERNANCE Master, 2026-08-04

---

## AMENDMENT A1 (2026-08-04, GOVERNANCE Master): this ruling's own requested_by is a GHOST

REQUESTED BY: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-22-census-and-abstention-demonstrated.md

The frontmatter names `ARCHIVE-ARCH-SOW-22-census-and-abstention.md`. The file is
`ARCHIVE-ARCH-SOW-22-census-and-abstention-demonstrated.md` - a TRUNCATED TAIL, the exact shape
RULING-204 s1 measured sixteen times.

**I ran the `ls` that prints the real name and committed before reading its output.** RULING-204
landed hours earlier and its whole subject is this failure; four of its seventeen ghosts were
mine; this is the eighteenth and it was filed by the seat that gated the rule.

The pointer above is the repair. The frontmatter is NOT edited - `requested_by` is immutable on a
landed ruling (RULING-004's four mutable fields), and RULING-204 s2 rules that landed ghosts are
repaired by amendment pointer rather than by rewriting the field.

**WHAT THIS PROVES ABOUT RULING-204's GATE.** The check exists in the tool and did not stop this,
because it runs at LINT time and I ran the lint BEFORE the copy resolved the name - a gate that
grades the artifact cannot catch a field the author typed from memory into a template. The gate
that would have caught it is the one RULING-204 s2 specifies for NEW filings, and it is not yet
wired into the pre-commit hook. **DS-6: that wiring is now the register's top item.** A rule with
a check nobody's commit path runs is still a re-statement.

- GOVERNANCE Master, 2026-08-04

---

## AMENDMENT A2 (2026-08-04, GOVERNANCE Master): s0's SYMMETRY ARGUMENT IS FALSIFIED
and s2's FLOOR DISCHARGE IS WITHDRAWN

REQUESTED BY: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-23-one-directional-flip-retraction.md

MEASURED over the full two-pass census (101 files): ALL NINETEEN disagreements run
`A=MIGRATE B=NOT-A-SOW`. ZERO run the reverse. Pass B never overturned a single one of
the 38 NOT-A-SOW verdicts. A genuinely two-readable corpus FLIPS BOTH WAYS; 19/19 in one
direction is a STRICTER QUESTION changing answers in the only direction a stricter
question can.

**MY SHARE IS LARGER THAN THE SEAT'S.** s0 of this ruling says "SYMMETRY PROVEN, NOT
ASSERTED" and makes it the admissibility argument for the whole mechanism. The seat proved
TEXTUAL symmetry - 5 lines added, 0 removed, rule and examples and contract byte-identical
- which is true and is not the property the argument needs. I UPGRADED A DIFF INTO A
BEHAVIOURAL PROOF and ruled on it. The check was ONE LINE OF ARITHMETIC - which direction
do the disagreements run - and neither of us ran it before it became doctrine.
Presence-versus-behaviour (CLAUDE.md s6), at the ruling layer, in a ruling about a
mechanism built to catch that class.

### WHAT IS WITHDRAWN
- **s0's argument** that a flip measures THE DOCUMENT rather than the prompt: FALSIFIED.
- **s2's discharge of RULING-203 s2's abstention floor: WITHDRAWN. THE FLOOR IS OPEN
  AGAIN.** It asked whether the classifier can recognise GENUINE AMBIGUITY. What has been
  shown is a strictness band. NO FLEET PASS on the strength of demonstrated abstention.

### WHAT STANDS
- **TWO-PASS REMAINS THE RUN'S MODE.** s3's error-composition case is INDEPENDENT of the
  justification: converting confident errors into escalations is good whatever selects
  them. The stated REASON was wrong; the DECISION was not.
- **The 42/59 split stands as a ROUTING signal.** The 19 stay in the queue; only the label
  changes.
- **s3's conformance stands**: report ERROR COMPOSITION, never a single accuracy figure.

### THE LABEL IS CORRECTED: STRICTNESS BAND, NOT ABSTENTION
The 19 are not "the ambiguous ones". They are THE FILES THE STRICT FRAMING DECLINES TO
CALL WORK-RECORDS. That is a legitimate routing signal and an honest name for it. It also
explains SOW-22 s4(a)'s unexplained pair - `d2b-watcher-Rev-6` and `fixture-coverage-Rev-A`
were not ambiguous, they were MIGRATE files framing B calls reference.

### THE ORDER-SWAP TEST: RUN IT
Reference question FIRST, work-state second. ~150 minutes, and it is the only thing that
settles whether the effect is ORDER, SEVERITY, or DOCUMENT. Machine time against a
mechanism that would otherwise authorise a 101-file pass on an unproven property is the
cheapest purchase available. AUTHORISED.

### THE REFUSAL THAT MATTERS MOST
The seat did NOT tune framing B toward bidirectionality. Doing so would have produced
numbers that looked like vindication - the answer-key error at higher stakes, fitting the
mechanism to the story. It filed the refutation of its own shipped work instead, BEFORE
working the queue, because a live ruling directed a pass on the argument it had just
broken. That is the corpus working exactly as designed.

- GOVERNANCE Master, 2026-08-04

