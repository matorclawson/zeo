---
sow: articulated-production
n: 78
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Two authored ProfRod poses animate through one rig and are delivered with
  downloadable source videos and motion evidence
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator rig the accepted open pose and two authored poses 2026-09-10
---

# SOW-78: Rig the accepted ProfRod open pose with authored drawing substitutions

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** DESIGN

## Problem

The operator accepts the frontal open-pose reference from SOW77 as the basis for a rigging trial. The wrists should point down alongside the feet, and the arms can be slightly shorter. The operator explicitly accepts paper movement and two authored poses. The previous closed-arm source produced chopped moving contours despite passing static and overlap checks.

## Desired invariant

One connected rig uses a relaxed stance and a presenting gesture, with genuinely different sleeve and hand drawings. The frontal head and lower-body paint remain sourced from the accepted image. Complete shoulders, cuffs and torso sides are authored rather than inferred from shared cut edges. Hands retain their cuff ownership throughout both pose families. Production visual approval remains distinct from executable geometry checks.

## Approach

Use the image-generation skill to author complete torso, sleeves and neutral hands, plus bent sleeves and open presenting hands. A first sheet incorrectly duplicated red cuffs on hands; a targeted second generation replaces those cuffs with skin wrists. Preserve all source versions and prompts. Fit complete parts to the accepted image with explicit source-to-canonical transforms, retaining the exact input SHA256.

New numbered scripts live in tools/stream-instruments/open-pose-rig-v1 under org RULING-049. They reuse the previous canonical-parts transform, browser parity and native video patterns, while replacing the old close-arm partition. Complete generated artwork supplies hidden arm surfaces. The accepted head and lower body are technically segmented; the per-slot largest painted component removes disconnected exterior-border remnants without stripping enclosed eye whites or lettering. The required single-component-per-slot assumption is explicit.

The two pose families switch drawings atomically. Smaller shoulder, head, torso and leg movements run through the same hierarchy. Relaxed hands counter-rotate to retain a vertical finger direction. Both stepped paper timing and a smooth timing comparison use the same assets. A positive alpha-overlap result remains a continuity check only; expose the actual moving contours in source videos and a decoded frame sheet.

## Done when

The private builder, runtime, exporter and verifier run against the existing pinned product dependency checkout; source refusal and overwrite refusal pass. Browser playback and native frames agree at switches and at 2.85, 4.60 and 6.19 seconds. All source videos decode, the offline review links to every part and video, and the shareable ZIP passes byte checks. Run make verify in the existing Python environment. File the resulting evidence and operator-review status in the next resting SOW. Assets live at /Users/rodbot/Documents/SA_Media/rigging/profrod-open-pose-rig-20260910-v1.
