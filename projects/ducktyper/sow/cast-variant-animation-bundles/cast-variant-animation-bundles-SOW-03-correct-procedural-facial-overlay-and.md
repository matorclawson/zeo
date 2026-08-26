---
sow: cast-variant-animation-bundles
n: 3
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
done_when: Focused cast suites and dt verify pass, then Sparring approves the exact
  corrective DuckTyper head before any PR.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: ruling/RULING-376-cast-variant-bundle-staged-promotion.md (Sparring
  withheld session-head approval)
---

# SOW-03: Correct procedural facial overlay and registry invariant

## Problem

Sparring withheld approval of DuckTyper session head `0d1de866`: the live
procedural `FacialIdleOverlay` route could draw over speech/authored-only
scenes, and the Quackster registry test froze an obsolete count of 36 while the
registry now contains 37 entries.

## Desired invariant

No live renderer path can mount or receive a procedural facial overlay. Approved
genuine blink cels remain a separate default-and-silent resolver concern. The
Quackster test derives expected coverage from the live registry vocabulary.

## Approach

1. Branch from exactly `0d1de866` without amending it.
2. Remove the procedural overlay component, descriptor resolver, public exports,
   adapter computations and renderer prop/mount after tracing both episode and
   comic-slide invocations.
3. Replace the hardcoded distinct-asset count with an invariant against
   `QUACKSTER_PROMOTED_VARIANT_IDS` and `QUACKSTER_ASSETS`.
4. Run focused primitive tests, typecheck, and the repository verification gate.
   Record unrelated dependency/gate failures honestly; no provider call or PR.
5. Send the exact resulting code SHA to Sparring. Master opens a PR only after
   that SHA receives explicit approval.

## Done when

`npm run test -w @sa/comic-primitives -- --run src/assetRegistry.test.ts src/characterKinematics.test.ts`
passes; `rg` finds no live `facialIdle`/`FacialIdleOverlay` invocation under
the renderer or adapters; and the exact corrective SHA is awaiting or has
received Sparring approval before any PR.
