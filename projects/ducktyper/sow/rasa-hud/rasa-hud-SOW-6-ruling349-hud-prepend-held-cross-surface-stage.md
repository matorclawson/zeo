---
sow: rasa-hud
project: ducktyper
n: 6
rev: 1
schema_rev: 17
incarnation: 22a34901
created: 2026-08-23
updated: 2026-08-23
supersedes: 5
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-work-session-20260822
branch: codex/2026-08-22-session
last_host: rodbot
last_head_sow_repo: ce1826c
last_head_work_repo: 5237094b
requested_by: "DuckTyper Master continuation dispatch, 2026-08-23"
resolved_by: "ruling: RULING-349"
status: HELD
lifecycle: HANDOVER
issue_first: true
done_when: "RULING-349 item 1 conforms: every artifact surface has a content-hash-cached 07-cover materialize stage, body-displacement byte-identity probes at k={0,mid,last}, manifest cover assertions, and HUD thumbnail-to-cover byte identity; not met."
restaufwand: 6
ledger:
  - claim: hud-cover-is-prepended-before-its-untouched-body
    state: SHIPPED
    commit: "ducktyper@5237094b"
    check: "HUD_COVER_LEAD_FRAMES is now 30; TemplateRouter mounts HudCover at composition time then puts audio, template, and captions together in a Sequence from that frame. HUD package gate: 13 files / 143 tests green; TypeScript typecheck green."
  - claim: hud-rendered-byte-proof
    state: BLOCKED
    commit: "N/A"
    check: "npm run still -w @sa/hud-sm-shorts -- --post=2026-08-21 --format=9x16 --frame=0 fails before Remotion starts: Node cannot resolve registry.ts's extensionless import of src/brand/coverTiming. This is the existing direct-Node TypeScript runner defect, so no render or byte-identity claim is made."
  - claim: cross-surface-07-cover-and-probe-gates
    state: NOT-STARTED
    commit: "N/A"
    check: "Recon confirms comic carousel has an S0 cover slide and copied thumbnail, while animated episodes and HUD have cover overlays/companion paths; neither the three named content-hash materialize stages nor the k={0,mid,last} byte-identity gate was found. No claim is made that these existing covers conform to RULING-349's stage contract."
open_questions:
  - id: q1-runner-unblock
    question: "May the next engineering tranche repair or replace the direct-Node HUD still runner so the required real-frame and byte-identity evidence can execute, or should that runner defect be owned by its existing render-orchestrator stream?"
    status: OPEN
next_three_acts:
  - "Obtain Master's ownership call for the HUD direct-Node runner blocker, then render the newly prepended HUD cover and body probes."
  - "Design and land a single explicit 07-cover materialize/cache contract for comic carousel, HUD, and animated episode without replacing any body content."
  - "Add the k={0,mid,last}, manifest-cover, and HUD-thumbnail byte-identity gates; run them against one real artifact per surface."
---

# SOW — RULING-349 cover contract: HUD prepend landed; cross-surface materialize held

RULING-349 requires a materialized cover to be prepended, not used as a concurrent
overlay. The first safe slice is landed for HUD: its cover is held for 30 frames and
the pre-existing audio, template, and captions now share one sequence beginning at
frame 30. This preserves body-local timing while making frame 0 the cover.

The package tests prove the duration arithmetic and the build accepts the composition.
They do not prove rendered pixels. The direct HUD still command currently dies before
Remotion due to Node resolving extensionless TypeScript imports; this remains an honest
render checkpoint, not a reason to call the cover/frame contract verified.

The all-three-surface 07-cover materialize/cache stage and its byte-identity gates have
not landed. Existing carousel S0, HUD, and episode cover code is prior art, not evidence
of conformance to the new shared contract. This pause is therefore HELD rather than a
scope-reduced completion.
