---
sow: articulated-production
n: 119
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator 2026-09-11 approves Quackster and asks for head feet and blinking
---

# SOW-119: Quackster expressive motion production review

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

## Delivered behavior

The operator approved Quackster from SOW117 and asked whether head tilt, feet and blinking were animated. SOW118 established that only arms moved. This delivery adds opposing head tilts, two complete blinks, alternating toe taps and a bilateral foot pose to the approved arm/staff gesture sequence. Quackster remains female with the approved loose sleeves, original torso proportions, hand grip and cardboard material. Mator and ProfRod are retained.

## Construction decision and falsification

The rigid neck split in SOW118 was falsified by magnified renders: a fixed collar exposed duplicate contours, while moving the collar and brooch introduced a flat backing ring. Numeric interior coverage did not detect those outer-contour defects. Both experiments are retained but rejected.

Final builder `rig-expression-v4.mts` uses continuous native SVG path deformation. Head influence is rigid above y380 and falls smoothly to zero at y480, before shoulder sockets. The eleven authored head angles span -4 to +4 degrees in 0.8-degree steps. Three eye drawings per angle preserve registration, including original pupils and lashes in the open state. These 33 drawings fit the existing default-plus-32 variant contract. Native variants hold between authored poses; head motion is sampled at 8 Hz. Smooth timing continues native limb interpolation, and paper timing holds poses. No raster artwork, new dependency or product runtime change was introduced.

Both foot sources conceal moving hem fragments. Actual sampled peaks are 6.699 and -6.987 degrees. These are stationary toe taps, not walking. Side-view locomotion and new accessories retain their prior disposition. The broader canonical view/action work is not declared finished by this review.

## Evidence and limits

Final qualification: `tools/stream-instruments/quackster-expression-v1/evidence-v1.json` and `PROVEN-v1.md`. Original master, sleeves, torso source, tail, staff, lash source and material are exact. Deformation checked 327316 points, minimum Jacobian 0.6125, zero shoulder/chest drift. Both timing modes close the eyes at frames 14–15 and 104–105. The final rest differs from the approved rendering by mean channel error 0.0138/255; foot mask edges and path precision account for the small difference.

The live review passed 61 browser checks, including tilt extremes, blink phases, both feet, staff removal, held actions, advancing playback, mobile layout and no raster node. Production passed 48 checks: all four Quackster/Mator movies fully decode at 1024 square, 24 fps, 192 frames, with sampled frames matching native SVG. Five retained Mator payloads are byte-identical. Head/neck and foot closeups were inspected at production resolution. All seven timestamp buttons and four video metadata loads passed. The stable hub resolves 172 local links.

`make verify PYTHON=/Users/rodbot/code/zeroemployeeorg/zeocore/.venv313/bin/python` passed, including 111 tests and all configured corpus gates. The release ZIP has 49 members, 27421566 bytes, SHA256 `b7bcdd92e703d9861cacbbff3625359f092425f9dc4ed83b26ae14b367359d88`; contents passed hash/CRC round-trip. Instrument green proves behavior and delivery. The operator has approved the drawing, while perceptual acceptance of this new motion remains theirs.

## Delivery and resumption

Media root: `/Users/rodbot/Documents/SA_Media/rigging/quackster-expression-20260911-v1`. Final source `quackster-v4`, review `review-v1/index.html`, production `hud-quackster-smooth-v1` and `hud-quackster-paper-v1`. The known entry point `/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/consumer-review-v1.html` leads to the new review and direct video/source downloads. Prior hub bytes are retained in `consumer-review-before-quackster-expression-v1.html`.

Release: https://github.com/rodriveracom/ducktyper/releases/tag/quackster-expression-2026-09-11-v1 . Product renderer remains `fb4b2b0016d899b5d609c1a5ed6c6414d063d997`, PR153 unchanged. Private work belongs to PR675 and this chain. RULING-007 continues own-branch durability authorization. No trunk merge is claimed. Resume from this source and the operator's new motion feedback; do not reintroduce the rejected rigid collar split or ballooned torso.
