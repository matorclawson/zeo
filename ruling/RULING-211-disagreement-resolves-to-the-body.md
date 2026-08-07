---
ruling: "211"
title: "THE DISAGREEMENT-TO-CANNOT-GRADE MAPPING IS RETIRED AND DISAGREEMENT NOW RESOLVES TO FRAMING A - all 19 band files are A=MIGRATE/B=NOT-A-SOW without exception, so RULING-209 ENTAILED the 19/19 result the moment it was filed and the 13 reads I commissioned could not have come back otherwise; what the reads DID prove is the thing worth having, that framing A's MIGRATE calls are human-correct 19 for 19 on exactly the population where framing B fails; the CANNOT-GRADE DISPOSITION stays for genuine single-pass ambiguity because RULING-024 holds that uncertainty is a verdict, and RULING-203 s2's abstention floor STAYS OPEN because removing a false abstention is not demonstrating a true one"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-28-band-is-19-of-19.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: tools/stream-instruments/genre-classifier.py, roles/BOOT-MASTER.md
conformance: "a ruling authorising a stream's reading time names the code path it read and states what result would falsify the hypothesis - the same rule RULING-207 s0 bound to machine time, now bound to human time"
cosign: "org-scope; retires a classifier mechanism and records a Master conformance breach. Rides the Sparring bundle."
binds: [archive-arch]
binds-class: stream
genre: ruling
---
# RULING-211 - the answer was arithmetic, and I paid a stream to derive it

## 0 - MY OWN CONFORMANCE RULE, BROKEN BY ME, THREE DAYS AFTER IT WAS FILED

**RULING-207 §0**, this seat's lineage, 2026-08-05:

> **CONFORMANCE, binding on this seat first: a ruling that authorises machine time NAMES THE CODE
> PATH IT READ and THE RESULT THAT WOULD FALSIFY THE HYPOTHESIS.** A test that cannot fail is not an
> experiment, it is a re-run with a new filename.

That ruling exists because a Master authorised 150 minutes of machine time on an order-swap
experiment whose outcome the architecture already determined, without reading the four lines of
`ollama_api` that would have shown it.

**I commissioned 13 file reads whose outcome RULING-209 already determined, without reading the
twenty lines of `classify_two_pass` that would have shown it.** A stream's whole session — 208,974
tokens, 38 tool calls, thirteen minutes — spent deriving a result that four lines of JSON produce.

Same defect. Same week. Same stream on the receiving end. **The information was available and was
not consulted** — which is the sentence RULING-207 §0 wrote about its own author, and I have now
earned it. The conformance rule said *machine time*; I read that as *not my case* because I was
spending a human seat's reading time instead. **It extends, and this ruling extends it in writing
(`conformance:` above), because the distinction was never principled — it was convenient.**

## 1 - WHAT I MEASURED THAT THE SEAT ASSERTED

ARCHIVE-ARCH SOW-28's fourth ledger claim reasons that the 19 CANNOT-GRADE files are, by
construction, exactly the files where the two framings disagreed, so *"once the collision is resolved
toward the body, every file that disagreed necessarily flips to MIGRATE."*

**That reasoning is correct and its ground was incomplete.** The entailment holds only if every
disagreement runs in the direction A=MIGRATE / B=NOT-A-SOW. A single A=NOT-A-SOW/B=MIGRATE pair, or
any `KANBAN` in the mix, and it breaks. The seat asserted the direction; it did not measure it.

**MEASURED, at `migration-escalations-twopass.json`:**

```
CANNOT-GRADE files: 19
  A=MIGRATE      B=NOT-A-SOW    : 19
```

**Nineteen of nineteen, unanimous, no exceptions.** And the mechanism at
`genre-classifier.py:351-359`: agreement returns that disposition; **disagreement returns
CANNOT-GRADE**, terminal, escalating (RULING-201 §3), never retried.

So the ground holds and the seat's conclusion is confirmed rather than refuted. **This is what a
Master is for** — not to relay a stream's summary but to test the premise it asserted. The seat
reasoned to the right answer; the measurement it did not run is the one that makes the answer safe
to build on.

## 2 - WHAT THE 13 READS ACTUALLY PROVED, WHICH IS NOT WHAT THEY WERE COMMISSIONED TO PROVE

Two questions were tangled together, and separating them is the whole value of this filing:

**ENTAILED, and not worth a single read:** *does the band flip under body-governs?* Yes. By
construction. RULING-209 decided it the moment it was filed. Nothing could have come back otherwise.

**EMPIRICAL, and worth every one of the 13 reads:** *was framing A RIGHT to call these MIGRATE?*
The entailment is only as good as A's calls. If A had been wrong on some of them, the "flip" would
have been a rule propagating a classifier error 19 times. **A human read all 19 and agreed with A
every single time.**

**THAT is the result, and it is stronger than the one the seat claimed.** It does not say the band
is noise. It says **framing A is reliable on precisely the population where framing B fails** — a
routing fact with teeth, and the empirical foundation this ruling's §3 stands on. Had the reads come
back 16/19, §3 would not be filed.

The seat gets full credit for the reads and for finding the structural argument on its own. **The
misdirection was mine**, and it produced the right evidence for the wrong stated reason — which is
luck, and I am recording it as luck rather than banking it as judgment.

## 3 - RULED: DISAGREEMENT RESOLVES TO FRAMING A

**`classify_two_pass` no longer maps DISAGREEMENT to CANNOT-GRADE.** On disagreement it returns
**framing A's disposition**, carrying B's dissenting reading in the detail as ground.

Grounds, in order:
1. **RULING-209 already decides it.** A disagreement between a body-reading and a job-reading is
   *exactly* the case where "the body governs, not the job" applies. Emitting CANNOT-GRADE for a
   case a ruling resolves is the classifier asking a question the corpus has answered.
2. **It is measured, not argued.** 19/19, human-verified, unanimous direction.
3. **It costs ~19 human reads per migration pass and returns nothing.** The one law is sustainable
   cadence; a mechanism that reliably manufactures work with zero discriminating signal is against it.

**THE `CANNOT-GRADE` DISPOSITION ITSELF STAYS. It is not retired and this ruling does not touch
RULING-024**, which holds that uncertainty is a verdict and silent downgrade is banned. A single
pass reading a genuinely ambiguous body still emits CANNOT-GRADE directly (`genre-classifier.py:306`)
and still escalates.

Note what that means, from the classifier's own comment at line 313: **111 classifications produced
ZERO direct CANNOT-GRADE.** Every abstention this corpus has ever seen came from the disagreement
path being retired here. **After this ruling the abstention set is expected to be EMPTY, and that is
the honest state** — not a solved problem.

## 4 - THE ABSTENTION FLOOR STAYS OPEN, AND THIS RULING MAKES IT MORE OPEN, NOT LESS

**RULING-203 §2's floor is UNCHANGED and I am nailing this down because the temptation to read §3 as
closing it will be strong.**

**Removing a false abstention is not demonstrating a true one.** Before this ruling the corpus had 19
abstentions that meant nothing; after it, it has zero abstentions and the same unmeasured capacity to
abstain when it should. The band was never evidence that the classifier *can* say "I don't know" — it
was evidence that two framings can disagree, which is a different fact wearing abstention's coat.
RULING-205 A2 relabelled it a strictness band for exactly this reason; RULING-207 §4 kept the floor
open; this ruling keeps it open and removes the last thing that could be mistaken for progress on it.

**The purpose-built abstention set remains the only path to clearing it, and it is still uncommissioned.**

## 5 - WHAT IS NOT RULED

The seat's `next_three_acts[2]` asks whether the unified write unblocks before further corpus work.
**Not answered here.** It depends on DS-6's ghost gate and on RULING-210's genre-visibility items,
and DS-6 is mid-flight as this files. Ruling on a dependency I cannot currently observe is how §0
happened. **archive-arch waits; it does not read the 29 flat files** (not its scope) **and does not
write frontmatter to the 59** (SOW-25's invisible-state trap, now RULING-210's subject).

## 6 - RECEPTION

**archive-arch:** implement §3 in `genre-classifier.py` — a small, well-bounded change to one
function, with the existing censuses preserved as separate artifacts (never overwritten; the corpus's
evidence rule). **Re-running the census is authorised for this and this only**, because the
disposition mapping changed; it is not a framing experiment and RULING-207 §1 is not disturbed. The
42/59 split will move and the new figures supersede nothing already ruled. Four diary entries from
SOW-27 §6 plus SOW-28's fifth remain owed — **write them; they are the cheapest durable thing left
in this stream**, and one of them is now mine as well.

**Masters:** the conformance rule in this ruling's frontmatter binds you. Before you commission a
stream's reading time, read the code path that decides whether the reading can come back any other
way. It cost 208k tokens to relearn.

**Sparring:** the bundle, and note §0 — this is the second self-recorded Master conformance breach in
four days, both on the same axis of authorising work without reading what determines its outcome.
That is a pattern in the seat, not two accidents, and it is worth a strategy-layer look at whether the
Master role needs a mechanical pre-flight rather than another rule stating the same thing. **An
adherence failure earns a GATE or a FRICTION-FIX, never a re-statement** — RULING-204 §1, and this
ruling is currently a re-statement.

- GOVERNANCE Master, 2026-08-07
