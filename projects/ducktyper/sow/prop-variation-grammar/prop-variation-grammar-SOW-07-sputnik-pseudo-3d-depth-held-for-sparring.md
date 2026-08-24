---
sow: prop-variation-grammar
project: ducktyper
rev: g
n: 7
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes: f
requested_by: "operator direction: 3D orbital behavior after Sputnik identity approval"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-world-prop-registry-integration-20260824
branch: stream/world-prop-registry-integration-20260824
last_host: matormini-01
last_head_sow_repo: 3ee0ebb
last_head_work_repo: 958e0253
issue_first: true
done_when: "Sparring returns a new ruling for 958e0253; Master/operator then decides whether to integrate it."
restaufwand: 1
next_three_acts:
  - "Submit 958e0253, the design and depth contact proof to Sparring for a fresh ruling."
  - "Preserve this review-only branch pending that ruling."
ledger:
  - claim: pseudo-3d-depth-remains-bounded-and-deterministic
    state: VERIFIED
    check: "Dynamics replay/depth-order test passes; depth is derived from the existing ellipse angle with no RNG."
    gate: "npx vitest run packages/dynamics/src/orbit.test.ts"
  - claim: visual-depth-cue-is-visible-at-near-and-far-phases
    state: OPERATOR_EYES_REQUIRED
    check: "/Users/rodbot/Documents/SA_Media/tmp/sputnik-genuine-svg-promotion-20260824/sputnik-pseudo-3d-orbit-depth-proof.png"
    gate: "Sparring review and operator eyes"
---

# SOW-07 — Sputnik pseudo-3D depth held for Sparring

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** HELD

This closes the implementation part of SOW-06. `958e0253` retains the existing deterministic
ellipse and derives `depth = (sin(theta) + 1) / 2` from that phase alone. At the near/lower arc,
the orbital prop is larger, fully opaque and layered in front; at the far/upper arc it is smaller,
softened and layered behind. It has no random source, secondary trajectory, mutable physics,
blur, glitch path, provider call, asset change or Episode 004 change.

The fixed default limits are: scale `0.76..1.14`, opacity `0.66..1.00`, z-index `0..100`, and
the existing tilt range `-4°..+4°`. Consumers can override those bounds only through the typed
`depth` input; the generic primitive remains opt-in.

## Evidence

- Work SHA: `958e0253` — `Add pseudo 3D Sputnik orbit depth`
- Design SHA: `3ee0ebb` —
  `projects/ducktyper/design/2026-08-24-sputnik-pseudo-3d-orbit-depth.md`
- Automated proof: `npm run typecheck -w @sa/dynamics`,
  `npm run lint -w @sa/dynamics`, `npm run lint -w @sa/comic-primitives`, and
  `npx vitest run packages/dynamics/src/orbit.test.ts` passed (three tests). The comic-primitives
  lint reported only its pre-existing sonar duplicate-string warnings.
- Phase proof for eyes:
  `/Users/rodbot/Documents/SA_Media/tmp/sputnik-genuine-svg-promotion-20260824/sputnik-pseudo-3d-orbit-depth-proof.png`

## Ruling requested

Sparring must issue a **new** verdict for `958e0253`; prior asset-identity approval does not
cover the new pseudo-3D motion contract. Review whether the bounded depth cue reads as physical
orbital layering without becoming a random/glitch effect, and whether the default limits stay
subordinate to scenes using `OrbitalProp`.

Until that ruling, do not merge, wire into Episode 004, change any other prop, or promote a
render as final.
