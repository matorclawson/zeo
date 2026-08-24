---
sow: rasa-hud
project: ducktyper
n: 10
rev: 1
schema_rev: 17
incarnation: 7a1abf19
created: 2026-08-23
updated: 2026-08-23
supersedes: 9
predecessor: rasa-hud-SOW-9-readable-narrated-grammar-revision.md
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-visual-pilot-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: mator-mini-01
last_head_sow_repo: 741fe3c
last_head_work_repo: 4766caa2
requested_by: "operator visual review 2026-08-23"
status: HELD
lifecycle: HANDOVER
issue_first: true
done_when: "Operator has reviewed the full 34.5-second narrated MP4 and its full-duration contact sheet at phone scale, and either accepts the reusable HUD grammar or supplies the next visual correction."
restaufwand: 0
next_three_acts:
  - "Operator reviews the MP4 with sound at phone scale."
  - "If accepted, Master integrates the HUD stream under the session merge ritual."
  - "If rejected, file a numbered successor SOW before changing the visual grammar."
---

# SOW — Rasa HUD 10: readable narrated revision rendered, held

## Result

The successor to SOW-9 is rendered without overwriting the rejected first-pass
evidence. The 9:16 H.264/AAC MP4 is 34.5 seconds (1,035 frames at 30fps). A
24.792-second ProfRod narration begins after the two-second familiar intro;
the visual edit retains the 35-second maximum.

## Delivered grammar

- A familiar ProfRod hook frames the question before the product interaction.
- The local and shared cases are staged vertically, one primary screen/action
  at a time, replacing the unreadable simultaneous two-card beat.
- The voice says the same plain-language action shown at each beat: keep the
  one-skill tool inside its skill; promote a real multi-skill dependency to the
  root; make the import visible.
- Dark, high-contrast schematic annotations replace the pale-green status pill.
- Semantic motif slots use ProfRod and Quackster art; generic diagonal/invader
  decoration has been removed.
- Parameter slots (intro character/prompt, local/shared action, annotation,
  character motif, CTA stripe) are implemented as reusable HUD components,
  with the established moving social stripe restored in the CTA.

## Evidence

Rejected visual-first evidence remains intact:

- `/Users/rodbot/Documents/SA_Media/renders/hud/2026-08-22/20260823212203/2026-08-22_9x16_social.mp4`
- `/Users/rodbot/Documents/SA_Media/tmp/hud-review/20260823212203/2026-08-22_9x16_full-duration-contact-sheet.png`

Current candidate:

- `/Users/rodbot/Documents/SA_Media/renders/hud/2026-08-22/20260823214035/2026-08-22_9x16_social.mp4`
- `/Users/rodbot/Documents/SA_Media/tmp/hud-review/20260823214035/2026-08-22_9x16_full-duration-contact-sheet.png`

Focused checks passed: `npm run content:gen`; `npm run typecheck -w
@sa/hud-sm-shorts`; and `npm test -w @sa/hud-sm-shorts` (144 tests).

## Operator eyes and ears requested

Please watch the candidate on a phone with sound and decide: does ProfRod's
narration explain each local/root/import action as it appears; are the staged
screens readable without feeling like a text wall; and does this feel like a
DuckTyper product demo rather than an animated presentation? Audio pacing and
visual readability are perceptual verdicts and remain unself-graded.
