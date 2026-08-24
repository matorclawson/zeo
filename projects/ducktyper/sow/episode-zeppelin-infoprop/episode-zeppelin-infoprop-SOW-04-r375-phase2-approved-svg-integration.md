---
sow: episode-zeppelin-infoprop
project: ducktyper
n: 4
rev: d
schema_rev: 17
incarnation: 055218e9
resume_cost: 3
created: 2026-08-24
updated: 2026-08-24
supersedes: c
requested_by: "operator directive 2026-08-24"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-zeppelin-infoprop-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-zeppelin-infoprop-phase2-20260824
branch: stream/episode-zeppelin-infoprop-phase2-20260824
last_host: matormini-01
last_head_sow_repo: d0fb8204949b68e60e9f11efe720d5552bff68f3
last_head_work_repo: 89436570d358f2260b02bf6d7f1c61806eb79d80
issue_first: true
abweichung: SCOPE-CHANGED
done_when: "A current-origin/main Phase 2 commit registers only the approved genuine SVG with a hash-frozen dataRegion, proves fixed full-window placement/text/layer/motion requirements, and provides R375 diagnostic evidence in SA_Media/tmp for operator eyes."
restaufwand: 5
next_three_acts:
  - "promote and hash-test only the approved final SVG, then freeze its screen region"
  - "implement the shared InfoProp-aware fixed-anchor dispatcher and its R375 tests"
  - "render a tmp diagnostic/contact sheet and file the operator-eye packet"
ledger:
  - claim: "phase2-fresh-base-and-operator-approval-recorded"
    state: SHIPPED
    commit: self
    check: "git -C /private/tmp/ducktyper-episode-zeppelin-infoprop-phase2-20260824 rev-parse HEAD -> 89436570d358f2260b02bf6d7f1c61806eb79d80; SOW-03 records explicit operator approval and R375@695629fa"
    gate: "R375 Phase 2 entry contract"
---

# SOW — Episode 004 zeppelin information prop · R375 Phase 2 approved-SVG integration

## Authority and source

R375 remains controlling (`ruling/RULING-375-episode-004-zeppelin-infoprop-placement-placeholder-motion.md`, org@`695629fa`). The operator explicitly approved use of the converted zeppelin genuine SVG on 2026-08-24. This is Phase 2, not a reinterpretation of Phase 1.

Implementation begins on a new DuckTyper worktree at `origin/main@89436570`, not the excluded `062e4a65` branch. The sole live-art candidate is `SA_Media/tmp/information-display-props-20260824/zeppelin-1x1/final.svg`, SHA-256 `360d95d48441bfec72fa42e7c38c00c214c9653f19fb24afc64908b1a064481c`; its recorded proof binds the supplied embedded-raster wrapper SHA `44f79b52c68b70d91c26edd7682b5a3daf0be8836809711215397b270f247888`. The wrapper remains forbidden live.

## Build contract

The implementation promotes only the genuine SVG, has a data-surface entry with a region frozen against that exact SHA, and uses a real compositor rather than debug-rectangle evidence. It selects one lower candidate anchor over the whole settle/display/clear window, against character motion envelopes, final bubbles, the shared resolved InfoProp layout, all stable foregrounds, safe area, and maximum hover geometry. It has no frame-by-frame slot hopping. One owner beat may render one trimmed ≤42-grapheme, measured no-wrap line. The prop is explicitly beneath bubbles and InfoProps, settles blank, reveals after settlement, clears before exit, and has no side traversal in this pass.

Tests must prove source integrity/no embedded raster, frozen region, no-wrap fit at the type floor, owner/state timing, deterministic fixed anchor or named omission, full-window clearance, and explicit layer contract. The resulting MP4/contact sheets/logs go under `SA_Media/tmp`; production rerender remains an operator decision after eyes on the evidence.
