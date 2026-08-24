---
sow: rasa-episode
project: ducktyper
n: 27
rev: 5
schema_rev: 17
incarnation: 22a35001
created: 2026-08-24
updated: 2026-08-24
supersedes: 26
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-episode-sow26-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-episode-render-final-20260823
branch: stream/rasa-episode-sow26-20260824
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 667f577c0f36160b1b0a257db8199d8e5e6c8e0e
requested_by: "operator directive 2026-08-23"
status: HELD
lifecycle: HANDOVER
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: "renderer-real transition sweep is green, but prior Master sequencing requires operator eyes before production; current origin/main also fails unrelated PR73 cast palette gates"
ledger:
  - claim: final-bubble-staging-boundary-fix-is-durable
    state: SHIPPED
    commit: "ducktyper@96befeb3d77e9ab1290b778b5f2c7b24856e358c"
    check: "npx vitest run packages/comic-episodes/src/dispatchers/bubbleTransition.test.ts -> 16/16, including 68/69/70, 1141/1142/1143, 4344/4345/4346, unchanged-staging cross-speaker overlap, and exact staging-boundary kind classification; package typecheck and strict lint -> 0"
    gate: "focused bubble transition regression"
  - claim: current-main-render-integration-reconciled
    state: PENDING
    commit: "ducktyper@667f577c0f36160b1b0a257db8199d8e5e6c8e0e"
    check: "origin/main 355a4bae plus the single missing durable Option-A patch; episode004 preflight 23/23 required and 5/5 optional audio; full make verify remains red only in PR73 cast palette/extract-video-audio tests outside this stream"
  - claim: renderer-real-transition-boundary-sweep
    state: PENDING
    commit: "ducktyper@667f577c0f36160b1b0a257db8199d8e5e6c8e0e"
    check: "70 unique activation/page/hide/moment/character boundaries expanded to 193 deduplicated before-at-after frames; 193/193 real Remotion stills rendered; browser and sweep logs contain zero 404, error, intersection, or containment matches; perceptual acceptance remains operator-eyes"
  - claim: corrected-full-production-mp4
    state: PENDING
    commit: "N/A"
    check: "not started — no still substitute; gated on operator review of the transition sheet and disposition of the unrelated current-main gate red"
next_three_acts:
  - "operator inspects the full and critical transition-boundary contact sheets and records accept or exact frame change requests"
  - "after explicit release, render one fresh full authored-character-effects-only MP4 under SA_Media/renders/episodes/004-skill-tool-boundaries/<timestamp>/ and fail closed on any invariant or 404"
  - "ffprobe duration codec and audio, generate full-duration plus targeted opening Monday ProfRod Mator realise and outro sheets under SA_Media/tmp, inspect, and request final operator eyes"
---

# SOW — Current-main Rasa integration and renderer-real boundary sweep

The operator asked where episode 004 was and when the corrected full video would
render. The prior recovery had landed its code tranches but had not crossed the
production-render checkpoint. This successor resumes from current `origin/main`
after PR73 rather than trusting the rejected main render or an old integration
worktree.

## Reconciliation and focused ground

Current `origin/main` at `355a4bae` contains the earlier Rasa recovery through
PR71 and the Mator/ProfRod genuine-SVG promotion through PR73. Direct byte
comparison showed that it did not contain the final staging-boundary activation
fix at `96befeb3`. A fresh render integration branch was therefore created from
current main and only that durable patch was replayed, producing local integration
`667f577c`.

The Rasa-specific gates are green: 16 bubble transition regressions, package
typecheck and strict lint, `dt doctor`, and the real 004 audio preflight (23/23
required voice and 5/5 optional sound assets). Repository-wide `make verify`
does not pass on current main after PR73: the failures are in cast-art-dependent
cover palette fixtures and a downstream extract-video-audio fixture, not the Rasa
episode packages. This stream did not edit HUD, cast assets, or those foreign
tests.

## Renderer-real transition sweep

The sweep enumerated every bubble activation, authored start, page cut, computed
hide, fade end, moment start/end, and character entrance/exit/position/variant/
action boundary. Each boundary was expanded to the immediately-before, at, and
immediately-after frame, clamped and deduplicated. The result was 70 unique
boundaries and 193 real Remotion stills.

All 193 rendered. The exact previously paid windows are present: frames
68/69/70, 1141/1142/1143, 3928/3929/3930, and 4344/4345/4346. Logs carry zero
404, generic error, bubble intersection, or containment matches. Direct stream
inspection of the critical sheet found no visible character collision; frame
4345 suppresses CTA pre-roll while the predecessor staging is live, and frame
4346 activates CTA under its own staging.

Evidence root:

`/Users/rodbot/Documents/SA_Media/tmp/rasa-episode-full-render-20260823/transition-boundary-sweep-667f577c/`

- Full sheet: `transition-boundary-contact-sheet.png`
- Paid-boundary sheet: `critical-boundaries-contact-sheet.png`
- Machine record: `boundary-manifest.json`
- Individual evidence: `stills/`
- Renderer logs: `sweep.log` and `browser.log`

## Operator-eyes checkpoint and exact release state

The prior Master instruction explicitly gated production on operator review of
the sweep sheet. Therefore no production MP4 was started and no still was
substituted. Operator question: do the full and critical sheets show any
bubble/character collision, perceptual pop, or unacceptable top-center ProfRod
staging, especially in the four paid transition triplets?

After operator acceptance and a Master disposition for current-main's unrelated
PR73 gate red, the next act is the full authored-character-effects-only render.
That render must preserve the original recovery contract: Monday 9:14 AM clear
of ProfRod in schematic chrome; no unintended backprop, ProfRod 1:27, or Mator
1:49 glitches; only named Mator life effects; internal music omitted from outro
credits while real external sources remain; full MP4 under the required
timestamped renders directory, with every diagnostic/contact sheet under tmp.

All decisions and ruling-requests this session are filed in the SOW chain: yes.
