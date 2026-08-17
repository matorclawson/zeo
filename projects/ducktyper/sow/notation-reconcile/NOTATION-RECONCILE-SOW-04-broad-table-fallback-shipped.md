---
sow: notation-reconcile
project: ducktyper
rev: d
n: 4
schema_rev: 17
incarnation: 914008f1
created: 2026-08-17
updated: 2026-08-17
supersedes: 3
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-notation-reconcile
branch: feat/notation-reconcile-broad-table-verbalizer-recon
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: d6b92f03
ledger:
  - claim: broad-table-fallback-proven-end-to-end
    state: SHIPPED
    commit: d6b92f03
    check: "make episode-materialize episode=961-fixture-broad-table-verbalizer-fallback (real Rime+Speechmatics, --broad-table-fallback wired via a direct node --import tsx invocation and via dt's new --broad-table-fallback flag) then read packages/assets/public/episodes/961-fixture-broad-table-verbalizer-fallback.ir.json -> every voice event's text/debug.cleanDialect is leak-free spoken English ('sine of x', 'theta less than or equal to epsilon', 'n choose k') with real ASR wordTimings populated; make episode-render episode=961-fixture-broad-table-verbalizer-fallback ratio=9x16 broad_table_fallback=1 exits 0 and produces /Users/rodbot/Documents/SA_Media/renders/episodes/961-fixture-broad-table-verbalizer-fallback/961-fixture-broad-table-verbalizer-fallback_9x16_social.mp4 (12.9MB, 33.15s, ffprobe-confirmed); stills at t=12s/20s visually show the bubble reading 'The wave follows sine of x...' and 'Count the ways with n choose k' — spoken English, never raw LaTeX"
    gate: "make episode-render (real materialize + render pipeline, not a unit gate)"
  - claim: gap-is-live-not-theoretical-negative-proof
    state: SHIPPED
    commit: d6b92f03
    check: "direct materialize() call on the same 961 IR WITHOUT useBroadTableFallback (default throwingFallbackPort) throws exactly '[05.45 verbalize] verbalizer has no entry for \"\\sin(x)\" in moment \"broad-only-sin-02\"...' — the narrow verbalizer table (verbalize/to-spoken-form.ts) genuinely hard-fails on this span today; make episode-render without broad_table_fallback=1 reproduces the identical throw through the real dt/Makefile path"
    gate: "none — a negative-control run, not a project gate; the throw IS the proof"
  - claim: broad-table-fallback-unit-coverage-added
    state: SHIPPED
    commit: d6b92f03
    check: "cd packages/episode-materializer && npx vitest run tests/broad-table-fallback.test.ts tests/compare-tables.test.ts -> 10/10 passed (broadTableFallbackPort's resolve path on 4 confirmed narrow-table misses, its guard-safe leak re-check, its fail-closed double-miss shape naming both tables; compareTables' both/broad-only/narrow-only/neither tally on an 8-span mixed corpus); npm run test --workspace=@sa/episode-materializer -> 32 files / 213 tests passed, incl. these 10"
    gate: "make test"
  - claim: full-gate-green-on-branch
    state: SHIPPED
    commit: d6b92f03
    check: "make hygiene-check -> hygiene OK; npm run content:gen then make build-brand then make lint-ci -> exit 0 across every workspace (fixed 2 real lint findings in this session's own new file: a forbidden import()-type annotation and an async-with-no-await, both fixed not routed around); npm run typecheck -> exit 0, all workspaces; make test -> exit 0, all workspaces (213/213 in episode-materializer)"
    gate: "make hygiene-check && make lint-ci && npm run typecheck && make test"
---

# NOTATION-RECONCILE SOW-04 — RULING-081 s3's comparison, wired and proven (961 fixture)

> SOW-03's archaeology recon (this chain) recorded the chain's own history and flagged that
> RULING-080's central deliverable (retire held/ls-notation) was ruled but never independently
> re-verified as executed. That is a branch-hygiene question, not a build target. Direct
> re-reading of the ducktyper ruling directory (not just this chain's own recon) surfaced a
> genuinely open, previously-unbuilt item this stream's own charter is the natural owner of:
> RULING-081 s3's "live candidate... measured, not argued" comparison between main's two
> LaTeX-to-speech mechanisms, left unchartered by both RULING-080 s2 and RULING-081 s3. This
> session's operator directive was to build a real, previously-unbuilt capability in scope and
> prove it behaviorally with a new rendered fixture. This SOW records exactly that: a real,
> working, opt-in fallback port that wires the dormant broader table into the pipeline for the
> first time, a fixture that proves the gap is live (a real materialize hard-fails without it)
> and closed (the same materialize succeeds, real Rime+Speechmatics, with it), and a render.

## A. What this session found (why this, not a duplicate of ls-notation's proof)

The task brief flagged that sibling stream `ls-notation` already proved the RULING-87
spoken-bubble mechanism end to end this session (fixture 960, commit `7043df61`, its own SOW-3).
Reading that SOW confirmed it in full: `emitSpokenBubbleStage`/`noRawNotationInBubbleStage`
routing a voice event's clean spoken account onto its bubble by `momentId`. Building a second
fixture that re-proves the SAME mechanism would duplicate that work.

But `ls-notation`'s own SOW-3 §E named a carry-forward this stream is better positioned to own:
*"the broader `narrative-author/src/notation-speech.ts` (`speakMath`/`narrateNotation`) remains,
per RULING-080 s2 and RULING-87, a live-but-unconsumed optimization candidate against
`to-spoken-form.ts`'s narrower deterministic table — unchanged by this session, not chartered
here either."* RULING-081 §3 goes further: *"main carries TWO LaTeX->speech mechanisms... That
was an optimization when only ears were affected. It is now a LIVE CANDIDATE... a comparison of
the two on the same corpus is the recon that decides it — measured, not argued... Neither is
chartered tonight; both are named so the charter writes itself."* This chain's own charter IS
the two-lanes-relationship charter (SOW-01/02 resolved the SAME puzzle once already, for the
squash-provenance question). The comparison RULING-081 §3 asks for is this chain's unfinished
business, not a generic pick.

Direct code investigation (via a research agent, confirmed by hand-tracing `verbalizeLatex`'s
four-step cascade myself) found the gap is real and reproducible: `\sin(x)`, `\theta \leq
\epsilon`, `\forall x \in S`, `\binom{n}{k}` all hard-miss the narrow verbalizer table (confirmed
`{ ok: false }` for all four) and the DEFAULT fallback port (`throwingFallbackPort`,
`process-event.ts:139-149`) rejects with a materialize-time hard error — no silent passthrough.
The dormant broader table (`notation-speech.ts`'s `speakMath`, landed via the ls-notation squash
per this chain's own SOW-02) resolves all four to clean prose (verified against the real
implementation, not assumed: `"sine of x"`, `"theta less than or equal to epsilon"`, `"for all x
in S"`, `"n choose k"`).

## B. What shipped this session

1. **`broadTableFallbackPort`**
   (`packages/episode-materializer/src/verbalize/broad-table-fallback.ts`) — a `FallbackPort`
   implementation backed by `speakMath`, injected ONLY via the documented `ctx.verbalizeFallback`
   composition-root seam that `verbalize/stage.ts`'s own comment already anticipated ("stage-1.5
   will inject a Nebius-backed port"). Deterministic, zero-API (unlike the LLM fallback that
   comment anticipates), guard-safe by construction with a live re-check (refuses to hand a
   still-leaking span downstream even though `speakMath`'s grammar is prose-only by construction).
   Rejects (matching `throwingFallbackPort`'s own `Promise.reject` convention, not a bare throw)
   naming BOTH tables on a genuine double-miss.
2. **`compareOnSpan`/`compareTables`**
   (`packages/episode-materializer/src/verbalize/compare-tables.ts`) — the "measured, not argued"
   artifact RULING-081 §3 asked for: a pure function comparing one span (or a corpus) against both
   mechanisms and tallying `both`/`broad-only`/`narrow-only`/`neither`, with no built-in opinion
   about which table should win.
3. **Opt-in wiring, not a silent default change**: `MaterializeOptions.useBroadTableFallback`
   (`materialize.ts`), default `false` — every episode that materializes today is byte-identical
   to before this change. Forwarded through `dt episode-materialize`/`dt episode-render` as a new
   `--broad-table-fallback` boolean flag (`packages/cli/src/commands/episode.ts`) and a
   `broad_table_fallback=1` Make variable (`Makefile`'s `episode-render` target) — additive CLI
   surface, same discipline as the `MaterializeOptions` field.
4. **New fixture**: `content/episodes/961-fixture-broad-table-verbalizer-fallback.md` — 5 beats:
   a control beat (`$Q$`, both tables cover it, proves nothing regresses) and three beats
   deliberately outside the narrow table's vocabulary (`$\sin(x)$`, `$\theta \leq \epsilon$`,
   `$\binom{n}{k}$`) plus a no-math negative-passthrough closer.
5. **Real materialize, both directions, paid once**: a direct `materialize()` call with the
   default port reproduces the hard-fail live (`[05.45 verbalize] verbalizer has no entry for
   "\sin(x)"...`) — the negative proof that the gap is real today, not theoretical. The same
   episode with `useBroadTableFallback: true` resolves cleanly; the real
   `make episode-render episode=961-fixture-broad-table-verbalizer-fallback ratio=9x16
   broad_table_fallback=1` path (5 real Rime calls, 5 real Speechmatics calls, cache-hit on the
   second run) confirms the same result through the sanctioned CLI/Makefile surface, not just a
   hand-rolled script.
6. **Real render**: `/Users/rodbot/Documents/SA_Media/renders/episodes/
   961-fixture-broad-table-verbalizer-fallback/961-fixture-broad-table-verbalizer-fallback_9x16_social.mp4`
   (12,890,612 bytes, 33.152s per ffprobe). Stills extracted at t=12s/20s visually confirm the
   RULING-87 bubble mechanism displaying the broad-table's spoken output correctly ("The wave
   follows sine of x, a shape the narrow table has..." / "Count the ways with n choose k") —
   proving this fixture composes cleanly with `ls-notation`'s already-shipped bubble mechanism
   rather than needing a second implementation of it.
7. **New unit coverage**:
   `packages/episode-materializer/tests/broad-table-fallback.test.ts` (5 tests) and
   `tests/compare-tables.test.ts` (5 tests) — every expected string value in both files was
   verified against the REAL `speakMath`/`verbalizeLatex` implementations via a scratch script
   before being hard-coded into an assertion (not hand-derived from reading the grammar), so a
   future table edit that changes a resolved span's wording fails the test honestly rather than
   silently matching a stale expectation.

## C. Gate discipline (an honest ledger of what the gate caught)

- **`make lint-ci`** initially failed on this session's own new file
  (`broad-table-fallback.ts`): a forbidden `import("./process-event").FallbackPort` inline type
  annotation (`@typescript-eslint/consistent-type-imports`) and an `async` method with no `await`
  expression inside it (`@typescript-eslint/require-await`, since the port's logic is fully
  synchronous — both tables are pure). Fixed, not routed around: switched to a named
  `import type { FallbackPort }`, dropped `async`, and switched the throw sites to explicit
  `Promise.reject(...)` matching `throwingFallbackPort`'s own established convention (a bare throw
  from a non-`async` function typed to return a `Promise` does propagate correctly to an `await`
  caller in production, but it broke `.rejects.toThrow(...)` ergonomics in this session's own
  tests — a real signal the convention mismatch was worth fixing, not a false alarm).
- **Fresh-worktree bootstrap gaps**, consistent with `ls-notation`'s SOW-3 carry-forward
  (`make build-brand` before `lint-ci`/`typecheck` to avoid a stale-`@sa/brand`-types cache
  false-positive): this worktree also needed `npm install` (to symlink the new
  `@sa/narrative-author` workspace dependency added to `episode-materializer/package.json`),
  `make link-media` (the `packages/assets/public/media` symlink, missing in a fresh
  `git worktree add`), and a copied `.env` (gitignored, not present in a fresh worktree — copied
  file-to-file via `cp` from the primary checkout without ever reading its contents, since reading
  `.env` directly is correctly on the tool's deny list). None of these are code bugs; all are
  recorded here as the doctrine's own worktree-provisioning gap, same shape `ls-notation`'s SOW-3
  already flagged once.
- `make episode-render` normally re-runs `dt episode-materialize` unconditionally (compile +
  materialize + render as one bundled command with no flag-forwarding for a fixture-only
  concern) — confirmed by first reproducing the SAME negative-proof throw through that exact
  path before widening the CLI. The CLI widening (`--broad-table-fallback` on both
  `episode-materialize` and `episode-render`) was the smaller, safer fix versus inventing a
  parallel non-`dt` render path for this one fixture; it follows the same boolean-flag pattern
  already established by `episode-preview --open`.

## D. Scope discipline (does not touch RULING-87's shipped mechanism, does not silently change any other episode)

- The single-source discipline RULING-87 §2 mandated (the bubble speaks the SAME string the voice
  speaks, never a second transform) is untouched: this session's fixture exercises the EAR-side
  `05.45-verbalize`/`05.55` guard chain exactly like fixture 925 does, not the bubble-routing
  mechanism 960 already proved — the bubble in 961's stills is showing whatever `cleanDialect`
  the verbalize stage produced, routed by the SAME unmodified `emitSpokenBubbleStage`.
- `MaterializeOptions.useBroadTableFallback` defaults to `false`; the new CLI flags default to
  `false`; no other episode's `make episode-materialize`/`make episode-render` invocation changes
  behavior. Confirmed by the full `make test` gate passing unchanged (213/213 in
  `episode-materializer`, no regression anywhere else in the 24+ workspace suite).
- This does NOT rule which mechanism SHOULD be the default, or wire the broad table as anyone's
  default fallback — RULING-081 §3 asked for the comparison measured, not a disposition decided;
  Master/the operator rules whether `useBroadTableFallback` becomes a wider default, an
  episode-level authoring flag, or stays a recon-only opt-in.

## E. Carry-forward (for a later stream/distiller pass)

- `carry_forward: "compareTables' corpus tally (packages/episode-materializer/src/verbalize/compare-tables.ts) could be run against every span in the 900-series notation fixtures (905, 925, 960) to produce a corpus-wide coverage number, not just this fixture's 8-span hand-picked set — a genuinely larger-N version of the RULING-081 s3 measurement (NOTATION-RECONCILE-SOW-04:section-B item 2)"`
- `carry_forward: "a fresh worktree for this repo needs, beyond npm install: make build-brand (LS-NOTATION-SOW-3's own finding), make link-media, and a copied .env — three separate undocumented bootstrap steps this session hit independently of ls-notation's session. Worth a single make worktree-bootstrap target or a doc note (NOTATION-RECONCILE-SOW-04:section-C)"`
- Whether `held/ls-notation`/`origin/feat/ls-notation` were actually retired per RULING-080's
  grant remains, per this chain's own SOW-03 archaeology recon, unestablished by any document —
  unchanged by this session, not re-investigated here (out of this SOW's scope, a branch-hygiene
  question not a build target).

## F. Resume pointer

Cursor NOTATION-RECONCILE-04 (SHIPPED). Branch
`feat/notation-reconcile-broad-table-verbalizer-recon` @ `d6b92f03` in worktree
`/Users/rodbot/code/zeroemployeeorg/ducktyper-notation-reconcile` (isolated, not the shared
primary checkout). Fixture `961-fixture-broad-table-verbalizer-fallback`, real mp4 at
`/Users/rodbot/Documents/SA_Media/renders/episodes/961-fixture-broad-table-verbalizer-fallback/
961-fixture-broad-table-verbalizer-fallback_9x16_social.mp4`. Full gate (hygiene-check, lint-ci,
typecheck, test) green on the branch. Not pushed, not merged — Master's to land per this
session's instructions. RULING-081 §3's comparison is now measured AND wired as a real opt-in
capability, not merely argued — Master/operator disposition on whether it becomes a wider default
is the only open question this SOW hands up, and nothing is blocked on it.

NOTATION-RECONCILE-SOW-04-broad-table-fallback-shipped
