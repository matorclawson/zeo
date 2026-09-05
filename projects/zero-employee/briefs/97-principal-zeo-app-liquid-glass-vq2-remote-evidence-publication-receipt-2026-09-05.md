---
genre: principal-implementation-record
project: zero-employee
scope: "zeo-app:liquid-glass-vq2; remote-visual-evidence; issue-190; evidence-manifest"
created: 2026-09-05
updated: 2026-09-05
status: DONE
authority: "Operator-directed preservation of ZEO App VQ-2 visual evidence in the governed org and canonical project issue. This receipt authorizes no code mutation, merge, release, external demo, capture expansion, runtime mutation, or visual-quality acceptance claim."
correlation_id: corr_zeo_app_liquid_glass_vq2_20260905
work_head: da3c87f7aa54c7e0b62fbf79b69b0bca4cf9c47d
evidence_commit: 71fd5b6a4a358a290b5c0c5accca39fda54ec471
implementation_pr: "rodriveracom/zero-employee#65"
org_pr: "rodriveracom/org-zeroemployeeorg#499"
canonical_issue_comment: "rodriveracom/org-zeroemployeeorg#190 issuecomment-5552942584"
prior_record: 96
supersedes: "Brief 96 section 4 only where it described the renderer artifacts as local-only; all implementation and review claims in Brief 96 remain unchanged."
---

# Principal receipt — ZEO App Liquid Glass VQ-2 remote visual evidence

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `DONE`

## 0. Outcome

The complete VQ-2 before-and-after renderer set is no longer dependent on an ignored local build
directory. Eight 1280×800 publication derivatives are remotely preserved at org commit
`71fd5b6a4a358a290b5c0c5accca39fda54ec471` and displayed in canonical zero-employee issue 190:

<https://github.com/rodriveracom/org-zeroemployeeorg/issues/190#issuecomment-5552942584>

The issue comment binds the evidence to work PR 65 at exact implementation head
`da3c87f7aa54c7e0b62fbf79b69b0bca4cf9c47d`, names the derivative digests, and carries the
perceptual-review limitation. The evidence files are also part of org PR 499 so they can land on
protected org main through the existing review surface.

## 1. Durable evidence paths and digests

All files live under:

```text
projects/zero-employee/evidence/zeo-app-liquid-glass-vq2-20260905/
```

| State | Before SHA-256 | After SHA-256 |
|---|---|---|
| Idle | `6de3dc9b7000ff0a4ae13947a090c877994cb843e782cbe8ef5a291bc761fcd5` | `e3b42d2c8e2dfb1a91ef36d4f2c4f0dfd752e1accf48374a607ec8f2b042474c` |
| Listening | `a1e4499212a306ecabeb4115cda2f65464d07c64ef42a049e80de801c3ed6587` | `e3c5fe76d48b38391f483867c2a9d843359f79ade1492378a34778160791f5cb` |
| Meeting | `8f7225e5f97085ce4988630fa949a5e11474a7e3314755e88e5082fde03a80e1` | `8a6ed4c164a953d19254e8cdc8e483f623e56c313f69533261a38fb6b4a2c83e` |
| Quote | `93ed9e110567ce35b63416cce468779b3757a40242a8aaa1a132a76c150a232d` | `bc0973784ff473d241454c10543104d82ef2129346ae6553b628290af6201283` |

The derivatives were generated from the exact 2560×1600 renderer outputs recorded in Brief 96,
using proportional downsampling to 1280×800. The original-render digests in Brief 96 remain the
identity record for the full-resolution local outputs. The table above identifies the remotely
preserved publication derivatives.

## 2. Honest evidence boundary

The off-screen SwiftUI renderer uses the existing fallback material because `ImageRenderer` does
not encode the native macOS 26 Liquid Glass result. These images establish the composed states and
make regressions or visual comparisons inspectable. They do not establish:

- native glass rendering;
- hover, press, keyboard focus, resizing or transition behavior;
- microphone or TTS quality;
- accessibility behavior; or
- Apple Design Award-level quality.

Those remain Operator eyes-and-ears judgments on a signed native build. The issue record says this
explicitly so screenshots cannot later be promoted into a stronger claim than the instrument can
support.

## 3. Returning-seat resumption

A returning Master or Sparring should begin with the issue comment above, then inspect Brief 96 and
work PR 65. The issue comment is the human-readable evidence surface; org commit
`71fd5b6a4a358a290b5c0c5accca39fda54ec471` is the byte identity; PR 499 is the protected-main
integration surface. No local build directory is required to recover the comparison.
