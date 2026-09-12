---
sow: articulated-production
n: 122
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: DECISION-RECORD
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator approval and smooth movement directive 2026-09-11
---

# SOW-122: Operator accepts movement and sets smooth motion target

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

## Operator decision

The operator explicitly answered SOW121's motion review: "yes, i approve the movement, we are aiming for smooth movement". This closes the visual acceptance checkpoint for the Quackster expression review delivered in SOW119 and reverified in SOW121. The accepted artifact is /Users/rodbot/Documents/SA_Media/rigging/quackster-expression-20260911-v1/review-v1/index.html with source quackster-v4 and its existing expression release. Approval is of the demonstrated movement and retained artwork; it does not certify unimplemented side views, walking or other actions. No further approval of the same movement is owed.

Smooth movement is the production direction. The accepted character identity, body proportions, sleeve shape, staff grip and continuous cardboard material remain the visual baseline. Paper comparison material may remain as historical evidence; its held timing is not the production target. This is an operator decision, not this Principal grading its own renders.

## Grounded continuity distinction

Read product head fb4b2b0016d899b5d609c1a5ed6c6414d063d997: packages/rigging/src/native-character.ts:127–143 interpolates joint angles and root offsets for smooth timing; sampleKit at lines 194–219 resolves the current key's drawing without interpolation. packages/rigging/docs/native-character-v1.md:9 explicitly documents discrete drawing changes in either timing mode. The approved private rig-expression-v4.mts authors eleven head angles at 0.8-degree spacing and samples head drawings at 8 Hz. Its geometry is spatially continuous through the collar, but its head changes are temporally held. These are distinct properties; calling the selector smooth does not prove temporally smooth head motion.

The existing default-plus-32 drawing-variant budget in native-character-schema.ts:31 is a contract boundary. Increasing that number or baking more head images is not silently authorized as the solution. A smooth head mechanism must preserve the approved neck deformation and artwork, resolve native vector geometry at requested time, and share that result between live playback and production. Discrete blink identity alone must not force head movement to step.

## Next execution scope and acceptance

Continue the accepted program with smooth motion as the governing target. Before extending the cast's locomotion/reactions, address the existing held-head limitation as a bounded shared-resolver task. Investigate compatible vector interpolation or an explicit deformation channel against the existing native transport, then choose a mechanism on measured geometry, socket, material and runtime behavior. Preserve the existing admitted kit's behavior unless it explicitly opts into the new mechanism. Do not introduce a second private live renderer or silently alter the product schema to bypass its budget. Principal scope decisions remain grounded in verified bytes; product integration follows the existing Master lane.

Acceptance for that increment: exact authored endpoint/rest identity; continuous evaluated head geometry between keys without unintended held intervals; stable neck/shoulder seams and eye registration; both feet and equipment sockets remain wired; finite nonmonotonic seeks and repeated timestamps are deterministic; both loop boundaries and action handoffs are explicitly tested or kept out of the claim; live output and production use the same resolver; material follows the same composited silhouette. Normal authored holds and blink drawings must not be mistaken for motion defects. Include a production movie at the chosen output frame rate and the unchanged approved comparison. Computational checks establish behavior; the operator judges the newly changed render when that concrete artifact exists.

SOW101/SOW103's independently authored left/right travel views, walking/jumping/stumble/fall/cry/recovery actions, facial/speech integration and view-specific helmet/hammer mounts remain subsequent scope. Smoothness does not authorize mirroring asymmetric characters or calling toe taps walking. ProfRod and Mator's approved assets remain retained. The prior motion approval is incorporated now and must not be requested again by a successor.

## Durability and next three acts

This acceptance record appends on principal/dtp5-recovery-20260911 after e328ea2f1f9505d471cef9baad56d89c743ed0d3. No product or historical review was modified in recording the decision. RULING-007 covers the own-branch durability push; the existing source/aggregate PR status is recorded in SOW121. Filing requires zeo doctor, the full configured org make verify gate and explicit-path commit.

Next three acts: recover the approved quackster-v4 source and current product resolver; produce the bounded smooth-head mechanism and behavioral evidence under the above acceptance contract; deliver its actual moving comparison, then continue authored views/actions/equipment. All decisions/ruling-requests this session are filed in the SOW chain: yes. No messages to other seats were sent.
