---
sow: open-stream-portfolio
n: 2
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: 'DuckTyper PR #123 is independently reviewed and merged; Operator approves
  or rejects the exact four-state CRT review sheet; the next generic generated-prop
  packet begins only after this review boundary.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: intake:2026-09-03-ducktyper-open-stream-portfolio-and-animated-generated-props
---

# SOW-02: Animated information prop implementation delivered

## Problem

The Booster Jet TV had four approved animated SVG cels but was registered as a
backdrop. Live display content was available only to data-surface props. The
dispatcher reinforced that split with a Booster-specific branch, and episode
source had no safe serializable path for code or long text. The parts existed,
but their type and data-flow boundaries made the operator's intended prop
impossible.

## Desired invariant

Animation is a prop capability rather than a role. An animated data surface
selects one approved cel deterministically, proves its display region against
every cel's exact bytes, and renders validated authored text or code only inside
the generic clipped data-surface path. Definitive art remains genuine SVG; this
packet makes no paid provider call.

## Approach

- DuckTyper commit `9284886e235b83337c6952cb8ac17c985f0e3b87`
  generalizes authored-cel animation across backdrop and data-surface entries.
- The Booster Jet TV registry entry is now an animated data surface. Its
  proposed CRT region is bound to the four real SVG SHA-256 values, and the
  registry test recomputes those values from disk.
- Episode IR accepts only a strict `text` or `code` display object, bounded to
  4,000 characters. The compiler emits `E276` and refuses malformed display
  content.
- The dispatcher carries that model into deterministic paging, selects the
  authored animation cel, and invokes the ordinary `PropRenderer`; the display
  is clipped rather than being passed through arbitrary JSX.
- Fixture `998-fixture-animated-prop-display.md` proves the source-to-validated-
  model-to-compiled-IR chain. Focused layout, schema, compiler, registry,
  dispatcher, and negative-control tests are included.
- The zero-provider review instrument wrote its brand-split evidence to
  `/Users/rodbot/Documents/SA_Media/renders/zeroemployeeorg/props/booster-jet-tv-data-surface/20260903191003/`.

## Evidence

- DuckTyper PR #123 is open at exact head
  `9284886e235b83337c6952cb8ac17c985f0e3b87`.
- `make verify` exited 0 against that exact committed tree after the ignored
  font-vault links were provisioned with the repository's `make link-fonts`
  target.
- The same 25-test SVG-byte registry suite passes when invoked from repository
  root and from `packages/comic-primitives`; this closes the cwd-dependent test
  defect found by the first full run.
- The render manifest records all four input hashes, genuine-vector status,
  display geometry, page contents, computed font sizes, and output hash. Visual
  approval remains the Operator's checkpoint.

## Done when

- Master or Sparring independently reviews DuckTyper PR #123 at the stated
  exact head, and Master merges only reviewed bytes.
- Operator approves or rejects
  `booster-jet-tv-data-surface-review.png` for CRT containment and mobile
  readability across all four animation states.
- If approved, the next packet begins the generic Nano Banana raster-candidate
  to Recraft genuine-SVG workflow with dry-run, cache, cost-cap, provenance,
  and refusal gates. If rejected, the region/layout changes in a successor SOW;
  this historical evidence is not overwritten.
