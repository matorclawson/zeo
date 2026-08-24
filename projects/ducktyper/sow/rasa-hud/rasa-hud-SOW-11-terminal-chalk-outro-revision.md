---
sow: rasa-hud
project: ducktyper
n: 11
rev: 1
schema_rev: 17
incarnation: 7a1abf19
created: 2026-08-23
updated: 2026-08-23
supersedes: 10
predecessor: rasa-hud-SOW-10-readable-narrated-revision-rendered-held.md
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-visual-pilot-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: mator-mini-01
last_head_sow_repo: 3e772b99
last_head_work_repo: 4766caa2
requested_by: "operator acceptance with correction 2026-08-23"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "A new timestamped 35-second-or-shorter ProfRod HUD render preserves the accepted narration/pacing/intro while terminal UI uses JetBrains Mono plus a Better Solarized palette, chalk annotations use Routed Gothic, and the CTA uses the established chalk-slate treatment with an explicit profrod.ai and @profrodai follow prompt."
restaufwand: 4
next_three_acts:
  - "Separate semantic terminal and chalk styles in the reusable HUD components."
  - "Replace the custom CTA/loading stripe with the profrod chalk-slate close and explicit social CTA."
  - "Run focused gates, render a fresh full MP4/contact sheet, then hold for operator eyes."
---

# SOW — Rasa HUD 11: terminal palette and chalk outro revision

## Operator correction

SOW-10's timing, narration, and ProfRod opening are accepted. The terminal and
chalk languages must now be deliberately distinct: terminal windows are a
JetBrains Mono Better Solarized interface with high contrast; semantic arrows
and annotations are hand-drawn Routed Gothic chalk. The bespoke lower loading
stripe is not in-universe and is removed in favour of the established ProfRod
chalk-slate outro.

## Design contract

1. Terminal chrome, file rows, prompts, and code use `JetBrains Mono` and
   Better Solarized roles (base03 surface, base0 readable text, cyan/blue
   labels, green success, yellow attention) with no low-contrast body copy.
2. Only explanatory schematic/chalk elements use `Routed Gothic`; they are not
   terminal UI.
3. The CTA reads `Follow for more at profrod.ai · @profrodai` or an equally
   legible visual equivalent, inside the shared `chalk-slate` close treatment.
4. The 35-second cap, accepted narration, and familiar ProfRod hook are
   preserved. Every output receives a fresh timestamp and no prior evidence is
   overwritten.
