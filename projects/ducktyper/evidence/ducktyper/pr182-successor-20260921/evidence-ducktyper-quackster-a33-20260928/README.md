# DuckTyper: Quackster, Advice 33 fixes (org#730, 2026-09-28)

These are candidate fixes from Advice 33's Quackster rows. Quackster is she/her. **All are candidates; qualification: UNKNOWN until the operator reviews.**

**How they were built:**
- Procedural, with no generation.
- Each head is her rest drawing (`torso-5-open`) verbatim plus one masked face group.
- Composed with the repo's own composer, under one cardboard material.
- Rendered on macOS in headless Chromium: a local render, not the server pipeline.

![before/after](before-after.jpg)

## 😮 open beak

The upper bill's smile curl is cut off, so the seam runs straight to the hinge. The jaw opens further: 16°, with a 12° variant for the operator to pick.
- **Silhouette change:** 2,605 px at 16° and 1,936 px at 12°, against 1,699 px at 9° before. The jaw lies on her collar's top edge and stops above the robe.
- **Against the old 😮:** 102 px at 44 px for 16°, and 72 px for 12°.

## 😕 confused

Her own release eyes now replace batch 1's generated ones. One eye is her half-lid drawing, with its lashes tilted 8° toward the face centre.
- This also restores part of her grey face rim, which batch 1's eyes had painted white.

## 😌 relieved (new)

This is her approved half-lid eyes on her resting bill: decision-2 option A, which Advice 33 called a natural 😌 for her.
- **Plain:** only 34 px from her resting face at 44 px (every other face is 56–106), and at 22 px she reads as resting.
- **Proposal:** add a small exhale puff at her bill tip, in her ink and line weight. That gives 107 px at 44 px, and it reads as a breath at close-up size.

## Other

- **🙂** is untouched; it remains her resting face (decision-2 option C).
- **Colours:** every colour the new groups paint is one of her approved drawing's own colours. The one exception is the open-beak interior brown batch 1 introduced.

## Finding

Main's `content/rigging/heads/quackster/open-beak.native.json` is batch 1's **superseded first** open beak, with the calm batch-1 eyes. The Advice 32 😮, the one Advice 33 scored, was never imported. The new 😮 replaces both.

## Originals

`$SA_MEDIA_ROOT/rigging/quackster-a33-20260928/`:
- README, `report.json` and `distinctness.json`;
- `heads/` (5 heads plus `index.json`), `strips/`, `figures/` and `tools/`.

Their sha256:

```
98d01a385d4fe8e03788ff7be75e3682bf4073cad2f8d838db4545e367ac31c3  before-after.png
0202208adb015a4f537e4eb5e8aeedb40b750b9515d8e41b889c95422cc40335  heads/index.json
```
