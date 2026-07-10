# SOW-SYSTEM · SOW-08 · PHASE-0 DISTILLER PROOF (worldprops, by hand) · Rev1
**Created:** 2026-07-10 · **Last-updated:** 2026-07-10 · **Status:** PROPOSAL FOR RATIFICATION — D mechanizability answered (§13)
**Proof baseline:** sows 5e052f0; worldprops rev-a…rev-u (22 files incl. rev-g/rev-g-2 fork); skeleton extracted read-only (headings + status-ledger + date lines per rev).

## VERDICT: D IS HYBRID, NOT FULLY DETERMINISTIC (falsification result)
The optimistic case (structural diff → deterministic distiller) is FALSIFIED. The hopeless case (all judgment) is also false. D is a TWO-LAYER tool; the proof names exactly which layer mechanizes.

## EVIDENCE (from the skeleton, not opinion)
1. SECTION STRUCTURE IS RE-AUTHORED PER REV — not diffable. Heading sets drift by role every rev: Rev B (A.shipped/C.fork), Rev F (1.WHO-YOU-ARE/5.NEXT — a handover, different genre), Rev U (A.how-we-work/C.where-we-stand — another handover), Rev T (prepends a ## Status: line no other rev has). A "heading present in N absent in N-1" diff fires on EVERY rev = noise, not signal.
2. THE STATUS-LEDGER LINE IS MECHANICALLY DIFFABLE. Every rev carries **Status:** WP-00…02 ✅ · 03a ✅ · … — cumulative, commit-tagged (cut-2b `1430a008`; Rev K `841392d`; brick-two `9c706f18`; etc.). Ledger-to-ledger diff yields deterministic "what completed between rev-N and rev-N+1." THIS IS D'S SPINE and it distills deterministically.
3. NON-MONOTONIC IDEA-DRIFT IS REAL (the census's exact fear, confirmed). Unique conceptual payloads appear in ONE rev and vanish, NOT captured by the ✅ ledger: Rev E "THE PAPER MARIO DEPTH MODEL — the reframe no prior rev contained"; Rev K "CROSS-TRACK: render-geometry instrument should be a shared tool"; Rev R "The overclaim, stated plainly" (a rev self-correcting an overclaim — SEAM class, self-caught); Rev U "sec.27 spatial-resolver bet (Kiwi/Cassowary)" forward architectural bet unique to U. A ledger diff MISSES these — they need semantic reading.

## THE DISTILLER, AS PROVEN (shapes the whole program)
- LAYER 1 (DETERMINISTIC, scriptable): parse the ✅ status-ledger + commit SHAs across the chain → canonical "what shipped / when / which commit / current state." Most of D. This is also the SEAM-proof primitive: a falsifiable, commit-tagged claim ledger.
- LAYER 2 (SEMANTIC, needs a verifier-Claude not a regex): "what unique idea/proposal/finding does this rev carry that no other rev carries forward." NOT scriptable — BUT Layer 1's tooling can NARROW the surface (flag sections whose heading is unique across the chain) so a Claude reads ~5 flagged sections, not 4843 lines. Machine-narrowed, human-judged.

## CONSEQUENCES FOR A/B/C
- The one thing that mechanizes — the falsifiable ✅ ledger with commit SHAs — is EXACTLY what B (linter) should REQUIRE and C (verifier) should CHECK. Make the claim machine-checkable; leave the prose human-read. That is the SEAM-proof the whole program was chartered to build.
- SCHEMA (A) implication: the canonical SOW MUST carry a structured, commit-tagged status ledger as a required field (not free prose). worldprops already proves streams do this well when they do it — harvest THAT as the prescriptive form.

## PROPOSED DISPOSITION (Master rules)
1. Ratify D as hybrid (deterministic ledger-distill + machine-narrowed semantic review). 2. Accept that the schema's status field must be a structured commit-tagged ledger (feeds A). 3. Approve proceeding to the A schema-harvest (Phase 0 part 2) now that D's shape is known. 4. FINDINGS surfaced by this proof (Rev E/K/R/U unique payloads) get logged for the eventual distill-and-preserve pass — not lost.

## NOT DONE (prove-first gate holds)
No distiller built. No linter. No verifier. This is the by-hand proof only. worldprops full-content distillation (the actual per-rev unique-claim table) is the NEXT deliverable if Master ratifies the hybrid shape — it's the Layer-2 pass on the ~5 flagged revs, not all 22.

uid: DS-08-DISTILLER-PROOF-Rev1
