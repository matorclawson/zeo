---
sow: rasa-hud
project: ducktyper
n: 9
rev: 3
schema_rev: 17
incarnation: 7a1abf19
created: 2026-08-23
updated: 2026-08-23
supersedes: 8
predecessor: rasa-hud-SOW-8-visual-first-pilot-rendered-held-for-operator-eyes.md
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-visual-pilot-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: mator-mini-01
last_head_sow_repo: 0f19f93
last_head_work_repo: ed671dd9
requested_by: "operator visual review 2026-08-23"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "A revised 2026-08-22 ProfRod 9x16 MP4 at or below 35 seconds has readable single-focus product screens, concise synchronized narration, familiar ProfRod intro/outro and moving social stripe, in-universe schematic annotations, character-derived motifs only, and a reusable parameterized HUD grammar; full-duration contact sheets are ready for operator eyes."
restaufwand: 5
next_three_acts:
  - "Replace the two-card simultaneous reading beat with a staged/stacked product interaction at readable 9:16 scale."
  - "Author and generate a concise action-synchronized narration, attach timing/captions, and retain the 35-second hard cap."
  - "Render a new timestamped MP4 and contact sheet without overwriting the first-pilot evidence, then request operator eyes."
---

# SOW — Rasa HUD 9: readable narrated grammar revision

## Operator verdict on SOW-8

The first visual-first direction is better but **not accepted**. Its two-card
global beat makes the actionable labels too small; its absence of narration
leaves the product interaction under-explained; and several visual choices do
not belong to the DuckTyper universe. The SOW-8 MP4 stays preserved as rejected
evidence and is not overwritten.

## Revision contract

1. Product UI has one readable focus at a time. The global case stages root
   source then a large importing skill, rather than asking a viewer to read two
   small windows in parallel.
2. A concise voiceover states exactly what the screen is doing, in easy spoken
   language. Its timed phrases enter with their matching action. The complete
   edit remains at or below 35 seconds.
3. The familiar ProfRod introduction returns. Existing DuckTyper typography and
   color treatment remain the default. The close restores the established moving
   social-media stripe.
4. The pale-green status pill is replaced by a high-contrast schematic
   annotation whose shape and wording belong in-world.
5. Generic diagonal/invader decoration retires. Motif slots may use only
   story-relevant Mator, Quackster, or ProfRod heads/favicons and must be
   semantically named.
6. The grammar is parameterized: intro character/prompt, one local-action
   screen, one shared-action screen, annotation mode, character motif, and CTA
   stripe. Future HUDs choose from these slots; they do not invent unrelated
   decoration.

## Evidence required

The code gate and a real MP4 remain necessary but cannot decide readability.
The next SOW records exact video/contact-sheet paths and holds for operator
eyes with the question: do the spoken explanation, focal action, and visual
grammar now read naturally at phone scale?
