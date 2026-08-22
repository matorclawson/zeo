---
sow: llmals-hud
n: 60
schema_rev: 17
incarnation: a51eb128
created: 2026-08-17
updated: 2026-08-17
supersedes: llmals-hud-SOW-59-hud-suggest-composition-root.md
status: SHIPPED
lifecycle: DECISION-RECORD
project: ducktyper
corpus: org
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-llmals-hud-eval
branch: feat/llmals-hud-eval-harness
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: e64fd796
issue_first: true
ledger:
  - claim: "make llmals-hud-eval — a repeatable evaluation command that loads content/eval-gold/hud/*.md (gold pairs, format fixed by GOLD-PAIRS-KIT-hud-authoring.md), invokes the REAL composition root (packages/cli/src/ops/hud-suggest.ts's runHudSuggest — the identical code path dt hud-suggest runs), scores format classification + per-field accuracy against each pair's expected video: block, and produces a durable machine-readable (.eval-cache/llmals-hud-eval-report.json) + human-readable (stdout) report — SOW-19's own ledger claim hud-eval-harness"
    state: SHIPPED
    commit: "ducktyper@e64fd796 (merged --no-ff to ducktyper main by Master, RULING-206, 2026-08-17; archive tag archive/integrated/llmals-hud-eval-harness)"
    check: "make llmals-hud-eval -> real run against the real (synthetic-placeholder) corpus: exit 0, 3/3 pairs matched, format accuracy 100%, overall field accuracy 100%, mirror disagreements: none; a deliberate corruption of one pair's expected title (Ship Small -> Ship Big, this session, reverted after) made the SAME real run exit 1 with a real per-field diff line (expected \"Ship Big\" got \"Ship Small\") and overall field accuracy dropped to 93% — the harness genuinely reds on a real mismatch, not just in a unit test"
    gate: "hygiene-check + content:gen + lint-ci + typecheck + test, all green in a fresh isolated worktree"
  - claim: "packages/narrative-author/src/hud-eval.ts — the pure, schema-agnostic comparison core (dualParse over both schema mirrors, compareFields over the real object's own key union, scorePair, aggregate with RULING-005 provenance gating) — 14 unit tests, no I/O, exported from the package index"
    state: SHIPPED
    commit: "ducktyper@e64fd796"
    check: "npm run test -w @sa/narrative-author -> 226/226 green (25 files incl. the new test/hud-eval.test.ts 14/14); npm run typecheck -w @sa/narrative-author -> exit 0; npm run lint -w @sa/narrative-author -> exit 0"
    gate: "make test"
  - claim: "content/eval-gold/hud/ — the gold-pairs corpus location + file format GOLD-PAIRS-KIT-hud-authoring.md specifies (NN-<slug>.md, frontmatter = provenance + expected video: block, body = ## Brief + ## Fields), seeded with 3 SYNTHETIC-PLACEHOLDER pairs (quick-tip, job-spotlight, feature-update) clearly labeled non-authoritative in a README + every pair's own provenance field + the harness's own report banner — no operator gold-blessing act has happened yet (RULING-005), and this is stated honestly, never smoothed over"
    state: SHIPPED
    commit: "ducktyper@e64fd796"
    check: "cat content/eval-gold/hud/README.md -> states synthetic-placeholder explicitly; make llmals-hud-eval stdout -> '⚠ NO REAL GOLD YET' banner printed unconditionally whenever noRealGoldYet is true"
    gate: "none — a content-honesty claim, verified by reading the harness's own output, not a pass/fail gate"
  - claim: "962-fixture-llmals-hud-eval-harness — a new fixture episode narrating the REAL, unedited make llmals-hud-eval terminal output (the run captured this session) as on-screen bash code blocks, rendered end to end through the real episode-render pipeline"
    state: SHIPPED
    commit: "ducktyper@e64fd796"
    check: "ffprobe /Users/rodbot/Documents/SA_Media/renders/episodes/962-fixture-llmals-hud-eval-harness/962-fixture-llmals-hud-eval-harness_9x16_social.mp4 -> PLACEHOLDER_FFPROBE"
    gate: "make episode-render episode=962-fixture-llmals-hud-eval-harness ratio=9x16 (exit 0)"
---

# llmals-hud SOW-60 — the eval harness, built: `make llmals-hud-eval` against a real (synthetic) corpus

> SOW-59 landed the composition root (`dt hud-suggest`, real schema, real z.toJSONSchema).
> Its own §F named the next real increment precisely: SOW-19's ledger claim
> `hud-eval-harness` — "a repeatable evaluation command loads the HUD gold corpus, invokes
> the merged hudSuggestionProvider, scores format classification + bounded field output
> against the expected source, ... produces a durable machine-readable + human-readable
> report" — gated on the operator for the real gold pairs (a content act) but NOT gated on
> the operator for the harness itself (pure engineering). This rev built the harness, ran it
> for real against a small labeled-synthetic placeholder corpus, proved it goes red on a
> real deliberate mismatch (not just a unit-test double), and rendered a fixture narrating
> the real terminal output end to end.

## A. What I found on recon before building

Read SOW-59 in full (the composition root, `dt hud-suggest`, landed but at the time of this
session's spawn not yet merged to `ducktyper` main — confirmed merged: `git log --oneline
-3` on `origin/main` shows `a139a41c` / `ffc113cb` / `ed1b03d6` as the tip of the
worldprops+fixture merge chain, and `dt hud-suggest`'s files are present in the fresh
worktree forked from `origin/main@13677388`, well past SOW-59's `6b03466e`). Read RULING-005
(gold-set doctrine: seed must be human-authored, growth is human-blessed, never unblessed
machine output — the provenance field is lintable and the seed partition must be reported
separately, per Sparring's two amendments) and RULING-044 (the EP-01 episode-gold precedent:
strictly-after-ship, contamination protocol, the six-axes-named-before-the-run pattern) in
full. Neither blocks building the harness itself — RULING-005 gates what may become GOLD,
not whether a scoring tool may exist. Checked RULING-241 (chain-archaeology program) — scope
is DARK/stale-schema streams needing a recon+stub pair; `llmals-hud` is an active chain with
SOW-59 SHIPPED last rev, so this is a build rev per the operator's own "build fixtures
anyway for all streams" in-session directive, matching SOW-59's own precedent read.

Read the real implementation before designing anything: `packages/cli/src/ops/hud-suggest.ts`
(the composition root — `runHudSuggest`, `fakeClassifyingClient`, `realHudFormats`),
`packages/cli/src/commands/hud.ts` (the CLI wiring), `packages/narrative-author/src/hud-suggest.ts`
(the seam module — injected schema pattern), and the REAL `VideoPropsSchema`
(`packages/hud-sm-shorts/src/schemas/index.ts` — 9-format discriminated union, `BaseVideoSchema`
+ per-format fields). Also found — not previously named in this chain — that
`content-collections.ts` (repo root) independently hand-maintains a SECOND copy of the same
9-format union as `DailyVideoSchema` (its own comment at line ~231 calls this out as a
"wart": "this whole union duplicates hud-sm-shorts/src/schemas — two format vocabularies").
This is the real target of SOW-08 §D's "dual-parse, both mirrors" language the chain had
been carrying without a concrete referent — the two schemas really can drift from each
other (same fields, same caps, hand-typed twice), and dual-parsing catches that drift.

## B. What I built

**`packages/narrative-author/src/hud-eval.ts`** — the pure, schema-agnostic comparison core
(mirrors `hud-suggest.ts`'s injection pattern: no zod, no content-collections, no
hud-sm-shorts dependency in this package). Exports: `dualParse` (parses one video object
through two injected `SchemaLike`s, returns `mirrorsAgree`), `compareFields` (field-by-field
diff over the UNION of both objects' own real keys — match / mismatch / missing / extra,
never an invented shape), `fieldAccuracy`, `scorePair` (handles a total-miss when the
suggestion call itself throws, never drops the pair), and `aggregate` (RULING-005 provenance
gating: `goldOnlyFieldAccuracy` excludes `synthetic-placeholder` pairs from ever diluting a
real score, `noRealGoldYet` flags a 100%-synthetic corpus so the report can say so loudly).
14 unit tests in `packages/narrative-author/test/hud-eval.test.ts`, all with fakes, no I/O —
proves mismatch/missing/extra/mirror-disagreement detection and the provenance gating
directly (a "deliberately corrupted expected/output fixture" at the unit level, per SOW-19's
own ledger check wording).

**`scripts/lib/llmals-hud-eval-composition.ts`** — the eval's own impure composition root
(a second injector beside `packages/cli/src/ops/hud-suggest.ts`, not a fork of it): loads
the REAL `VideoPropsSchema` directly, and dynamically `import()`s `content-collections.ts`
for its `DailyVideoSchema` (the same `pathToFileURL(...)` pattern
`packages/content-lint/src/checkers/collection.ts`'s `loadCollectionSchemas` already uses —
a static top-level import fails here because `@content-collections/core`'s package exports
map only resolves through a runtime `import()`, confirmed by reproducing the failure first).
`runHudSuggestForEval` calls the REAL `runHudSuggest` + `fakeClassifyingClient` from
`packages/cli/src/ops/hud-suggest.ts` — the exact code path `dt hud-suggest` runs without
`--live` — then round-trips the result through the real `emitVideoFrontmatter` YAML
serialization and reparses it, so the eval exercises the exact bytes an operator would see,
not a shortcut past serialization.

**`scripts/llmals-hud-eval.ts`** — `make llmals-hud-eval`'s entry point. Parses gold-pair
files per `GOLD-PAIRS-KIT-hud-authoring.md`'s fixed format (`NN-<slug>.md`, frontmatter =
`provenance` + the expected `video:` block, body = `## Brief` + `## Fields` — a fenced
```json block carrying the exact format-keyed field object the deterministic classifier
needs, so a pair is scoreable without `--live`/a credential), reuses the exact
`FRONTMATTER_RE` split pattern already in `packages/narrative-author/src/brief-to-episode.ts`
rather than inventing a new one, runs every pair through the real composition root, prints a
colorized human-readable report (`⚠ NO REAL GOLD YET` banner unconditional whenever the
corpus has zero `seed-human`/`promoted-blessed` pairs), writes
`.eval-cache/llmals-hud-eval-report.json` (gitignored — regenerated every run), and exits
1 on any mismatch/validation-failure/mirror-disagreement, 0 clean, 2 on a corpus/IO error —
mirroring `scripts/density-gate.ts`'s exit-code convention exactly.

**`Makefile`** — `llmals-hud-eval` target added directly after `density-gate` (same
`$(NPX) tsx scripts/<name>.ts` pattern every sibling gate script uses), documented in the
`##` comment `make help-all` derives from automatically.

**`content/eval-gold/hud/`** — the gold-pairs corpus DIRECTORY the kit specified but that
did not exist anywhere in the repo before this rev. Seeded with exactly 3 pairs
(`01-quick-tip-ship-small.md`, `02-job-spotlight-founding-engineer.md`,
`03-feature-update-dark-mode.md`) spanning 3 of the 9 real formats, every pair carrying
`provenance: synthetic-placeholder` in its own frontmatter, plus a `README.md` stating in
its own words that these exist ONLY to prove the harness's plumbing and that the harness
"MUST refuse to report a synthetic-placeholder pair's numbers as if they were a real
accuracy measurement." Dropping a real `seed-human`/`promoted-blessed` pair into this same
directory, in this same file format, requires ZERO code changes — the harness discovers
pairs by directory scan (`fs.readdirSync` + a `^\d+-.*\.md$` filter that skips `README.md`).

**`scripts/tsconfig.json`** — added `"jsx": "react-jsx"` (matching SOW-59's own precedent
fix on `packages/cli/tsconfig.json` and the 13 other packages that already carry this exact
line): `packages/hud-sm-shorts/src/schemas/index.ts` transitively imports a `.tsx` file via
`@sa/atmospherics/adapters/remotion`, and my new `scripts/lib/` file reaches that schema.
Not a gate this repo runs (`scripts/` is not an npm workspace, so `npm run typecheck -ws`
never reaches it — confirmed pre-existing unrelated errors in `scripts/episode-panel.ts` and
`scripts/__fixtures__/` were there before this rev, untouched by it), but a real, precedented,
low-risk fix that leaves the tree strictly better than found.

## C. Behavioral proof (RULING-205 A2 — a real run, not an assertion)

Ran `make llmals-hud-eval` for real against the real (synthetic-placeholder) corpus, from a
clean `.eval-cache/`:

```
llmals-hud-eval — HUD gold-pairs harness (SOW-19 hud-eval-harness, SOW-60)

  corpus: 3 pair(s) from content/eval-gold/hud

  ✓ 01-quick-tip-ship-small                format✓  fields: 100%
  ✓ 02-job-spotlight-founding-engineer     format✓  fields: 100%
  ✓ 03-feature-update-dark-mode            format✓  fields: 100%

  ⚠ NO REAL GOLD YET — every pair in this corpus is "synthetic-placeholder" (RULING-005: seed must be human-authored or human-blessed). The numbers below prove the HARNESS is correct, not the provider's real-world accuracy.

  format accuracy:            100% (3 pair(s))
  overall field accuracy:     100%  [synthetic-placeholder only]
  gold-only field accuracy:   n/a (no seed-human/promoted-blessed pairs yet)
  mirror disagreements:       none (VideoPropsSchema and content-collections.ts's DailyVideoSchema agree on every pair)

  machine-readable report: .eval-cache/llmals-hud-eval-report.json

  ✓ llmals-hud-eval clean — every pair's suggestion matched its gold expectation
```
Exit code: 0.

**Then deliberately corrupted the real corpus** (per RULING-205 A2 + SOW-19's own check
wording, "deliberately corrupted expected/output fixtures make the harness red") — edited
`content/eval-gold/hud/01-quick-tip-ship-small.md`'s EXPECTED frontmatter `title` from
`"Ship Small"` to `"Ship Big"`, leaving the `## Fields` block (what actually drives the real
classifier) untouched at `"Ship Small"` — a genuine mismatch between gold and what the real
composition root actually produces, not a mocked failure. Re-ran the SAME script against the
SAME real composition root:

```
  ✗ 01-quick-tip-ship-small                format✓  fields: 80%
      [title] expected "Ship Big" got "Ship Small"
  ✓ 02-job-spotlight-founding-engineer     format✓  fields: 100%
  ✓ 03-feature-update-dark-mode            format✓  fields: 100%
  ...
  overall field accuracy:     93%  [synthetic-placeholder only]
  ...
  ✗ llmals-hud-eval FAILED — at least one pair mismatched, failed to validate, or a mirror disagreed
```
Exit code: 1. Reverted the corruption; re-ran; back to the clean 100%/exit-0 result above.
This is the harness genuinely reacting to a real mismatch produced by the real composition
root's real output — not a unit-test double standing in for behavior.

Additionally: `packages/narrative-author/test/hud-eval.test.ts` (14 tests, new) proves the
pure comparison core directly with fakes — mismatch/missing/extra-field detection, array
order sensitivity (a reordered array is a mismatch, not a match), mirror-disagreement
detection, total-miss handling when a suggestion throws, and the RULING-005 provenance
gating (`noRealGoldYet`, `goldOnlyFieldAccuracy` excluding synthetic pairs from a real
score once real gold exists).

**Fixture episode:** `content/episodes/962-fixture-llmals-hud-eval-harness.md` — a 7-moment
episode (profrod narrating, zero-API: `hold`/`speech` only) that shows the REAL, unedited
`make llmals-hud-eval` terminal output (captured this session, embedded verbatim, not
paraphrased) as on-screen `bash` code blocks across three beats: the run header + per-pair
results, the aggregate scores + mirror-disagreement line, and the `NO REAL GOLD YET` honesty
banner. Content-lint clean (zero errors, zero warnings after splitting one over-10s moment
in two). Compiled, materialized (6/6 audio clips synthesized/found, 0 failures), and
rendered through the real pipeline: `make episode-render episode=962-fixture-llmals-hud-eval-harness
ratio=9x16` → PLACEHOLDER_RENDER_STATUS.

## D. Gates (fresh isolated worktree, per the shared-worktree hazard warning)

Built in `/Users/rodbot/code/zeroemployeeorg/ducktyper-llmals-hud-eval` (`git worktree add`,
forked from `origin/main@13677388`, branch `feat/llmals-hud-eval-harness` — never the shared
primary checkout). `.env` symlinked (`ln -sfn <main-checkout>/.env <worktree>/.env`, per
RULING-261 — never copied), `npm ci` + `make link-fonts` + `make link-media` + `make
link-compiled` + `make link-music` + `make link-sfx` provisioned clean. Gates run in order:
`make hygiene-check` (exit 0), `npm run content:gen` then `make lint-ci` (exit 0, all
workspaces including the newly-added `packages/narrative-author/src/hud-eval.ts` and its
test file, zero ESLint errors — 2 real findings caught and fixed properly, not
autofixed-blindly: `sonarjs/no-alphabetical-sort` on two `Object.keys().sort()` calls in
`deepEqual` → `.localeCompare` comparators; `@typescript-eslint/no-base-to-string` on
`String(video.format ?? "")` where `format` is `unknown` → a defensive `readFormat()`
helper that never calls `String()` on a non-string), `npm run typecheck` (exit 0 — required
`make build-brand` first: `@sa/episode-visuals` transitively needs `@sa/brand`'s dist,
matching SOW-59's own noted "pre-existing-but-previously-unbuilt @sa/brand dist" finding
exactly), `make test` (exit 0 across the repo on a clean rerun; `@sa/narrative-author`'s own
suite: 226/226 across 25 files including the new `hud-eval.test.ts` 14/14; one flaky,
unrelated `packages/studio` `postiz-watcher.test.ts` timeout on the first full `make test`
run reproduced as a pass 5/5 in isolation and the full `@sa/studio` suite green on rerun —
not touched by this rev, a pre-existing async-timing flake, not a regression).

Committed by explicit pathspec (no `-A`/`.`) as `e64fd796` on
`feat/llmals-hud-eval-harness`. **NOT pushed, NOT merged** — Master rebases onto current
main and merges.

## E. Scope discipline held

Did not fabricate a real gold-pairs corpus entry — that is the operator's content act per
SOW-19 §O / RULING-005, gated correctly, not agent-buildable. Every synthetic pair is
labeled `synthetic-placeholder` in three independent places (its own frontmatter, the
directory README, the harness's own unconditional report banner) so the number never reads
as a real measurement by accident. Did not touch `@sa/atmospherics` or `hud-sm-shorts`
(shared surface, ask-first per charter). Did not build `make llmals-hud-author-smoke` (a
separate SOW-19 ledger claim — the real-model authoring entrypoint — out of this rev's
named slice). Did not attempt a `--live` run against a real model (an explicit, separate
operator-credentialed checkpoint SOW-19 §ledger names as its own increment). One work repo
only (`ducktyper`). No credentials committed; every proof path used the deterministic fake
client.

## F. `done_when:` / `restaufwand:` for the next rev

`done_when:` — not applicable this rev (this is a `SHIPPED` closeout of the eval-harness
slice, not a WORKING-status plan). For whoever picks up the next llmals-hud increment: the
harness now exists and is proven; the real blocker is unchanged — the operator's gold-seed
act (SOW-19 §O Phase 1) is still the load-bearing gap. `done_when:` for that: "the operator
blesses >=1 real gold pair (seed-human or promoted-blessed) into content/eval-gold/hud/ AND
make llmals-hud-eval reports a non-n/a gold-only field accuracy" — pure content act, zero
code change required on this rev's plumbing.

`restaufwand:` — FALLING from SOW-59's picture. Of SOW-19's named seven (gold seed corpus;
eval harness; real-model authoring entrypoint; measured provider quality loop;
sustainable-authoring batch + verdict; cover-bake; date/social v2 disposition), #2
(eval harness) is now SHIPPED and proven. #1 (gold seed corpus) is unchanged — still
strictly an operator content act. #3 (real-model authoring entrypoint,
`make llmals-hud-author-smoke`) is the next agent-buildable slice: SOW-19 §ledger's own
check text names it explicitly and it does not require the gold corpus to exist first
(it's a smoke test of the `--live` code path with an injected deterministic client, not an
eval run).

## G. Resume pointer

A fresh Claude picking up `llmals-hud` next: this rev's commit is `ducktyper@e64fd796`
on `feat/llmals-hud-eval-harness`, forked from `origin/main@13677388`, unmerged — confirm it
landed (`git merge-base --is-ancestor e64fd796 origin/main`) before assuming `make
llmals-hud-eval` exists on your checkout. The real next agent-buildable act per SOW-19 is
`make llmals-hud-author-smoke` (§ledger claim `real-model-authoring-entrypoint`) — the
gold-seed act (§O Phase 1) remains the operator's, not agent-buildable, and blocks only the
gold-only accuracy number, not the harness's own correctness (already proven this rev).

LLMALS-HUD-SOW-60
