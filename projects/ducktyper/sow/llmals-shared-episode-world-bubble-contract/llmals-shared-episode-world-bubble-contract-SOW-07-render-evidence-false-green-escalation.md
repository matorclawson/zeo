---
sow: llmals-shared-episode-world-bubble-contract
n: 7
schema_rev: 17
project: ducktyper
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: "Sparring rules the mandatory shared render-preflight and evidence contract; fixture 994 then produces a non-zero full MP4 plus complete midpoint contact sheet through that contract."
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-27"
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-382"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-06-production-orphan-census-disposition.md
---

# SOW-07: render-evidence false-green escalation

## Status

**RULING-REQUESTED from Sparring.** Episode 004 and PR #83 remain held. This
filing records a production-evidence failure chain, not a release claim. No
operator perceptual acceptance has been requested because no complete fixture
994 packet exists.

## What happened

RULING-381 required the shared semantic composition contract to be proven on
Episode 004 and a non-004 fixture before a release render. Fixture 994 was
chosen as that second consumer. Mechanical work made actual furniture, prop
art/data regions, and caption rectangles enter the canonical obstacle inventory.
The real render path then exposed successive defects that green unit gates had
not exercised:

| Layer | Direct ground | Correct repair disposition |
| --- | --- | --- |
| Artifact delivery | Render and midpoint commands could exit zero after Remotion bootstrap while writing no output or zero-byte output. | `ducktyper@c19c579b` adds shared postcondition assertions that fail closed on absent, zero-byte, or non-file artifacts. |
| Runtime geometry | Fixture 994 `semantic-02` placed a Mator bubble through Mator/terminal geometry because runtime emitter bounds reached final verification but not placement. | `ducktyper@2ec6203b` feeds shared hard obstacles into placement and baked-fit checks. |
| Boot provisioning | `remotion browser ensure` returned zero on macOS/Node 26 after extracting only ABOUT/LICENSE from a valid archive, with no shell executable. | `ducktyper@b4e4b616` and `ducktyper@e3d51958` onward make boot validate a real executable and recover cache extraction generically. |
| Bubble reflow | Width reduction retained stale top-left geometry, so the solver checked a body that the selected orbit had never placed. | `ducktyper@a06968e2` reflows measured bodies along the shared down/side orbit before contour verification. |

The browser/cache repair allowed fixture 994 to reach frame 238 of 429. The
generic bubble containment error at frame 242 then surfaced and is repaired in
source/tests, but the direct `make episode-render` and
`make episode-midpoints` entrypoints can still bypass the verified `dt boot`
preflight in a fresh worktree. They can therefore re-enter the same Remotion
false-success state before the new containment repair is visually proven.

The one real midpoint from the earlier correctly-provisioned attempt is
`SA_Media/renders/episodes/994-fixture-llmals-semantic-composition/20260826180012/midpoints/01-semantic-01.png`
(2,058,317 bytes). It proves that a renderer can be reached; it is not a
fixture pass, contact sheet, or acceptance artifact.

## Why this needs Sparring

The immediate source repair is straightforward: every render entrypoint must
consume the same verified browser/preflight contract, or must refuse before
declaring a render attempt. The governance question is broader. RULING-382
requires a unified ProductionRun lifecycle and forbids false-green production
evidence, but current commands still allow boot/provisioning and render
execution to be separate optional acts. A local fix without a ruled contract
risks fixing one command while HUD, comic, or a future episode entrypoint keeps
the same false-green shape.

## Ruling requested

Please rule on this binding contract:

1. A render-capable ProductionRun must begin with one shared, observable
   renderer-readiness preflight that verifies the exact browser executable,
   version, and writable output target before a surface reports rendering.
2. Episode, HUD, comic, midpoint, and contact-sheet entrypoints must consume
   that contract; no caller may rely on a separately remembered `dt boot`.
3. A render result is evidence only when its declared artifact set exists,
   is non-zero, and is enumerated in the RunRecord. A process exit alone is
   insufficient.
4. The fixture-994 and Episode-004 packets remain required downstream proof;
   this ruling must not authorize an E04-specific exception, a still-only
   substitute, or operator acceptance before both complete packets exist.

## Proposed next acts after ruling

1. Finish the shared direct-entrypoint preflight repair and prove it in a fresh
   worktree.
2. Render fixture 994 fully, generate all midpoints/contact sheet, and run the
   final canonical obstacle verifier against the exact head.
3. Only after fixture 994 passes, render Episode 004 through the same contract
   and attach its full MP4/contact-sheet/audio packet for operator eyes and ears.
4. Rebase/publish the resulting integration head, request Sparring review, and
   keep PR #83 merge-held until the required evidence and operator acceptance
   are filed.

## Explicit non-claims

- No full fixture 994 MP4, complete midpoint set, or contact sheet exists.
- No Episode 004 render has been started from this chain.
- No production release, Sparring approval, or operator perceptual acceptance
  is claimed.
- The listed fixes are worker commits pending integration; their presence here
  records observed behavior and repair intent, not trunk delivery.

