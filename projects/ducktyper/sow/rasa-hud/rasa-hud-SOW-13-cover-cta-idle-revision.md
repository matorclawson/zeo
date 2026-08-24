---
sow: rasa-hud
project: ducktyper
n: 13
rev: 1
schema_rev: 17
incarnation: 7a1abf19
created: 2026-08-24
updated: 2026-08-24
supersedes: 12
predecessor: rasa-hud-SOW-12-terminal-chalk-outro-rendered-held.md
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-visual-pilot-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: mator-mini-01
last_head_sow_repo: a24337f
last_head_work_repo: 9abe5e7a
requested_by: "operator acceptance with successor correction 2026-08-24"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "A fresh ProfRod HUD MP4 is at most 35 seconds, begins with the established generated HUD cover held for one second with provenance, has aligned spoken and visible CTA, and uses established GP-style character idle behavior without jitter."
restaufwand: 5
next_three_acts:
  - "Trace the established HUD cover and animated-episode idle components in live code."
  - "Adapt those components while preserving the terminal/chalk visual contract and 1/2/29/3 timing budget."
  - "Render a fresh MP4/contact sheet and hold for operator eyes with cover proof."
---

# SOW — Rasa HUD 13: cover, CTA voice, and established idle revision

## Accepted base

Retain SOW-12's ProfRod terminal/chalk distinction, readable palette, narration
and pacing. This is a successor correction, not a redesign.

## Contract

1. Frame 0 through 29 is the already-generated HUD cover/thumbnail, baked as
   the cover asset rather than replaced with a later video frame. Its path and
   generation provenance are recorded with render evidence.
2. Timing is 1s cover + 2s intro + 29s content + 3s outro, never exceeding
   35 seconds.
3. The outro contains an aligned spoken CTA equivalent to `Follow for more at
   ProfRod AI`, matching the visible `profrod.ai / @profrodai` slate.
4. The left-corner Rod/ProfRod presence uses the existing animated-episode
   character GP/idle semantics discovered from live bytes; generic pixel jitter
   is prohibited.
