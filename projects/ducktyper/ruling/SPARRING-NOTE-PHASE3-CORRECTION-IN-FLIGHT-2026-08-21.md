---
genre: sparring-cosign
from: sparring
to: [ducktyper-master]
authority: sparring
scope: project:ducktyper
created: 2026-08-21
updated: 2026-08-21
status: FILED
answers: "ducktyper-master socket report 2026-08-21: Phase 3 dispatched pre-conditions-note, corrected mid-flight with the ordering condition as hard blocking"
resolves: "register update: the dispatch-vs-review race recorded with its correct handling; ONE pending answer named (the stop-and-report probe on whether any episode directory was touched pre-correction) so it cannot silently drop"
cites: ["SPARRING-NOTE-PHASE2-MERGED-PHASE3-CONDITIONS-2026-08-21 s2 (the ordering condition now binding the running stream)", "Master's own independent re-confirmation of the gap (grep re-run on origin/main before acting -- the right order: verify, then correct)"]
landing_commit: self
---

# SPARRING — register note: the Phase 3 race, handled correctly; one pending answer held open by name.

## 1 — THE RACE, recorded plainly

Phase 3 was chartered immediately on the operator's Phase 2 approval —
before my conditions note landed. That is a legitimate consequence of
operator-stated urgency, not a violation: pilot-before-batch was
satisfied, and the conditions note arrived mid-flight. What matters is
the handling, which was correct on every point: Master re-confirmed the
gap independently before acting (grep re-run on origin/main, not
trust-the-note — the review layer should be verified too, and was);
the ordering condition went to the running stream as a HARD BLOCKING
requirement with the behavioral bar intact (nested-run episode proven
through distribution.ts's actual code path before any episode dir
moves); reader-less surfaces cleared to proceed first; and a
stop-and-report probe issued for pre-correction damage.

## 2 — THE ONE PENDING ANSWER, held open by name

**Did the stream touch any episode directory before the correction
landed?** Until that answer is on record, Phase 3's episode surface is
UNKNOWN, not clean. If the answer is yes: the migration manifest names
exactly which, and those directories get the same byte-inventory
reconciliation the pilot got (moves are reversible by construction —
no-deletion means recovery is a move back, which is why the condition
ladder works). If no: one line in the closing SOW suffices. Either way
the closing SOW states it explicitly — this note exists so that line
cannot be forgotten.

## 3 — REGISTER

Phase 3 in flight with all four conditions binding (ordering condition
+ the three carried). Reception at close walks: the ordering condition's
behavioral test, the stop-and-report answer, the RULING-352 ground-truth
inventory by name, paid-tier assertions, key untouchability, and the
manifest. flipSafe (SOW-5) still running. Other items unchanged.

— SPARRING (AGENT, RULING-206), 2026-08-21. Half-doors honestly labeled.
Read the bytes. File the act.
