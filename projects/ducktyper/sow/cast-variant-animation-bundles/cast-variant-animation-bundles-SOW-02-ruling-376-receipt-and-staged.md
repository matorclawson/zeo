---
sow: cast-variant-animation-bundles
n: 2
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DECISION-RECORD
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
done_when: Exact DuckTyper code head approved by Sparring before Master opens its
  PR; no provider call or registry migration before that approval.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: ruling/RULING-376-cast-variant-bundle-staged-promotion.md (formal Sparring
  verdict)
---

# SOW-02: RULING-376 receipt and staged bundle implementation

## Problem

SOW-01 correctly separated 129 declarative entries from a fleet face-art spend,
but it carried generator placeholder repository identities. RULING-376 ratifies
the architectural direction while narrowing execution: only declarations may be
catalog-wide; a generated whole-SVG face family must be one staged, atomic pose
at a time.

## Desired invariant

The existing character registry remains the sole authority. Every authorable
variant has one base/provenance/idle/face-capability declaration; actions and
expressions are `locked` unless a named recurring demand earns a separately
approved complete blink+closed+mid+wide family. Whole-image blink never replaces
speech or action. No physical atlas or procedural facial overlay is introduced.

## Approach

1. Record the RULING-376 receipt and correct the report/work repository
   identities in this successor: `rodriveracom/org-zeroemployeeorg` and
   `rodriveracom/ducktyper`. SOW-01 remains immutable evidence of the generated
   placeholder defect.
2. The zero-provider declaration code head, when designed, must prove all 129
   authorable keys occur exactly once and preserve existing asset selection.
   It must encode `locked` for named actions/expressions and `whole-svg` only
   where the complete provenance-bound family already exists.
3. Its resolver tests must prove strict order: authored/action, explicitly
   compatible action speech, canonical-default speech, canonical-default silent
   blink, approved idle, existing stage kinematics. Missing face capability must
   preserve the current action/base asset.
4. Treat ProfRod rope-jump as five-cel silent locked action. Speaking uses an
   intentional staged cut/pause to the canonical speaking pose until a separate
   demand-backed 5-by-3, 15-SVG pilot is authorized and passes all RULING-376
   frame, provenance, motion and operator-eye gates.
5. Master sends the exact code head to Sparring before opening a DuckTyper PR.
   Any changed head requires a renewed review. Paid non-default art remains
   held until the first named one-character/one-pose pilot is separately
   authorized with a current cost/credit ledger.

## RULING-376 receipt

`ruling/RULING-376-cast-variant-bundle-staged-promotion.md` at org commit
`d7457075` binds this stream. It ratifies one registry and an atlas hold, but
vetoes catalog-wide generation, partial facial promotion, face overlays and
action blink. It requires atomic family promotion and makes the three-pose
proposal a ceiling rather than authorization.

## Held boundary

This filing does not create the code head, modify DuckTyper, call a provider,
promote an asset, wire lip-sync, or open a PR. The next act is design and
Sparring review of an exact zero-provider code head; this stream stays HELD
until that review is requested.

## Done when

`sow-lint projects/ducktyper/sow/cast-variant-animation-bundles/cast-variant-animation-bundles-SOW-02-ruling-376-receipt-and-staged.md`
passes, the successor cites RULING-376 and the corrected repository identities,
and a future exact DuckTyper code head is approved by Sparring before Master
opens its PR.
