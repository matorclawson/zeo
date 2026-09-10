---
sow: articulated-production
n: 103
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Corrected canonical native cast review sources and production exports are
  verified and durably delivered
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-10 canonical animated variants then variety
  and movement
---

# SOW-103: Publish corrected native canonical cast review and source package

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

SOW102's remaining delivery step is complete. The final source is articulation-corrections-v3; the native definitions/scenes are candidate-v3 and the final review is /Users/rodbot/Documents/SA_Media/rigging/native-cast-20260910-v1/review-v7/index-v2.html. Earlier candidate reviews are superseded by this delivery. The approved ProfRod reference is unchanged. Quackster and Mator are migrated candidates for operator visual review, not silently approved new art.

## Completed evidence

All four source-corrected HUD exports exit0: hud-quackster-smooth-v3, hud-quackster-paper-v3, hud-mator-smooth-v3, hud-mator-paper-v3. Both source-corrected comic outputs exit0: comic-quackster-v2 and comic-mator-v2. Verify-production-v2.mts passes18 checks: four complete192-frame1024-square24fps video decodes, twelve decoded-frame/native comparisons with explicit paper-colored background probes, and two comic/native comparisons at frame63. Final source and production receipts are included. These checks replace the earlier candidate-v2 export evidence.

Verify-review-v5.mts passes33 checks against the corrected candidate-v3 data, including28 live/native frame comparisons across characters, timings and marked timestamps; independent staff removal; playback advancing; all four pose selections; mobile layout; no raster elements in the native stage; and no browser errors. Verify-delivery-v1.mts loads metadata for all three embedded players, resolves13 non-archive media/source links and captures the final desktop/mobile presentation with video posters. The ZIP link is separately verified by archive round-trip and fresh download.

Latest-corrections-v1.json passes21 checks for glove paint order at2.85,4.60,6.19seconds in both timing styles, Mator's larger hands/smaller forearms, and the corrected boot drawing. The126 source-pose transform comparisons and32 source/native part alpha measurements are retained. Minimum alpha IoU is0.9955748175. The controlled stale-clock regression and earlier diagnostic limitations remain in SOW102 and the evidence; no perceptual approval is inferred from a numeric score.

## Durable delivery

Product fb4b2b0016d899b5d609c1a5ed6c6414d063d997 is pushed and PR153 is updated around native character animation and shared cardboard materials. Ten new product behavior tests, full make verify and enforced pre-push gates passed. Logs: /tmp/native-cast-tests-v1.log, /tmp/native-cast-product-verify-v1.log, /tmp/native-cast-product-push-v1.log. Private final bodies are pinned by tools/stream-instruments/native-cast-v1/PROVEN-v1.md. The final org gate runs before private proof publication; its separate result belongs to the delivery evidence rather than a guessed success here.

Private prerelease: https://github.com/rodriveracom/ducktyper/releases/tag/native-cast-2026-09-10-v1, targeting product fb4b2b0016d899b5d609c1a5ed6c6414d063d997. The ZIP has75members and20445003bytes; SHA25659ba75922ecf5fa49b7dc186e8e149b7e3a3405ea0e795785665833c8768d95f. Its member CRCs and manifest hashes round-trip, and a fresh downloaded ZIP matches the same size/hash with clean CRCs. The release also provides standalone Quackster and Mator smooth MP4s. The package includes four current production movies, two current comic PNGs,32 source SVG drawings, two native character definitions, four compiled scenes, the interactive review and unchanged ProfRod reference.

Consumer-review-v1.html now leads with this corrected review and source/video downloads. All131 hub media/source links resolve. The prior hub is backed up as consumer-review-before-native-cast-v1.html. Org PR675 describes the corrected source, evidence and phased continuation. Own-branch durability follows RULING-007; no trunk merge, new dependency or messages to other actors.

## Next authored phase

This completes the first canonical migration stage requested before variety and movement. Each new character currently has one canonical three-quarter view with articulated gestures and a leg pose. The general contract supports one to three independently authored views and view-specific equipment mounts. There is no side-view walking or new facial/speech animation in this package, and no deployed Tamagotchi integration claim.

The next authored work is identity-preserving side views for left/right travel, reusable walking/jumping/stumble/fall/cry/recovery actions, facial/speech integration and helmet/hammer drawings registered to the relevant view sockets. ProfRod's approved native artwork remains the reference while his new views are authored. Existing illustration variants remain available for comics and profrod.ai. The operator judges these migrated drawings and moving joints before they become the next visual acceptance baseline.
