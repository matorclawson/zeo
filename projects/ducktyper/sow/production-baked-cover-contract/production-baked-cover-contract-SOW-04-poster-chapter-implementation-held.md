---
sow: production-baked-cover-contract
project: ducktyper
rev: d
n: 4
schema_rev: 17
incarnation: ff805f8f
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24 poster-chapter clarification"
status: HELD
lifecycle: HANDOVER
done_when: "All three production surfaces reject missing or invalid poster proof and their video compositions isolate a one-or-two-frame poster chapter before a clean cut into content"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-production-baked-cover-contract-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-production-baked-cover-contract-20260824
branch: stream/production-baked-cover-contract-20260824
last_host: matormini-01
last_head_sow_repo: 25a1a2e8
last_head_work_repo: 575fbc04
issue_first: true
ledger:
  - claim: poster-chapter-contract-corrected
    state: SHIPPED
    commit: "ducktyper@575fbc04"
    check: "Shared baked-cover validation permits video poster chapters only at one or two frames; focused render-cli and HUD tests pass."
    gate: "npm test -w @sa/render-cli; npm test -w @sa/hud-sm-shorts"
  - claim: hard-cut-cover-isolation
    state: SHIPPED
    commit: "ducktyper@575fbc04"
    check: "HUD, episode, and legacy comic-video cover layers are opaque during frames 0–1 only and absent at frame 2; HUD content, captions, and VO timeline begin at frame 2."
    gate: "npm run typecheck -w @ducktyper/cli; npm run typecheck -w @sa/hud-sm-shorts; npm run typecheck -w @sa/comic-episodes"
  - claim: full-gate-inherited-palette-red
    state: HELD
    commit: "ducktyper@beef3bff"
    check: "make verify remains red only in six pre-existing @sa/covers palette assertions for post-SVG Mator and ProfRod fixtures; clean detached origin/main reproduction produced the same six failures."
    gate: "make verify; clean-base A/A npm test -w @sa/covers"
open_questions: []
next_three_acts: ["resolve inherited covers palette fixture failures in their owning stream", "run full make verify after that fix", "open a production-contract PR after the full gate is green"]
restaufwand: 1
---

# SOW — production-baked-cover-contract · 04 · poster-chapter implementation held

## Delivered production contract

DuckTyper now treats a baked video cover as a `poster-chapter`: an opaque **one- or two-frame**
feed-poster at the start of the same MP4, followed by a clean cut to intro/content. A cover cannot
be an underlay or an overlay once content begins. The shared assertion records source, kind, FPS,
opening-frame count, and nonempty proof; invalid frame counts or missing proof reject the run.

HUD uses the two-frame variant, then begins its template, captions, and voice timeline at frame
two. Episode and legacy comic-video covers use the same two-frame isolation. Stand-alone comic
slide decks retain their existing cover-first thumbnail proof path. Every production run manifest
contains the same-run poster proof rather than treating an arbitrary video frame as a substitute.

The reusable outro boundary remains design-only: poster, intro, and outro are separate chapters;
the active HUD stream owns visual and audio outro changes.

## Verification and hold

Focused contract, HUD, TypeScript, and relevant lint gates pass. The full repository gate is not
claimed green: its only remaining failures are six inherited `@sa/covers` palette assertions,
reproduced on clean `origin/main` at `beef3bff`. They concern promoted Mator/ProfRod SVG palette
fixtures and are outside this stream’s cover-contract ownership. No PR is opened until that
owner resolves the red gate and the full verification reruns green.
