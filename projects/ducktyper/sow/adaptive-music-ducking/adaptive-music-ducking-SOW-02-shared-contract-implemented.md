---
sow: adaptive-music-ducking
project: ducktyper
rev: b
n: 2
schema_rev: 17
incarnation: 20260824-adaptive-music-ducking
created: 2026-08-24
updated: 2026-08-24
supersedes: a
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-adaptive-music-ducking-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-adaptive-music-ducking-20260824
branch: stream/adaptive-music-ducking-20260824
last_host: matormini-01
last_head_sow_repo: e7f87b1
last_head_work_repo: c51e6eb4
issue_first: true
done_when: "operator ears approve one HUD, one comic-slide, and one animated-episode render: speech is clear, music returns naturally in silence, and intended SFX are unchanged"
restaufwand: 2
next_three_acts:
  - "Merge the DuckTyper and corpus filings."
  - "Render/probe one HUD, comic-slide, and episode under the shared mix contract."
  - "Request operator ear verdict using those three timestamped artifacts."
ledger:
  - claim: shared-deterministic-duck-envelope
    state: SHIPPED
    commit: ducktyper@c51e6eb4
    check: "npm run test --workspace=@sa/render-remotion -> 12 tests pass; attack/release, silence, overlap, diagnostics, and all three product event shapes covered"
  - claim: hud-episode-comic-slide-wiring
    state: SHIPPED
    commit: ducktyper@c51e6eb4
    check: "npm run lint --workspace=@sa/render-remotion --workspace=@sa/hud-sm-shorts --workspace=@sa/comic-episodes --workspace=@sa/comic-slides -> 0 errors; npm run test --workspace=@sa/hud-sm-shorts -> 143 tests pass"
---

# SOW 02 — Shared adaptive music ducking implemented; held for ears

## Shipped seam

`@sa/render-remotion/musicDucking` is now the single deterministic envelope: 120 ms attack, 400 ms release, -7 dB depth, normalized overlapping/touching speech windows, and a serializable diagnostic receipt. It is a BGM-gain-only mechanism: no master compressor, SFX duck, ambient duck, source replacement, or credit mutation.

HUD compatibility imports the shared seam while preserving current controls. It now maps each ASR word to a window instead of using one first-word-to-last-word span, so real spoken gaps can breathe.

Episodes derive windows from the compiled `voice` events and multiply their authored music segment envelope by the shared ducking gain. This replaces the prior permanently lowered BGM multiplier; silence is now genuinely louder while segment fades and IR-provided source provenance remain intact.

Comic slides already had an authored `slide.bgm` field but no BGM render route. The composition now uses that established field and derives windows from the exact voice clips it schedules. If timing/manifest audio is unavailable it does not play a permanently loud BGM bed; SFX remain separate.

## Diagnostics / limitation

The shared `createMusicDuckingDiagnostic` makes FPS, normalized windows, attack/release frames, dB depth, and gain serializable for each renderer. The remaining act is to include those receipts in all three existing nested render manifests and obtain actual render/audio probes. This is deliberately held rather than overclaimed: source tests prove data-flow and envelope math, not the human listening verdict.

## External gate observed

Typechecking `@sa/comic-episodes` and `@sa/comic-slides` is currently blocked by a pre-existing unresolved `shiki` dependency in `packages/episode-compiler/src/orchestrator.ts`; the failure occurs before these stream files. The directly changed render-remotion and HUD workspaces typecheck cleanly, and all four changed-package lint commands pass.

## Operator ear question

For each final probe, please answer: **does the music recede clearly but musically below speech, return naturally in silence, and leave deliberate SFX at their intended impact?**

