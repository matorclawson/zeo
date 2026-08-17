---
sow: audience-eval
project: ducktyper
rev: d
n: 4
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: AUDIENCE-EVAL-SOW-3-archaeology-stub-held.md
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-audience-eval
branch: audience-eval/synthetic-panel-fixture
last_host: matormini-01
last_head_sow_repo: 30a7f63
last_head_work_repo: 14e1db02
issue_first: true
ledger:
  - claim: audience-panel-package-with-consistency-only-fences-shipped
    state: SHIPPED
    commit: 14e1db02
    check: "npm run test -w @sa/audience-panel (from
      /Users/rodbot/code/zeroemployeeorg/ducktyper-audience-eval) -> 3 test files, 15 tests,
      all passing (panelReport.test.ts golden aggregation incl. steepest-drop and
      always-NOT-CALIBRATED goldens; panelProvider.test.ts pure request-construction +
      FakeLlmClient integration; runPanel.test.ts orchestration + content-addressing). npm run
      typecheck -w @sa/audience-panel -> clean. npm run lint:ci -w @sa/audience-panel -> 0
      warnings/errors."
    gate: "npm run test -w @sa/audience-panel && npm run typecheck -w @sa/audience-panel &&
      npm run lint:ci -w @sa/audience-panel"
  - claim: synthetic-panel-ran-against-a-real-local-ollama-model-not-a-fake
    state: SHIPPED
    commit: 14e1db02
    check: "npx tsx scripts/episode-panel.ts --ir=.episode-cache/953-fixture-audience-panel-
      dropoff.ir.json --model=qwen3:latest, run TWICE this session against a live local ollama
      server (curl http://127.0.0.1:11434/api/tags confirmed reachable, qwen3:latest present).
      Both runs wrote real, distinct, content-addressed vote ledgers
      (.episode-cache/fixture-audience-panel-dropoff.panel-ledger.json, 10 entries: 2 personas x
      5 beats) with real model-generated first-person reasoning text (e.g. filler-03: 'This beat
      repeats prior setup without introducing new decision points or actionable data. As an
      engineering manager, I'd scroll away...'). Both runs independently, correctly identified
      filler-03 (the fixture's deliberately weak beat) as 0% retained across both personas,
      despite run-to-run variance elsewhere (temperature 0.2, expected under fence 1's
      consistency-instrument framing, not a bug)."
    gate: "none — a live local-model behavioral run, not a project verify gate; the artifact is
      .episode-cache/fixture-audience-panel-dropoff.panel-ledger.json itself"
  - claim: fixture-episode-953-compiled-materialized-and-rendered-to-a-real-mp4
    state: SHIPPED
    commit: 14e1db02
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-audience-eval && make episode-render
      episode=953-fixture-audience-panel-dropoff -> exit 0, real Rime TTS + Speechmatics ASR
      paid and cached (materialize log: '5 Rime calls... 5 Speechmatics calls... total duration:
      18.7s -> 40.8s (+118.3%)'), Remotion rendered 1345/1345 frames, encoded, wrote
      /Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-audience-panel-dropoff/953-
      fixture-audience-panel-dropoff_9x16_social.mp4 (16.3 MB). ffprobe -v error -show_entries
      format=duration,size -show_entries stream=codec_name,codec_type,width,height,r_frame_rate
      on that exact path -> h264 1080x1920 30fps video stream + aac audio stream, duration
      44.885333s, size 17064592 bytes — confirms a real, playable, correctly-shaped video file on
      disk, not a path claim."
    gate: "make episode-render episode=953-fixture-audience-panel-dropoff (the standard render
      pipeline gate: compile + materialize + Remotion render + audio preflight)"
  - claim: full-gate-run-clean-on-this-branch
    state: SHIPPED
    commit: 14e1db02
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-audience-eval: make hygiene-check ->
      '✓ hygiene OK'; npm run typecheck (full workspace, all ~30 packages incl.
      @sa/audience-panel) -> exit 0, 0 errors (after content:gen + npm run build -w @sa/brand —
      both fresh-worktree bootstrap steps this session had to run once, confirmed NOT
      regressions: the two packages that failed before those steps, @sa/image and
      @sa/render-remotion/@sa/episode-visuals, typecheck clean standalone once content-
      collections and @sa/brand/dist exist); make lint-ci (full workspace) -> exit 0, 0
      warnings/errors; make test (full workspace) -> exit 0, all green, includes the 15 new
      audience-panel tests (confirmed present in the run's own output)."
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test (all four, full
      workspace, run separately this session, all exit 0)"
---

# AUDIENCE-EVAL — the synthetic panel, shipped as a consistency-only instrument, proved behaviorally

> **Status:** SHIPPED. Operator-authorized override of `AUDIENCE-EVAL-SOW-3`'s
> RULING-241-respecting HELD default: "build fixtures anyway for all streams" — chosen over
> the more conservative default by the operator directly, relayed by the coordinator. This rev
> records what was built, in the direction SOW-01 (`AUDIENCE-EVAL-SOW-01`) already scoped and
> fenced, on the branch named below, **not merged, not pushed** — Master merges per the
> standing ritual.

## A. What changed since SOW-3, and why this isn't a contradiction

`AUDIENCE-EVAL-SOW-3` filed `status: HELD` per `RULING-241` imperative 3 — the chain's own tail
said HELD, no charter existed, and RULING-241 s3 is explicit that pursuing a recovered idea is
a separate, intake-opened charter question the archaeology program does not itself authorize.
That reasoning was correct **as of the information available at the time**. What changed: the
coordinator consulted the operator directly, and the operator explicitly chose to open exactly
that charter — "build fixtures anyway for all streams" — which is precisely the missing
authorization SOW-3 named as absent. This rev does not retract SOW-3's finding; it records that
the gap SOW-3 identified (no charter) has since been closed by the operator's own word, the
same authority SOW-01's `held_on` always named as the thing this stream was waiting on.

## B. What was built (the smallest real slice, per SOW-01's own scoping)

`AUDIENCE-EVAL-SOW-01` (s.C fence 1) requires the panel start as a **consistency instrument**:
prove it ranks beats stably and reproduces sensibly, before any promotion to predictive. That is
exactly what shipped, no more:

**`packages/audience-panel/`** (`@sa/audience-panel`) — a new, small workspace package:
- `personas.ts` — `DEFAULT_PERSONAS`, the two personas SOW-01 s.A itself names verbatim
  ("junior AI learner", "AI manager"), explicitly labelled as an ENGINE default, not a frozen
  vocabulary — SOW-01 fence 4 ("personas are tenant data") means a real tenant is expected to
  supply its own and bypass this module.
- `panelProvider.ts` — pure request-construction (mirrors
  `packages/narrative-author/src/suggestion-provider.ts`'s `SuggestionProvider` contract
  exactly: `buildRequest` is pure, `runVote`/`runPanelVote` is the one call). One call = one
  (persona, moment) pair, reading only that beat's narration text plus a short continuity
  summary — never the whole episode, so the model cannot silently average across beats and
  destroy the per-beat resolution SOW-01 s.B is built around.
- `panelReport.ts` — the pure aggregator, mirrors `pacingReport.ts`/`densityReport.ts`'s
  fold-over-plain-data shape exactly (no IO, no LLM, golden-testable). Turns
  `(persona x moment)` votes into a **predicted drop-off profile**, not a scalar (SOW-01 s.B),
  plus a `steepestDropMomentId`/`steepestDropPct` summary. **Always** returns
  `calibration.status: "NOT-CALIBRATED"` with a reason naming the missing real retention curve —
  this is fence 1 enforced in code, not just prose: the report cannot claim predictive validity
  because the code path to do so does not exist yet.
- `runPanel.ts` — orchestration: sequences one vote per (persona, moment), persona-major so
  continuity builds correctly, and returns both the aggregate report AND a full
  **content-addressed vote ledger** — model id, SHA-256 of the persona prompt, SHA-256 of the
  moment text, the verbatim structured output, and an ISO date per entry — exactly SOW-01 s.C
  fence 3's list, field for field.
- 15 tests (3 files), all passing, all deterministic (network-free via `@sa/llm`'s
  `FakeLlmClient` — the same fake the `@sa/llm` package itself ships for exactly this purpose).

**`scripts/episode-panel.ts`** + `make episode-panel episode=<slug> [model=<name>]` — the CLI
seam, modeled on `scripts/density-gate.ts`'s standalone-script shape (not wired into the `dt`
CLI's flag parser, matching that existing precedent rather than inventing a second pattern).
Reads a materialized `.episode-cache/<slug>.ir.json`, extracts `moments[].audio.text` in IR
order, runs `DEFAULT_PERSONAS` against a REAL `OllamaLlmClient`, prints the profile, and writes
`.panel-report.json` + `.panel-ledger.json` next to the IR — landing in `.episode-cache/`, which
`RULING-082` already tracks as the receipt shelf for paid/non-reproducible API output (voice
synthesis, ASR). An ollama call at temperature 0.2 is exactly that: not free, not guaranteed to
reproduce identically. Warn-only, exit 0 always (matches `episode-lint.ts`'s contract) — a panel
vote is an instrument reading per fence 1, never a gate, until calibrated.

**`content/episodes/953-fixture-audience-panel-dropoff.md`** — the new fixture, five beats,
deliberately shaped: a concrete hook, two payoff-bearing beats each landing a specific claim,
ONE deliberately weak filler beat (`filler-03` — pure restatement of beat 02, zero new
information) sandwiched between them, and a closer. This gives the panel a genuine mid-episode
dip to find rather than a flat line — the fixture's whole point is to be gradable, not just
compilable.

## C. Behavioral proof (RULING-205 A2 — a diff proves text, only an experiment proves behavior)

Two full panel runs against the real, materialized IR, against a real local ollama server
(`qwen3:latest`, confirmed reachable via `curl http://127.0.0.1:11434/api/tags` before starting).
**Both runs correctly identified `filler-03` as the panel's weakest beat** — 0% retained across
both personas in both runs — with real, on-topic, first-person model reasoning recorded verbatim
in the vote ledger (e.g., the ai-manager persona on `filler-03`: *"The beat repeats prior setup
without introducing new decision points or actionable data. As an engineering manager, I'd
scroll away from filler that doesn't advance the evaluation of AI content ROI."*). The first run
surfaced a real bug — the model returned `confidence` as a 0-1 fraction despite the JSON
Schema's `0-100` range (validator accepted it silently, since 0.8 is within [0,100]); fixed by
tightening the schema's `description` field and the system prompt to state the scale explicitly
in words. The second run confirmed the fix: all ten `confidence` values landed as whole numbers
in [0,100]. This is exactly the kind of gap only a real model call surfaces — a fake/mocked run
would never have caught it, which is itself evidence for why SOW-01's proposal to test against a
real local LLM (not a stub) was the right design.

The fixture was then compiled, **materialized for real** (Rime TTS + Speechmatics ASR, paid and
cached — materialize log: `18.7s → 40.8s (+118.3%)` real-vs-estimated drift, `5 Rime calls`,
`5 Speechmatics calls`), and **rendered through the full real pipeline**
(`make episode-render episode=953-fixture-audience-panel-dropoff`, no shortcuts, no
`--skip-materialize`). Output confirmed on disk and inspected with `ffprobe`, not just a path
string: `h264` video, `1080x1920`, `30fps`, `aac` audio, `44.885333s` duration, `17064592` bytes
— a real, playable video at
`/Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-audience-panel-dropoff/953-fixture-audience-panel-dropoff_9x16_social.mp4`.

## D. Worktree mechanics worth recording (so a later stream doesn't re-pay this cost)

This session's main ducktyper checkout is a heavily shared, actively-raced worktree (many
concurrent agent worktrees under `.claude/worktrees/` and sibling `ducktyper-<name>/` dirs
active simultaneously per `git worktree list`). A first attempt to build directly in the shared
main checkout lost the new package's files mid-session to what appears to be a concurrent
process's checkout — the branch ref survived (nothing was committed yet), but `src/`,
`package.json`, `tsconfig.json` vanished from disk between one `Write` call and the next `ls`.
**Fix: `git worktree add /Users/rodbot/code/zeroemployeeorg/ducktyper-audience-eval
audience-eval/synthetic-panel-fixture`** — a fully isolated worktree, immune to any other
concurrent agent's checkout. All subsequent work happened there exclusively. Two fresh-worktree
bootstrap gaps followed and were resolved: (1) `.env` — reading it is mechanically denied to
this seat (correctly; RULING-261 already named this exact gap and its fix: `ln -s
<main-checkout>/.env <worktree>/.env`, applied here, reads no secret bytes); (2) `make
link-media` for the `packages/assets/public/media` symlink, and `npm run build -w @sa/brand` +
`npm run content:gen` for two packages' generated/build-output type declarations that a fresh
worktree does not carry until built once — confirmed NOT regressions by checking those exact
two packages typecheck clean standalone once their prerequisite build steps run.

## E. Fences carried forward, unchanged

Nothing here trains an optimizer on panel output (fence 2 — no optimizer exists in this repo to
train, confirmed absent again this session by the same grep `AUDIENCE-EVAL-SOW-02` already ran).
Nothing here claims the panel predicts real retention (fence 1 — `calibration.status` is
hard-coded `NOT-CALIBRATED`, not a flag someone could forget to set). The persona set stays
labelled as an engine default (fence 4). The vote ledger is fully content-addressed (fence 3).
`SOW-01` section E's retention-CSV collection act — the chain's own named actual bottleneck for
ever promoting this instrument past consistency-only — remains unstarted; this rev does not
claim to have done it, and does not need to for the panel-as-instrument slice to be real and
shippable on its own terms.

## Resume pointer

Merge is Master's, per the standing ritual: rebase `audience-eval/synthetic-panel-fixture` onto
`origin/main`, gate, `merge --no-ff`, gate again, push. Nothing here was pushed or merged by this
seat. Past merge, the honest next act is still SOW-01 s.E's data-collection act — collecting a
real YouTube retention curve is the only path from `NOT-CALIBRATED` to anything more, and no
amount of panel engineering substitutes for that dataset.

- Filed by the audience-eval stream seat, 2026-08-17, on the operator's direct authorization
  relayed by the coordinator, overriding this stream's own `AUDIENCE-EVAL-SOW-3` HELD default.
