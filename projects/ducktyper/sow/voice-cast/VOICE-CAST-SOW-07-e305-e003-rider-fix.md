---
sow: voice-cast
project: ducktyper
rev: a
n: 7
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "6"
status: SHIPPED
lifecycle: HANDOVER
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "spawn scope was the E305/E003 rider only (charter item 6 + MASTER-TO-MASTER-002-900-ownership-note-2026-08-16's E003 rider), not the full VOICE-CAST charter; that narrower DoD is met and gate-verified below. The charter's remaining items (recast, audition kit, R3 disposition, dead-config sweep, duration-ordering/real-episode gates per SOW-06 s3a/3b) are NOT touched and remain exactly as SOW-06 archaeology found them."
next_three_acts: ["Master: decide whether/when to reactivate voice-cast for the remaining charter items (recast, audition kit, R3 disposition) now that the dormant-not-ownerless status from SOW-06 is current", "Master or a fresh stream: merge feat/voice-cast-002 (this branch) after review", "whoever regenerates capabilities.generated.json/CAPABILITIES.md next: fix scripts/generate-capabilities.mjs's normalizeForCheck() to also normalize meta.repoRoot (see Finding 1 below) so capabilities-check stops failing in every non-canonical worktree"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-voice-cast
branch: feat/voice-cast-002
last_host: rodbot
last_head_sow_repo: 4c96b04
last_head_work_repo: ducktyper@38490e35e339f8b4cd73bf351d47d25b4119574e
ledger:
  - claim: e305-narrator-unavailable-wrong-path-stub-fixed
    state: SHIPPED
    commit: ducktyper@bf393e40372c68c6a71ec968e09e7207a16fb29f
    check: "make episode-compile episode=002-loops-forever -> rc=0 (previously rc=1, E305 at hook-03 line 82); make content-lint path=content/episodes/002-loops-forever.md -> valid (1 warning, 1 lint, 0 errors)"
    gate: "make verify-full x2, both green (see verify-full-certified-twice below)"
  - claim: e003-900-fixture-moments-block-added
    state: SHIPPED
    commit: ducktyper@38490e35e339f8b4cd73bf351d47d25b4119574e
    check: "make content-lint path=content/episodes/900-fixture-captions-coverage.md -> valid (0 errors); make episode-compile episode=900-fixture-captions-coverage -> rc=0, 'Compiled successfully — no diagnostics'; grep -c 'captions-' .episode-cache/900-fixture-captions-coverage.ir.json -> 35, grep -c 'frameCaption\\|locationCaption\\|overlayText' -> 18 (all 5 moments + all 3 caption fields present in compiled IR, not hollow)"
    gate: "make content-lint + make episode-compile"
  - claim: series-rename-rides-both-fixes
    state: SHIPPED
    commit: ducktyper@38490e35e339f8b4cd73bf351d47d25b4119574e
    check: "grep -n 'series:' content/episodes/002-loops-forever.md content/episodes/900-fixture-captions-coverage.md -> both 'Zero Employee Organizations'"
    gate: "make content-lint"
  - claim: e305-fix-is-behaviorally-test-covered-not-just-content-lint-green
    state: SHIPPED
    commit: ducktyper@bf393e40372c68c6a71ec968e09e7207a16fb29f
    check: "npx vitest run packages/episode-compiler (via npm test inside make verify-full) -> 12 files / 117 tests green, including error-catalog-coverage.test.ts's e305-narrator-unavailable.md case (fixture register changed from a filled real register to 'closing', a frozen REGISTERS/ORPHAN_REGISTERS member absent from the real palette, so E305 stays reachable and test-proven post-fix)"
    gate: "make verify-full"
  - claim: verify-full-certified-twice
    state: SHIPPED
    commit: self
    check: "run2 log: 2016 lines, zero Error/FAIL/DRIFT markers, every workspace 'Test Files N passed (N)', terminal '✓ verify-full complete: System is healthy'. run3 log: also 2016 lines, byte-shape-identical pattern, zero Error/FAIL/DRIFT markers, same terminal success line — both full-log-enumerated, not marker-grepped. run1 (before the e305 fixture-register fix) was RED and is not counted toward this certification."
    gate: "make verify-full"
  - claim: branch-pushed
    state: SHIPPED
    commit: ducktyper@38490e35e339f8b4cd73bf351d47d25b4119574e
    check: "git push -u origin feat/voice-cast-002 -> new branch created on origin, pre-push hook re-ran lint:ci + full test suite across every workspace, zero Error/FAIL markers in the push's own gate output; git log --oneline origin/feat/voice-cast-002 -3 matches local HEAD"
    gate: "make verify-full"
---

# SOW-07 — the E305/E003 rider: 002 compiles, the 900 fixture's moments block lands

## 0. Scope and how this session got here

This is a narrow rider spawn, NOT a reactivation of the full VOICE-CAST charter.
voice-cast's chain tail (`VOICE-CAST-SOW-06-archaeology-recon.md`, `status: FINDING`) is
recon-only and stays exactly where it was left — this SOW does not alter its `HELD`
history or re-litigate SOW-06's findings. The org's own routing record
(`ruling/MASTER-TO-MASTER-002-900-ownership-note-2026-08-16.md`) is why this session
exists: it confirmed the E305 half is voice-cast's chartered, dormant-not-ownerless
lane (Charter item 6 / RULING-037 §3's E305 lane grant), and routed the E003 half
(900-fixture-captions-coverage) as a rider — "either Master may attach it as a rider
increment to an already-active ducktyper stream at spawn time." This spawn did that.

## 1. E305 — the actual bug, grounded against live bytes (charter-cause-is-an-instrument)

The Charter's stated cause ("narrator-palette.yaml has all six registers at
TODO-fill-after-audition") was FALSE by the time this session read the bytes.
`content/definitions/voices/narrator-palette.yaml` was already fully filled — all
six registers (`explainer`/`urgent`/`reveal`/`warm-cta`/`deadpan`/`whisper`), voiceId
`woolsey` throughout, speedAlpha values matching the Charter's ruled slate exactly
(1.0/1.12/0.95/1.0/0.92/0.85). This is RULING-037 §4's "increment 1" commit, already
ratified as correct-as-written and durable. **There was no audition fork to escalate**
— the charter's item-2 slate (narrator `woolsey`) was already the committed value, not
something this session invented or verified fresh against Rime's catalog (out of this
rider's lane; `woolsey` predates this session and RULING-037 already ratified it).

The real, live bug was two mechanical defects in `packages/episode-compiler`, both
inside RULING-037 §3's bounded E305 lane grant ("fix the check to consult the real
palette state... the grant is the stub, not the compiler"):

1. `packages/episode-compiler/src/stages/03-cross-validate.ts:891-899` (`narratorMissing`)
   checked `${charactersDir}/_shared/narrator-palette.yaml` — a path that has never
   existed (`content/definitions/characters/_shared/` holds only `ensemble-rules.md` and
   `relationships.md`). The real file lives at
   `content/definitions/voices/narrator-palette.yaml`. `existsSync` on the wrong path
   always returned false, so `narratorMissing` always returned `true` — E305 fired
   unconditionally for every narrator moment, regardless of the palette's real state.
2. `packages/episode-compiler/src/orchestrator.ts:268` threaded `input.charactersDir`
   into `crossValidate` with no fallback (unlike the species-enrichment call a few lines
   below at what was line 324, which already did `input.charactersDir ?? defaultCharactersDir()`).
   The standard CLI path (`npx episode-compiler compile ... --out=...`, what
   `make episode-compile` actually runs via `extract-ir.mjs`) never passes
   `--charactersDir`, so `charactersDir` was always `undefined` at this call site —
   meaning even a correctly-pathed check could never have consulted the real file.

Both are fixed. `narratorMissing` now reads and parses the real palette file and checks
the SPECIFIC requested register (not just file existence): a register absent from the
palette, or present with a `TODO`-prefixed `voiceId`, is still treated as unavailable
(fail-closed preserved); `woolsey` for the six real registers is not. The orchestrator
now defaults `charactersDir` the same way the adjacent species-enrichment call already
does — matching an existing pattern in the same file rather than inventing new plumbing.

**Lane judgment, stated for review:** the orchestrator.ts one-line fallback fix is a
judgment call that it's still "the check," not "the compiler" — `charactersDir` on
`CrossValidateInput` is documented (03-cross-validate.ts:94-99) as used ONLY to locate
narrator-palette.yaml for E305, and this is its sole undefaulted call site. If Master
reads this differently, it's a one-line revert, not an unwind of the rest of the fix.

**Test upkeep (still inside the grant — this is the check's own regression fixture):**
`packages/episode-compiler/tests/fixtures/protocols/error-cases/e305-narrator-unavailable.md`
used `register: explainer`, one of the six now-filled real registers, so after the fix
the dedicated E305 coverage test could no longer trigger E305 at all — a coverage hole,
not a success. Changed to `register: closing`, a frozen `REGISTERS` member
(`packages/intent/src/enums.ts` `ORPHAN_REGISTERS`) that passes stage 02's register-
vocabulary check (E209) but has no entry in the real palette, so E305 still fires and
the coverage test still proves what it claims to prove. `error-catalog-coverage.test.ts`
is green (52/52) with this change.

**Behavioral proof:** `make episode-compile episode=002-loops-forever` → rc=0 (was rc=1,
E305 at hook-03, line 82). No diagnostic was loosened or disabled — the register
genuinely resolves now.

## 2. E003 — content/episodes/900-fixture-captions-coverage.md

Ground truth (`docs/MOMENT_FORMAT_SPEC.md` §2, confirmed against sibling
`901-fixture-furniture-coverage.md`): a moment-format protocol's `moments` list belongs
in a fenced ` ```yaml moments ` block in the BODY, not as a `moments:` key inside the
frontmatter. The 900 fixture had it inside frontmatter — the compiler's fenced-block
parser never saw it, hence E003 missing-moments-block.

Fix: moved the five existing moments (frame-only / location-only / overlay-only /
all-three / empty-closer — unchanged content, still exercising exactly what the
fixture's own header promises: frameCaption / locationCaption / overlayText coverage
for the §10.4 CaptionsDispatcher refactor) into a `## Moments` section with a proper
` ```yaml moments ` fence. Added `format: moments` (spec-required, matches the 901
sibling; the fixture worked without it only because `content-lint`/`episode-compiler`
don't gate on it directly, but content-collections does per spec §4). Along the way:

- All five moment ids (`m-frame-only`, `m-location-only`, etc.) violated the strict
  `^[a-z]+(-[a-z]+)*-\d{2}$` id pattern (§3.1) — this was previously invisible because
  the parser never reached individual moments while the whole block was missing.
  Renamed to `captions-frame-01` / `captions-location-01` / `captions-overlay-01` /
  `captions-all-three-01` / `captions-empty-01` — same intent, spec-conformant ids.
- `cover: { poses, background }` (nested) is a dead field — the real schema (confirmed
  at `packages/episode-compiler/src/stages/validate/frontmatter.ts:154-296` and
  `stages/05-emit.ts:292-1151`) reads flat `coverPoses`/`coverBackground`, matching the
  901 sibling. Converted the fixture's cover config to the live field names it was
  presumably always meant to use (same values, just unnested) — a stale/dead field
  either way, not a behavior change, but worth naming: **circle-of-control note, not
  independently fixed beyond bringing this file to the sibling convention** — I did not
  audit every other episode file for the same nested-`cover:` staleness; that's outside
  this rider.
  - `compilerOptions: disable: [W002]` added, matching the 901 sibling's exact pattern
    and reasoning (profrod is declared in `characters:` to satisfy E104 but never
    appears in a moment — this fixture exercises caption primitives, not character
    primitives).

**Behavioral proof, not just lint-green:** `make episode-compile episode=fixture-captions-coverage`
→ "Compiled successfully — no diagnostics." Traced the IR (Level-4, not just presence):
`grep -c 'captions-' .episode-cache/900-fixture-captions-coverage.ir.json` → 35;
`grep -c 'frameCaption\|locationCaption\|overlayText'` → 18. All five moments and all
three caption fields the fixture's description promises are actually in the compiled
output, not dropped.

## 3. The series rename (rode along, per spawn instruction)

`series: "Sovereign Agents"` → `series: "Zero Employee Organizations"` in both files,
applied only after each file independently passed its gate on the pre-rename content
(so the rename is never load-bearing for either fix). This is the exact one-line edit
`d1d7e9bb`'s rebrand sweep held out because these two files were lint-red at the time —
confirmed against the M2M ownership note and against the (untouched) main checkout's
own working-tree diff, which carries the identical pending edit.

## 4. Findings recorded, not fixed (circle of control)

**Finding 1 — `capabilities-check` is worktree-non-portable (repo-wide, out of lane).**
`scripts/generate-capabilities.mjs`'s `normalizeForCheck()` normalizes
`meta.generatedAt` before diffing committed-vs-regenerated but NOT `meta.repoRoot`,
which is an absolute path (`process.cwd()`-derived). The committed
`capabilities.generated.json` on `origin/main` embeds
`/Users/rodbot/code/zeroemployeeorg/ducktyper` (the canonical checkout's own path).
Running `make capabilities-check` (and therefore bare `make verify`) from ANY other
worktree — including every stream's own §10-mandated `git worktree add
../ducktyper-<stream>` — fails on this alone, unrelated to any stream's actual changes.
Confirmed: a fresh worktree cut from `origin/main`, zero content changes, `make
capabilities` regenerates a diff of exactly two lines (`generatedAt`, `repoRoot`).
`make verify-full` avoids this because its recipe calls `make capabilities` (this
worktree's path) immediately before `make verify`'s `capabilities-check` step, so both
sides of that specific run's comparison agree — but the two capability census files
this produces are NOT this session's to commit (they'd bake in this worktree's path,
which is not canonical, and this file is not in voice-cast's owned lane
`packages/voice` / `packages/studio/src/voice` / `narrator-palette.yaml` / character
`voice.yaml`s). Left untouched in the working tree; not part of this commit. Named here
per §7 "circle of control: warts outside your scope are RECORDED... never fixed in your
stream."

**Finding 2 — `compile-926.test.ts`'s snapshot is cwd-invocation-dependent (pre-existing,
unrelated to this fix).** Running `npx vitest run packages/episode-compiler/tests/integration/compile-926.test.ts`
directly from the repo root fails a `species` snapshot assertion (`"unknown"` expected,
`"duck-mage"`/`"robot"` got). Falsification: stashed every change this session made and
re-ran the identical command against the unmodified `origin/main` baseline — same
failure, byte-identical. The same test, run through `npm test` inside `make
verify-full` (both green runs, see ledger), passes cleanly (3/3, and 117/117 for the
whole package) — the failure is an artifact of how `npx vitest run <path>` resolves
`process.cwd()` for `defaultCharactersDir()`'s character-species enrichment, not a real
gate defect and not caused by this session's `charactersDir` fallback change (confirmed
by the stash A/A). Recorded, not fixed — outside voice-cast's lane
(`@sa/studio`/character-species resolution, not `packages/voice`).

## 5. Gate evidence

- `make content-lint path=content/episodes/002-loops-forever.md` → valid (1 warning, 1 lint, 0 errors)
- `make episode-compile episode=002-loops-forever` → rc=0
- `make content-lint path=content/episodes/900-fixture-captions-coverage.md` → valid (0 errors, 1 tip)
- `make episode-compile episode=900-fixture-captions-coverage` → rc=0, no diagnostics
- `npx vitest run packages/episode-compiler` (standalone) → 116/117 green, the 1 red is
  Finding 2 (pre-existing, A/A-confirmed unrelated); the SAME suite inside `make
  verify-full`'s `npm test` → 117/117 green, both certification runs.
- `make verify-full` run 1: RED — `error-catalog-coverage.test.ts`'s E305 fixture case
  (the coverage hole named in §1, before the fixture-register fix). Not counted toward
  the "twice" certification; the bug was real and is fixed.
- `make verify-full` run 2: GREEN — 2016 log lines, zero `Error`/`FAIL`/`DRIFT` markers
  on full-log enumeration, every workspace `Test Files N passed (N)`, terminal `✓
  verify-full complete: System is healthy`.
- `make verify-full` run 3: GREEN — re-read from disk (not asserted from memory,
  per §SHARED-MAIN's live-read-over-memory discipline): 2016 log lines, byte-shape-
  identical to run 2's pattern (same per-workspace `Test Files N passed (N)` lines,
  same total), zero `Error`/`FAIL`/`npm error` markers on full-log enumeration,
  terminal `✓ verify-full complete: System is healthy`. Two consecutive green runs
  (2 and 3) satisfy §10's "certification = twice, zero variance."
- `git commit` × 2 on `feat/voice-cast-002`, each by explicit pathspec (never a bare
  `git add -A`/bare commit): `bf393e40` (the two compiler-source files + the one
  test-fixture file) and `38490e35` (the two content files + the four tracked
  IR/actions JSON artifacts they compile to — tracked per this repo's own operator
  directive, `.gitignore:154-159`, "compiled episode artifacts are TRACKED").
  `capabilities.generated.json`/`CAPABILITIES.md` were regenerated twice by
  `verify-full`'s own recipe and reverted both times before each commit — not part of
  either commit (Finding 1; out of lane).
- `git push -u origin feat/voice-cast-002` → new branch on origin (RULING-007 standing
  own-branch clearance). The pre-push hook re-ran `lint:ci` + the full test suite
  across every workspace one more time (a THIRD independent confirmation beyond the
  two `verify-full` certifications) — zero `Error`/`FAIL` markers in that output either.
  `git log --oneline origin/feat/voice-cast-002 -3` matches local `HEAD` exactly.

## 6. Resume pointer

Worktree: `/Users/rodbot/code/zeroemployeeorg/ducktyper-voice-cast`, branch
`feat/voice-cast-002` @ `38490e35e339f8b4cd73bf351d47d25b4119574e` (pushed), cut from
`origin/main@b91fb590`. NOT merged (Master's act) — this SOW does not authorize a
merge. The main checkout at `/Users/rodbot/code/zeroemployeeorg/ducktyper` was never
touched — its own working-tree copy of the same `series:` edit on both files is
untouched and still present there, exactly as this session found it.

If reactivating voice-cast for the rest of the Charter (recast, audition kit, R3
disposition, dead-config sweep, duration-ordering/real-episode gates): start from
SOW-06's archaeology, not from this SOW — this SOW's scope was the E305/E003 rider
only and does not re-open or re-verify any of SOW-06's findings.

## 7. Channel audit

All decisions and findings this session are filed in this SOW, not chat: yes. No
ruling-request was raised (the audition fork named in the spawn brief — an unaudited
voice vs. a content-authoring reroute — was never encountered; §1 explains why in
full, grounded against live bytes). Two findings (capabilities-check worktree-
portability, the compile-926 cwd-dependent snapshot) are recorded in §4, out of lane,
not fixed. No operator-eyes/ears or credentials checkpoint was hit.
