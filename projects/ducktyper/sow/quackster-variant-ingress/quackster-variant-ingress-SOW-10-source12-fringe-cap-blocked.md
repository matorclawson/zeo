---
sow: quackster-variant-ingress
n: 10
schema_rev: 17
project: ducktyper
status: BLOCKED
lifecycle: HANDOVER
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 9
requested_by: operator directive 2026-08-23
incarnation: 6d651809
resume_cost: 0
restaufwand: 25
abweichung: BLOCKED-EXTERNAL
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-variant-ingress
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-variant-ingress
branch: stream/quackster-variant-ingress-20260823
last_host: matormini-01.local
last_head_sow_repo: 0e90d87dae0c6d15cdbe0f856fbd5f2576aad412
last_head_work_repo: dcaa31aa53a936f4f243983b47d08d3907913c4c
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: 'source 12 cleaned output has 13,459 edge-connected magenta pixels against the approved resolution-normalized cap of 420; the batch stopped before vectorize or source 13'
next_three_acts:
  - Master reviews source-12 persisted fringe components and either preserves the stop or files a narrower measured classification
  - if and only if Master authorizes continuation, resume the existing manifest without repeating any persisted successful call
  - on the next provider or structural deviation, stop without retry and file the exact checkpoint
---

# SOW-10: Source-12 fringe cap blocks the remaining V4 batch

## Source-10 retry outcome

The one authorized retry for source-10 hash `f8136d0d...` succeeded after the natural
pause. Source 10 completed the full V4 pipeline and source 11 subsequently completed
without deviation. The original HTTP 500 and error id
`968aa3c2-bc92-4b8b-b985-27a6d150ce1e` remain recorded in SOW-09; local evidence still
cannot determine whether that failed request was billed.

## Exact source-12 stop

Source 12 is `Gemini_Generated_Image_fttjszfttjszfttj.png`, SHA-256
`e6a95f0f7815321b8357d5d2989c4190ade0ebf06644b51ee34f557c9b4b4ebb`.
Its background-removal call succeeded and persisted provider id
`378fbf14-cb3a-4ed4-b958-95866842d3ac`. The cleaned 2048-square alpha WebP has SHA-256
`026ef357a5b11533f0205f3e37311e6717df4c295490b4562c23288bc029bea1`.

The strict fringe classifier measured 13,459 connected-magenta pixels against the
approved normalized cap of 420. Maximum alpha is 4 and opaque residual count is zero,
but mass alone fails closed. The dominant component is 12,912 pixels spanning
x=72-2043, y=0-29 with maximum alpha 1 and contact with the top canvas edge. A second
490-pixel component spans x=2022-2047, y=2000-2047 with maximum alpha 3. Four smaller
edge components account for the remainder. No vectorize call was made for source 12;
no source-13 request was made; no retry was attempted.

The batch manifest is
`/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-batch-v4-20260823/batch-manifest.json`.
The source-12 cleaned checkpoint is beneath
`items/e6a95f0f7815321b-da9bffb6/` in that batch directory.

## Economics and durable boundary

Confirmed successful calls are 23, 230 credits, and $0.23. Eleven unique final SVGs
have passed genuine-vector, no-embedded-raster, and post-target gates. Source 12 has one
successful removal but no final. Twenty-five unique hashes remain unfinished. If the
original source-10 HTTP 500 was billed, worst-case account exposure is 24 requests /
$0.24 at this checkpoint; the provider response did not make that billable state
locally knowable.

The isolated DuckTyper tree contains the eleven untracked final candidates and no
staged work. They are not registry mappings and remain uncommitted until the full batch
can produce its final manifest and contact sheet. The runner/code commits remain
`e848b00a`, `8169e51b`, `5a4db858`, and `dcaa31aa`; the latest full package gate was
typecheck, strict lint, and 53 tests PASS.

All decisions, ruling-requests, and findings from this session are filed in the SOW
chain: yes.
