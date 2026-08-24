---
sow: production-baked-cover-contract
project: ducktyper
rev: b
n: 2
schema_rev: 17
incarnation: ff805f8f
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-production-baked-cover-contract-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-production-baked-cover-contract-20260824
branch: stream/production-baked-cover-contract-20260824
last_host: matormini-01
last_head_sow_repo: 763bec6f
last_head_work_repo: 526e36c6
issue_first: true
ledger:
  - claim: baked-cover-contract-implemented
    state: SHIPPED
    commit: "ducktyper@526e36c6"
    check: "@sa/render-cli 62 tests passed; @sa/hud-sm-shorts 143 tests passed; @ducktyper/cli and @sa/hud-sm-shorts typecheck passed; CLI/HUD/episode lint:ci passed. HUD timing test proves 30-frame prepended cover increases duration without shortening content."
    gate: "focused code gate"
  - claim: full-gate-baseline-failure-falsified-as-preexisting
    state: SHIPPED
    commit: "ducktyper@beef3bff"
    check: "A disposable clean origin/main worktree at beef3bff ran `npm ci --ignore-scripts && npm test -w @sa/covers`: same 6 existing palette failures (Mator/ProfRod SVG color-profile expectations). Therefore this stream did not introduce the red full gate."
    gate: "A/A baseline diagnosis"
open_questions:
  - id: q1-cover-palette-baseline
    question: "Who owns updating the now-stale covers palette regression expectations after the accepted SVG promotion?"
    owner: Master
    status: OPEN
next_three_acts: ["Master routes the pre-existing covers palette gate to its owner", "after that gate is repaired, run make verify and push/open the production-cover PR", "HUD stream renders the next content candidate through the baked-cover path for operator eyes"]
restaufwand: 1
standdown_cause: GATE-CLOSED
standdown_ground: "make verify fails on origin/main-identical covers palette tests, independently reproduced in a clean beef3bff worktree"
---

# SOW — production-baked-cover-contract · 02 · implementation held on a foreign red gate

## Delivered code

`ducktyper@526e36c6` adds a shared Node-only `assertBakedCover` contract and tests. It rejects
missing or zero-byte proof artifacts and video openings below one second. The production surfaces
record this contract in `manifest.json` only after their existing dedicated cover output is proven:

- HUD mounts `HudCover` at frames 0–29, shifts template/voice/captions to frame 30, extracts a
  frame-zero cover PNG beside each MP4, and makes platform thumbnails mandatory in `dt hud-render`.
- Episode retains its existing 30-frame `EpisodeCover` and same-run `still-cover.mjs` PNG, now
  records that artifact as the baked-cover proof.
- Comic slides retain their cover-first carousel and required copied thumbnail, now reject the
  run before writing the run manifest if that proof is absent.

## Gate state

`make verify` is red, but not on this diff. Its covers workspace has six failing palette
regression assertions after the accepted cast SVG promotion. The clean origin/main A/A run has
the same failures. No test baseline was weakened or changed here; this stream is HELD rather than
pushed until the owner reconciles the new approved art with those older color assumptions.
