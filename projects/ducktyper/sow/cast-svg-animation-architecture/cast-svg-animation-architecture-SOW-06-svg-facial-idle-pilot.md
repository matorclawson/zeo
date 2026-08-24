---
sow: cast-svg-animation-architecture
project: ducktyper
n: 6
rev: a
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes: 5
requested_by: "operator existing-SVG facial-idle pilot directive"
status: PROGRESS
lifecycle: IMPLEMENTATION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-svg-animation-architecture-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-svg-animation-implementation-20260824
branch: stream/cast-svg-animation-implementation-20260824
last_host: matormini-01
last_head_sow_repo: a369ad02
last_head_work_repo: 89436570
issue_first: true
done_when: "One renderer-wired, deterministic, SVG-only facial-idle pilot produces eye blink and small look shifts without replacing a lip-sync mouth, preserves character identity, passes continuity/purity tests, and has a rendered contact-sheet proof for operator eyes."
restaufwand: 3
next_three_acts:
  - "Audit exact current-main SVG eye/mouth structure and current lip-sync/blink ordering before selecting a safe compositing seam."
  - "Implement only descriptor-gated facial overlay or mask behavior that reuses the approved SVG source and never creates art, cels, or a body rig."
  - "Render a small proof/contact sheet under SA_Media/tmp, then request operator eyes; separately inventory later source-art prerequisites."
ledger:
  - claim: "R373 animation-contract PR has landed and branch is rebased to current main"
    state: SHIPPED
    commit: "ducktyper@89436570"
    check: "git rebase origin/main drops a44ee756 and fac42841 as already upstream"
    gate: "new work is a successor rather than a duplicate of PR-76"
  - claim: "Existing generic blink resolver can currently replace a resolved lip-sync variant"
    state: FINDING
    commit: "ducktyper@89436570"
    check: "packages/comic-primitives/src/characterKinematics.ts directly assigns activeVariant=blink after lipSync resolution"
    gate: "facial-idle pilot must not retain or introduce mouth suppression during dialogue"
---

# SOW-06 — existing-SVG facial-idle pilot

This successor applies RULING-373's narrow, no-new-art principle to the
smallest useful movement: eye blink and subtle eye look shifts. It is not a
cel sequence, a body rig, generated art, raster layer, or provider call.

The pilot must use only existing approved SVG assets and deterministic renderer
compositing/masks if direct semantic SVG nodes are not present. Every descriptor
must be explicitly capability-gated; an unsupported character or variant stays
byte-identical. Facial-idle is subordinate to dialogue: restored mouth
lip-sync is never replaced, hidden, or paused by blink/look behavior.

Later movement remains a separate asset requirement. The successor will file an
exact inventory for Mator greeting-wave, Quackster flourish/hover, and the
semantic ProfRod head rig rather than implying this facial pilot supplies them.
