---
sow: rasa-hud
project: ducktyper
n: 7
rev: 1
schema_rev: 17
incarnation: 7a1abf19
created: 2026-08-23
updated: 2026-08-23
supersedes: 6
predecessor: rasa-hud-SOW-6-ruling349-hud-prepend-held-cross-surface-stage.md
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-visual-pilot-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: mator-mini-01
last_head_sow_repo: 16357716
last_head_work_repo: c008b676
requested_by: "operator directive 2026-08-23"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The 2026-08-22 ProfRod 9x16 HUD is a complete 35-second MP4 with a 2-second artifact hook, 30-second readable product-in-action demo, and 3-second CTA; it carries no voice narration, never presents the source as a simultaneous text wall, passes HUD/package and workspace gates, and is accompanied by full-duration contact sheets for operator eyes."
restaufwand: 5
next_three_acts:
  - "Add a post-scoped dynamic-demo data contract and a 35-second duration cap without changing the generic HUD reading-column behavior."
  - "Render the 9x16 ProfRod HUD through the normal media-root-aware command, then generate full-duration contact sheets under SA_Media/tmp."
  - "Ask the operator to judge the moving MP4 and contact sheets; do not introduce narration until visual pacing is accepted."
---

# SOW — Rasa HUD 7: visual-first 35-second ProfRod pilot

## Why this replaces the current reading beat

The operator rejected the current HUD rhythm as a text wall. The source is concrete:
`ToolOfTheDay.tsx` mounts the tagline, every bullet, and the "Why it matters"
paragraph in one main scene. Its content-duration calculation also scales with every
source word, which makes authoring density become screen time rather than a sequence
of legible actions.

The pilot is deliberately **not** a voiceover repair. The existing 2026-08-22 post
contains a 58-second voice script; the operator has set HUDs to a 35-second maximum
and has deferred narration until the visual grammar earns it. The audio bed remains;
no voice source or word captions are to be attached by this tranche.

## Design

This post gets a narrowly scoped dynamic-demo mode instead of a global template
rewrite. Its timeline is fixed at 1,050 frames (30fps):

1. **0–2 seconds — hook.** A single visible mistake: a shared root tool appears
   where a skill-local tool should be. The frame has one focal artifact, not a brand
   card or explanatory paragraph.
2. **2–17 seconds — local action.** A clipped skill-folder file tree receives a
   `lookup-customer` tool. The tool becomes self-contained and a portable-skill badge
   resolves. Small terminal/status events make the action, not a metric card, the
   story.
3. **17–32 seconds — global action.** A second skill requests the same capability;
   the root import becomes visible and travels into the requesting skill. The two
   locations tell one causal story: local by default, shared only deliberately.
4. **32–35 seconds — CTA.** The two concrete paths settle into a compact rule:
   "One skill? local. Shared? import." The existing CTA remains the closing identity.

The UI will expose no more than one short label or code phrase at a time. It uses
clipped, contained app surfaces and the existing named motion primitives, with a
single focal action per beat. ProfRod is a passive byline/presence only; there is no
speech bubble and no claim of narration.

## Boundaries and proof

The implementation may touch the post, HUD schema/duration path, and the
tool-of-the-day template plus focused tests. It must not alter episode bubbles,
Rasa episode rendering, cast/vectorization assets, or the generic post content
contract beyond the opt-in pilot field.

The automated floor is targeted HUD tests/typecheck followed by `make verify`.
The perceptual verdict is an actual MP4 plus a full-duration contact sheet in the
media locations the operator specified. Passing tests cannot certify pacing; operator
eyes must do that.

## Carry-forward

The voiceover policy remains a separate decision: cap any future HUD narration to
the visual 35-second envelope and evaluate the sound only after this no-voice visual
pilot is accepted. This SOW does not reopen the broader RULING-349 cross-surface
cover contract in SOW-6.
