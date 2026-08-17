---
sow: llmals-hud
n: 59
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: llmals-hud-SOW-58-archaeology-recon.md
status: SHIPPED
lifecycle: DECISION-RECORD
project: ducktyper
corpus: org
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-llmals-hud
branch: feat/llmals-hud-cli-composition-root
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 6b03466e
issue_first: true
ledger:
  - claim: "dt hud-suggest — the composition root packages/narrative-author/src/hud-suggest.ts's own header comment named as missing, wired to the REAL frozen 9-format VideoPropsSchema (not the injected fake the seam module's own unit test uses)"
    state: SHIPPED
    commit: "ducktyper@6b03466e (feat/llmals-hud-cli-composition-root, forked from origin/main@a6abb306; NOT yet merged — Master merges + rebases)"
    check: "npm run test -w @ducktyper/cli → tests/hud-suggest.test.ts 5/5 green, real VideoPropsSchema + real z.toJSONSchema, FakeLlmClient (no network); npm run test -w @sa/narrative-author → 207/207 green (incl. the pre-existing fake-schema hud-suggest.test.ts, unbroken); node packages/cli/bin/dt.mjs hud-suggest --formats → real 9-format vocabulary; node packages/cli/bin/dt.mjs hud-suggest --text=... --fields=... → real, validated video: yaml on stdout"
    gate: "hygiene-check + lint-ci (post content:gen) + typecheck + test, all green in a fresh isolated worktree"
  - claim: "954-fixture-llmals-hud-suggest-composition — a new fixture episode narrating two REAL, unedited dt hud-suggest outputs (quick-tip, job-spotlight) as on-screen yaml code blocks, rendered end to end through the real episode-render pipeline"
    state: SHIPPED
    commit: "ducktyper@6b03466e"
    check: "ffprobe /Users/rodbot/Documents/SA_Media/renders/episodes/954-fixture-llmals-hud-suggest-composition/954-fixture-llmals-hud-suggest-composition_9x16_social.mp4 → codec_name=h264, width=1080, height=1920, codec_name=aac, duration=66.752000, size=23508811 (md5 fbb291078cd0c89beb9226198d6b2546)"
    gate: "make episode-render episode=954-fixture-llmals-hud-suggest-composition ratio=9x16 (exit 0)"
---

# llmals-hud SOW-59 — the composition root, built: `dt hud-suggest` against the real schema

> The chain-archaeology RECON (SOW-58, 2026-08-16) confirmed the true chain tail (SOW-19,
> the operator-dropped completion-phase design memo) still treats the HUD instance as
> engineering-incomplete, and separately confirmed `hudSuggestionProvider` existed only
> against an injected fake schema. This rev did the first live BOOT + recon this chain has
> had since SOW-19 was filed, found the composition root genuinely absent from the live
> ducktyper repo, built it, proved it behaviourally against the real schema, and rendered a
> fixture episode narrating its real output end to end. Per RULING-241 s3, this is a build
> rev, not another archaeology pass — the recon phase closed with SOW-58; this is the "does
> the operator's directive to build fixtures anyway" instruction acted on for this stream.

## A. What I found on live recon (confirming/updating SOW-58's picture)

Read SOW-55 (charter), SOW-56/57 (E2 port, a different — already-shipped — capability),
SOW-58 (archaeology RECON), and the true chain tail ("LLMaLS-HUD SOW-19 — completion
phase") in full. SOW-58's own finding stands: the tool's `--locate` "latest" is a max-`n:`
artifact of the schema migration, not the true supersedes-chain tail; SOW-19 is the real
tail and names Phase 2 (an eval harness) as the next big-ticket item, gated behind Phase 1
(an operator gold-seed act) — both out of a single agent session's authority (the gold
corpus requires human-blessed content; the eval harness is a larger infra commitment).

But live-repo recon (this rev, fresh `Explore` pass against `ducktyper@a6abb306`) found a
**smaller, concrete, previously-unbuilt gap** that SOW-19's own text also names directly
and that no eval harness or gold corpus is a prerequisite for:
`packages/narrative-author/src/hud-suggest.ts`'s own header comment states plainly —
*"The composition root (a tsx entry, like `@sa/lint-moments`' bin) that loads
`cc.DailyVideoSchema` and passes `z.toJSONSchema`) doesn't exist yet."* Verified:
`hudSuggestionProvider`/`suggestHudFrontmatter` were built and unit-tested
(`packages/narrative-author/test/hud-suggest.test.ts`) but only against a **hand-rolled
fake schema** — no file anywhere in the repo invoked them against the real, frozen
`VideoPropsSchema` (`packages/hud-sm-shorts/src/schemas/index.ts`, the 9-arm discriminated
union content-collections re-exports as `DailyVideoSchema`). No gold-pairs corpus and no
eval harness exist either (confirmed absent, matching SOW-58 §E.4) — those remain open,
correctly gated behind an operator content act per SOW-19 itself, and are **not** what
this rev builds.

This is the smallest real, previously-unbuilt slice the chain's own text names: wire the
existing, tested seam to the existing, frozen real schema, for the first time.

## B. What shipped

**`dt hud-suggest`** — a new CLI command (`packages/cli/src/commands/hud.ts`) backed by a
new composition-root module (`packages/cli/src/ops/hud-suggest.ts`) that injects the REAL
`VideoPropsSchema` + REAL `z.toJSONSchema` into `hudSuggestionProvider`, mirroring
`packages/narrative-author/src/generate/cli.ts` (the episode instance's own composition
root) in shape. Default LLM is `FakeLlmClient` with a classify-shaped responder
(deterministic, no network, no credential — safe as the default per doctrine: real-model
use is an explicit operator checkpoint, never silent); `--live` switches to
`NebiusLlmClient`. `--formats` prints the real 9-format vocabulary, derived at runtime
from the schema (never hand-mirrored, matching `deriveVocab`'s own discipline).

`hudSuggestionProvider`/`suggestHudFrontmatter`/`emitVideoFrontmatter`/`deriveVocab` are
now re-exported from `@sa/narrative-author`'s public index — they existed in the package
but were never on its public surface either, a second small piece of the same gap.

**Behavioral proof (RULING-205 A2 — an experiment, not a diff):**
`packages/cli/tests/hud-suggest.test.ts` (5 tests, new) runs the composition root against
the REAL schema — derives all 9 real format names, round-trips a `quick-tip` and a
`job-spotlight` through real validation (including their actual field shapes: `category` +
`explanation[]` for quick-tip, `responsibilities[]`/`requirements[]` for job-spotlight —
found by running the fake classifier against the real schema and reading the ZodError it
threw, not by reading the schema source first), and proves the validator is the real gate
(a field over its real cap throws; an out-of-vocabulary format throws). A real CLI
invocation (`node packages/cli/bin/dt.mjs hud-suggest --text=... --fields=...`) produced
real, unedited stdout — embedded verbatim in the fixture below, not paraphrased.

**Fixture episode:** `content/episodes/954-fixture-llmals-hud-suggest-composition.md` — a
6-moment episode (profrod narrating, zero-API: `hold`/`speech` only, no code-narration LLM
calls) that shows the two real `dt hud-suggest` outputs as on-screen `yaml` code blocks
(the `codeBlock` moment field, manual-anchor path — `lang: yaml`, `mode: annotated`,
`narrations` pinned to spoken words). Content-lint clean; compiled, materialized, and
rendered through the real pipeline: `make episode-render
episode=954-fixture-llmals-hud-suggest-composition ratio=9x16` → exit 0 →
`/Users/rodbot/Documents/SA_Media/renders/episodes/954-fixture-llmals-hud-suggest-composition/954-fixture-llmals-hud-suggest-composition_9x16_social.mp4`,
confirmed via `ffprobe`: h264/aac, 1080×1920, 66.75s, 23.5MB.

This fixture demonstrates the AUTHORING step only (prose → frozen `video:` source, per the
pinned doctrine seam: LLM → frozen source a human accepts, never → IR). It does not render
the resulting HUD video itself — that is a separate, already-proven capability
(`953-fixture-hud-job-spotlight-embed` proves the `hud-sm-shorts` render path end to end;
this fixture and that one are deliberately independent, non-overlapping proofs of two
different halves of the pipeline).

## C. A small necessary side-fix, named honestly

`packages/hud-sm-shorts/src/schemas/index.ts` (a plain zod schema file) transitively
imports `LIVING_BACKGROUND_VARIANTS` through `@sa/atmospherics/adapters/remotion.tsx` (a
React/Remotion file) rather than through the plain constant's actual home
(`@sa/atmospherics/src/dispatch.ts`, no JSX) — `@sa/atmospherics`'s package has no
JSX-free export path for that constant. This is upstream, shared-surface layering outside
`llmals-hud`'s scope fence (the charter: "you build the HUD instance, not shared
surfaces"), so I did not touch `@sa/atmospherics` or `hud-sm-shorts`. I worked around it
locally: `packages/cli/tsconfig.json` gained `"jsx": "react-jsx"` (11 other packages in the
repo already carry this exact line for the same reason) so `tsc` can typecheck the
transitively-reached `.tsx` file. **Flagging, not building:** a cleaner fix would export
the pure constant from `@sa/atmospherics`'s non-JSX surface so downstream schema-only
consumers never need `jsx` config at all — routed here as a finding for whoever next
touches `@sa/atmospherics` or `hud-sm-shorts`, not self-authorized.

## D. Gates (fresh isolated worktree, per the shared-worktree hazard warning)

Built in `/Users/rodbot/code/zeroemployeeorg/ducktyper-llmals-hud` (`git worktree add`,
forked from `origin/main@a6abb306`, branch `feat/llmals-hud-cli-composition-root` — never
the shared primary checkout). `npm ci` + `make link-fonts` + `make link-media` provisioned
clean. All four gates green in this worktree, in order: `make hygiene-check` (exit 0),
`npm run content:gen` then `make lint-ci` (exit 0, all 30+ packages, zero ESLint errors),
`npm run typecheck` (exit 0, all packages including the newly-JSX-enabled `@ducktyper/cli`
and the pre-existing-but-previously-unbuilt `@sa/brand` dist), `make test` (exit 0; my two
new/touched test files: `packages/cli/tests/hud-suggest.test.ts` 5/5,
`packages/narrative-author/test/hud-suggest.test.ts` unbroken at 8/8; full suite green
elsewhere too — the "fail"-looking lines in the log are other packages' own passing
negative-path assertions, not failures). Re-ran the `@ducktyper/cli` and
`@sa/narrative-author` test files a second time post-commit (post lint-staged's
`eslint --fix` + `prettier --write` pass) to confirm the pre-commit hook's own edits didn't
regress anything — still green.

Committed by explicit pathspec (`git add <15 named paths>`, no `-A`/`.`) as `6b03466e` on
`feat/llmals-hud-cli-composition-root`. **NOT pushed, NOT merged** — Master rebases onto
current main (which has moved significantly this session, per the spawn brief) and merges.

## E. Scope discipline held

Did not touch `@sa/atmospherics` or `hud-sm-shorts` (shared surface, ask-first per charter
§"Scope fences" — flagged in §C instead). Did not build the gold-pairs corpus or an eval
harness (SOW-19's own Phase 1/2 — an operator content act + larger infra, correctly gated,
not a single-session build). Did not touch the source-layer linter JOIN (explicitly
EDITORIAL-DESIGN's join deliverable per the charter, §75-78). Did not render the downstream
`hud-sm-shorts` HUD video itself (a separate, already-proven capability — see §B). One work
repo only (`ducktyper`). No credentials committed; the fixture's proof path never invoked
`--live`/`NebiusLlmClient`.

## F. `done_when:` / `restaufwand:` for the next rev

`done_when:` — not applicable this rev (this is a `SHIPPED` closeout of the composition-
root slice, not a WORKING-status plan). For whoever picks up the next llmals-hud
increment: `done_when: "the operator blesses a first real gold-pairs corpus entry AND
make llmals-hud-eval exists and reports per-field accuracy on it"` is the next real
increment SOW-19 itself names (its Phase 1 → Phase 2), gated on the operator's content act.

`restaufwand:` — FALLING from SOW-58's picture: the composition-root gap named in both the
charter (2026-07-11) and the seam module's own header comment for five weeks is now closed
and proven; what remains (gold corpus, eval harness, cover-bake, whole-post v2) is
unchanged in scope but is now clearly gated on an operator act or a separate charter, not
on unstaffed engineering.

## G. Resume pointer

A fresh Claude picking up `llmals-hud` next: this rev's commit is `ducktyper@6b03466e` on
`feat/llmals-hud-cli-composition-root`, forked from `origin/main@a6abb306`, unmerged —
confirm it landed (`git merge-base --is-ancestor 6b03466e origin/main`) before assuming
`dt hud-suggest` exists on your checkout. The real next act per SOW-19 is the operator gold-
seed act (Phase 1) — not agent-buildable — then the eval harness (Phase 2), which now has
a real composition root to eval against instead of needing to build one first.

LLMALS-HUD-SOW-59
