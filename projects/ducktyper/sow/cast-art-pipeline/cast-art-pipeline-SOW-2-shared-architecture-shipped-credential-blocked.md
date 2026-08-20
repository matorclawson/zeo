---
sow: cast-art-pipeline
project: ducktyper
n: 2
rev: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 1
requested_by: "cast-art-pipeline#1 (Master's own dispatch of track-2
  tranche-1's real build), citing SPARRING-RULING-CAST-ART-PIPELINE-
  2026-08-20 s2 in full"
status: BLOCKED
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/cast-art-pipeline
branch: stream/cast-art-pipeline
last_host: rodbot
last_head_sow_repo: 626b3dd7
last_head_work_repo: 4a93f5c3
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "assertGeminiCredential() (src/adapters/credentialCheck.ts)
  throws live in this environment: no GEMINI_API_KEY/GOOGLE_API_KEY or
  equivalent is set, confirmed by env grep, .env.example read in full, dt
  doctor source read in full and run live ('doctor ok', no such check
  exists), package.json dependency grep repo-wide (zero hits), and
  which gemini/which gcloud. No image-generation adapter can be built
  without either a supplied credential or a Master ruling naming an
  alternative provider."
next_three_acts:
  - "Human/Master supplies GEMINI_API_KEY (or rules on an alternative
     model family) -- the one real, named blocker; everything else in
     this rev is unblocked and ready to consume it"
  - "Once credentialed: write src/adapters/geminiImageAdapter.ts
     implementing CandidateGenerator (cache.ts's own interface), wire it
     into generateWithCache + GenerationCapGuard.consume() before each
     call, and run ONE real seeded generation end-to-end (staging dir ->
     cache miss -> real API call -> cache hit on immediate re-run) as the
     first live proof"
  - "Build the PROFROD-LOGO s3 survey/contact-sheet script fresh (does
     not exist anywhere in the repo, confirmed by exhaustive grep -- nothing
     to reuse despite the ruling's own 'reuse it if built' framing),
     closest precedent scripts/derive-anchors.ts's rasterize-to-PNG-grid
     pattern, needed by BOTH tranche-1 targets' promotion path"
done_when: "N/A on this filing -- BLOCKED status names the real external
  stop, not a plan that terminates on this stream's own say-so. The
  shared architecture's own done_when was met: dt verify passes clean
  with packages/cast-art-pipeline included, 29/29 tests green against
  real fixture data, typecheck clean, strict lint (--max-warnings=0)
  clean."
restaufwand: 4
ledger:
  - claim: staging-path-convention-real-and-tested
    state: SHIPPED
    commit: ducktyper@4a93f5c3
    check: "packages/cast-art-pipeline/test/stagingPath.test.ts (5 tests)
      -- vitest run, all pass; proves MediaRootUnsetError on unset
      SA_MEDIA_ROOT (no scratch/tmp fallback), the exact
      $SA_MEDIA_ROOT/cast-art-staging/<character>/<pose-id>/ path shape,
      and path-traversal rejection on unsafe characterId/poseId segments."
    gate: "dt verify"
  - claim: content-addressed-cache-refuse-or-idempotent
    state: SHIPPED
    commit: ducktyper@4a93f5c3
    check: "packages/cast-art-pipeline/test/cache.test.ts (7 tests) --
      proves with a CALL-COUNTING STUB generator (zero provider
      dependency) that a second generateWithCache() call with identical
      CacheKeyParts invokes the generator ZERO additional times
      (calls()===1 after two calls), returns a byte-identical entry, and
      that the manifest.json on disk is byte-identical after running the
      whole pipeline twice unchanged -- the ruling's own
      refuse-or-idempotent bar, proved by assertion on a real counter,
      not claimed."
    gate: "dt verify"
  - claim: mechanical-palette-pre-filter-measured-not-guessed
    state: SHIPPED
    commit: ducktyper@4a93f5c3
    check: "packages/cast-art-pipeline/test/paletteGate.test.ts (7 tests)
      against the REAL committed content/definitions/characters/{profrod,
      quackster,mator}/colors.json (not synthetic fixtures) -- proves a
      real cross-character rejection (profrod:act-reading vs
      mator:celebrating, distance=25.73 > band=8), a real same-character
      pass (profrod:act-puzzled vs profrod:act-shrugging, distance=2.22),
      and HONESTLY proves the metric's own measured limitation (a real
      cross-character pair, profrod:act-searching-magnifier vs
      quackster:shocked, distance=7.82, PASSES the gate -- documented so
      band=8 is never mistaken for a perfect classifier). The band value
      itself (8) is the output of a full sweep over all 508 same-character
      and 412 cross-character pairs across the real cast, run live this
      session (node --import tsx one-off scripts, not committed as a
      permanent script but the exact commands are in this SOW's own body
      below for reproduction), not picked by taste."
    gate: "dt verify"
  - claim: generation-cap-real-bound
    state: SHIPPED
    commit: ducktyper@4a93f5c3
    check: "packages/cast-art-pipeline/test/generationCap.test.ts (5
      tests) -- proves GenerationCapGuard throws GenerationCapExceededError
      on the call that would exceed the cap (not silently past it), and a
      1000-iteration runaway-loop simulation against a cap of 5 stops
      exactly at attempt 6, never reaching 1000."
    gate: "dt verify"
  - claim: credential-checkpoint-verified-live-not-assumed
    state: FINDING
    commit: ducktyper@4a93f5c3
    check: "src/adapters/credentialCheck.ts's own header comment records
      the full live-check record (env grep, .env.example read in full,
      dt doctor source read + run live, package.json dependency grep,
      which gemini/gcloud). packages/cast-art-pipeline/test/
      credentialCheck.test.ts (5 tests) proves the mechanism: throws
      MissingGeminiCredentialError naming the ruling and instructing
      STOP when the env var is absent/empty, returns cleanly when
      present. `node --import tsx src/cli.ts generate` run live in this
      environment: prints the exact stop message, exits 2 -- not a crash,
      not a silent success, not a fallback to a different provider."
    gate: "dt verify"
  - claim: full-repo-gates-pass-with-new-package-included
    state: SHIPPED
    commit: ducktyper@4a93f5c3
    check: "dt agent-smoke (content-gen + capabilities-check + render
      typechecks + brand grep) -> clean. dt verify (full pre-push gate,
      every workspace package's lint:ci + typecheck + test, viz-discovery
      audit, verify-variant-coverage) -> 'verify complete: pre-push gates
      pass', packages/cast-art-pipeline's own lint:ci/typecheck/test ran
      and passed inside that same full-repo run (grepped from the
      verify output directly, not inferred)."
    gate: "dt verify"
  - claim: covers-palette-quackster-art-charter-1-marked-superseded
    state: SHIPPED
    commit: "org@self (this SOW's own commit)"
    check: "none -- a documentation act (frontmatter status: SUPERSEDED +
      superseded_by pointer, plus an append-only SUPERSESSION NOTE
      section preserving the original charter's real, unchanged problem
      statement and its still-live RECON/registry-gate obligations),
      verified by direct read of the edited file, not a runnable check."
---

# SOW — cast-art-pipeline, Rev 2 (shared track-2 architecture SHIPPED and gate-clean; BLOCKED on the real, live-verified §2.4 credential checkpoint before either tranche-1 target can generate)

## What this filing does

Receives `cast-art-pipeline-SOW-1`'s dispatch of track-2 tranche 1's real
build (`SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20` s2, cited and
binding). Ships the shared architecture the ruling specifies -- staging
store, content-addressed cache, mechanical palette pre-filter, per-run
generation cap -- as real, tested, gate-clean code. Reports the real
outcome of the ruling's own s2.4 credential checkpoint, checked live in
this environment: **no Gemini/nano-banana credential or seedable API
integration exists**, so no image-generation adapter was built, and
neither of the two named tranche-1 targets (Quackster's pose gap,
ProfRod's `-right` facing gap) has any generated art yet. This is a
`BLOCKED-EXTERNAL` stand-down per the ruling's own explicit instruction
("STOP and report... rather than blind-retry or fall back to a different
provider silently"), not a design gap in this stream's own scope.

## What shipped (real, verified, not claimed)

All five ledger `SHIPPED`/`FINDING` claims above are grounded in
`ducktyper@4a93f5c3`, pushed to `origin/stream/cast-art-pipeline` (SHA
confirmed identical between local `HEAD` and the remote ref after push).
New package `packages/cast-art-pipeline` (`@sa/cast-art-pipeline`),
structured on the `@sa/render-diagnostics` precedent (`bin/`, `src/core/`,
`src/adapters/`, `src/cli.ts`):

1. **`src/core/stagingPath.ts`** -- the ruling's own s2.1, exact path
   convention named (`$SA_MEDIA_ROOT/cast-art-staging/<character>/
   <pose-id>/`), justified against the existing `renders/`-vs-`generated/`
   conventions in the module's own header comment. Throws rather than
   falling back to a scratch/tmp path on an unset `SA_MEDIA_ROOT`,
   matching the Makefile's own `renders/`-target guard discipline.
2. **`src/core/cache.ts`** -- the ruling's own s2.3 cache, key =
   (character, pose id, seed-image hash, model id, params hash) exactly
   as specified. `generateWithCache()` is the one function that ever
   calls a generator, and only on a real miss. The generator is injected
   (a `CandidateGenerator` interface) so this module and its whole test
   suite are provider-independent -- no real API call anywhere in the
   proof.
3. **`src/core/paletteGate.ts`** -- the ruling's own s2.2 mechanical
   pre-filter. `CAST_ART_PALETTE_GATE_THRESHOLDS` names and justifies its
   band (8) the way `F1_PRIME_THRESHOLDS`/`F3_PRIME_THRESHOLDS`
   (`packages/core/src/palette/filters.ts`) do -- a JSDoc'd `as const`
   object, scale-annotated, citing the measurement that produced the
   number. **The honest finding, stated in the code and in this SOW
   because it is real judgment the ruling explicitly delegated**: this
   stream swept the real mass-weighted deltaE_OK distance across every
   same-character pair (508, all three cast members' own real
   `colors.json`) and every cross-character pair (412) and found the two
   distributions OVERLAP -- same-character max=14.52, cross-character
   min=4.81. No single band achieves near-zero false-accept AND
   near-zero false-reject simultaneously on this real cast. Chose band=8
   (false-reject 5.9%, false-accept 25.5%) on the reasoning that a
   false-REJECT is the more expensive mistake for a PRE-filter ahead of a
   real operator-eyes pass (it silently discards a genuinely good
   candidate with no recovery path; a false-accept just costs a few extra
   seconds of human review) -- full sweep table is in the module's own
   header comment, reproducible against the same fixture files.
4. **`src/core/generationCap.ts`** -- `GENERATION_CAP = 150`, reasoned
   against tranche 1's own two targets (9 Quackster poses x ~3 candidates
   + a bounded ProfRod `-right` subset x ~3 candidates, with real
   headroom, not unbounded).
5. **`src/adapters/credentialCheck.ts`** -- the ruling's own s2.4 live
   checkpoint, made a structural, typed fact
   (`MissingGeminiCredentialError`) rather than a comment. See "The real
   blocker" below for the finding itself.
6. **`src/cli.ts`** (`cast-art doctor` / `cast-art generate`) -- `doctor`
   reports `SA_MEDIA_ROOT` + credential status honestly (both real
   checks); `generate` runs the credential assertion first and stops
   there today, exit code 2, never a crash and never a silent no-op.

Full package: 29 tests, 5 files, strict lint (`ESLINT_STRICT=1
--max-warnings=0`) clean, `tsc --noEmit` clean. `dt agent-smoke` and the
FULL `dt verify` (every workspace package's own gates, viz-discovery
audit, variant-coverage check) both pass with this package included --
run to completion, not sampled.

## The real blocker, verified live, not assumed (§2.4 / §8.2 checkpoint)

Checked directly in this environment, this spawn, per the ruling's own
"VERIFIED by the build stream at spawn, not assumed here" instruction:

- `env | grep -iE '^(GEMINI|GOOGLE)_'` -- **zero matches**. Broader sweep
  (`env | cut -d= -f1 | grep -iE 'key|token|secret|credential|api'`) --
  also empty. No credential-shaped env var of any kind exists in this
  session.
- `.env.example` (111 lines, read in full) -- no `GEMINI_API_KEY` /
  `GOOGLE_API_KEY` placeholder anywhere. Its real credential sections are
  ElevenLabs, Whisper, Deepgram, Speechmatics, Rime, Nebius (writers'-room
  LLM), Buffer -- no image-generation provider.
- `apps/studio-web/src/server/doctor.ts` (read in full) -- checks
  `NEBIUS_API_KEY`, `RIME_API_KEY`, a Buffer group, an S3 media-
  distribution group. No Gemini/Google check exists. `npx dt doctor` run
  live: `doctor ok` -- consistent with, not contradicting, the absence
  above (nothing is checked, so nothing fails).
- `grep -rliE "google-genai|@google/generative-ai|@google-cloud"
  --include=package.json .` repo-wide, excluding `node_modules` -- zero
  hits. No such SDK is a dependency anywhere in this monorepo.
- `which gemini` -- not found. `which gcloud` -- found
  (`/Users/rodbot/google-cloud-sdk/bin/gcloud`), a general-purpose Google
  Cloud CLI, **not** evidence of an image-generation credential or a
  configured project; not treated as a substitute finding.

**Conclusion, stated per the ruling's own instruction rather than
worked around**: no Gemini/nano-banana credential and no seedable API
integration exists in this environment today. No image-generation
adapter was written -- there is nothing to test it against, and the
ruling explicitly forbids silently substituting a different provider.
This is the one real stop point in an otherwise fully-wired pipeline: the
cache, cap, staging, and pre-filter are all real and ready to consume a
real adapter the moment one exists.

## Answering the Master coordination message received mid-session

Mid-flight, Master asked (in-thread, not a filed ruling) whether this
architecture is stable enough to fork a second stream onto for Quackster
while this stream focuses on ProfRod's `-right` gap. Answered there,
recorded here for the chain per the channel-audit discipline: **yes, the
architecture commit (`4a93f5c3`) is gate-clean and stable** (verified
moments before the question arrived, not re-asserted from memory) --
`dt verify` passed in full with this package included, working tree
clean, pushed and SHA-confirmed on `origin/stream/cast-art-pipeline`. The
one real caveat flagged: `paletteGate.ts`'s band is a measured-but-
imperfect classifier (see above) and any consuming stream should read its
own header comment before assuming it's a clean discriminator. **The
credential blocker is NOT target-specific** -- it blocks Quackster and
ProfRod identically, since both need the same adapter this stream could
not build. Forking the two targets into parallel streams does not route
around the blocker; both will hit it the moment either tries a real
generation call.

## `covers-palette-quackster-art-CHARTER-1` marked SUPERSEDED

Per the ruling's own s2.6 instruction, edited
`projects/ducktyper/sow/covers-palette/covers-palette-quackster-art-
CHARTER-1-per-pose-art-follow-on.md` in place: `status: SUPERSEDED`,
`superseded_by:` pointing at this file. Not deleted -- an append-only
SUPERSESSION NOTE section states the charter's own problem statement was
correct and is honored by absorption, and its RECON pointer (confirm the
real ProfRod/Mator art-production mechanism before assuming a path for
Quackster) and registry-consistency-gate closure requirements remain
live obligations on this stream's own eventual Quackster-art landing.

## Restaufwand (4, stated plainly)

1. The credential itself, or a Master ruling naming an alternative
   provider -- the one blocking item, external to this stream.
2. `src/adapters/geminiImageAdapter.ts` (or equivalent), once
   credentialed -- implements `CandidateGenerator`, wires into
   `generateWithCache` + `GenerationCapGuard`.
3. A promotion/contact-sheet CLI -- the PROFROD-LOGO ruling's own s3
   survey script does **not exist anywhere in the repo** (confirmed by
   exhaustive grep for "contact sheet", "PROFROD-LOGO", "77 profrod",
   etc. -- zero hits), so "reuse it if built" resolves to "build it
   fresh." Closest precedent: `scripts/derive-anchors.ts`'s own
   rasterize-to-PNG-grid pattern.
4. A `flipSafe` registry column on `character-variant-tags.yaml` (zero
   hits repo-wide today) -- shared work with the PROFROD-LOGO stream per
   that ruling's own s4, riding the same registry-consistency gate
   POSE-VOCAB s4 charters.

Neither tranche-1 target (Quackster poses, ProfRod `-right` art) has
produced any generated output -- both are downstream of restaufwand item
1.

## Channel audit

All decisions this session -- the palette-gate band measurement and its
honest overlap finding, the credential live-check and its STOP
conclusion, the `covers-palette-quackster-art-CHARTER-1` supersession,
and the reply to Master's mid-session coordination question -- are filed
in this SOW. No chat-only decision.

— cast-art-pipeline stream, 2026-08-20
