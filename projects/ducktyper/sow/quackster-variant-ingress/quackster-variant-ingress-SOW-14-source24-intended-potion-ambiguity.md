---
sow: quackster-variant-ingress
n: 14
schema_rev: 17
project: ducktyper
status: BLOCKED
lifecycle: HANDOVER
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 13
requested_by: operator directive 2026-08-23
incarnation: 6d651809
resume_cost: 0
restaufwand: 13
abweichung: BLOCKED-EXTERNAL
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-variant-ingress
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-variant-ingress
branch: stream/quackster-variant-ingress-20260823
last_host: matormini-01.local
last_head_sow_repo: 294f1fb086918008f0e26496ff6aed52b023364a
last_head_work_repo: 3224da016a9feef70a02527d8a57cf2ed81127a8
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: 'source 24 detector matched intended opaque potion liquid, area 9,153 and bounds x1727-1916 y1653-1786; width 190 and aspect 1.418 correctly fail the bounded-rhombus predicate, so no mask/final was written after call 48'
next_three_acts:
  - Master and operator inspect the native source-24 crop and rule target absent or name a narrower non-destructive target
  - if target absent is accepted, add an explicit behavioral classification that cannot silently accept other ambiguous material components
  - finish source 24 from cached raw SVG with zero provider calls before resuming later unique hashes
ledger:
  - claim: source20-no-defs-native-mask
    state: SHIPPED
    commit: ducktyper@3224da016a9feef70a02527d8a57cf2ed81127a8
    gate: cast-art-pipeline typecheck strict lint full tests and persisted source20 vector gates
    check: 'npm run typecheck && npm run lint:ci && npm test -> 57 tests PASS; source20 cached raw -> 1,246 paths retained, no embedded raster, measured target removed and post-target detector clear with zero provider calls'
---

# SOW-14: Source-24 intended potion art triggers ambiguity gate

## Source-20 decision and proof

Master authorized a deterministic no-defs branch: an unambiguous path-only SVG with exactly
one root opening and closing anchor receives one native defs block immediately after the root;
the existing sole-defs behavior remains byte-shape compatible. Commit `3224da01` implements
that count-checked branch and refuses multiple/ambiguous defs, root, close, and rerun cases.
The gate passes typecheck, strict lint, and 57 tests, including existing-defs exact output,
no-defs valid output, path/genuine-vector retention, no embedded raster, measured target
removal, and malformed topology refusals.

Source 20 finished from its cached raw SVG with zero provider calls. Its 1,246 paths were
retained, no raster was embedded, and the final target detector is clear. Final SHA-256 is
`77c9bf3a82077e1776fd13ce7fc6798fe1bf313f3ff4ad9e0e6aef2cabd6714e`.
Sources 21 through 23 subsequently completed normally, taking the batch to 46 calls.

## Exact source-24 stop

Source 24 is `Gemini_Generated_Image_py8rr3py8rr3py8r.png`, source SHA-256
`60037ce88ebe8fec253dd22498fa0c4027e6db0b84e82a1e4f8ed352b8415d39`.
Its cleaned output passed narrow sanitation with exactly 68 alpha-only edge changes, zero
RGB/outside-mask changes, strict residual zero, and exact decoded round-trip. Removal provider
id is `e7029d42-a6e0-4a84-a42c-fc1cb476a77a`.

The genuine raw SVG has 1,886 paths, no embedded raster, 915,423 bytes, and SHA-256
`1b041c1eb3505fd00ea32397ee2b80c1da60a6ab5c619d6c950cd264899b223c`.
The lower-right detector found a material light-magenta component of area 9,153 at
x=1727-1916, y=1653-1786. It is fully opaque. RGB ranges are r=100-190, g=70-141,
b=130-194; means are r=132.738, g=79.282, b=157.808.

The exact predicate passes material area/center, area maximum, height, and fill. It fails
only width (`190 > 180`) and aspect (`1.4179 > 1.3`). The amplified overlay and native crop
place the measured component inside the intended lower-right potion bottle liquid and spiral
art. No standalone unintended rhombus is visible in that component. The gate therefore
correctly refused destructive masking. This is a perceptual hypothesis, not a self-authorized
target-absent disposition.

Review sheet:
`/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/source24-ambiguous-rhombus-proof-v1/source24-ambiguous-rhombus-review.png`.
Exact hashes, statistics, clauses, hypothesis, falsifier, and blind spot are in
`source24-ambiguous-rhombus.json` beside it. Falsifier: if operator eyes identify a standalone
unintended light-magenta rhombus inside or adjacent to the overlay and separable from potion
art, the target-absent hypothesis is wrong. Blind spot: color connectivity cannot assign
semantic ownership.

No mask or final was written for source 24, no provider retry occurred, and no later source
was requested. The manifest records 48 confirmed calls / $0.48 and 23 final unique
candidates; worst exposure is $0.49 including the earlier uncertain HTTP 500. Thirteen
unique hashes remain unfinished. Candidates remain untracked, uncommitted, and unmapped.

All decisions, ruling-requests, and findings from this session are filed in the SOW chain: yes.
