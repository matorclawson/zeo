---
sow: rasa-hud
project: ducktyper
n: 12
rev: 1
schema_rev: 17
incarnation: 7a1abf19
created: 2026-08-23
updated: 2026-08-23
supersedes: 11
predecessor: rasa-hud-SOW-11-terminal-chalk-outro-revision.md
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-visual-pilot-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: mator-mini-01
last_head_sow_repo: ae3fc61
last_head_work_repo: 9abe5e7a
requested_by: "operator HUD correction 2026-08-23"
status: HELD
lifecycle: HANDOVER
issue_first: true
done_when: "Operator has reviewed the corrected ProfRod-branded 34.6-second MP4 and full-duration contact sheet, including terminal/chalk semantic split and explicit chalk-slate CTA."
restaufwand: 0
next_three_acts:
  - "Operator reviews this full MP4 with sound at phone scale."
  - "If accepted, Master integrates the HUD stream."
  - "If rejected, a new numbered SOW precedes any further visual change."
---

# SOW — Rasa HUD 12: terminal/chalk outro rendered, held

## Delivered correction

Terminal UI now uses JetBrains Mono and high-contrast Better Solarized roles;
chalk schematic annotations use Routed Gothic. The former custom lower loading
bar is removed. The CTA is the shared ProfRod chalk-slate close: `Follow for
more at` / `profrod.ai · @profrodai`.

The initial output of this pass revealed default-brand Mator rather than
ProfRod. It remains non-review evidence; the fresh **ProfRod-branded** rerun
below is the candidate. It retains H.264/AAC, 1,035 frames / 34.6 seconds, and
the accepted voice pacing.

## Evidence

- Candidate MP4: `/Users/rodbot/Documents/SA_Media/renders/hud/2026-08-22/20260823235213/2026-08-22_9x16_social.mp4`
- Full-duration contact sheet: `/Users/rodbot/Documents/SA_Media/tmp/hud-review/20260823235213/2026-08-22_9x16_full-duration-contact-sheet.png`

Focused HUD typecheck and 144 tests passed before render. Operator eyes/ears:
at phone scale, confirm terminal contrast/readability, chalk-versus-terminal
semantic distinction, familiar ProfRod identity, explicit CTA, and the retained
narration pacing.
