---
sow: rasa-episode-release-regression
project: ducktyper
n: 1
rev: a
schema_rev: 17
incarnation: 055218e9
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-episode-release-regression-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-episode-release-regression-20260824
branch: stream/rasa-episode-release-regression-20260824
last_host: matormini-01
last_head_sow_repo: 70cd3e1c6f81b59afd1c36e0c06d8d7747b7cbd7
last_head_work_repo: 89436570d358f2260b02bf6d7f1c61806eb79d80
issue_first: true
done_when: "Episode 004 current-main repair preserves speech-driven available mouth cels under authored-only mode, has no live URL, draws contained Follow for more plus @profrodai, and has a full rerender/contact packet for operator eyes."
restaufwand: 3
next_three_acts:
  - "commit narrow mouth/CTA repair with targeted tests and package gate"
  - "provision vault links, rerender Episode 004, and generate contact evidence"
  - "file a release handover with exact render path and candidate-art limitation"
ledger:
  - claim: "mouth-regression-cause-falsified-against-current-main-bytes"
    state: SHIPPED
    commit: self
    check: "characterEffectPolicy authoredOnly branch replaced post-lipsync activeVariant with currentVariant, while CharacterDispatcher passes authoredCharacterEffectsOnly into that policy"
    gate: "current-main dataflow audit"
---

# SOW — Rasa Episode 004 mouth and CTA release repair

## Current-main diagnosis

The mouth assets and resolver were present. The failure was downstream: `CharacterDispatcher` produced a speech-owned `mouth-*` variant from word timings, then `characterEffectPolicy` replaced it with `currentVariant` whenever `authoredCharacterEffectsOnly` was true. The same safety mode was intended to stop generic blink/idle/glitch life effects, not to make dialogue visually silent. This repair keeps authored-only motion suppression but preserves a mouth state exactly when the resolver has one.

Mator and Prof Rod have genuine mouth cels in their registries and will now animate while their real speech timing is active. Quackster’s genuine SVG registry deliberately has no mouth-cel family; this release does not fabricate one. The no-mouth result for Quackster is an explicit asset limitation to solve through the separate cast-animation contract, not a silent false claim.

The Prof Rod outro now has one visible CTA hierarchy: `Follow for more` followed by `@profrodai`, with `website: ""`, `followText: ""`, and no platform rows. Existing chalk-board fitted typography supplies containment; final render frames remain the perceptual proof.

## Scope and gates

No zeppelin code, art, registry, or R375 implementation is included. The narrow code repair receives targeted policy tests, typecheck, strict lint, full Episode 004 MP4, and contact sheets before operator eyes. The full render belongs under `SA_Media/renders`; diagnostics/contact sheets under `SA_Media/tmp`.
