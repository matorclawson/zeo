---
sow: rasa-hud
project: ducktyper
n: 14
rev: 1
schema_rev: 17
incarnation: 7a1abf19
created: 2026-08-24
updated: 2026-08-24
supersedes: 13
predecessor: rasa-hud-SOW-13-cover-cta-idle-revision.md
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-visual-pilot-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: mator-mini-01
last_head_sow_repo: 9457d46
last_head_work_repo: b259aa2a
requested_by: "operator HUD timing rejection 2026-08-24"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "A new ≤35-second HUD is explicitly assembled as isolated 1–2-frame thumbnail, intro, unique content, and shared outro; there is never duplicate character overlap; and its reusable shared outro owns both chalkboard CTA and stored CTA voice timing."
restaufwand: 5
next_three_acts:
  - "Inspect live cover and audio assemblies, plus stored CTA assets, before altering timelines."
  - "Implement the four chapters with segment-local audio ownership and unique narration ending before outro."
  - "Render a fresh MP4/contact sheet and request operator eyes."
---

# SOW — Rasa HUD 14: four-chapter shared-outro revision

## Binding assembly contract

`[thumbnail][intro][unique content][shared outro]` is now explicit. The feed
poster is an isolated first 1–2 frames only, never a background under intro.
Exactly one intentional presenter/character can occupy a moment. The shared
outro owns visual chalkboard CTA and its attached stored voice; the unique
narration ends before the outro begins. No per-HUD CTA synthesis is allowed.
