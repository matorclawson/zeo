---
sow: rasa-hud
project: ducktyper
n: 15
rev: 2
schema_rev: 17
incarnation: dc0fc67e
created: 2026-08-23
updated: 2026-08-23
supersedes: 14
requested_by: "operator policy correction on 2026-08-23"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-sow10-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-narration-pilot-20260823
branch: stream/rasa-hud-narration-pilot-20260823
last_host: rodbot
last_head_sow_repo: 1ae077536780c7100d8efad5bb0a21c04d9e1e28
last_head_work_repo: f9128c55cb8c9ce7c341a490abe1a67425909f11
issue_first: true
done_when: "A visual-first HUD establishes operator-accepted hierarchy, readable per-frame density, spoken-natural visible text, and edited non-slide pacing inside the fixed 35-second structure before narration is reconsidered."
restaufwand: 4
ledger:
  - claim: profrod-voice-quality-accepted-bundle-default-rejected
    state: FINDING
    commit: "SA_Media store materialization 6f0b7f23"
    check: "Operator ears judged the ProfRod narration natural, but rejected the 58.848-second, 153-word bundle as the HUD default because the HUD contract is capped at 35 seconds: 2-second intro, 30-second content, 3-second outro."
    gate: "operator audible verdict and explicit duration policy"
  - claim: visual-pacing-is-the-current-problem
    state: FINDING
    commit: "operator policy correction 2026-08-23"
    check: "The present HUD problem is per-frame text density, monotone hierarchy, and static slide-like pacing, not merely total text. Visible text must be easy to say aloud. Visual pacing and editing must be proven before narration resumes."
    gate: "operator perceptual diagnosis"
  - claim: narration-shipping-paused
    state: DONE
    commit: "org SOW15 policy fence"
    check: "No render, provider call, or further narration wiring is authorized. DuckTyper commit f9128c55 remains an unmerged research implementation and must not become the default HUD path. The paid bundle remains retained evidence only."
    gate: "append-only shipping fence"
open_questions:
  - id: q1-research-stream-link
    question: "What is the identifier and SOW path of the new visual-pacing research stream, once filed, so the next Rasa HUD successor can link it explicitly?"
    status: OPEN
next_three_acts:
  - "Keep narrated-HUD shipping paused: do not render, call providers, merge f9128c55 as the default, or continue narration wiring."
  - "Link the visual-pacing research stream here once its committed identifier and SOW path are available; no identifier was supplied with this correction."
  - "If narration is reconsidered later, charter a separate design for a maximum 30-second spoken target and any post-generation speed adjustment, including intelligibility, pitch, and regenerated word-timing validation before assuming it is viable."
---

# SOW — Narrated HUD shipping retired; visual pacing first

## Outcome first

Narrated-HUD shipping is paused and the SOW14 integrated render request is retired. The
operator judged the current ProfRod voice natural, but the artifact is not an acceptable HUD
default: 58.848 seconds and 153 words violate the fixed 35-second HUD structure of 2 seconds
intro, 30 seconds content, and 3 seconds outro.

No product file changed under this successor. No render or provider call occurred.

## Corrected diagnosis

The duration violation is necessary evidence, but shortening the script alone does not solve
the present HUD defect. The operator's diagnosis is per-frame text density, monotone visual
hierarchy, and static slide-like pacing. Visible text must be easy to say aloud. The next
proof therefore belongs to visual hierarchy, editing, screen retirement, and pacing inside
the existing duration contract—not to narration materialization.

Narration is deferred until those visual qualities have been proven perceptually. This is a
sequencing correction, not a negative verdict on ProfRod's voice identity or naturalness.

## Artifact and branch disposition

The complete paid bundle under
`SA_Media/store/hud-vo/2026-08-22/6f0b7f23edb2c2eb845bb126d73fe4a54002e57b39a932d2a9e8527c6679c50e/`
remains durable evidence. It must not be selected as the default HUD narration. Its audio,
alignment, manifest, chunks, hashes, and cost provenance remain preserved; this policy does
not authorize their deletion or mutation.

DuckTyper commit `f9128c55cb8c9ce7c341a490abe1a67425909f11` remains on its isolated
research branch. Its narration-required extraction path is not a shipping default and must
not be merged on the authority of SOW14 or SOW15. This successor authorizes no product edit
to unwind or advance it.

## Future narration fork

If narration returns after visual pacing succeeds, the spoken target is at most 30 seconds.
Post-generation speed adjustment may be considered only through a separately authored
design and validation plan. That plan must test intelligibility, pitch/naturalness, and the
validity or regeneration of word timings after the speed transform; none may be assumed from
playback duration alone.

The new visual-pacing research stream must be linked by committed identifier and SOW path
once available. None was supplied with this dispatch, so inventing one here would create a
false lineage edge.
