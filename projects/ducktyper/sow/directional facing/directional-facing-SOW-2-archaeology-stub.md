---
sow: directional-facing
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 8b0f0b37b2474bdc2ce31f748a5cdad6181ff763
last_head_work_repo: 8b0f0b37b2474bdc2ce31f748a5cdad6181ff763
issue_first: true
carry_forward:
  - "Cover mirror sites still print boЯ (ComicCover.tsx:144, EnsembleStage.tsx) — flagged DF-00, restated as standing backlog, never cut (SOW-phase-df-rev-b-closeout.md:73)"
  - "RodRegistry.ts (T5 VIDEO human counterpart) flagged 'confirm in DF-00b' — no DF-00b exists in this chain, never confirmed (DF-00-census.md:62)"
  - "packages/episode-ir/src/constants.ts.bak flagged as removable noise in DF-00 — never actioned in this chain (DF-00-census.md:63)"
  - "Error code E243 (DF-00's 'first free code') was never used — DF-02 activated dormant E208 instead; 'E243 is free' is now stale for any stream that reaches for it without re-checking (DF-00-census.md:87, SOW-phase-df-rev-b-closeout.md:35)"
  - "SpeechBubble.tsx modified at DF-04 apply time, flagged for operator confirmation it's an FX-program rider not a DF rider — never confirmed in this chain (SOW-phase-df-rev-b-closeout.md:78)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep directional-facing"
    gate: "none — stub filing, no code-landing gate applies"
---

# STUB — directional-facing (RULING-241 archaeology)

**What the chain was:** a 3-file, pre-schema DuckTyper stream (Phase DF, `sovereignagents-platform`
repo, branch `feat/54-arxiv`) that killed the "boЯ" mirrored-shirt-print defect on right-facing
ProfRod via one resolver seam, a type split, a compiler-error activation, and a dedicated fixture
(`916-fixture-directional-facing`) — plan (Rev A) → recon (DF-00-census) → as-built closeout
(Rev B). Full extraction with citations in the sibling RECON,
`directional-facing-SOW-1-archaeology-recon.md`.

**Why CLOSEOUT:** the chain's own last word states the phase is "COMPLETE through DF-04 tooling"
with the fix verified by an operator-reviewed contact sheet (SOW-phase-df-rev-b-closeout.md:4,12)
and its remaining items explicitly self-classified as "standing backlog... NOT open Phase DF scope"
(SOW-phase-df-rev-b-closeout.md:69) rather than blocking work. Two loose ends (an unconfirmed
concurrent-edit flag, an unconfirmed presumption) are recorded in `carry_forward:` above rather than
treated as reasons to call this HELD or BLOCKED — the chain itself frames its core scope as done.

**Where the recon is:** `directional-facing-SOW-1-archaeology-recon.md`, same dir, 3 files read to
EOF, every citation grep-verified this session.
