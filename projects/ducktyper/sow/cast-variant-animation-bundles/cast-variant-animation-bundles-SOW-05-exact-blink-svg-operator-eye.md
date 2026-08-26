---
sow: cast-variant-animation-bundles
n: 5
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-25'
updated: '2026-08-25'
genre: sow
done_when: Operator reviews canonical-adjacent contact sheet and normal-speed blink
  proof for exact fe1bc345 SVG hashes; no PR before approval.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: ruling/RULING-376-cast-variant-bundle-staged-promotion.md (Sparring
  exact verdict msg_a913bed01ce44759)
---

# SOW-05: Exact blink SVG operator-eye evidence

## Problem

Sparring requires operator-eye evidence for the exact blink SVG bytes at
DuckTyper `fe1bc345`, rather than a source-level or mechanical claim alone.

## Desired invariant

The operator can inspect canonical default beside blink for Mator, ProfRod and
Quackster, plus normal-speed state transitions, with paths and SHA-256 receipts
bound to the exact corrective commit. No SVG bytes, registry, provider state,
PR, or merge changes during this evidence act.

## Approach

Evidence root:
`/Users/rodbot/Documents/SA_Media/tmp/cast-blink-svg-evidence/20260825-fe1bc345/`

- `canonical-default-blink-contact-sheet.png` — each canonical default beside
  its blink cel.
- `all-three-normal-speed-blink-proof.mp4` — 30fps, per character: default
  21 frames, blink 4 frames, default 35 frames.
- `source-hash-manifest.json` — the source paths, hashes and timing receipt.

Exact SHA-256 receipt:

| Character | Canonical default | Blink |
| --- | --- | --- |
| Mator | `92b14570a84f4644b7f740799c8487627e4ba5bfd9a741571d28bee4e4489806` | `15737ff665ad94dcb84f0e90c7455eb069ed693e2645b3d6def3b60d39fb4803` |
| ProfRod | `10e8f042b9419ddf36453d8d9d46369cda6a79a134844d7bd7e8b963a1585d9c` | `1530033a0567e2a18cdaedb91a6f512517e2244479eebdc830d48ee933004cb5` |
| Quackster | `4dc27415b7b0a3da3cb549f5b29825f492e176170dc7bab448c2b93bcb14e95d` | `52e99bdb7afa549b1b0aaff71597e43cdc8d0fa7097d1cc75da84e694bf11552` |

## Capability-census A/A receipt

No census repair is included. `make capabilities-check` returned the same
`committed capability census differs from regenerated` failure both at the
corrective branch and at pristine `origin/main@89436570`; the owner is the
capability-census producer/committed-census contract. This cast stream only
records the reproducible result.

## Done when

Operator eyes approve or reject the two review artifacts above for exact
`fe1bc345` hashes. This stream remains HELD until that verdict; no PR is opened.
