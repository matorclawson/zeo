---
sow: booster-jet-tv-prop
project: ducktyper
rev: 1
n: 1
schema_rev: 17
created: 2026-08-27
updated: 2026-08-27
requested_by: "operator directive 2026-08-27"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-booster-jet-tv-prop-20260827
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-booster-jet-tv-prop-20260827
branch: stream/booster-jet-tv-prop-20260827
last_host: matormini-01
last_head_sow_repo: 1dc9dfc7
last_head_work_repo: ea5b8ca2
issue_first: true
cites: [RULING-381, RULING-382, RULING-383]
done_when: "All four source cels have a genuine-SVG, no-embedded-raster vector proof and operator-approved contact sheet before any live registry mapping."
restaufwand: 5
held_on: "Recraft background-removal call refused because RECRAFT_API_KEY is absent from the registered local .env; this is an operator credential checkpoint, not a conversion failure."
ledger:
  - claim: authored-four-state-sequence-component-committed
    state: SHIPPED
    commit: ducktyper@ea5b8ca2
    check: "@sa/comic-primitives focused test passes 3 assertions: fixed four-cel cadence, invalid-input refusal, and markup selects only state 2 at frame 7/hold 3; package typecheck and strict lint pass."
  - claim: four-operator-sources-hash-recorded-and-visually-inspected
    state: FINDING
    commit: ducktyper@ea5b8ca2
    check: "sha256: flying-tv-0.png=2ba2e7df0a8dcf1bb52e83707c828157f5ffd1476502fd8abc66bdc3eab38d50; flying-tv-1.png=c5d43b765327dce7ae034a5a179417441643f7a6e871bc039b488728ee66c1b8; flying-tv-2.jpg=d8853bd5a6dfd2b465a686fd025a81514fabcb02a98f94a974b67984f057b631; flying-tv-3.png=a9151b3961d6767a4d687a63ee8b7806a4059f61f3cd4e0f2cfd6b34fb45d309. All are opaque magenta-background source rasters; visual inspection confirms idle/cool/long/short authored flame states."
next_three_acts:
  - "Operator: provide RECRAFT_API_KEY in the registered DuckTyper .env, then explicitly say done; resume the exact staging script once, without provider substitution."
  - "Stream: run source -> measured PNG -> Recraft background removal -> Recraft vectorize for all four states; retain receipts and genuine-vector structural evidence under SA_Media/tmp/booster-jet-tv."
  - "Operator: review the resulting contact sheet; only an explicit approval permits asset copy, Prop registry mapping, and a separately measured/frozen data region."
---

# SOW-01 — Booster-jet TV source provenance and sequence hold

> **Created:** 2026-08-27 · **Last-updated:** 2026-08-27 · **Status:** HELD

The operator supplied four opaque source rasters at
`SA_Media/operator/booster-jet-tv`. Their source hashes are recorded above;
they are not copied into the live registry. The source series has been visually
identified as four intentional flame states, not a character state machine.

DuckTyper commit `ea5b8ca2` adds an isolated `BoosterJetTvProp` primitive. It
accepts four future approved SVG URLs and deterministically cycles them with a
caller-specified hold duration. It intentionally has no production consumer,
no E04 wiring, no collision change, and no registry entry.

The staging script follows the established measured-raster -> Recraft remove
background -> Recraft vectorize path, writes all diagnostics to
`SA_Media/tmp/booster-jet-tv`, verifies genuine SVG structure, and records
provider receipts. Its first provider call stopped at the credential guard:
the registered `.env` has no `RECRAFT_API_KEY`. No blind retry was performed.

All decisions and findings from this stream are filed in this SOW chain: yes.
