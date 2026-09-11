---
sow: articulated-production
n: 102
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Corrected canonical native cast is delivered with production evidence and
  reusable view action equipment resolution
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-10 canonical variants first then directional
  motion and equipment
---

# SOW-102: Native canonical cast foundation and source-selection correction

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

## Product implementation and scope

Product fb4b2b0016d899b5d609c1a5ed6c6414d063d997 is committed and pushed on principal/profrod-native-svg-20260910. The new native-character schema and resolver in packages/rigging/src establish independently authored views, complete action keys, source-space sockets, per-view equipment mounts, deterministic sampling and compilation to the existing native-vector scene contract. One to three explicit views are supported; missing view/action/equipment combinations refuse. No mirroring or silent fallback. Empty equipment is valid; duplicate items, conflicting slots, missing contacts and incomplete poses refuse. Production assets remain SVG geometry and existing illustration registry assets are unchanged.

Ten focused behavior tests pass, including independently calculated rotated contacts and equipment positions, paper/smooth endpoints, invalid selections, mutable-input isolation, out-of-order seeking and actual native production compilation. Full make verify and enforced pre-push gates pass. Docs: packages/rigging/docs/native-character-v1.md. ProfRod's previously approved three-layer movie and scene hashes are preserved in the media review's profrod-approved-baseline.json. His approved geometry is not re-authored into the new resolver during this migration.

## Source selection correction

The first candidate used canonical-fit-v10. While refreshing the consumer hub, its history exposed the later articulation-corrections-v3 kit. Comparing live manifests showed the latter carries the operator-requested Quackster wrist offsets and stable hand/sleeve paint order, Mator's larger hands and smaller forearms, and the corrected left boot drawing. Continuing with the earlier kit would have resurrected known visual defects. The operator was informed before publishing a release. Earlier reviews under native-cast-20260910-v1/review-v1 through review-v6 are superseded candidates, not the final source.

Final source is /Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/articulation-corrections-v3. All 32 PNG drawing bytes are identical to those already vectorized from the earlier kit; the changes are attachment/scale/paint-order metadata and drawing choice. The cached vector artwork is reused without new calls. Candidate-v3 contains the corrected native definitions and four compiled scenes. Quackster has nine body parts plus a removable staff; Mator has twelve body parts. Each has one canonical three-quarter view, a gesture sequence and four held pose inspections. The part transforms match all six source poses: 126 comparisons. Latest-corrections-v1.json records 21 checks across the operator's three glove timestamps, both timing modes, Mator sizing and the corrected boot. Part alpha IoU against the independent source raster is at least0.9955748 for all32 drawings. This measures conversion fidelity, not artistic approval.

## Review diagnosis and evidence

Review-v7 uses the real product resolver in the browser, updates moving SVG transforms/drawing references and regenerates the material composition when equipment changes. All33 browser checks pass on candidate-v3. A fractional panel coordinate initially made a513px capture disagree with a512px reference; the instrument was corrected to align capture coordinates. Hiding an equipped staff in the old composition did not match rebuilding without it; switching equipment now rebuilds the source composition. Playback/update operations are serialized. A controlled stale animation-frame timestamp reproduced negative time in the old preview and verified the nonnegative elapsed-time correction. The clock report retains the failing control; the intermittent long-sequence timeout's full causal chain was not independently captured, so the controlled regression is the bounded evidence.

Initial character-only production scenes exported with a black MP4 background. Preparation now authors an explicit paper-colored scene background outside the material group. Candidate-v2 exports passed18 decode/frame/comic checks; these are superseded source transforms and are not sufficient evidence for candidate-v3. Final HUD renders are hud-quackster-smooth-v3, hud-quackster-paper-v3, hud-mator-smooth-v3, hud-mator-paper-v3 under /Users/rodbot/Documents/SA_Media/rigging/native-cast-20260910-v1; final comic outputs are comic-quackster-v2 and comic-mator-v2. At this checkpoint those source-corrected exports are finishing. Run verify-production-v2.mts against review-v7 after the render jobs exit0, then finalize posters, delivery checks, archive and release. The prior review-v6 ZIP is historical and must not be published as final.

## Exact continuation

Private instruments are tools/stream-instruments/native-cast-v1. Preparation is prepare-cast-v2.mts with the articulation-corrections-v3 source and candidate-v3 output; package-cast-v7.mts builds review-v7, review-player-v5.ts is the final browser runtime, verify-review-v5.mts passed33 checks there, verify-production-v2.mts targets the final outputs. Product PR153 carries the code. Update its body and org PR675 around the final delivery, and file the next SOW with final archive/release evidence. RULING-007 standing own-branch push applies; no trunk changes or messages to other actors.

After operator review of these canonical views, continue the explicitly staged authored work: side views for left/right travel with identity and lettering preserved, reusable locomotion and reactions, facial/speech integration, and helmet/hammer drawings with view-specific mounts. Existing website/comic illustrations stay available. The present delivery does not claim walking profiles, new facial animation or integration into a deployed Tamagotchi app.
