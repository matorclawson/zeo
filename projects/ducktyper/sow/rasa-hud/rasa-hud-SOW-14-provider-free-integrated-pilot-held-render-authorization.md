---
sow: rasa-hud
project: ducktyper
n: 14
rev: 2
schema_rev: 17
incarnation: dc0fc67e
created: 2026-08-23
updated: 2026-08-23
supersedes: 13
requested_by: "Master continuation dispatch after valid SOW13 materialization"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-sow10-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-narration-pilot-20260823
branch: stream/rasa-hud-narration-pilot-20260823
last_host: rodbot
last_head_sow_repo: 0ddc8d3241ca3a1dad66d48175067d2d14fd15fd
last_head_work_repo: f9128c55cb8c9ce7c341a490abe1a67425909f11
issue_first: true
done_when: "A separately-authorized full 2026-08-22 ProfRod pilot has complete operator-accepted narration, dynamic retiring demo screens, no verbatim captions/mouth animation/speech bubbles, passing code/audio/layout gates, and operator eyes and ears acceptance."
restaufwand: 3
ledger:
  - claim: current-narration-bundle-fails-closed
    state: DONE
    commit: "ducktyper@f9128c55cb8c9ce7c341a490abe1a67425909f11"
    check: "Extractor resolves the dated current pointer, validates safe relative manifest location, source and ProfRod voice identities, VALID and renderEligible state, audio and alignment hashes, post date, duration, and monotonic word timings; missing, stale, corrupt, mismatched, or ineligible bundles throw before Remotion."
    gate: "bundle fixture tests plus read-only validation of materialization 6f0b7f23: 58.848s, 153 words, VALID and render eligible"
  - claim: dynamic-skill-tool-boundary-pilot-wired
    state: DONE
    commit: "ducktyper@f9128c55cb8c9ce7c341a490abe1a67425909f11"
    check: "Six alignment-cued, beat-quantized, non-overlapping retiring screens are hook-first and CTA-last; the real demo moves a tool from skill-local to project-global, shows explicit imports and project-versus-skill memory, limits annotations to two, and declares one named focal motion per screen."
    gate: "real 153-word alignment schedule probe and pilot contract tests"
  - claim: profrod-remains-visually-silent-and-native
    state: DONE
    commit: "ducktyper@f9128c55cb8c9ce7c341a490abe1a67425909f11"
    check: "The pilot uses VideoShell's fixed byline slot and DuckTyper colors, fonts, chrome, safe-area reservations, and named motion primitives. Word timings still drive ducking and choreography, but WordCaptions now require explicit verbatim opt-in; this pilot selects selective cues and contains no mouth, speech-bubble, or transcript layer."
    gate: "safe-area/native-ink source assertions, byline invariants, strict lint, typecheck, and 143 HUD tests"
open_questions:
  - id: q1-operator-narration-ears
    question: "Does SOW13's full ProfRod narration and isolated 29.04-second concat seam pass operator ears?"
    status: OPEN
  - id: q2-integrated-render-authorization
    question: "After narration ears are accepted, authorize exactly one full 2026-08-22 ProfRod 9x16 social render with thumbnail false from DuckTyper commit f9128c55, followed by loudness/audio probes and full-duration and transition review evidence?"
    status: OPEN
next_three_acts:
  - "Obtain the still-open SOW13 narration-ears verdict; no mechanical gate substitutes for listening."
  - "Obtain separate operator authorization before any render; neither provider authorization nor this provider-free implementation dispatch authorizes one."
  - "If authorized, render once, probe manifest/video/audio/loudness, generate full-duration and transition evidence under SA_Media/tmp, and request operator eyes and ears without self-acceptance."
---

# SOW — Provider-free integrated pilot held for render authorization

## Outcome first

The valid paid narration is now wired into the 2026-08-22 ProfRod HUD through its atomic
current pointer, and the ruled dynamic skill/tool boundary demo is implemented. No provider
call and no render occurred. The implementation is pushed at DuckTyper commit
`f9128c55cb8c9ce7c341a490abe1a67425909f11`.

## Fail-closed narration seam

The legacy date-flat optional reader is removed for this narration-required pilot. Extraction
accepts only a safe current pointer whose manifest and artifact hashes match the authored
voiceover and canonical ProfRod `egbert` / `coda` / `0.95` / `explainer` identity. A live,
read-only check consumed the existing bundle without changing it and returned the exact
materialization `6f0b7f23...`, 58,848 ms, 153 words, `VALID`, and `renderEligible: true`.

Word timings remain wired to BGM ducking and screen choreography. They no longer turn on
verbatim captions merely by existing: full `WordCaptions` now requires explicit
`captionMode: verbatim`, while this pilot sets `selective-cues`.

## Dynamic pilot and gates

The screens are hook, local, global, imports, memory, and CTA. Each screen retires exactly at
the next screen's start, carries no more than two short annotations, and owns one named focal
motion. The global scene uses the new bounded `move-path` primitive to show the tool moving
from skill-local scope to project-global scope; following screens show purposeful imports and
the distinct project/skill memory homes. ProfRod remains in VideoShell's fixed byline stage
slot with the existing no-lip-sync behavior.

HUD package evidence is 17 files / 143 tests green, package TypeScript green, strict ESLint
green, and `git diff --check` green. The push hook also completed the repository lint,
typecheck, and test suites; a concurrent duplicate push reported a ref-lock rejection only
after the first push had already advanced origin to the exact local commit. `git ls-remote`
confirms origin at `f9128c55...`.

## Remaining perceptual and authority fences

SOW13's narration still needs the operator's audible verdict. The new integrated visuals and
audio mix have not been rendered or perceived, so no visual, timing, transition, mix, or
loudness acceptance is claimed. A separate explicit render authorization remains required.
