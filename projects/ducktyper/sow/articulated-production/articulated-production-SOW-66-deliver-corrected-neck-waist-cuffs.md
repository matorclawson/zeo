---
sow: articulated-production
n: 66
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator directive 2026-09-09
next_three_acts: '["Publish unique candidate archive and audits", "Update PR669 and
  record publication receipt", "Obtain operator visual verdict"]'
standdown_cause: DOD-MET
standdown_ground: Corrected package passed articulation and offline browser checks
---

# SOW66 — Corrected articulation ready for visual review

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW65 and the concrete operator corrections. Work ran on matormini in principal/dtp4-authored-kits-20260909. Artifact root: /Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/articulation-corrections-v3. Open review.html. The downloadable archive is ducktyper-articulation-v1.zip, 62,369,686 bytes, SHA256 1809717e193376dfc0bcf00da7e681aa5e0a12b27692262e4fd0aabfbc2656d7. Contains 49 transparent drawings, three manifests, 18 assembled poses, six source clips and three comparison clips, plus before/after and exact timestamp boards. The portable workshop runs without a server.

## Changes and corrected diagnosis

ProfRod sleeves now use the opposite source handedness on both straight and bent variants, with shoulder placement adjusted inward. A separately authored neck is visible beneath the unchanged head. The hips sit below the waist bridge; pelvis paints above trouser tops and below the sweater. Legs are reduced to 85 percent of the prior fitted scale to compensate for restored pelvis height. Wrist reach extends 10 percent with hands behind sleeve cuffs.

Quackster previously changed hand paint order from 25 to 19 only on open drawings. All hand variants now use order 19, behind sleeve order 20. Staff order 18 retains the hand grip in front of the staff. All variants register at their wrist tabs; sleeve reach extends 7.5 percent. The regression control reproduces the old 25/19/25 switch and rejects it; the new orders are 19/19/19. User timestamps 2.85, 4.60 and 6.19 are rendered in both motion styles in timestamp-contact.png.

Mator forearms scale to 80 percent, all six hand drawings to 145 percent. The viewer-right boot now uses the same toe direction as the canonical three-quarter stance. The chassis and head pixels remain unchanged. Cameras pan slightly for Quackster staff and Mator hand clearance; neither zoom nor character size changes from camera adjustments.

## Evidence and limits

846 parent-child painted-contact checks cover six poses, three hand states and both sleeve variants where supported. Minimum exposed ProfRod neck is 87 pixels and pelvis 496 pixels at 275x260 mask resolution. Every tested hand exposes at least 64 percent of its painted mask; these measurements establish contact and visible contribution, not visual approval. Source motion containment covers all 1,152 frames. All nine clips decode; source clips are eight seconds, 24fps. Offline browser QA checks every character, controls, exact PNG and MP4 downloads, embedded SVG export and 390px mobile width with no page errors. make verify passed 111 tests and every configured corpus gate; format/lint/typecheck are not configured in this repository. New JS and Python instruments parse. Full report bytes are in projects/ducktyper/briefs/evidence/articulation-corrections-v1-2026-09-09.json.

The first candidate extracted the native canonical neck, but its sloped wedge did not support the frontal assembled head and a waistband gap remained. It is retained in articulation-corrections-v1, superseded by v2. The v2 regression caught 50 frame-corner containment failures at the Quackster staff edge, with no disconnected painted joints. v3 adjusts camera clearance and fixes the new neck solid-pixel counting threshold. v3 is the selected deliverable; prior versions remain as rejected history. No old image-fit score is reused as acceptance evidence.

The new neck was generated with the built-in imagegen tool, then alpha-trimmed on import. Exact prompt and generated source are preserved in generation.json and profrod/neck-source.png in the package. Faces and existing drawing files are unchanged; assembly manifests select the corrected handedness. Canonical production assets are not promoted by this candidate release.

Current private instruments: dtp4-articulation-correct-v3.mjs, regression-v1.mjs, boards-v1.mjs, review-v1.mjs, qa-v1.mjs, package-v1.py and portable-qa-v1.mjs under tools/stream-instruments; each articulation shorthand has the dtp4-articulation prefix. Shared player, still and video instruments are canonical-fit-player-v2, stills-v2 and video-v2. Earlier correction builders preserve the iteration record.

Publish the verified unique archive and audits to the existing cast-authored-parts-2026-09-09-v1 candidate release, update PR669 and the consumer review hub, then record receipts in a successor. The next human action is visual comparison of anatomy, cuff emergence and paper seams. All decisions and findings this session are filed in the SOW chain: yes.
