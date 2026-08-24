---
sow: cast-svg-animation-architecture
project: ducktyper
n: 8
rev: a
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes: 7
requested_by: "operator simplest no-new-art facial animation directive"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-svg-animation-architecture-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-svg-animation-implementation-20260824
branch: stream/cast-svg-animation-implementation-20260824
last_host: matormini-01
last_head_sow_repo: 705a27b
last_head_work_repo: ab3ba01a
issue_first: true
done_when: "The facial-idle PR is open with operator visual approval of the proof contact sheet; Mator/ProfRod/Quackster blink and look stay source-preserving and lip-sync-safe in both episode and slide render paths."
restaufwand: 1
next_three_acts:
  - "Push the committed facial-idle pilot and open its PR under the documented inherited Covers baseline exception."
  - "Operator reviews the exact blink/look proof contact sheet and accepts, requests coordinate/taste changes, or rejects per character."
  - "Only after accepted facial idle, intake approved source-art bundles for later named movement or the semantic ProfRod rig."
ledger:
  - claim: "Existing-SVG facial idle pilot is renderer-wired in episode and slide paths"
    state: SHIPPED
    commit: "ducktyper@ab3ba01a"
    check: "@sa/comic-primitives tests: 24 files and 430 tests pass; primitives, episodes, and slides typecheck and lint pass"
    gate: "descriptors permit only reviewed default/mouth/listening pose shapes; no descriptor means no overlay"
  - claim: "Dialogue mouth source cannot be replaced by legacy blink substitution"
    state: SHIPPED
    commit: "ducktyper@ab3ba01a"
    check: "facialIdle.test.ts resolves real frame 180 blink with active Mator word timing and asserts hasLipSync plus activeVariant mouth-*"
    gate: "CharacterRenderer continuity test keeps the supplied mouth SVG as base and permits only same-source eye copies or a descriptor mask"
  - claim: "Perceptual proof exists and needs operator eyes"
    state: HELD
    commit: "ducktyper@ab3ba01a"
    check: "SA_Media/tmp/cast-svg-facial-idle-20260824/facial-idle-proof-contact-sheet-v2.png"
    gate: "operator judges whether each character's base/look/blink remains recognizably in-universe and avoids visible overlay seams"
  - claim: "Later source-art bundles remain distinct from facial idle"
    state: HELD
    commit: "ducktyper@89436570"
    check: "current-main inventory: Mator only static greeting; Quackster only static casting/flying; ProfRod default has no semantic head/body/neck-plug groups"
    gate: "no fake cels, vector provider call, opaque mapping, or full-body rig"
---

# SOW-08 — facial-idle proof held for operator eyes

`ab3ba01a` adds a small facial-idle seam that does not edit any SVG asset.
For only audited face-compatible variants, the renderer either re-samples the
same approved SVG URL inside two clipped eye windows for a small look shift, or
uses two descriptor-coloured CSS lid masks for a three-frame blink. Mator,
ProfRod, and Quackster are individually descriptor-gated. Unsupported action
poses remain byte-identical. This is neither a new asset nor a physical atlas.

The old resolver had a real precedence defect: after lip-sync selected a mouth,
generic blink could replace it. The pilot fixes that ordering and proves a real
blink frame retains the active `mouth-*` source; facial idle then sits above it
without changing the mouth URL.

## Later genuine source-art inventory

This pilot does **not** unblock later movement art. Those inputs must arrive as
separate, approved genuine SVG bundles:

1. **Mator greeting-wave:** at least three ordered whole-SVG cels derived from
   `mator-greeting-1024x1024.svg` on the identical canvas/viewBox, including
   neutral, wave peak, and return/hold, with source and cel SHA-256s plus a
   same-hand review sheet.
2. **Quackster flourish/hover:** named, separate 3–5 cel sequences on the
   default/casting-compatible canvas. Flourish must show a readable spell/staff
   gesture; hover must have real independently drawn vertical/body progression,
   not a CSS bob. Each needs source/cel hashes and review evidence.
3. **ProfRod head rig:** one approved semantic SVG source whose exact SHA is
   bound in the descriptor and has non-overlapping `head`, `body`, and
   `neck-plug` groups on the canonical canvas, with compatible mouth variants
   or an explicit mouth-layer relationship. Only then may the <=5-degree
   head-only pilot render; full-body remains named cels.
