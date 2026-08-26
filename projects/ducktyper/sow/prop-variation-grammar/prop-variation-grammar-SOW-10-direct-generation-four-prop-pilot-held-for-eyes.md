---
sow: prop-variation-grammar
project: ducktyper
n: 10
rev: j
schema_rev: 17
incarnation: 20260824-world-prop-variation
created: 2026-08-24
updated: 2026-08-24
supersedes: i
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_sow_repo: dd1d7de
last_head_work_repo: dd1d7de
issue_first: true
done_when: "operator accepts/rejects each source-free direct-generation prop and explicitly disposes of prompt-detail mismatches; no asset becomes live without a later conversion authorization"
restaufwand: 1
next_three_acts:
  - "Operator reviews the four-up and individual raw/clean evidence."
  - "File candidate-level acceptance/rejection and determine whether any prompt mismatch merits a new bounded direct-generation pilot."
  - "For an accepted raster candidate only, separately authorize genuine-SVG conversion and no-raster review before any live use."
ledger:
  - claim: source-free-four-prop-direct-pilot-completed-at-exact-cap
    state: VERIFIED
    check: "batch-provenance-and-economics.json records 4 direct generations + 4 background removals = 8 calls/180 credits/$0.18, retries=0; per-candidate provenance carries exact core/suffix/model/seed/hash/response IDs"
    gate: "provider receipt audit"
  - claim: three-display-props-have-measured-blank-data-regions
    state: READY-FOR-EYES
    check: "Archivist and Periscope frozen-display-region.json record one blank plane each; Departures frozen-display-regions.json records every actual blank row, including the seven-vs-six mismatch"
    gate: "operator visual review"
  - claim: no-direct-generation-result-is-live
    state: VERIFIED
    check: "all files reside under SA_Media/tmp/world-prop-direct-generation-pilot/20260824181629; no vectorization, registry, source-art replacement, or render wiring occurred"
    gate: "git-diff and artifact-path inspection"
---

# SOW-10 — Ground-up direct-generation pilot complete; held for eyes

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** HELD

## Evidence packet

The operator-provided core prompts plus the universal suffix were issued source-free through
Recraft's documented direct-generation endpoint. The only added fields were the documented
technical wrapper: `recraftv4_1`, square 1024px PNG, one result per prompt, fixed random seeds,
and URL response. Each output then received one background-removal call.

The four-up review sheet is:

`/Users/rodbot/Documents/SA_Media/tmp/world-prop-direct-generation-pilot/20260824181629/four-up-direct-generation-review-contact-sheet.png`

Each named subdirectory contains `raw-provider-quarantine.png`,
`result-background-removed.png`, and `provenance-and-cost.json`. The batch receipt records exactly
**8 calls / 180 credits / $0.18**, no retries.

## Grounded visual reading

| Prop | Result | Notable conformance / mismatch |
|---|---|---|
| THE ARCHIVIST | Strong front-elevation, faceless cabinet, one large unoccluded blank screen | Meets the required screen geometry. Region frozen against its result hash. |
| THE DEPARTURES BOARD | Strong front elevation, readable blank split-flap rows | Provider rendered **seven** blank rows rather than the prompt's six. Actual seven row bounds are measured honestly; count mismatch needs operator disposition. |
| THE PERISCOPE PLACARD | Strong orthographic blank placard with four orange corner rivets | Meets the required placard geometry. Region frozen against its result hash. |
| THE RELAY SATELLITE | Good sticker-world decorative candidate | Satellite reads well, but its white antenna strokes/ring treatment and apparent antenna count should be judged against the exact requested four thin charcoal antennae. |

## Frozen review-only screen geometry

Only the three display-bearing outputs were measured, each tied to the exact rendered result hash:

- Archivist: `{x:0.29, y:0.24, w:0.42, h:0.44}`.
- Departures Board: seven actual row rectangles in `frozen-display-regions.json`; this records the
  output faithfully rather than pretending it rendered six.
- Periscope Placard: `{x:0.29, y:0.11, w:0.42, h:0.32}`.

These freeze bare-art geometry only; an actual large-type content render must still pass operator
eyes before a later prop component treats any rectangle as a production data surface.

## Boundary

Nothing in this SOW promotes or validates an asset for DuckTyper. All images are temporary raster
proof. The replaced image-to-image candidates remain non-promotable. A later explicit decision is
required before genuine-SVG conversion, live registry mapping, or episode/HUD/comic use.

