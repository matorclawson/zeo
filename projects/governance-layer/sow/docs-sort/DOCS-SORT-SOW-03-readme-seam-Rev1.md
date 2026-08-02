# DOCS-SORT · SOW-03 · README-SEAM ESCALATION (phase-wp/README.md) · Rev1
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** BLOCKED-AWAITING-MASTER-RE-RULING (§13)
**Re:** ASK1 ruling (c) was made on a 30-line sniff. The full 184-line read falsifies the "one invariant + program-notes" shape. Escalating per §3/§7 rather than executing a reduction that strands code-truth. DOCS-SORT has NOT touched the README.

## THE CONFLICT (bytes vs a ruling built on a summary)
Ruling (c): "reduce README to ONLY the draw-neutrality invariant; program-notes -> worldprops/." Your binding constraint: "never move a live invariant to where the code's reader won't find it." Full read: the file carries >=3 code-truth invariants, not one. A literal reduce-to-only-§1 MOVES §4 and §9 (both live code-truth) into worldprops/ -> violates the binding constraint. Seam needs re-ruling.

## SECTION MAP (184 lines; classified from content)
- §1 Draw-neutrality (WP-00 ruled) — CODE-TRUTH. RNG-draw-count invariant at placeSuspended call site; golden sceneEngine.determinism.test.ts (seed 3051192893) enforces it. [the section you saw]
- §2 Restore oracle is git (WP-00) — BORDERLINE. "HEAD is the authoritative revert"; operational doctrine, leans stay.
- §3 Fixture doctrine (WP-00b) — MIXED. fixture rule + shipped-status dates; leans process.
- §4 Seeds are ids (WP-00b) — CODE-TRUTH. background.seed = hash32(episodeId|momentId) (util/bgSeed.ts); frozen ids are frozen scenes, nonces not to be cleaned. Data-model invariant.
- §5 Corrections ledger — PROCESS. SOW §5/§6 corrections; 914 flag closed.
- §6 915 verdict + WP-04 brief (master, verbatim) — PROCESS/story. The compositional critique.
- §7 Ledger after 915 — PROCESS. WP-01 SHIPPED / WP-02 THIS CUT / WP-03/04 planning.
- §8 Observations ledger (915 stills) — PROCESS. observations + out-of-scope flags.
- §9 WP-02 SceneSpec adapter contract — CODE-TRUTH. composeScene()->SceneSpec (packages/core/src/sceneSpec.ts), parity-pinned; "the published adapter contract." Fresh Claude touching sceneSpec MUST have it.
CODE-TRUTH: §1,§4,§9 (+§2 lean-stay). PROCESS: §5,§6,§7,§8. MIXED: §2,§3.

## OPTIONS (Master rules; DOCS-SORT will not split a multi-invariant file unilaterally, §7)
(A) STAY WHOLE — leave README intact in docs/ (carries >=3 live invariants); defer program-notes extraction to the WP owner who can re-home each invariant properly. Nothing code-truth leaves. [DOCS-SORT rec — safest; honors the binding constraint absolutely.]
(B) SECTION SPLIT — keep §1+§2+§4+§9 in docs/ (reduced README/ADR), move §5+§6+§7+§8 -> worldprops/. More authoring than the single-ADR follow-up you chartered; assign owner. DOCS-SORT can mechanically relocate §5-§8 IF you draw the exact line-seam; the reduced-file authoring (4 invariants kept coherent) is beyond relocate-only.
(C) original single-§1 reduction — NOT recommended; strands §4,§9.

## STATE
README UNTOUCHED, held. The other 9 movers proceed (sows-side ADD, per your nod). Platform removals still held for your window.

uid: DS-03-README-SEAM-Rev1
