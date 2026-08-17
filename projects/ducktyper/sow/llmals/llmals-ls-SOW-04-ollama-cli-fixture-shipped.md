---
sow: llmals-ls
project: ducktyper
rev: d
n: 4
schema_rev: 17
genre: sow
created: 2026-08-17
updated: 2026-08-17
supersedes: llmals-ls-SOW-03-gate-recheck-2-of-3-fired.md
status: SHIPPED
lifecycle: DECISION-RECORD
requested_by: "zeo-master (stream spawn, 2026-08-17: build a real, working,
  previously-unbuilt capability in this stream's scope, prove it behaviourally,
  render a new fixture)"
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-llmals-ls
branch: feat/llmals-ls-11b-ollama-cli-fixture
last_host: matormini-01.local
last_head_sow_repo: fe39e262fb53fc89ced978adf298691378631d11
last_head_work_repo: 217db89b9ecb67801402e8f1571d4289e50f7529
ledger:
  - claim: registers-of-repo-map-shape-bug-fixed-and-shared
    state: SHIPPED
    commit: 217db89b
    check: "cd ducktyper-llmals-ls && grep -n 'export function registersOfRepo' packages/narrative-author/src/registers-of-repo.ts -> hit; grep -rln 'registersOfFromRepo\\|function registersOf(paths' packages/narrative-author/src/generate/cli.ts apps/studio-web/src/server/generate.ts -> zero hits (both local duplicates removed, both import registersOfRepo)"
    gate: "npx vitest run packages/narrative-author/test/registers-of-repo.test.ts"
  - claim: local-ollama-flag-added-to-shipped-cli
    state: SHIPPED
    commit: 217db89b
    check: "grep -n 'LOCAL_FLAG_RE\\|clientFromArgv' packages/narrative-author/src/generate/cli.ts -> 3 hits"
    gate: "npx tsc --noEmit -p packages/narrative-author/tsconfig.json"
  - claim: ls-11-cli-run-end-to-end-with-real-local-model-first-time-ever
    state: CONFIRMED
    commit: self
    check: "packages/narrative-author/test/generate-cli.test.ts:2-3 states main is effectful and NOT unit-tested; this session's terminal transcript (not re-runnable as a grep, an interactive proof) shows: npx tsx packages/narrative-author/src/generate/cli.ts 954-fixture-ollama-live-suggester ls-11b-ollama --local=qwen3:latest -> 'episode written' + 'sidecar written', with the real Ollama HTTP calls, real suggestLabels validation errors on two earlier attempts (proving the validator is live, not stubbed), and a real freeze-consistency fail-loud on a third re-run (drift correctly rejected)"
    gate: "none — a live external-process run, not a repo-state predicate; the artifact evidence is the committed 954 episode + labels sidecar + rendered mp4"
  - claim: fixture-954-rendered-to-real-mp4
    state: SHIPPED
    commit: 217db89b
    check: "ffprobe -v error -show_entries format=duration,size -of default=noprint_wrappers=1 /Users/rodbot/Documents/SA_Media/renders/episodes/954-fixture-ollama-live-suggester/954-fixture-ollama-live-suggester_9x16_social.mp4 -> duration=43.925333 size=9569405"
    gate: "make episode-render episode=954-fixture-ollama-live-suggester ratio=9x16"
  - claim: gates-hygiene-lint-typecheck-test-all-green-post-change
    state: CONFIRMED
    commit: self
    check: "make hygiene-check -> exit 0; make lint-ci -> exit 0 (297 pre-existing errors in packages/episode-visuals/* were a fresh-worktree @sa/brand missing-dist artifact, NOT caused by this change -- resolved by npm run build -w @sa/brand, s3 below); npm run typecheck -> exit 0; make test -> exit 0, narrative-author package 212/212 (includes 5 new registers-of-repo tests)"
    gate: "make hygiene-check && make lint-ci && npm run typecheck && make test"
---

# llmals-ls SOW-4 — the LS-11 CLI, run for real against a real local model, for the first time

## 0 — What this round found and built

Per `llmals-ls-SOW-03`'s own recommendation (s"Disposition"): gate 1 (HUD's `DailyVideoSchema`
freeze) is fired, and the HUD-LS adapter is "very likely llmals-ls's actual next live work," but
needs a fresh scoping pass before that specific build starts. This round did NOT start the HUD-LS
adapter (still needs that scoping pass — no ruling forbids it, but SOW-03's own charter reasoning
for deferring it stands, unchanged, and this round's operator directive was to build *a* real
capability this session, not necessarily that one). Instead it found and closed a smaller,
already-in-scope, previously-unbuilt gap inside the LS lane's own existing product loop: **the
LS-11 real-model generation CLI (`packages/narrative-author/src/generate/cli.ts`) had never
actually been run against a real character roster.** Its own test file says so explicitly —
`generate-cli.test.ts:2-3`, *"`main` is effectful (real model call) and not unit-tested."* Running
it for the first time, against a fresh brief and a real local model (Ollama, zero network egress,
zero API key), is real, previously-unproven behavior in this stream's own scope — not a scope
grab into worldprops' or materializer-split's territory (SOW-03's own boundary, respected here).

## 1 — The bug the first real run found

`content/definitions/characters/*/voice.yaml` authors `registers:` as a **map** of register name
→ tuning (e.g. `profrod/voice.yaml`: `default:`, `explainer:`, `reveal:`, `warm-cta:`,
`challenge:`, each with its own `speedAlpha`/`promptMood`). The CLI's own local
`registersOfFromRepo` helper (`generate/cli.ts`, pre-this-round) only handled an **array** shape
(`Array.isArray(doc.registers) ? doc.registers : []`) — so every real character resolved to
**zero** declared registers. The suggester's system prompt then told the model "Allowed registers:
" (empty), and the model returned invalid JSON (`"register": ,`), throwing `LlmParseError`. This
was never caught before because the CLI had never been run against a real `voice.yaml` — the
package's own tests exercise `suggestLabels` with an in-memory `registersOf` fixture, and
`apps/studio-web/src/server/generate.ts` had ALREADY special-cased the map shape independently
(`generate.ts`, pre-this-round, `Object.keys` fallback) — the two call sites had silently drifted
apart, and only the untested one still had the bug.

**The fix.** Factored the (now correct) map/array/absent handling into one shared implementation,
`packages/narrative-author/src/registers-of-repo.ts`, exported as `registersOfRepo` from the
package's public `index.ts`. Both `generate/cli.ts` and `apps/studio-web/src/server/generate.ts`
now call the same function — the drift that caused the bug cannot recur silently. Five new
regression tests (`test/registers-of-repo.test.ts`): map shape, vocabulary filtering, array shape
(kept for defensiveness), missing-file fallback, missing-`registers:`-key fallback.

## 2 — A second real finding: the register-union prompt is cast-wide, not per-speaker

Even after the map-shape fix, the first several real Ollama runs against the 954 brief still
failed — but on a *different*, already-intentional guardrail: `validateRegisterFor` correctly
rejected a model-proposed `(speaker, register)` pair where the register was valid for the CAST
(`registerUnion(cast, registersOf)`, the system prompt's "Allowed registers" list) but not for
THAT speaker specifically (`suggest.ts:250-254`, tested behavior — `/not declared/` is an
asserted-on error string in `suggest.test.ts`). This is deliberate, frozen, tested design, not a
bug: the model proposes broadly across the whole cast; the validator narrows per-speaker. Not
touched. Instead — exactly as a human author would — the brief's stage directions were reworded
twice (removing "skeptical," then "calm," both words that were pulling the small model toward a
register belonging to the OTHER speaker) until a real run converged. This is itself a small, real
data point about what real local-model authoring against this tool needs from a brief-writer:
stage-direction adjectives that read as another character's declared register tone are a live
failure mode worth a `carry_forward:` note (below).

## 3 — A third real finding: `@sa/brand` needs a build step in a fresh worktree

`make lint-ci` initially failed with 297 errors, entirely inside `packages/episode-visuals/src/
notation/*` — files this branch never touched. Root-caused via `tsc --noEmit -p packages/
episode-visuals/tsconfig.json`: `Cannot find module '@sa/brand'`. `@sa/brand` (unlike
`@sa/render-remotion`'s source-first pattern) is build-first — its `package.json` `exports`/
`types`/`main` all point at `./dist/*`, and a fresh `git worktree add` + `npm install` never runs
`tsup` to produce it. `npm run build -w @sa/brand` fixed it; re-ran `make lint-ci` clean (exit 0).
Not this stream's bug to fix upstream (the worktree-provisioning gate-ordering note the spawning
prompt already flagged as a "known quirk this session" — this is a second instance of that same
class of gap, `@sa/brand`'s dist joining `npm run content:gen` as a step a fresh worktree needs
before gating that this SOW is recording for whichever stream next hits it).

## 4 — Behavioral proof (RULING-205 A2)

Ran the real, shipped CLI (not a throwaway script) end-to-end, repo root
`/Users/rodbot/code/zeroemployeeorg/ducktyper-llmals-ls`:

```
npx tsx packages/narrative-author/src/generate/cli.ts \
  954-fixture-ollama-live-suggester ls-11b-ollama --local=qwen3:latest
→ episode written: .../content/episodes/954-fixture-ollama-live-suggester.md
→ sidecar written: .../content/episodes/954-fixture-ollama-live-suggester.labels.json
```

This exercised, for real: `suggestLabels` → a genuine `POST http://127.0.0.1:11434/api/chat` to a
local Ollama model (no `FakeLlmClient`, no Nebius) → the verbatim-span selection + applicable-set
validators (which threw real errors on two earlier attempts, proving they are live) →
`briefToEpisode` → `generateEpisode`'s freeze-consistency write. A third re-run (same command,
unchanged brief) correctly FAILED LOUD (`generate-episode: ... exists and differs from the
generated sidecar`) — the model's own non-determinism at temperature 0.1 drifted, and the
freeze-line defended the committed episode exactly as its doc comment promises, rather than
silently overwriting it. That fail-loud is itself part of the proof: the seam's safety property
holds under a genuinely non-deterministic real source, not just in a canned-fixture test.

Then compiled, materialized (real Nebius dialect pass, real Rime TTS, real Speechmatics forced
alignment — not mocked), and rendered:

```
make episode-render episode=954-fixture-ollama-live-suggester ratio=9x16
→ ✅ Render complete in 260.8s — 9.1 MB
→ /Users/rodbot/Documents/SA_Media/renders/episodes/954-fixture-ollama-live-suggester/
    954-fixture-ollama-live-suggester_9x16_social.mp4

ffprobe: duration=43.925333 size=9569405
file: ISO Media, MP4 Base Media v1 [ISO 14496-12:2003]
```

Two provisioning gaps surfaced and were closed en route, both via already-ruled mechanisms, no
new judgment calls: `.env` was symlinked from the main checkout per `RULING-261` (`ln -sfn`, reads
no secret bytes); `make link-media` scaffolded the `packages/assets/public/media` symlink the
audio preflight required.

## 5 — Fixture

`content/briefs/954-fixture-ollama-live-suggester.md` (new brief, never rendered before) →
`content/episodes/954-fixture-ollama-live-suggester.md` + `.labels.json` (model-generated,
human-frozen by this commit) → `.episode-cache/954-fixture-ollama-live-suggester.{ir,actions,
9x16.props}.json` + `.episode-cache/fixture-ollama-live-suggester.audio-report.json` →
`packages/assets/public/episodes/954-fixture-ollama-live-suggester.{ir,actions}.json`. Not a reuse
of `923-fixture-brief-to-episode` (the existing canned/deterministic canary) or `924-mas-gpt-one-
inference` (a real brief that still has no episode — a legitimate next target for a FUTURE round,
left untouched this round to keep this filing's proof scope to one clean fixture).

## 6 — Gates

`make hygiene-check` — clean. `make lint-ci` — clean (0 errors) after the `@sa/brand` build fix
(s3); `@sa/narrative-author` and `apps/studio-web` both lint clean on the actual diff. `npm run
typecheck` — clean across all workspaces. `make test` — all green; `@sa/narrative-author`
212/212 (207 pre-existing + 5 new `registers-of-repo.test.ts`); full monorepo `make test` run
also green (music, studio, render-diagnostics, etc., no regressions). Order followed the spawn
prompt's flagged quirk: `npm run content:gen` before `make lint-ci`.

## 7 — carry_forward

- "The suggester's system prompt lists `registerUnion(cast, registersOf)` — the UNION of every
  cast member's declared registers — not a per-speaker list (`suggest.ts:207-211,368`). A real
  small local model (qwen3, ministral) reliably assigns a register belonging to the WRONG speaker
  when a stage direction's adjective semantically matches that register's tone (`\"skeptical\"` →
  quackster's `deadpan`; `\"calm\"` → quackster's `deadpan` again, even for profrod's line). The
  validator correctly rejects this (tested, frozen behavior, not touched) but a per-speaker
  register hint in the prompt would likely raise real-local-model first-pass success materially —
  a design improvement, not a bug fix, out of this round's scope but worth a future LS-lane look."
  (this-file s2; `packages/narrative-author/src/suggest.ts:207-211`)
- "A fresh git worktree needs `npm run build -w @sa/brand` (or the repo-wide `make build`) before
  `make lint-ci`/`npm run typecheck` succeed — `@sa/brand` is build-first (dist-pointing exports),
  unlike most of this monorepo's source-first packages, and a fresh worktree's `npm install` alone
  does not produce its `dist/`. This is a second instance of the gate-ordering-quirk class the
  spawning prompt already flagged for `npm run content:gen`; whichever stream/doc owns that
  worktree-provisioning checklist should fold this in too." (this-file s3)
- "`content/briefs/924-mas-gpt-one-inference.md` still has no corresponding
  `content/episodes/924-*.md` — a real, already-authored brief with the LS-11 generation step
  never completed for it. A legitimate, ready-to-pick-up next target for the real-model CLI,
  deliberately left untouched this round to keep this filing's fixture scope to one clean, newly
  authored 954 proof rather than mixing two provenance stories in one filing."
  (`content/briefs/924-mas-gpt-one-inference.md`; `git log --oneline -- packages/narrative-author/
  src/generate/cli.ts` shows `b3551ae6 LS-11a: CLI loads .env; MAS-GPT explainer brief` authored
  it without a matching episode ever landing)

## 8 — Status and what is NOT done

`status: SHIPPED` (not CLOSEOUT — the stream itself, not just this filing) — this round shipped a real fix, a real capability (the `--local`
flag), and a real rendered fixture, but the stream's larger HELD disposition from SOW-02/03 is
unchanged: gates 2 (scene-engine stage-able vocabulary) and 3 (MS-lane notation-narrator wiring)
remain unfired, per SOW-03's re-confirmation, and this round did not re-check them (no new
evidence either way — re-checking was not this round's task). The HUD-LS adapter SOW-03
recommended as the next big-ticket item still has not had its scoping pass. `restaufwand:` a
scoping pass for the HUD-LS thin adapter (classify-1-of-9 + extract bounded fields → frozen
`video:` frontmatter against `cc.DailyVideoSchema`, per SOW-03 s"Disposition" bullet 3); optionally,
running the now-fixed `--local` CLI against the still-episode-less `924-mas-gpt-one-inference`
brief; optionally, the per-speaker register-hint prompt improvement noted in `carry_forward` above.
`done_when:` a future round either (a) completes the HUD-LS scoping pass and starts that build, or
(b) re-checks gates 2/3 and finds one fired, or (c) explicitly re-affirms HELD with nothing new to
report.

## 9 — Not pushed, not merged

Per instruction: this branch (`feat/llmals-ls-11b-ollama-cli-fixture`, work-repo commit
`217db89b9ecb67801402e8f1571d4289e50f7529`, in the isolated worktree
`/Users/rodbot/code/zeroemployeeorg/ducktyper-llmals-ls`) is left for Master to push/merge. Not
pushed to any remote, not merged to `main`, by this seat.

llmals-ls-SOW-04-ollama-cli-fixture-shipped
