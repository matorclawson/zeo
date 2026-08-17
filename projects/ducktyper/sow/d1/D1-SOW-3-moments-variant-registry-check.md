---
sow: d1
rev: c
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 2
status: SHIPPED
lifecycle: DECISION-RECORD
project: ducktyper
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-d1-variant-lint
branch: feat/d1-moments-variant-lint
last_host: matormini-01.local
last_head_sow_repo: 30a7f6346ce38e2932e9c10a2a6c88a0d290816b
last_head_work_repo: d74fc3ea21298c6aaedeb011e52f25b11df1a8e0
issue_first: true
ledger:
  - claim: content-lint-z030-catches-unknown-character-variant-that-compiler-shape-check-misses
    state: SHIPPED
    commit: d6db6852ab1ec67ea6b407b50398349576175d8d
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-d1-variant-lint/packages/content-lint && npx vitest run -> 14 tests passed (14), including the 3 new Z030 cases (rejects unknown variant located+suggestioned; accepts real variant no false positive; levenshtein near-miss suggestion). Full workspace: make lint-ci clean, npm run typecheck clean (after build-brand/content-gen producers on the fresh worktree), make test 0 failures across the whole repo (verified via full-log grep, not a tail sample)."
    gate: "make hygiene-check && make lint-ci && npm run typecheck && make test"
  - claim: pre-fix-behavior-confirmed-live-unknown-variant-compiles-clean-and-silently-substitutes-default-pose-at-render
    state: FINDING
    commit: self
    check: "Reproduced before writing any fix: a moment authoring characters:[{id: profrod, variant: nonexistent-variant-xyz}] compiled through the real episode-compiler (make episode-compile) with 'Compiled successfully — no diagnostics', then rendered through the real episode-render path to a frame showing ProfRod in the DEFAULT pose (casual red sweater), not the fabricated pose and not a blank/crashed render. Frame captured and inspected directly (Read tool, visual verdict) before cleanup; probe files not committed (a file that intentionally fails content-lint's own gate cannot land per the repo's pre-commit hook)."
    gate: "make episode-compile && make episode-materialize && make episode-render (probe, not committed)"
  - claim: fixture-episode-953-renders-real-mp4-proving-registry-check-accepts-genuine-variants
    state: SHIPPED
    commit: d74fc3ea21298c6aaedeb011e52f25b11df1a8e0
    check: "make episode-compile episode=953-fixture-known-variant-registry-check -> 'Compiled successfully — no diagnostics'; make episode-materialize -> zero API calls (hold audio only); make episode-render -> real mp4 at /Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-known-variant-registry-check/953-fixture-known-variant-registry-check_9x16_social.mp4 (3.7MB, ffprobe confirms ISO Media MP4, duration 10.048s). Frames extracted at t=1.0s (default pose, casual sweater) and t=4.0s/t=6.0s (pointing/thumbs-up poses, business suit) — visually distinct poses confirmed by direct inspection, proving Z030's registry does not reject or corrupt real variants."
    gate: "make episode-compile && make episode-materialize && make episode-render"
  - claim: episode-compiler-levenshtein-subpath-export-is-additive-non-breaking
    state: SHIPPED
    commit: d6db6852ab1ec67ea6b407b50398349576175d8d
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-d1-variant-lint/packages/episode-compiler && npx vitest run -> 117 tests passed (12 test files, includes tests/unit/levenshtein.test.ts, 8 tests, unaffected); npx tsc -p tsconfig.json --noEmit -> clean"
    gate: "npx vitest run && npx tsc -p tsconfig.json --noEmit (package-scoped)"
---

# D1-SOW-3 — moments-markdown variant-registry check (Z030): a new, unbuilt, provable capability in D1's authoring-tooling scope

## A. Why this SOW exists, and why it is NOT a resumption of the shelved D1-C/Postiz charter

D1-SOW-2 (archaeology recon, `lifecycle: RECON`, filed 2026-08-16) surfaced several
dropped threads from the pre-schema `D1-authoring-tooling` chain. The most substantial —
**the "D1-C owed interface contract"** (a Postiz scheduler surface D2's chain charters
to D1, never once acknowledged in D1's own 9-file chain) — is **explicitly RULED
SHELVED**, not resumable as-is: `RULING-112` §3
(`projects/ducktyper/ruling/RULING-112-d2-was-reseated-not-abandoned.md`) reads the
`packages/studio/src/postiz/` contracts (schema/validate/idempotency/completeness — all
present, confirmed again this session, `npm test -w packages/studio` → 88 tests green
including 33 postiz-specific tests) and rules: *"The chokidar watcher wrapper and the
`PostizScheduler` port + stub were never built by either stream... If the watcher is
wanted, it is a new charter, not a resumption of this one... A charter is not a queue; a
design nobody built in thirty days is a hypothesis about what was wanted, not a debt."*
I read this ruling in full before choosing what to build and picked a **different,
non-forbidden slice of D1's actual scope** (authoring tooling — the moments-markdown
SKILL + content-lint, D1's original charter, not the shelved D1-C interface) — the same
move RULING-271 forced on T-6's stream when its original target was ruled out.

**D1's own chain is otherwise closed clean.** `D1-authoring-tooling-Rev8.md` §8.3: `DONE`.
`D1-SOW-1` (schema-visibility closeout, 2026-08-07): `CLOSEOUT`, verified the merge
`a7f1cb4d` resolves and sits on trunk. `D1-SOW-2` (this chain's most recent prior filing,
2026-08-16): `FINDING`, `lifecycle: RECON` — pure archaeology, no engineering claim, no
status change to D1 itself (explicitly: *"D1 remains status CLOSEOUT per D1-SOW-1,
unchanged by this filing"*). **This SOW is the first engineering work in D1's chain since
Rev8/SOW-1 closed it out.**

## B. What I found: a real, live, unbuilt gap in D1's own domain

D1's charter is authoring tooling for moment-format content — the moments-markdown SKILL
(`docs/authoring/moments-markdown-SKILL.md`) and lint-moments (now `@sa/content-lint`,
which `packages/lint-moments` is a thin alias into, per its own header comment and
`RULING-085` §4: *"extend `@sa/lint-moments`, never mint a fresh linter"* — I extended
`content-lint`, the package `lint-moments` itself now delegates to, not a fresh tool).

D1's original chain's `content-lint --kind=daily` (daily-posts) is mature and well-tested.
Its `--kind=moments` (`content/episodes/*.md`) checker (`packages/content-lint/src/
checkers/moments.ts`) delegates wholesale to `@sa/episode-compiler`'s `lintProtocol`
(stages 1-3) — also mature, with a real E0NN/W0NN diagnostic catalog. But one thing was
never checked, anywhere, by design:

**`characters[].variant` is only checked for SHAPE, never against the real asset
registry.** `packages/episode-compiler/src/stages/03-cross-validate.ts`'s
`isLikelyKnownVariant` is a bare regex (`^[a-z][a-z0-9-]*$`) with its own comment:
*"Permissive — let asset-resolution errors fire if a referenced sprite is missing on
disk."* No such asset-resolution check exists downstream. I proved this live, before
writing any fix (see ledger claim 2): a fixture authoring `variant: nonexistent-variant-
xyz` on profrod compiled clean through the real compiler and rendered through the real
episode-render path (`CharacterAdapter` → `resolveCharacterAsset`, `packages/comic-
primitives/src/assetRegistry.ts`) as a **silent substitution of the "default" pose** —
`resolveAsset`'s own fallback chain (`ASSETS[id]?.[variant] ?? ASSETS[id]?.["default"] ??
""`) swallows the unknown key with zero warning. The render looks completely normal, so
an author's (or an LLM's) typo'd/invented pose name is silently discarded and nobody
would ever notice. This is the exact "green gate, subtly-wrong render" failure class
`moments-markdown-SKILL.md` already solves for daily-posts' silent-unknown-`video.*`-key
trap (D1's own Rider A, `D1-authoring-tooling-Rev2.md` §2) — until this SOW, unsolved for
episode moments' `characters[].variant`.

I confirmed by direct code read that this is NOT the "D1-C" shelved territory — it is
entirely inside `packages/content-lint` + `packages/episode-compiler` +
`packages/assets`, has nothing to do with Postiz/scheduling/D2, and no standing ruling
touches it (grepped `projects/ducktyper/ruling/` for `format-vocabulary`, `lint-moments`,
`moments-markdown`, `content-collections`, `projectService` — the only hits are
unrelated).

## C. What I built (commits on `feat/d1-moments-variant-lint`, base `main@08230ca7`)

**`d6db6852`** — the check itself:
- `packages/content-lint/src/checkers/variantRegistry.ts` — real per-character variant
  lookup. Imports ONLY the pure, zero-asset-import `PROFROD_POSES` +
  `PROFROD_DIRECTIONAL_KEYS` const arrays from `@sa/assets/characters/ProfRodTypes.ts`
  (proven to resolve under plain `tsx`, no bundler). **Deliberately does NOT** import
  `@sa/comic-primitives`'s `assetRegistry.ts` or `@sa/assets`'s render registries — I
  probed this first and it throws `ERR_UNKNOWN_FILE_EXTENSION` on `.svg` under tsx/node
  (a CLI has no bundler asset-loader); reproduced live before choosing the pure-types
  path. **Honest coverage, not overclaimed:** profrod only — `mator`/`quackster` are
  type-only files by design (`MatorTypes.ts`/`QuacksterTypes.ts`, "Pure type-only file.
  No runtime exports."), no runtime array exists to check against without someone who
  owns `@sa/assets` adding one. Those two keep today's shape-only behavior, unchanged.
- `packages/content-lint/src/checkers/momentCharacters.ts` — minimal, self-contained YAML
  extraction of `characters[].variant` + line number. Deliberately does NOT reach into
  `episode-compiler`'s own (unexported) `01-parse.ts`/`source-lines.ts` — same foreign-
  code-boundary discipline D1's own build-step-1 gate (`Rev2` §3) established. Line
  precision matches the compiler's own documented limitation (`Rev5` §L.1: block-level,
  not field-perfect).
- `packages/content-lint/src/checkers/moments.ts` — wires the check in additively, after
  `lintProtocol`'s own diagnostics, gated on the file having parsed far enough to expose a
  slug (so a genuinely broken file's own E001-E004 own the report, not a redundant/
  misleading re-parse).
- `packages/episode-compiler/package.json` — new `"./levenshtein"` subpath export
  (matching the existing `"./errors"`/`"./debug-summary"` pattern) so content-lint reuses
  the compiler's real `suggest()` primitive instead of duplicating the algorithm — the
  same "REUSE the same primitive" move D1's original `lint-moments` made for daily-posts.
- `docs/CONTENT_LINT.md` — documents the new `Z030 unknown-character-variant` code (a
  content-lint-layer code, `Z0NN` namespace, not the compiler's `E*`/`W*`/`L*` catalog)
  and explains why it lives here and not in `episode-compiler` (respects the compiler's
  own stated purity boundary — "free of any `@sa/assets` dependency" — content-lint is a
  different package, same precedent as D1's original Rider A).
- Tests: 3 new cases in `packages/content-lint/tests/content-lint.test.ts` + 2 new
  fixtures (`known-variant-moments.md`, `unknown-variant-moments.md`).

**`e550a32f`** — the fixture episode:
- `content/episodes/953-fixture-known-variant-registry-check.md` — three beats, three
  real profrod variants (`default`, `pointing`, `thumbs-up`), all `hold` audio (zero-API,
  deterministic). Compiled, materialized, rendered clean end-to-end.

**`d74fc3ea`** — `.episode-cache/` artifacts for 953 (repo convention: tracked, per the
operator directive `.gitignore` comment, "valid_to 2026-07-23... compiled episode
artifacts are TRACKED" — matched against the existing `926-fixture-rope-jump-animation`
pattern before committing).

## D. Behavioral proof (RULING-205 A2 — an experiment, not a diff)

1. **Before the fix, live, byte-verified** (not inferred from code reading): authored
   `variant: nonexistent-variant-xyz` on profrod in a throwaway probe episode, ran it
   through the REAL pipeline —
   `make episode-compile` → `"Compiled successfully — no diagnostics."`
   `make episode-materialize` → clean, zero API cost.
   `make episode-render` → real mp4, frame extracted and read directly: **ProfRod
   rendered in the "default" pose** (casual red sweater with "Rod" text) — not the
   fabricated pose (which doesn't exist), not blank, not crashed. A completely normal-
   looking render silently carrying the wrong character pose. The probe file was deleted
   after capture (not committed — a file that intentionally fails content-lint's own gate
   cannot land per the repo's own pre-commit hook, confirmed when the real fixture's
   commit ran `dt content-lint --no-tips` / `--kind=ir` as part of `lint-staged`).

2. **After the fix**: `npx tsx packages/content-lint/src/cli.ts` against the same
   malformed content →
   `error Z030 unknown-character-variant: ... variant "nonexistent-variant-xyz", which is
   not in its asset registry.` — located to the exact source line, `Fix:` and `See:`
   populated, exit 1. Against a near-miss typo (`pointng`) → `Did you mean: pointing or
   poking?` (real levenshtein, not a hand-list). Against a real variant (`default`) →
   exit 0, clean.

3. **The committed fixture** (953) proves the converse — the registry does not reject or
   corrupt legitimate content: `make episode-compile/materialize/render` all clean, real
   mp4 landed, three frames extracted at different timestamps show visually distinct
   poses (default: casual sweater; pointing/thumbs-up: business suit, briefcase) —
   confirming Z030's registry (`PROFROD_POSES`) is the genuine source of truth.

## E. Gates (all run on the actual committed tree, not a pre-commit snapshot)

- `make hygiene-check` → `✓ hygiene OK`
- `make lint-ci` → clean, all workspaces, zero errors (full log captured, not a tail
  sample — grepped for `error`/`Error`/`✖` across the entire run, zero hits)
- `npm run typecheck` → clean across all workspaces. **One fresh-worktree caveat,
  resolved and documented, not hidden:** on first run, `@sa/episode-visuals` and
  `@sa/image` failed with `TS2307` (`@sa/brand`, `content-collections` module not found)
  — the exact "unbuilt generated types on a fresh worktree" condition
  `D1-authoring-tooling-Rev3/Rev4` documented extensively. Confirmed foreign (same
  packages pass clean on the main worktree, which has pre-built `packages/brand/dist/`).
  Ran `make build-brand` + `make content-gen` (the producers) once, per D1's own Rev3
  E-a remedy — resolved cleanly, zero remaining errors. Unlike Rev3/4's story, this
  resolved on the FIRST try (F-a, the projectService lint-infra condition D1's chain
  fought for 4 revisions, appears to have been fixed by someone else since — `make
  lint-ci` is fully clean now, no projectService red anywhere).
- `make test` → full workspace, captured to a controlled log (the `run_in_background`
  tool's own tail-only capture lost early output once, so I re-ran with `>` redirect to
  be certain) — zero `FAIL`/`✗`/non-zero `failed (` counts anywhere in 689 lines covering
  every workspace. The only "failed" string hits are inside an intentional fault-
  injection test's own log lines (`"explain pass failed (explain boom)"` — a deliberate
  degradation-path test, not a real failure).
- `packages/content-lint`: 14/14 tests green (11 pre-existing + 3 new).
- `packages/episode-compiler`: 117/117 tests green (levenshtein subpath export change
  verified non-breaking).
- `packages/studio`: 88/88 tests green, including the postiz contracts (confirms
  RULING-112's read of that package still holds — the shelved contracts are intact,
  untouched by this SOW).

## F. What this SOW does NOT do, named plainly

- Does not resume, extend, or build any part of the D1-C/Postiz scheduler/watcher —
  `RULING-112` §3 shelves that explicitly; I read it before choosing scope.
- Does not touch `mator`/`quackster` variant validation — no real runtime registry exists
  for them to check against without a decision by whoever owns `@sa/assets` (a decision
  outside this stream's circle of control, named not silently worked around).
- Does not touch `episode-compiler`'s own cross-validate stage or its stated purity
  boundary (no `@sa/assets` import added to the compiler) — the check lives one layer up,
  in content-lint, on purpose.
- Does not resolve the D1-SOW-2 archaeology's other open threads (R1 module-extraction
  seam-cleanup / format-vocabulary triplication in `content-collections.ts` vs `hud-sm-
  shorts`; the §13 header retrofit on Rev1-4) — those are daily-post-pipeline scope,
  genuinely separate from this episode-pipeline fix, and were investigated (confirmed
  real, unclaimed, unforbidden) but not built this session; named as a live follow-up
  candidate, not silently dropped.

## G. Channel audit

All decisions this session are filed in this SOW; no chat-only ruling or decision was
made. No ruling request was needed — `RULING-112` already answered the one scope
question that mattered (is the D1-C territory open) before I started building, and I
picked the different, non-forbidden slice per the dispatch's own instruction.

## H. Resume pointer

Branch `feat/d1-moments-variant-lint`, 4 commits atop `main@08230ca7`
(`d6db6852` → `e550a32f` → `d74fc3ea`, worktree at
`/Users/rodbot/code/zeroemployeeorg/ducktyper-d1-variant-lint`). Not pushed, not merged —
Master's to merge per the repo's standing convention (D1's own prior chain: rebase →
`--no-ff` → verify-full → eyes on the render). Rendered mp4 at
`/Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-known-variant-registry-check/953-fixture-known-variant-registry-check_9x16_social.mp4`.
No open question, no ruling request — `status: SHIPPED` is the honest word here (a
checked, gated, behaviorally-proven landing), not a resting placeholder.
