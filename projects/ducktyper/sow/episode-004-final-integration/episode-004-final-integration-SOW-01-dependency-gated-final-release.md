---
sow: episode-004-final-integration
project: ducktyper
n: 1
rev: a
schema_rev: 17
incarnation: 20260824-episode-004-final-integration
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-004-final-integration-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-004-final-integration-20260824
branch: stream/episode-004-final-integration-20260824
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: 89436570
issue_first: true
done_when: "one final Episode 004 MP4 has a full-duration contact sheet, measured BGM fade evidence, visible Quackster mouth-frame proof, no dead-URL audit, zeppelin placement/text proof, and operator-eyes acceptance"
restaufwand: 3
standdown_cause: GATE-CLOSED
standdown_ground: "integration is explicitly fenced until the music fade, genuine Quackster mouth family/lip-sync, and RULING-375 Phase 2 zeppelin commits arrive"
next_three_acts:
  - "read each delivered dependency commit and rebase/cherry-pick it onto this clean origin/main branch"
  - "run the source-to-materialized-IR acceptance checklist and repair only integration defects"
  - "render one full MP4, inspect the required evidence set, and request operator eyes"
ledger:
  - claim: dependency-gated-final-integration-baseline
    state: SHIPPED
    commit: self
    check: "git worktree add -b stream/episode-004-final-integration-20260824 … origin/main produced clean DuckTyper@89436570; source, materialized-IR, final-MP4 acceptance checklist and exact integration seams are recorded below"
---

# SOW 01 — Episode 004 final release integration, dependency-gated

## Purpose and scope

The operator accepted the latest Episode 004 render’s chiptune and corrected
outro, then requested two remaining release corrections: a slow musical tail
instead of an abrupt end at outro, and visibly talking Quackster. The operator
also requires the approved genuine zeppelin information display before Episode
004 can go live.

This stream owns only final integration and one full production render. It does
not author the music primitive, convert Quackster art, or design/implement the
RULING-375 Phase 2 zeppelin feature. Those are upstream dependencies; importing
partial versions would make a final render claim untestable.

## Ground read and binding boundary

`rasa-episode-SOW-26` is the immediate filed predecessor but covers the older
Chrome bypass/location-card checkpoint, not this release. Its source-level
render evidence is therefore not accepted as a final MP4 verdict. The shared
ducking contract in `adaptive-music-ducking-SOW-02` proves word-window music
ducking but explicitly leaves output-level audio proof to a real render and
operator ears.

RULING-375 is binding for the zeppelin. It requires one fixed full-window anchor,
one measured no-wrap line of at most 42 graphemes, explicit layer ownership,
provenance-bound genuine SVG and frozen data region, blank entry/settle/reveal/
clear/exit behavior, swept-envelope clearance, and operator eyes. The incoming
Phase 2 commit must provide those gates; this stream will not substitute the
earlier diagnostic placeholder.

## Dependency gate

No Episode 004 source will change on this branch until all three dependencies
arrive as reviewable commits:

1. **Music-release fade:** authored end-of-program BGM fade that preserves the
   currently accepted chiptune and correct outro voice/handle.
2. **Quackster genuine mouth family and lip-sync:** all needed mouth states are
   true SVGs with transparent background, live registry mapping, and a resolved
   mouth-event route that visibly changes during Quackster dialogue.
3. **RULING-375 Phase 2 zeppelin InfoProp:** approved genuine zeppelin SVG,
   frozen screen region, full-window/swept placement proof, one-line text fit,
   and production wiring.

## Source → IR → MP4 acceptance checklist

For each dependency and the combined branch, acceptance is a three-level trace:

| Requirement | Source proof | Materialized IR proof | Final-MP4 proof |
| --- | --- | --- | --- |
| Chiptune tail | music segment carries an explicit release fade through outro end | emitted audio event has source, fade envelope, and no unintended mute/cut boundary | waveform/spectrogram shows gradual attenuation into final frame; operator ears confirm no abrupt cut |
| Quackster speaking | dialogue words map to genuine `mouth-*` SVG variants; blink/idle never overwrites active mouth | compiled voice words and cast/action entries resolve changing Quackster variants at speech windows | dialogue-frame strip contains at least two visibly different mouth states, including a speech-state frame |
| No dead URL / correct CTA | episode/outro content has no unresolved `profrod.ai` URL; CTA contains only approved `Follow for more` and `@profrodai` | compiled captions/overlays contain no dead URL token and retain CTA/handle in outro window | full contact sheet plus OCR/text audit show no URL; outro frame visibly contains handle |
| Zeppelin teaching surface | frozen true-SVG hash/dataRegion, one owned line, fixed anchor and named layer | selected anchor, text measurement, state transitions and obstacle diagnostics serialize without omission | entry/settle/reveal/hover/clear/exit frame strip shows readable one-line takeaway, fixed position, and no collision |
| Existing acceptance retained | episode source still supplies bubbles, Monday schematic card, music provenance and safety | IR retains expected timing/voice/bubble events and no new diagnostics errors | complete contact sheet and final MP4 retain approved chiptune/outro, no character-bubble collision, no unintended glitches |

## Exact integration seams to audit after delivery

- `packages/comic-episodes/src/EpisodeComposition.tsx`: composition ordering,
  audio scheduling, shared outro, and final frame duration.
- `packages/comic-episodes/src/dispatchers/*`: resolved cast/mouth variant route,
  captions/InfoProp ownership, and zeppelin layer order.
- `packages/assets/src/registry*` and cast/prop metadata: true-SVG resolution,
  source hash, transparent art, and data-region binding.
- `.episode-cache/004-skill-tool-boundaries.ir.json`: materialized voice, audio,
  action, caption, prop and diagnostic truth — regenerated only by the approved
  rendering pipeline.
- `SA_Media/renders/episodes/004-skill-tool-boundaries/<timestamp>/`: one actual
  MP4 and only final deliverables; contact sheets, waveform, masks, and frame
  diagnostics remain under `SA_Media/tmp`.

## Baseline and falsification rule

The accepted baseline is the operator-reviewed latest 004 MP4, not the rejected
`20260824114900` render. The final render is rejected if any output-level check
contradicts source/IR claims: an abrupt BGM cutoff, a static Quackster mouth
during dialogue, a dead URL, missing/overlapping zeppelin, or a lost accepted
outro/chiptune behavior. A green TypeScript or snapshot test cannot overrule
that result.

## Resume pointer

Wait for the three dependency commit hashes from Master. Then read their diffs
against current `origin/main`, integrate them on this branch, run the checklist,
render a single full MP4, and send the artifact plus the five evidence paths to
the operator for eyes and ears.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
