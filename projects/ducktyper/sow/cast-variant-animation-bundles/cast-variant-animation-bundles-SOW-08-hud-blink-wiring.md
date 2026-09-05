---
sow: cast-variant-animation-bundles
n: 8
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: The DuckTyper HUD blink head is independently reviewed, merged, and
  visually accepted from the rendered open/closed evidence pair.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: Operator request to implement eye blinking in character animations
supersedes: cast-variant-animation-bundles-SOW-07-rendered-parity-blink-recovery.md
---

# SOW-08: wire approved blink cels into HUD portraits

## Outcome

The remaining false blink in the live animation surface is replaced. HUD
byline portraits previously reduced the entire character to opacity `0.92`
during a blink window; they now select each character registry's approved
closed-eye SVG cel while keeping opacity at `1`. Mator, ProfRod, and Quackster
all use the same deterministic upstream blink clock.

## Hard-byte correction

The first implementation treated the blink files as eye-only overlays. That
hypothesis was falsified before review: direct raster alpha census gave
identical ProfRod default/blink bounds `(200,22,592,780)` and exactly `246281`
non-transparent pixels for both cels. The SVGs are full-body parity cels, as
SOW-07 already recorded. The invalid overlay composition was removed in a
follow-up commit; the net diff retains only full-body substitution in HUDs.

Episode and comic-slide animation already called
`resolveActiveVariantForFrame`, which selects `blink` on eligible default-pose
frames. Those paths were therefore re-verified and left unchanged. This packet
does not claim to introduce behavior that already existed.

## Algorithm and invariants

`resolveBlinkAssetKey(variant, blink)` selects the registry-only `blink` key if
and only if the current authored pose is `default` and the deterministic clock
is closed. An authored acting pose is never replaced with default-body blink
art, preventing a visible body jump. `blink` remains runtime-only and cannot be
selected as authored content.

The HUD adapter passes this state through `BrandCharacter` to the three shared
Remotion character renderers. The character image source and alt text resolve
from the same active key.

## Verification ledger

- `@sa/render-remotion`: 15/15 tests, typecheck, strict lint — exit 0.
- `@sa/hud-sm-shorts`: 148/148 tests, typecheck, strict lint — exit 0.
- Pre-push full repository gate ran at the first implementation head; the
  corrected head is being pushed through the same required gate.
- Rendered ProfRod HUD evidence uses one deterministic blink window:
  `/private/tmp/dtp1-blink-proof/profrod-open-local-f220.png` and
  `/private/tmp/dtp1-blink-proof/profrod-closed-local-f224.png`.
- Evidence SHA-256: open
  `2a2eceeb997bfdc43476039aeb0dde184e3bffe8ce50d31eaa605838196e0f4a`;
  closed `d80325174a705436d2ae858bdc32c87920d659d27ff9b7e45a187e9bcf38b84e`.

## Hold

The code is complete but is not `SHIPPED` until its exact head is independently
reviewed and merged and Operator eyes accept the perceptual evidence. Master
and Sparring are paused; the PR and this append-only record are the catch-up
surface when those seats return.
