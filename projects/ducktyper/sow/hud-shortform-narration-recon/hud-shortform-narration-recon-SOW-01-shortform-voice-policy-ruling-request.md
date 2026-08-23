---
sow: hud-shortform-narration-recon
project: ducktyper
n: 1
rev: 1
schema_rev: 17
incarnation: hud-shortform-narration-recon-20260823
created: 2026-08-23
updated: 2026-08-23
supersedes:
requested_by: "operator directive 2026-08-23"
status: HELD
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-hud-shortform-narration-recon
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-hud-shortform-narration-recon
branch: stream/hud-shortform-narration-recon-20260823
last_host: rodbot
last_head_sow_repo: 16357716
last_head_work_repo: 16357716
issue_first: true
done_when: "Sparring rules the RULING-343 amendment request; a successor SOW records the ruling and any authorized implementation scope."
restaufwand: 3
ledger:
  - claim: shortform-narration-recon-grounded
    state: FINDING
    commit: self
    check: "Read RULING-343 and RULING-349 in full; reconciled SOW10/SOW13/SOW14 and current HUD narration contracts against the operator-accepted 58.848s/153-word evidence; consulted current platform guidance and controlled time-compression research."
    gate: "source-to-contract trace and cited research record"
open_questions:
  - id: q1-ruling343-voice-default
    question: "May RULING-343's mandatory-VO clause be amended so visual HUD pilots are voice-off by default until the dynamic demo/editing grammar is operator-accepted, with voice-on a separately eligible mode?"
    status: OPEN
  - id: q2-shortform-contract
    question: "Should the 35-second 2s-hook/30s-content/3s-CTA contract bind every 9:16 social HUD now, or only a two-pilot cohort first?"
    status: OPEN
  - id: q3-speed-envelope
    question: "Is a pitch-preserving 1.00-1.15x producer-side correction with fresh alignment and ears review permissible, or should all post-generation acceleration remain prohibited pending a dedicated test?"
    status: OPEN
next_three_acts:
  - "Route the four named questions in the accompanying design to the registered Sparring instance; do not implement against an unresolved amendment."
  - "After a ruling, file a successor that cites it and separates visual 35-second demo work from any later narration experiment."
  - "If visual pilot work is authorized, create a fresh DuckTyper stream branch, run dt boot, and render a full MP4 plus temporary contact-sheet evidence only after code gates pass."
---

# SOW — HUD short-form narration research and ruling request

## Outcome

This bounded research stream finds that the accepted 58.848-second ProfRod narration is
not an appropriate default artifact for a HUD whose content window is 30 seconds.  It is
retained as valid materialization evidence, not rendered again or altered.  No DuckTyper
code, media, render or provider was changed.

The accompanying design is:

`projects/ducktyper/design/2026-08-23-hud-shortform-narration-recon.md`

It recommends a 35-second 9:16 HUD ceiling (2 second hook, 30 second content, 3 second
CTA), a visual-first voice-off interim mode, strict on-screen density limits, and a
later voice-on eligibility class whose script is adapted for speech rather than copied
from the article.  Its bounded time-stretch proposal is 1.00–1.15x with pitch preservation,
new alignment and operator ears; it explicitly rejects treating 1.5x–2x as the solution
to an overlong instructional script.

## Ground reconciled

RULING-343 and RULING-349 remain the governing HUD rebuild: timeline rather than page,
retiring screens, concrete demo anchors, safe areas, bounded motion and operator eyes.
Their existing narration requirement is the clause now requiring Sparring review because
the operator directed an interim voice-off policy while visual editing/pacing is rebuilt.
The research does not quietly override it.

Rasa HUD SOW10 through SOW14 show the current pilot correctly built a content-addressed,
aligned 58.848-second voice bundle; it also already keeps ProfRod visually silent and
prevents automatic verbatim captions.  Current HUD code derives duration from content and
uses a 160-wpm estimate, which explains why it naturally grows beyond the operator's
short-form ceiling.  These are source facts, not claims that the new policy is already
implemented.

## Ruling request

Sparring is asked to rule the design's four questions, especially whether RULING-343 is
amended from mandatory voice to an explicit staged model:

1. Visual-first HUDs may ship voice-off while dynamic-demo pacing is proven.
2. A voice-on HUD is optional and requires a 60–72-word spoken adaptation, a mute-first
   accepted storyboard, no ProfRod mouth/bubble/verbatim transcript, and its own ears
   review.
3. The 35-second 2+30+3 contract and retirement/density gates govern the visual edit.
4. Large narration acceleration is never a writing shortcut; the proposed 1.15x maximum
   remains subject to Sparring's decision.

## Discipline record

All findings and the ruling request are filed here, not left in chat: yes.  This stream
is HELD only on the ruling; it has no authorized implementation act.  A successor must
cite the ruling before building, rendering, spending, or altering the paid narration.
