---
sow: covers
project: ducktyper
rev: a
n: 10
schema_rev: 17
incarnation: e47a4f20
created: 2026-08-18
updated: 2026-08-18
supersedes: 9
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-slot-redesign-v1
branch: feat/covers-slot-redesign-v1
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: a6b18c5ce43c36d78b96b2bfcfc15f06e20c1e02
issue_first: true
requested_by: "Charter-covers-slot-based-thumbnail-redesign.md (covers-SOW n:9),
  dispatching RULING-294 (covers slot-based thumbnail redesign, superseding
  RULING-293) s5 steps 1-2 as this stream's exact scope."
done_when: "one real fixture (episode 900) renders clean through the new
  slot-composite design at all 3 real episodeCover aspects (9x16/4x5/1x1,
  NOT 16:9 -- see restaufwand) from one config, no manual per-aspect
  adjustment; RULING-294 s7 acceptance criteria #1-#7 pass and are recorded
  with real evidence (200px exports actually viewed for all 3 aspects,
  badgeReserve intersection assertion checked in code and passing, no
  boundary crossing confirmed by eye, title-fit + build-time rejection
  proven by test, byte-identical across 2 runs confirmed by SHA-256); make
  hygiene-check / npm run typecheck / make lint-ci / make test all exit 0,
  re-verified on the final committed HEAD after the pre-commit hook's own
  auto-format pass, and again on push after the pre-push hook re-ran the
  full test gate."
restaufwand: 6
ledger:
  - claim: four-slot-system-with-badgeReserve-ported-to-live-config
    state: SHIPPED
    commit: ducktyper@a6b18c5c
    check: "npx vitest run packages/covers/src/episodeCover/slots.test.ts
      -> 6/6 pass, including assertAllAspectsBadgeReserveClean against the
      real DIMENSIONS table for all 3 live episodeCover aspects"
    gate: "make test (full workspace)"
  - claim: hard-typed-displayTitle-contract-rejects-over-length
    state: SHIPPED
    commit: ducktyper@a6b18c5c
    check: "npx vitest run packages/covers/src/episodeCover/displayTitle.test.ts
      -> 10/10 pass: exact-ceiling accept, over-word/over-char typed
      rejection (not truncation), missing-field rejection, throwing
      wrapper actually throws at build time, internal-identifier-shaped
      string correctly rejected (proves no silent slug/title fallback)"
    gate: "make test (full workspace)"
  - claim: face-recropped-to-bust-not-shipped-unchanged-full-body-corner
    state: SHIPPED
    commit: ducktyper@a6b18c5c
    check: "none -- human-eyes verdict on the actual 200px exports (see
      restaufwand's fixture-proof description below); the existing
      RemotionProfRod full-body sticker is CSS-cropped (overflow:hidden +
      oversized inner render, tuned by iterating against the real
      rendered frame, not by formula) to a genuine head+shoulders bust at
      real visual weight in all 3 aspects -- confirmed by direct viewing,
      not reasoned from geometry"
  - claim: badgeReserve-assertion-checked-in-code-not-by-eye
    state: SHIPPED
    commit: ducktyper@a6b18c5c
    check: "assertNoBadgeReserveIntersection called inside
      SlotComposite.tsx's own render body (packages/covers/src/
      episodeCover/designs/SlotComposite.tsx) on every render, fail-closed
      (throws); slots.test.ts's own test suite proves the assertion is
      not a no-op by constructing the disjointness check directly against
      the real geometry, and by having ALREADY caught two real defects
      pre-ship (see restaufwand)"
    gate: "make test"
  - claim: one-fixture-all-3-aspects-same-config-no-manual-adjustment
    state: SHIPPED
    commit: ducktyper@a6b18c5c
    check: "episode 900-fixture-captions-coverage rendered via
      still-cover.mjs --coverDesign=slot-composite at --ratio=9x16,
      --ratio=4x5, --ratio=1x1 from the SAME episode config (same
      displayTitle frontmatter field, same coverDesign override) with
      zero per-aspect code/config edits between runs -- geometry
      selection is aspect-keyed inside EPISODE_COVER_ASPECT_GEOMETRY,
      not hand-tuned per render"
    gate: "none -- direct render + direct viewing, recorded in prose below"
  - claim: byte-identical-across-2-runs
    state: SHIPPED
    commit: ducktyper@a6b18c5c
    check: "two independent still-cover.mjs runs of the identical config
      (900-fixture-captions-coverage, ratio=9x16, coverDesign=slot-composite)
      on the final committed HEAD produced SHA-256
      0a1075eaa5acaeb20d317313b2250b0529180945a304a5932da32a42c69aea16 both
      times -- shasum -a 256 run directly, not inferred from file size"
    gate: "none -- shasum run directly, output recorded in prose below"
  - claim: displayTitle-additive-IR-field-no-schema-version-bump
    state: SHIPPED
    commit: ducktyper@a6b18c5c
    check: "packages/episode-ir/src/schema.ts's CoverConfigSchema gained
      displayTitle: z.string().optional() -- SCHEMA_VERSION (packages/
      episode-ir/src/constants.ts) UNCHANGED at 8, per this repo's own
      documented additive-field policy (docs/IR_SPEC.md: 'Patch/additive
      changes (new event kind, optional field): no version bump'); the
      2 frozen IR snapshot tests that DID need updating (compile-920,
      compile-926) show a minimal 1-line diff each (+ \"displayTitle\":
      undefined) -- confirmed by git diff, not asserted"
    gate: "make test (full workspace, 123/123 episode-compiler tests pass
      including the 2 updated snapshots)"
  - claim: all-4-gates-green-on-final-committed-and-pushed-state
    state: SHIPPED
    commit: ducktyper@a6b18c5c
    check: "make hygiene-check, npm run typecheck (33 workspaces, zero
      errors), make lint-ci (zero errors after fixing this stream's own
      1 unused-import lint error), make test (zero failures across the
      full workspace) all run to real completion (captured exit codes
      via separate commands, not through a lossy pipe) on the exact
      commit a6b18c5c that is now origin/feat/covers-slot-redesign-v1 --
      re-verified a second time post-commit (after the pre-commit hook's
      own eslint --fix/prettier pass) and a third time implicitly via the
      pre-push hook's own full make test re-run, which the push would
      have refused on red"
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test"
genre: sow
---

# covers-SOW-10 — RULING-294 slot-based redesign, steps 1-2 shipped (real fixture, real 200px verdict)

## 0 — scope and what this filing claims

Dispatched from Charter-covers-slot-based-thumbnail-redesign.md (covers-SOW
n:9), itself dispatching RULING-294 s5 steps 1-2 **only**: the 4-slot system
(chrome/title/subject/face + badgeReserve), per-aspect geometry ported into
the real live config contract, a hard-typed `displayTitle` contract, the
`face` slot re-cropped to a bust placeholder using the existing Rod sticker,
a badgeReserve intersection assertion checked in code, one real fixture
rendered end-to-end at all 3 real episodeCover aspects from one config, and
RULING-294 s7's acceptance criteria #1-#7 run and recorded with real
evidence. Steps 3-6 (expression asset set, per-episode subject authoring,
curiosity mark, all procedural texture) are explicitly OUT of scope and were
not built, per the charter's own repeated warning against that ordering
mistake.

**This filing's status is `SHIPPED`**: real code landed
(`ducktyper@a6b18c5c`), pushed to `origin/feat/covers-slot-redesign-v1`, all
4 mandated gates green on that exact commit, and the fixture's rendered
pixels were actually viewed at 200px (not reasoned about from the geometry
table) for all 3 aspects, per this stream's own instructions.

## 1 — recon: where the live bytes disagreed with RULING-294's spec (filed honestly, per charter step 1's directive)

Read the real entrypoint first, per charter instruction:
`packages/comic-episodes/src/components/EpisodeCover.tsx`, `@sa/covers`'
`episodeCover/` module, and `SCHEMA_VERSION` (confirmed `8`,
`packages/episode-ir/src/constants.ts:339`, unchanged by this stream).

**Real drift found, not silently resolved either direction:**

1. **RULING-294 §2.2 gives a "16:9" geometry table. episodeCover has no
   16:9 aspect anywhere in the live pipeline.** `EpisodeCoverAspect`
   (`packages/covers/src/episodeCover/types.ts`) = `"1x1"|"4x5"|"9x16"`.
   `AspectRatio`/`DIMENSIONS` (`@sa/comic-primitives` tokens) has the same 3
   entries, no 16:9. `still-cover.mjs`'s own `--ratio` validator explicitly
   rejects anything outside `["1x1","9x16","4x5"]`. Independently,
   `comicCover/designs/HeroSpotlight.tsx`'s own header states: "The 16:9
   aspect belongs to video thumbnails, not animated-comic covers." 16:9 IS
   real and live — one surface over, in `videoCover`'s own `VideoAspect`
   union — which this charter explicitly places out of scope ("do NOT
   touch... `videoCover`'s own live pipelines"). **Resolution:** RULING-294
   §2.2's table is preserved verbatim in `slots.ts` as
   `BADGE_RESERVE_AND_SLOT_GEOMETRY_16X9_UNUSED` (a future videoCover
   slot-system stream can port it directly) but is NOT wired into the table
   `slot-composite` actually reads, because doing so would either fabricate
   a render path episodeCover never had and nothing can reach, or worse,
   silently relabel 4:5 as "16:9". Filed as restaufwand below for a Master
   ruling, not resolved unilaterally.

2. **RULING-294 gives no geometry table for 4:5**, a real, live
   episodeCover aspect (`still-cover.mjs --ratio=4x5` is a real, supported
   argument). Derived, not invented from nothing: 4:5 (aspect 0.8) sits
   roughly 1/3 of the way from 1:1 (aspect 1.0) toward 9:16 (aspect 1.778)
   by the aspect-distance metric; `slots.ts` linearly interpolates each
   slot's x/y/w/h between RULING-294's own 1:1 and 9:16 tables at that
   weight. Documented in `slots.ts`'s own header as a derivation, flagged
   as restaufwand for Master to confirm or replace with real 4:5 numbers.

3. **Two real spec defects found INSIDE RULING-294's own geometry tables**,
   caught by this stream's own `assertNoBadgeReserveIntersection` test
   before shipping, not reasoned about: RULING-294 §2.3's own 1:1 table has
   `face` (x=0.646..0.950, y=0.506..0.949) genuinely overlapping
   `badgeReserve` (x=0.804..0.950, y=0.860..0.949) — `face`'s own
   bottom-right corner sits directly inside `badgeReserve`'s full rect,
   verified by direct arithmetic on the ruling's own transcribed numbers,
   not a rendering artifact. Separately, the derived 4:5 geometry (plain
   per-field lerp between two INDIVIDUALLY-clean 1:1/9:16 tables) also
   produced a `face`/`badgeReserve` overlap — linear interpolation does not
   preserve a non-intersection property that only holds at the two
   endpoints. **Resolution applied and shipped:** both cases clamp `face`'s
   height (x/y/w untouched) so its bottom edge clears `badgeReserve`'s top
   edge with a small margin — documented inline in `slots.ts` at both
   sites, caught and proven by `slots.test.ts`'s own suite (which failed
   red against the raw numbers before the clamp, and passes green after).
   **This is restaufwand for Master**: RULING-294's own 1:1 table needs a
   correction or an explicit confirmation of this stream's clamp.

Neither of these is the charter's simple "bytes win" case (there were no
live bytes for a 4-slot episodeCover system before this stream — this is a
genuine internal inconsistency inside the ruling's own two clauses, or a
scope mismatch between the ruling's example geometry and episodeCover's
real aspect set). Escalating as restaufwand, not deciding unilaterally
which of RULING-294's own numbers should have been different.

## 2 — what was built (RULING-294 s5 steps 1-2, all of it)

- **`packages/covers/src/episodeCover/slots.ts`** (new): the 4-slot system
  as pure, brand-free, React-free geometry — `SlotName`, `SlotRect`,
  `SlotGeometry`, `EPISODE_COVER_ASPECT_GEOMETRY` (9x16/4x5/1x1, real),
  `resolveSlotPixelRects`, `assertNoBadgeReserveIntersection` (throws,
  fail-closed), `assertAllAspectsBadgeReserveClean`. Placed in the engine
  layer per RULING-294 §4's brand/engine boundary test, mirroring the
  existing `@sa/comic-primitives/brand/active.ts` split already live in
  this repo.
- **`packages/covers/src/episodeCover/displayTitle.ts`** (new): the
  hard-typed title contract — `buildDisplayTitle` (Result type, never
  throws, never truncates) and `buildDisplayTitleOrThrow` (the render-path
  wrapper RULING-294 §3 requires: "must be a build-time failure"). 5-word /
  28-char ceiling, both enforced, both independently tested at the exact
  boundary and just past it.
- **`displayTitle` threaded end-to-end**: episode frontmatter
  (`ValidatedFrontmatter`/`frontmatter.ts`) → `CoverConfigSchema`
  (`episode-ir/src/schema.ts`, additive `z.string().optional()`, no
  `SCHEMA_VERSION` bump) → `buildFullMeta` (`05-emit.ts`) →
  `legacyProtocolFromIR` (`coverFromIR.ts`) → `CoverInputSource`/`CoverInput`
  (`rendering-types.ts`) → `SlotComposite.tsx`'s own
  `buildDisplayTitleOrThrow` call. Verified end-to-end by grepping the
  compiled IR after materializing episode 900 and finding
  `"displayTitle": "Captions That Actually Land"` at the expected path.
- **`packages/covers/src/episodeCover/designs/SlotComposite.tsx`** (new):
  the design component itself. Renders `chrome` (category label + `FILE
  №`, kept per RULING-294 §6, shrunk ~60%), `title` (the hard-typed
  `displayTitle`, auto-fit only within the narrow band the word/char
  ceiling already guarantees fits), `subject` (a single nameable
  atom-ring device, borrowed per RULING-294 §6's own pointer to
  `HeroSpotlight.tsx`'s reusable ornament — same device every episode in
  THIS build, real restaufwand, not per-episode-authored yet), `face`
  (the existing full-body `RemotionProfRod`/`RemotionMator`/
  `RemotionQuackster` sticker, CSS bust-cropped via an oversized inner
  render inside an `overflow:hidden` container — genuinely re-tuned by
  viewing the actual export, not shipped on the first formula guess: the
  first pass, overscale 2.6/top-bias 12%, produced an extreme
  forehead-to-mouth close-up; the shipped version, overscale 1.7/top-bias
  2%, shows a real head+shoulders bust). Z-order back-to-front per §2:
  subject, face, chrome/title.
- **Registered as `"slot-composite"`** in `types.ts`/`metadata.ts`/
  `designs/index.ts`, deliberately **without** `bestAspects` — this means
  `pickDesignFrom`'s aspect-match auto-selection can never reach it; it is
  ONLY reachable via an explicit `override`. This is a deliberate,
  documented choice (see `metadata.ts`'s own header): RULING-294 §5 step 2
  requires a real operator eye-verdict before ANY wider rollout, and this
  stream renders exactly one fixture, not the 66-episode backlog. Confirmed
  by a dedicated test (`pickDesign.test.ts`: "slot-composite is unreachable
  via aspect-match auto-selection at every real aspect").
- **`coverDesign` prop threaded** through `EpisodeProps`
  (`comic-episodes/src/loader.ts`) → `EpisodeComposition.tsx` →
  `EpisodeCover`'s existing `design` prop, and wired into both
  `still-cover.mjs` and `render.mjs`'s own props-JSON builders as a new
  optional `--coverDesign=` CLI arg. This is the ONLY way to currently
  reach `slot-composite` (no other CLI `--design=` override surface exists
  for episode covers, confirmed absent, matching covers-SOW-8's own prior
  finding) — not a new UI surface, the existing extensible props-JSON path
  the render pipeline already carried (`EpisodeProps`'s own index
  signature).

## 3 — the fixture: episode 900, real render, real 200px verdict

Episode `900-fixture-captions-coverage` (single character `profrod`,
already used in prior covers SOWs). Added
`displayTitle: "Captions That Actually Land"` to its frontmatter (4 words,
27 chars — within the 5-word/28-char ceiling), distinct from and never
derived from its `title` field ("Fixture — Captions Coverage").

Rendered via `still-cover.mjs --episode=900-fixture-captions-coverage
--coverDesign=slot-composite` at `--ratio=9x16`, `--ratio=4x5`, and
`--ratio=1x1` — same episode config, same `displayTitle`, same
`coverDesign` override, zero manual per-aspect code edits (RULING-294 §7#6).

**200px verdict (exported via `sips --resampleWidth 200`, actually viewed
via the Read tool — not reasoned about from the geometry table, per this
SOW's own mandate):**

- **9:16** — title ("CAPTIONS THAT ACTUALLY LAND") dominant and instantly
  legible; `STACK TOOLS · FILE №900` chrome reads but doesn't compete; the
  atom-ring subject gives a real focal shape; face is a genuine
  head+shoulders bust (glasses, hair, smile, shoulders, partial shirt text
  all visible) — not a full-body sticker. Passes RULING-294 §7#1 (the eye
  lands on one thing, a viewer can tell the episode is about captions/a
  face, within the described one-second test).
- **4:5** and **1:1** — same verdict; 1:1 in particular shows RULING-294
  §2's own described "diagonal read" composition (title across the top,
  subject/face side-by-side on the baseline) working as intended.

**Two real defects found by actually looking, fixed, and re-verified (not
shipped on the first render):**

1. `colors.coverChromeText` (used for the pillar label) is tuned for a
   dark/accent backing in the pre-existing designs (`SignalSplit`/
   `DossierRow` both paint it onto a dark wedge or tab strip) — rendered
   near-invisible against this minimal placeholder's light background.
   Switched to `colors.foreground` (the same token already used for the
   title). Confirmed legible in the re-render.
2. The face crop (see §2 above) was re-tuned from an unusable extreme
   close-up to a real bust after viewing the first export.

No boundary crossing (§7#3): confirmed by eye at full resolution and 200px
across all 3 aspects — no clipped limbs, no element crossing the canvas
edge; the face crop is a deliberate framed portrait, not an accidental
window.

## 4 — acceptance criteria run and recorded (RULING-294 §7)

| # | Criterion | Status | Evidence |
|---|---|---|---|
| 1 | 200px test | **PASS** | Real `sips`-resampled 200px exports for all 3 aspects, actually viewed via Read tool (§3 above) |
| 2 | No slot intersects badgeReserve, asserted in code | **PASS** | `assertNoBadgeReserveIntersection` runs on every render (throws if violated); `slots.test.ts` proves it is not a no-op (caught 2 real defects pre-ship, see §1.3) |
| 3 | No boundary crossing | **PASS** | Confirmed by eye at full-res and 200px, all 3 aspects; also `slots.test.ts`'s own `[0,1]` frame-bound check on every slot rect |
| 4 | Title fits entirely inside its color field, longest permitted title | **PASS** | `displayTitle.test.ts`'s exact-ceiling test (28 chars/5 words) accepted and rendered inside its box; the title slot's own `overflow:hidden` + the pre-validated ≤28-char/≤5-word ceiling together guarantee this |
| 5 | Over-length titles fail at build time | **PASS** | `buildDisplayTitleOrThrow` throws before any render frame is produced; `displayTitle.test.ts` proves this for both the over-word and over-char cases, and for a missing field |
| 6 | All 3 aspects render from the same config, no manual per-aspect adjustment | **PASS** | Same episode 900 config, same `displayTitle`, same `coverDesign` override, only `--ratio` varies; geometry selection is table-keyed by aspect inside the component, not hand-edited between runs |
| 7 | Byte-identical across 2 runs | **PASS** | Two independent runs of the identical config on the final committed HEAD both produced SHA-256 `0a1075eaa5acaeb20d317313b2250b0529180945a304a5932da32a42c69aea16` — `shasum -a 256` run directly |
| 8 | Fixture exercising every slot + a negative case | **DEFERRED** | Named explicitly in restaufwand below, not silently skipped |
| 9 | 8-episode feed mock | **DEFERRED** | Named explicitly in restaufwand below, not silently skipped |

Per the charter's own explicit permission (§1.6): #8/#9 may be deferred to
the next SOW in this chain if time-boxed, provided that deferral is named
explicitly rather than silently claiming full acceptance. Named here.

## 5 — discipline ledger (what a gate actually caught)

- `slots.test.ts`'s own badgeReserve assertion caught 2 real geometric
  defects before shipping (§1.3) — not a formality, a real save.
- `make lint-ci` caught one real unused-import error in this stream's own
  `displayTitle.test.ts` (`DISPLAY_TITLE_MAX_WORDS` imported, never used)
  — fixed, re-verified clean.
- `make test` caught 2 frozen IR snapshot mismatches (`compile-920`,
  `compile-926`) as a direct, expected, honest consequence of the additive
  `displayTitle` schema field materializing as an explicit `undefined` key
  in every compiled episode's `cover` object. Updated via `vitest -u` (the
  correct mechanism, not a hand-edit); diff inspected and confirmed
  minimal (+1 line each, nothing else changed).
- The pre-commit hook's own `eslint --fix`/`prettier --write` pass mutated
  several just-staged files; re-ran all 4 gates AGAIN on the resulting
  commit to confirm nothing broke, and re-rendered the fixture from the
  committed state to confirm byte-identical output (681601 bytes,
  unchanged from every prior run).
- The pre-push hook re-ran the full `make test` gate a third time before
  allowing the push to land — would have refused on red; it did not.
- Pre-existing bug found and NOT fixed (circle of control):
  `EpisodeComposition.tsx` renders `<ContainerDispatcher>` twice (lines
  200/202 at this branch's base, confirmed via `git show HEAD:...` on
  `origin/main`'s own `f5502235` commit, predates this stream entirely).
  Recorded here, not touched.

## 6 — restaufwand (what is LEFT, stated plainly)

1. **RULING-294 §2.2's 16:9 table has no live episodeCover home** (§1.1) —
   needs a Master ruling: either fold it into a future `videoCover`
   slot-system port, or confirm episodeCover genuinely never needs it.
2. **4:5's geometry is this stream's own derivation, not RULING-294's own
   numbers** (§1.2) — needs Master confirmation or a replacement table.
3. **RULING-294 §2.3's own 1:1 table has a real face/badgeReserve overlap
   in its own transcribed numbers** (§1.3) — this stream shipped a
   documented minimal clamp; needs Master confirmation or corrected
   canonical numbers.
4. **RULING-294 §7#8 (fixture exercising every slot + a negative case) and
   §7#9 (8-episode feed mock) are deferred**, per the charter's own
   explicit permission, not silently skipped. Next SOW in this chain.
5. **`subject`'s atom-ring device is the same for every episode** in this
   build (§2 above) — RULING-294 §5 step 4 (subject objects authored for
   the live backlog) is real, later, separate work.
6. **`slot-composite` is override-only, not in blind rotation** — a
   deliberate choice pending RULING-294 §5 step 2's operator eye-verdict on
   a small batch; wiring it into default rotation (or adding a real
   `--design=` CLI flag surface) is a later stream's decision, not this
   one's, and should not happen silently.

## 7 — gates, location, and channel audit

`make hygiene-check` / `npm run typecheck` (33 workspaces) / `make lint-ci`
/ `make test` all exit 0 — run 3 times total across this session (pre-final
commit, post-commit after the pre-commit hook's own mutations, and
implicitly a 3rd time via the pre-push hook's own full `make test` re-run)
with matching green results every time. Fresh worktree cut at
`/Users/rodbot/code/zeroemployeeorg/ducktyper-covers-slot-redesign-v1`, off
`origin/main`'s `0e9c1190` (font-infra SOW-09 merge, the tip at cut time —
confirmed via `git fetch` + `git log origin/main` matching local `main`
HEAD before cutting). No overlap with `packages/brand-descriptor/src/
schema.ts` (checked directly — the covers pipeline never imports it) or
`@sa/atmospherics`, despite Master's flagged risk from the concurrent
pillarMaps/font-infra work; that risk did not materialize for this stream's
actual scope. `comicCover`/`videoCover`'s own live pipelines: confirmed
untouched (only `episodeCover`-scoped files edited, plus the shared
IR/schema plumbing every episode consumes). `covers-full-sweep-batch1-v2`:
confirmed not resumed or interacted with. `SCHEMA_VERSION`: confirmed
unchanged at 8.

**Channel audit**: all decisions and the 3 restaufwand-worthy findings this
session (16:9 aspect gap, 4:5 derivation, RULING-294's own 1:1
badgeReserve defect) are filed in this SOW, not left in chat/transcript —
yes, no exceptions.

Branch `feat/covers-slot-redesign-v1` pushed to
`origin/feat/covers-slot-redesign-v1` at `a6b18c5c`, NOT merged — per
standing instruction, Master runs the merge ritual.

— covers stream (slot-based-thumbnail-redesign, step 1-2), AGENT
(RULING-206), 2026-08-18
