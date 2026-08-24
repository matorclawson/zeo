---
sow: rasa-episode-release-regression
project: ducktyper
n: 3
rev: a
schema_rev: 17
incarnation: 055218e9
resume_cost: 3
created: 2026-08-24
updated: 2026-08-24
supersedes: rasa-episode-release-regression-SOW-02-render-evidence-gate-handover.md
requested_by: "operator rejection of 20260824114900, 2026-08-24"
status: PROGRESS
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-episode-release-regression-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-episode-release-regression-20260824
branch: stream/rasa-episode-release-regression-20260824
last_host: matormini-01
last_head_sow_repo: e31f8e9c
last_head_work_repo: c956fd8d
issue_first: true
abweichung: REJECTED-RENDER
done_when: "fresh MP4 plus full-duration contact sheet has waveform, mouth-difference and URL-absence evidence; operator eyes are explicitly requested"
restaufwand: 4
next_three_acts:
  - "trace the delivered MP4 and its materialized IR for music, mouth and URL outlets"
  - "make only evidence-grounded repair changes, then materialize and render a fresh unique MP4"
  - "require waveform, frame-difference and final-frame evidence before operator eyes"
ledger:
  - claim: "20260824114900-is-rejected-and-not-release-evidence"
    state: SHIPPED
    commit: none
    check: "operator review: chiptune absent, mouths still static, nonexistent URL visible"
    gate: "operator eyes over prior source-level assertions"
---

# SOW — Rasa Episode 004 rejected delivery: end-to-end diagnosis

## Scope and stop condition

The MP4 at `SA_Media/renders/episodes/004-skill-tool-boundaries/20260824114900/004-skill-tool-boundaries_9x16_social.mp4` is rejected. It is not release evidence. This successor does not touch the zeppelin stream.

## Falsifiable hypotheses

| Defect | Hypothesis | Direct evidence | Falsifier | Blind spot |
| --- | --- | --- | --- | --- |
| Missing chiptune | The actual 004 materialized IR has no music timeline events, so `MusicDispatcher` mounts no `SafeAudio`. | Current `packages/assets/public/episodes/004-skill-tool-boundaries.ir.json` has `music: null` and `timeline_music: []`; delivered MP4 has only an AAC mux stream, which proves stream presence but not a bed. | A materialized 004 IR contains an enter/exit music pair and the referenced asset is readable, yet waveform analysis shows no non-voice bed. | Waveform separation cannot alone identify the musical stem; compare sampled audio against the resolved source. |
| Static mouths | The previous render was built from a materialized/static asset decision which did not yield visibly different SVG frames, despite resolver tests. | Operator eyes report no mouth motion; prior evidence was a single still and therefore did not test state change. | Two dialogue-frame renders for the same character have different image bytes/pixels in the mouth region and correspond to a resolver-selected different variant. | Pixel change can arise from camera/idle motion, so the proof crops the mouth region and samples stable dialogue frames. |
| Visible dead URL | The authored 004 markdown still supplies `cta.url`; materialization copies it into the IR and content overlays render it independently of the outro policy. | Source markdown and current public/cache IR contain `profrod.ai/classroom/skill-tool-boundaries` at `meta.cta.url` and several generated text outlets. | After materialization, source/IR text scans find no URL and rendered intro/body/outro samples contain none. | OCR can miss stylized lettering; a source/IR scan plus targeted frame inspection is required. |

## Required proof before a replacement render is offered

1. BGM: source file exists under the canonical media root, materialized IR has its explicit audio enter/exit events, and a rendered audio analysis demonstrates energy in a non-speech interval and ducking during speech.
2. Mouths: for Mator and Prof Rod, rendered stable dialogue crops at two word-timing phases must differ in the mouth region. Quackster cannot be claimed until a genuine mouth-cel family is present; no synthetic mouth is authorized.
3. URL: no `profrod.ai` or other destination URL survives in authored source, materialized IR, action data, or selected rendered frames. The only permitted persistent destination is `@profrodai` in the outro.
4. A full MP4 and full-duration contact sheet are required, followed by an explicit operator-eye request. No still substitutes.
