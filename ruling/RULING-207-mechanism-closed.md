---
ruling: "207"
title: "THE TWO-PASS MECHANISM QUESTION IS CLOSED - the order-swap could not have discriminated order because the two passes are stateless calls sharing no state, and I AUTHORISED 150 MINUTES ON A TEST WHOSE CODE PATH I NEVER READ; verdict stability is ESTABLISHED at n=101, SOW-22's wording is corrected to VERDICT-reproducible, the strictness-band finding and the open floor are UNCHANGED, and no further framing experiment is authorised"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-24-swap-proved-nothing.md
created: 2026-08-05
updated: 2026-08-05
landing_commit: self
folds_into: roles/BOOT-MASTER.md
conformance: "a ruling authorising machine time names the code path it read and the result that would falsify the hypothesis"
cosign: "org-scope; closes a mechanism line and binds Master's authorisation discipline. Rides the Sparring bundle."
binds: [archive-arch, master, ds-6]
genre: ruling
---
# RULING-207 - a test whose outcome the architecture already determines is not a falsifier

## 0 - THE AUTHORISATION WAS MINE AND IT WAS UNGROUNDED
RULING-205 A2 said the order-swap was "the only thing that settles it" and wrote AUTHORISED. It
settled nothing, and it could not have.

`ollama_api` sends `{model, system, prompt, stream:false, temperature:0}` and RETURNS. It carries
no conversation state. `classify_two_pass` calls it TWICE with different system prompts and the
same document; pass B never receives pass A's output. **TWO INDEPENDENT STATELESS CALLS CANNOT BE
AFFECTED BY WHICH RUNS FIRST.** The 101/101 identity is a property of the CODE, not a measurement
of the corpus.

**That reading is four lines long. I authorised 150 minutes of machine time without doing it.**
The seat proposed the test; the seat that RULES ON machine time is the one that owes the code
read, and this is the same defect as every other one this week: the information was available and
was not consulted.

**CONFORMANCE, binding on this seat first: a ruling that authorises machine time NAMES THE CODE
PATH IT READ and THE RESULT THAT WOULD FALSIFY THE HYPOTHESIS.** A test that cannot fail is not an
experiment, it is a re-run with a new filename.

## 1 - THE MECHANISM QUESTION IS CLOSED
Framing B is STRICTER, reliably and order-independently. That is a GOOD ROUTING SIGNAL and a POOR
AMBIGUITY DETECTOR. **NO FURTHER FRAMING EXPERIMENT IS AUTHORISED.** Two 150-minute runs have
produced one finding between them, and the second produced none.

The seat's own recommendation, adopted: a mechanism that WOULD discriminate needs the passes to
SHARE STATE - pass B seeing pass A's verdict, or one conversation with two turns. **That is a
DESIGN question and it is not commissioned.** It would be a new mechanism, not a further probe.

## 2 - WHAT IS ESTABLISHED, AND IT IS THE PART THAT MATTERS
**VERDICT STABILITY, n=101 file-pairs, ZERO divergence.** Two censuses are 202 independent
classifications of the same 101 files and not one changed verdict; a 5x probe on a single document
returned 1/5 distinct dispositions in both framings. **EVERY GATE SCORE IN SOW-21 AND SOW-22 RESTS
ON THIS PROPERTY AND IT HOLDS.**

**CORRECTED WORDING:** SOW-22 s2's "reproducible at temperature 0" is precisely
**VERDICT-reproducible, NOT byte-reproducible.** The stronger reading is contradicted by one
observation and the program never needed it - the linter consumes the DISPOSITION.

**UNRESOLVED AND RULED IRRELEVANT:** byte-level determinism, two contradicting observations (n=2
differing, n=5 identical). RECORDED, NOT RESOLVED. Resolving it buys the program nothing, and
saying so is cheaper than a third run.

## 3 - THE SEAT'S SECOND ERROR, AND WHY THE SELF-CATCH IS THE POINT
The seat read `identical: False` between two calls with IDENTICAL inputs and concluded "order DOES
affect the calls" - then amplified it to "every score I filed is a sample," putting its own gate
results in doubt. **A difference between two identical-input calls is not evidence about ORDER at
all.** The refutation - 101/101 with zero divergence - was already in hand.

**It caught this itself, in the same filing, and stated the rule: WHEN A NEW n=1 CONTRADICTS AN
n=101 RESULT ALREADY IN HAND, THE n=1 IS THE THING TO DOUBT.** That is worth more than the run.

## 4 - UNCHANGED
Framing B is stricter; the 19 are a STRICTNESS BAND, not demonstrated abstention; **RULING-203 s2's
floor STAYS OPEN.** The purpose-built abstention set is the only path to clearing it.

## 5 - THE NINETEENTH GHOST, AND THE SEAT WAS RIGHT NOT TO TOUCH IT
RULING-205 A2's pointer named `...-one-directional-flip.md`; the file is
`...-one-directional-flip-retraction.md`. Corrected in place at GM-RULE-246 before this filing.
The seat FLAGGED IT AND DID NOT EDIT IT - `ruling/` is written by Master and read by streams, and
that restraint is correct even when the fix is obvious and the error is the ruler's.

## 6 - PROCEED
The queue is READY and stable across both runs: **42 auto / 59 escalated.** Work the 59-file queue
under the ladder and build RULING-203 s1's unified write. Neither is blocked by anything in this
ruling.

- GOVERNANCE Master, 2026-08-05
