---
sow: articulated-production
n: 77
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Primary source rigging recon and an open arm ProfRod reference study delivered with provenance and explicit motion limits
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator open pose and rigging recon 2026-09-10
---

# SOW77 — Rig preparation recon and open-pose ProfRod study

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

Follows SOW76. The operator found the previous animation partially better but still visibly chopped during movement, and proposed authoring a more separable canonical pose using the4.38-second open-arm frame as a cue. This records that later visual rejection; SOW76 remains unchanged as historical testimony.

## Grounded decision

The new research is `projects/ducktyper/recon/rig-preparation-20260910-v1.md`. Primary Spine and Live2D preparation guidance identifies complete concealed surfaces and layered authoring as prerequisites. Unity's humanoid T-pose is a3D rigging contract rather than a general instruction for flat stickers. A relaxed open A-pose is our project recommendation; no source establishes a universal best shoulder angle.

The live noclip TTYD animation path at `6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6` uses vertex updates, stepped texture/visibility changes, interpolated node channels and hierarchical transforms. Specific lines and source links are in the report. Its60-unit clock does not establish a blanket six-pose-per-second paper style.

Diagnosis: concealed surfaces and contour design limit the old source. Direct evidence is the original close-arm image, the extracted moving frame and the operator's rejection despite48 passing instrument checks. Falsifier: a kit whose complete joint artwork still shows the same chopping would require investigating layer order, renderer clipping and pivot calibration instead. Blind spot: the new reference has no built motion; changing the pose alone is not proof of a repair.

The latest combined issue672 discussion was revisited. The new proposal follows its explicit asset-revision/representation-change outcome and separates static fit from rig qualification. A generated target cannot certify its own identity, and an independently posed illustration should not be scored with whole-canvas pixel error against the old standing pose.

## Authored result and limitations

Media home: `/Users/rodbot/Documents/SA_Media/rigging/profrod-rig-ready-reference-20260910-v1`.

The original is preserved as `canonical-original.png`, SHA256 `319525b6559db28ec8b55bacc1b1b2ae05e6368b59d5fb5c6b70cb450d202070`. `prior-motion-4.38.png` is extracted from SOW76's cutout movie. Built-in imagegen produced candidate1 with opened arms, longer trousers and a painted checkerboard; inspection found1254-square RGB with no alpha. Candidate1 is retained as a failed intermediate.

A targeted second edit shortened the trousers and replaced the false transparency with a white background. `profrod-open-pose-v2.png` is the current1254-square opaque pose proposal, SHA256 `dbdbf5bded643abfc58561d178b3fba60b737a4d5f5092995704a65c4d7820cc`. It exposes torso sides and separates hands from hips. It is neither an approved replacement canonical nor a transparent sprite, layered kit or verified animation. Visible identity has been regenerated and remains subject to operator judgment.

Both complete prompts, file metadata and source hashes are retained in `evidence/profrod-open-pose-prompts-v1.json` and `evidence/profrod-open-pose-manifest-v1.json`. No API keys were read or copied. Project assets were copied from the built-in generation directory into SA_Media.

## Delivery and verification

`index.html` compares the original, the4.38-second frame and candidate2. The fixed `dtp4-20260909/consumer-review-v1.html` now leads with this study and links its PNG and ZIP. Its prior motion card records the operator's rejection and preserves all video downloads. A pre-edit backup is `consumer-review-before-open-pose-v1.html`.

The study ZIP contains eight files,3337958bytes, SHA256 `6bb0fc9359b8ba0f98e5e0b1235811c1c3c9f0245a5e33819570db5459004106`. Every archive member matches its source bytes; CRC passes. Receipt: `evidence/profrod-open-pose-bundle-receipt-v1.json`. It is a local shareable package; no new public release is asserted.

Browser verification decoded all three comparison images, checked all six local review links and three hub links, recorded zero page errors and no390-pixel viewport overflow. Desktop and mobile screenshots remain in the media directory. Receipt: `evidence/profrod-open-pose-browser-verification-v1.json`. These are delivery checks, not a visual acceptance score.

## Resting state and carry-forward

Research and the concrete pose study are delivered. The production motion defect remains unresolved. The next implementation consumes an approved construction reference to author complete shoulders, cuffs, neck and pelvis surfaces, preserving the whole-sleeve design. Acceptance requires contour inspection over held-out poses and transitions, including the reported2.85,4.60 and6.19-second wrist cases. Do not restart independent per-part generation or lower the existing tests' thresholds to bless an aesthetically broken result.

At entry the branch was clean at5ef80c38. Remote had advanced through main merges toc6e84ff5 with no changes to this stream; the worktree fast-forwarded before filing. No foreign edits were replaced. The stream remains on its existing draftPR675 branch.
