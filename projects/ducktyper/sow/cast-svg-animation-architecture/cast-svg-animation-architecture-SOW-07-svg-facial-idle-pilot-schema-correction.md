---
sow: cast-svg-animation-architecture
project: ducktyper
n: 7
rev: a
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes: 6
requested_by: "SOW-06 lifecycle schema correction"
status: PROGRESS
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-svg-animation-architecture-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-svg-animation-implementation-20260824
branch: stream/cast-svg-animation-implementation-20260824
last_host: matormini-01
last_head_sow_repo: 1946cef
last_head_work_repo: 89436570
issue_first: true
done_when: "One renderer-wired, deterministic, SVG-only facial-idle pilot produces eye blink and small look shifts without replacing a lip-sync mouth, preserves character identity, passes continuity/purity tests, and has a rendered contact-sheet proof for operator eyes."
restaufwand: 3
next_three_acts:
  - "Audit exact current-main SVG eye/mouth structure and current lip-sync/blink ordering before selecting a safe compositing seam."
  - "Implement only descriptor-gated facial overlay or mask behavior that reuses the approved SVG source and never creates art, cels, or a body rig."
  - "Render a small proof/contact sheet under SA_Media/tmp, then request operator eyes; separately inventory later source-art prerequisites."
ledger:
  - claim: "SOW-06 is superseded only to correct its non-enum lifecycle label"
    state: SHIPPED
    commit: self
    check: "SOW-07 uses lifecycle: RECON, a valid document genre"
    gate: "no design or scope change from SOW-06"
---

# SOW-07 — SVG facial-idle pilot, schema correction

This supersedes SOW-06 solely because `IMPLEMENTATION` was not an allowed
`lifecycle` document genre. Scope, DoD, branch, and RULING-373 boundary are
unchanged: existing approved SVG sources only; deterministic facial blink/look
behavior; no new art, providers, cels, or body rig; and dialogue lip-sync has
priority over facial idle.
