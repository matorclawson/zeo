---
ruling: "217"
title: "RULING-203 s2's ABSTENTION FLOOR IS WITHDRAWN - it measured a capability the instrument does not have, not a quality the corpus lacked. MEASURED at 15 constructed cases where abstention is correct BY CONSTRUCTION: zero abstentions, and zero FALSE abstentions across 21 controls. The mechanism does not reach for CANNOT-GRADE at all. A floor nothing can clear is a permanent block wearing a quality bar's clothes"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-31-qwen36-tuning-rerun-and-constructed-set-zero-recall.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
conformance: "a disposition citing this ruling states the classifier's confident answer and routes ambiguity to a human by CONSTRUCTION, never by waiting for the model to abstain"
cosign: "org-scope; withdraws a floor a Sparring layer helped set. Rides the bundle."
binds: [archive-arch, master, ds-6]
genre: ruling
---
# RULING-217 - the floor was measuring the instrument

## 0 - THE SEAT REFUSED TO ARGUE ITS OWN RELIEF, TWICE, AND THAT IS WHY THIS RULING IS CLEAN
SOW-31 s5: "**Not a discharge of RULING-203 s2** - Master's call alone, and the evidence here
argues AGAINST a clean discharge, not for one." It also declined to re-prove the instrument on
two runs and declined to update `proven-at`. Earlier the same seat wrote: "s4 handed me a clean
proportionality argument for lowering the floor and I am the seat inconvenienced by it. I did
not make that argument." **A seat that could have claimed relief three ways and claimed none.**

## 1 - THE MEASUREMENT
27 constructed cases (`constructed-abstention-manifest.json`), qwen3.6:35b two-pass:
- **15 cases whose correct answer IS abstention - ZERO abstentions.** All resolved to a
  confident NOT-A-SOW.
- **21 cases whose correct answer is NOT abstention - ZERO false abstentions.**

**Clean precision, zero recall.** The mechanism is not a rubber stamp firing indiscriminately;
**it never reaches for CANNOT-GRADE at all.** And the seat ruled out the one confound that could
have faked this: RULING-211 s3 resolves a two-pass disagreement silently to framing A, so a
dissenting CANNOT-GRADE could hide in metadata - it scanned both checkpoints' `reading_a`/
`reading_b` rather than assuming. **It ran the check that would have falsified its own headline.**

## 2 - RULED: THE FLOOR IS WITHDRAWN
RULING-203 s2's abstention floor **never measured the corpus. It measured a capability the
instrument does not have.** Three sessions were spent trying to clear it; RULING-213 established
the corpus holds almost no genuinely two-readable documents; and now, with ambiguity ENGINEERED
to exist, the mechanism still does not detect it.

**A floor that nothing can clear is not a quality bar. It is a permanent block wearing one's
clothes** - and every failed attempt to clear it read as a corpus property when it was a
mechanism property. That inversion is the finding.

## 3 - WHAT REPLACES IT: CONSTRUCTION, NOT WAITING
Ambiguity routes to a human **BY CONSTRUCTION** - by the disposition rules already ruled
(RULING-209's body-governs, RULING-211's disagreement-resolves-to-A) plus an explicit human
queue - **never by waiting for a model to volunteer uncertainty it has been measured not to
volunteer.** RULING-024 stands and is sharpened: uncertainty is a verdict, and a classifier that
CANNOT express uncertainty fails 024's standard rather than 203's. Do not read this as
permission to trust a confident answer more; read it as removing a gate that never fired.

## 4 - WHAT THIS DOES NOT DO
Does NOT re-prove the instrument - the 10-file cold gate and the 101-file census remain
unmeasured under qwen3.6, and `genre-classifier.py`'s `proven-at` still names gemma4 on the old
host. Two runs are not a re-proof and the seat was right not to claim one. Does NOT reopen
RULING-209 or 211. Does NOT claim the corpus lacks ambiguity - RULING-213 s4 found that
separately.

## 5 - PROCEED
archive-arch is unblocked on the floor. The 59-file queue and the Class-A write no longer wait
on an abstention rate that will not arrive.

- GOVERNANCE Master, 2026-08-07
