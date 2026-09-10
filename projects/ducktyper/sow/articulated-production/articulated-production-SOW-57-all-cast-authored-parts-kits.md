---
sow: articulated-production
n: 57
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Three complete authored parts kits with transparent assets socket manifests
  assembled and exploded views and natural versus cutout pose review delivered
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator approval 2026-09-09 all characters authored parts kits
next_three_acts: '["Operator reviews identities paper seams and coordinated holds
  in the completed kits", "Incorporate the artwork verdict and author the chosen expression
  and costume expansions", "Promote accepted kit assets into the articulated episode
  renderer and continue the open program"]'
---

# SOW-57: All cast authored parts kits delivered for visual review

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Completes SOW56's authored-parts kit delivery at the operator-eyes boundary. The broader articulated-production program remains open. AGENT execution on matormini.

## Delivered

Open `/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/authored-parts-kit-final-v2/review-v5.html`.
The existing `consumer-review-v1.html` now links to it and the final ZIP, retaining previous source-video links.

Final sharing archive: `authored-parts-kit-final-v2/ducktyper-authored-parts-kit-v4.zip`, 44,592,937 bytes, SHA-256 `b2358deb3cf3d9dbe88e9ae05a5161f6caa6baca37effb9f528ef5f89cf7263b`. Private candidate release: https://github.com/rodriveracom/ducktyper/releases/tag/cast-authored-parts-2026-09-09-v1 . Use the v4 ZIP; earlier archive versions are retained as history.

The package has 121 members: 48 transparent component drawings, three attachment manifests, three original generated atlases, three transparent atlases, three identity references, six assembled poses per character as SVG and PNG, six source MP4s, three labeled comparison MP4s, an offline interactive workshop, shared pose player, generation prompts and machine evidence. Source clips are silent 8-second motion studies at 24 fps.

ProfRod: separate head plus blinking-head alternate, torso, pelvis, paired upper/lower sleeves, paired trouser/shoe pieces and three paired hand drawings. Mator: head, torso, paired upper/lower arms, paired thigh/knee and lower-leg/boot modules, and three paired hands. Quackster: complete hooded head, sleeveless cloak torso, tail, paired bent and straight sleeves, feet, staff, and three paired hands. The hood never belongs to a hand; the staff attaches to the gripping hand.

The three drawn identities are the scoped cast. A final census also read `humanrod/bible.md` and `hudclip/bible.md`: humanrod is explicitly recorded presenter footage, not a sprite; hudclip explicitly says it is a technical overlay entry and not a cast member. Neither was silently converted into a drawn puppet. Costume/expression catalog expansions and episode-adapter promotion follow the artwork verdict; this delivery does not claim they are already implemented.

## Construction and playback

Built-in image_gen authored the components against the inspected canonical references. Six generation/edit calls produced the atlases and targeted corrections. Exact prompts and selected source files are pinned in the evidence. ProfRod's actual red sweatshirt and ochre trousers overrule the prior report's generic coat wording.

Import v4 converts the uniform magenta matte to alpha and assigns pixels by connected component, preventing padding from bringing a neighbouring piece into a PNG. Registration v4 declares source-pixel pivots, parent sockets, local image-axis rotations, compatible drawing variants and draw order. These are authored kit metadata for the standalone workshop, not a newly promoted episode-IR schema.

Player v3 drives the browser SVG, stills and all video frames. Natural movement interpolates the gesture values. Cutout holds all pose channels, including torso and head, at authored boundaries 0, 1.3, 2.6, 4, 5.4 and 6.8 seconds, ending in rest. Drawing changes remain discrete in both modes. These timings are study choices, not claimed measurements from Paper Mario.

## Verification

The 48 PNGs have alpha, no retained magenta key pixels under the tested predicate, exact pinned file hashes, and exactly their own connected-component solid-pixel count. Hand drawing swaps retain the wrist attachment. All 1,152 source frames have finite geometry within the stage, and all six source videos decode at 192 frames. Each cutout clip has five distinct resolved states; each natural clip has 164. First and final resolved poses match. All three comparison clips also decode completely: another 576 frames.

Browser QA exercises every character, hand swaps, Quackster sleeve swaps, ProfRod blink, joint markers, timeline/playback and self-contained SVG download. A separate archive extraction opens without a server while HTTP/S is blocked; PNG and MP4 downloads match their archived source bytes, and the mobile layout fits 390px. All interactive hand/sleeve/pose combinations were also checked for stage containment. No browser page errors remained.

Org evidence: [source, prompt, manifest and verification pins](../../briefs/evidence/authored-cast-parts-kit-v1-2026-09-09.json). All production artwork and product code remain unchanged. The new work is a complete base-kit review artifact, not canonical visual approval.

## Version history and corrected diagnoses

Earlier script and media versions are preserved. Import v1 joined near-touching anti-aliased components; v2 used solid cores; v3 removed residual key fringe; v4 excluded neighbouring component pixels from padded crops. Registration v1 contains a caught syntax typo and must not be run; v2 repaired syntax, v3 improved overlaps, v4 adjusted staff/neck alignment. Player v2 widened framing and corrected pointing orientation; v3 established a visible final hold.

Review v1's canvas-based file-origin SVG export was tainted; v2 embeds drawing data in saved SVGs. Portable QA initially timed out at the PNG download on line 10. Chat incorrectly attributed that timeout first to MP4 handling and then to a multiple-download limit before re-reading the exact line; those diagnoses were unproven and are withdrawn. Review v4 added explicit Blob downloads for videos; v5 also does so for PNG pieces. Portable QA v4 passes in independent contexts without changing browser security controls. Video v1 found this host's ffmpeg lacks drawtext; v2 uses the existing PNG-label overlay approach and completes. Package v4 is the verified final archive.

## Resume

The operator's visual verdict is now needed on identity, visible paper seams and coordinated held motion. Mechanical PASS does not grade those perceptual qualities. After that verdict, revise the selected artwork as needed, expand expression/costume sets, and promote accepted kits into the shared articulated episode path. The new parts are not yet an episode-render adapter or approval to overwrite the canonical cast assets.
