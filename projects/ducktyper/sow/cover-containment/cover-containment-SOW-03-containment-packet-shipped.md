---
sow: cover-containment
n: 3
rev: a
schema_rev: 17
project: ducktyper
genre: sow
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-01'
updated: '2026-09-01'
supersedes: 2
requested_by: "DuckTyper Master dtm3, binding master-ducktyper-dtm3-20260901-1200, spawning this stream against cover-containment-SOW-01-charter.md's eight modifications, with a mid-task correction (cover-compiler-SOW-03-hero-story-capability-seam.md, org PR #277) and a blast-radius correction (registry/pickDesign.ts fan-out, videoCover/routingArchitecture.test.ts) both received and applied before this filing"
incarnation: cover-containment-exec-20260901
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cover-containment-exec
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-cover-containment-exec
branch: stream/cover-containment/exec-20260901
last_head_sow_repo: b826f214ecd5364756f2f09308be16a82889c6ce
last_head_work_repo: a92ceef25f4e3aefae03fa4277054cdf17d1d8f1
last_host: rodbot
issue_first: true
restaufwand: 1
done_when: "the nine-cell fixture re-runs end-to-end through the real pipeline and exits ZERO through both gates, with the four Operator-rejected cells contained-and-legible or refusing for a stable named reason, and the five clean cells rendering LEGALLY -- MET, see ledger; restaufwand 1 is exactly the one named escalation (q6 below), which is Master's/Sparring's to close, not this stream's"
open_questions:
  - id: q6-youtube-thumbnail-hero-refusal
    question: "Cell 001/youtube-thumbnail/hero-spotlight (one of the Operator's four rejections) now refuses with a stable, real reason -- UnsupportedCoverDesignTargetError / NO_COMPATIBLE_COVER_DESIGN, fired by the DECLARED_SUPPORT gate because hero-spotlight's supportedAspects is [1x1,4x5,9x16], never 16x9 (this design's own header rule 5 always said 16x9 belongs to video thumbnails, not comic covers -- this packet did not narrow it, it was never wide). Per the charter's own routing instruction, this seat did not decide whether that satisfies 'refuse for a stable named reason' or whether hero-spotlight must instead gain a real legal 16x9 layout. Stated plainly so the choice is visible: building a legal 16x9 for hero-spotlight would be a real, additional layout-design act (new bands, new floor-fit, new collision proof) this packet has not performed and was not separately instructed to perform -- it is available as follow-on work if Sparring/Master rule that direction."
    owner: master
    status: OPEN
ledger:
  - claim: sixteen-by-nine-first-class-never-aliased
    state: SHIPPED
    commit: ducktyper@09cc2064
    gate: "make verify-full"
    check: "targets/registry.ts's TARGET_GEOMETRY maps youtube-thumbnail -> 16x9 (already true post-PR#87, re-verified, not touched by this packet). Proven-to-fail control: targets/registry.test.ts's new 'supportedAspects vs bestAspects' describe block asserts a design whose bestAspects claims an aspect but whose supportedAspects omits it is REFUSED (UnsupportedCoverDesignTargetError), and the reverse (supportedAspects grants what bestAspects omits) is ACCEPTED -- proving bestAspects can never leak legality. Live proof: cell 001/youtube-thumbnail/hero-spotlight really refuses via NO_COMPATIBLE_COVER_DESIGN, never silently falls through to 1x1 (generation-log.txt, EXIT 1, real stderr captured)."
  - claim: one-promoted-layout-descriptor-consumed-by-render-and-gate
    state: SHIPPED
    commit: ducktyper@09cc2064
    gate: "make verify-full"
    check: "grep -rn 'plan.descriptor' packages/covers/src/comicCover/render.ts -> the SAME `plan.descriptor` object is passed BOTH to assertComicCoverLayoutOrThrow(design.name, plan.descriptor) and to renderComponent's props.layout, in that literal order, in the same function, no second construction anywhere. contract/types.ts's CoverLayoutDescriptor is the promoted type (the covers/Charter-covers-package-unification compiler nucleus's own pre-existing, zero-consumer type -- this packet is its first real adopter, not a second parallel shape). Behavioral proof: comicCover/legalPlan.test.ts's 23 tests build real descriptors via planHeroSpotlight/planTypographicDrama/planEnsembleStage and assert on tier/box/fontSize fields the SAME object the gate and the React components read."
  - claim: measured-text-fit-against-production-font-metrics
    state: SHIPPED
    commit: ducktyper@09cc2064
    gate: "make verify-full"
    check: "coverFrame/titleFit.ts's fitTierFontSize (new, additive) does a deterministic bounded search (maxSizePx down to minSizePx, integer steps) using @sa/comic-primitives/brand/fontMetrics's loadFontMetrics -- REAL per-glyph advance data generated from the actual font files (RULING-332's own 'ONLY text-measurement path'), never a flat ratio. legalPlan.test.ts's own first assertion pins PROTOCOL_975's title/description to the charter's exact named 61-char/260-char strings (not synthetic stand-ins) and both fit-or-refuse correctly across all three designs. make test -w @sa/covers: 43 files, 690 tests, all green."
  - claim: collision-graph-fails-closed
    state: SHIPPED
    commit: ducktyper@09cc2064
    gate: "make verify-full"
    check: "coverFrame/gate/assertComicCoverLayout.test.ts, 19 tests -- SIX independent proven-to-fail controls, each shown RED for its OWN reason and GREEN once the one defect is corrected, and each asserted NOT to fire the other checks' reasons (independence, not just 'something reds'): edge clipping (EDGE_CLIPPING), title-character collision (TITLE_SUBJECT_COLLISION vs TEXT_OCCUPIED_COLLISION distinguished by tier), text-on-text collision (TEXT_TEXT_COLLISION, plus a direct test of the literal 2%-short-side dilation boundary), sub-floor title/dek/metadata (three independent SUB_FLOOR_* reasons at three different floors), the 16x9-to-1x1 alias (targets/registry.test.ts, see the sixteen-by-nine claim above), and an impossible title (legalPlan.test.ts's 1000-word title case -> stable SUB_FLOOR_TITLE, real character count in the detail string, never truncated)."
  - claim: independent-post-render-painted-bounds-probe
    state: SHIPPED
    commit: ducktyper@09cc2064
    gate: "none -- this claim's own check IS the gate; see detail"
    check: "packages/covers/scripts/probe-painted-bounds.mjs, run against REAL rendered PNG bytes (sharp), never against the descriptor's own claimed numbers -- three independent pixel-level checks (ink presence in a run's own declared box; a gap-contamination check sampling the strip BETWEEN adjacent declared items; mobile-scale ink sparsity at the 200-CSS-px resize). Manually run against all SIX real legal fixture renders this session produced -- all six pass clean at both canonical and 200px-mobile scale. Proven-to-fail: two of its three reason codes were independently driven RED-then-GREEN by planted descriptor mutations in this session (NO_INK_PAINTED and INK_TOO_SPARSE_AT_MOBILE_SCALE, both against the real 001/linkedin-carousel/hero-spotlight PNG) -- reported in full below, including the THIRD reason code's real limitation this seat could not close in the available time (see s5). 10 pure-geometry unit tests (probe-painted-bounds.test.mjs) cover the two exported pure helpers (gapStripBetween, edgeFraction) without needing a real PNG."
  - claim: nine-command-fixture-re-run-passes-both-gates
    state: SHIPPED
    commit: ducktyper@09cc2064
    gate: "make verify-full"
    check: "The exact nine cells named in SPARRING-FIXTURE-COVER-CANDIDATES-OPERATOR-DIRECTED-2026-09-01.md, re-run end-to-end through `npm run cli -w @sa/image -- generate-animated-comic-cover`, --brand=zero-employee pinned explicitly on every invocation, output under $SA_MEDIA_ROOT/renders/zero-employee/covers/cover-containment-20260901/ (never renders/covers/ ambient). generation-log.txt holds every command and its real, directly-captured exit code (never piped through tail). 6/9 EXIT 0 (the five clean cells plus the previously-rejected 001/linkedin-carousel/typographic-drama, now rendering LEGALLY, not merely refusing); 3/9 EXIT 1, each a real IllegalCoverDesignError or UnsupportedCoverDesignTargetError with a machine-readable reason (never a crash, never a hang). The auto-selected and explicit --design=hero-spotlight renders of 001/linkedin-carousel are BYTE-IDENTICAL (sha256 verified), reproducing the original fixture's own determinism finding under the new pipeline."
  - claim: operator-eyes-on-mobile-publishability
    state: PLANNED
    check: "none -- per the charter's own gate order (SOW-01 s6), this checkpoint is requested ONLY after Sparring grades the fixture through both gates. This stream does not request it and did not self-grade any render."
---

# SOW-03 — The cover-containment packet: eight modifications, shipped, one routing question open

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** SHIPPED ·
**Supersedes:** SOW-02 (whose q1/q2 escalation is answered — see s0)

## 0 — What was waiting, and what answered it

SOW-02 blocked this packet's dispatch on two questions. Both were answered by
the Principal before this seat was spawned, and both are carried forward
here as **binding, not re-litigated**:

- **q1 (tier vocabulary)** — msg_1b6a34f3, ratified msg_2d73bf59: semantic
  role selects the floor. `protocol.title`→title, `protocol.description`→dek
  (including TypographicDrama's footer paragraph — the run the Operator
  called "the subtitle"), pillar/series/issue label/issue number/combined
  kicker rows→metadata. **No ornamental exemption** — SOW-02's own lean
  (an exemption for decorative runs) is explicitly overruled.
- **q2 (modification 3 vs 8)** — same decision: **no yield**. Every title
  ≥24 CSS px, every dek ≥16 CSS px, every metadata run ≥12 CSS px, at the
  360-CSS-px viewport. The nine measured sub-floor runs SOW-02 found are
  real failures to correct. Reflow/resize/reposition is licensed;
  truncation and demotion are not.

A third, later correction (org PR #277, `cover-compiler-SOW-03-hero-story-
capability-seam.md`) replaced this seat's own inherited (and already twice
self-corrected) understanding of the hero-9x16 dependency with a binding
model: `bestAspects` is AUTO_PREFERENCE only, never legality;
`supportedAspects` (new) is DECLARED_SUPPORT; a design is EXPLICIT_ELIGIBLE
only when DECLARED_SUPPORT **and** a real planned layout both pass. This
SOW implements that model, not the array-only shortcut Master's own first
two passes at the correction each (correctly, on the record) retracted.

A fourth, mid-session correction from Master named three real blast-radius
facts (`registry/pickDesign.ts`'s three-way fan-out to episodeCover/
videoCover/comicCover, `videoCover/render.ts`'s own call to
`assertDesignSupportsTarget`, and `routingArchitecture.test.ts`'s literal
source-text assertion) — all three are addressed in s2/s3 below, with the
full monorepo test suite as the receipt.

## 1 — The eight modifications, disposed one by one

1. **16x9 first-class, never aliased.** Already true post-PR#87 in
   `targets/registry.ts`; re-verified, untouched. New: `assertDesignSupportsTarget`
   now consumes `supportedAspects` when present, falling back to `bestAspects`
   only for a design that has not declared it — this is the ONE place an
   alias could have leaked back in, and it is proven closed (ledger).
2. **One promoted descriptor.** `contract/types.ts`'s pre-existing, zero-
   consumer `CoverLayoutDescriptor` (org PR #250's compiler nucleus) is
   adopted as-is — this packet is its first real adopter, exactly per
   Sparring's PR #250 cosign ("the containment fix is the first adopter of
   the compiler architecture, not held behind its migration"). One
   descriptor object flows from `comicCover/legalPlan.ts`'s `plan*()`
   functions to BOTH the pre-render gate and the React paint — see ledger
   for the literal grep.
3. **Fit against real production metrics.** `coverFrame/titleFit.ts` gained
   `measureTextWidthPx`/`wrapLinesByMetrics`/`fitTierFontSize` (additive —
   every pre-existing export is untouched, every pre-existing test still
   passes byte-for-byte), built on `@sa/comic-primitives/brand/fontMetrics`'s
   real generated glyph-advance tables (RULING-332's "only measurement
   path"). Deterministic bounded search, per-tier floor, real strings.
4. **Collision graph fails closed.** `coverFrame/gate/assertCover.ts`
   gained `assertComicCoverLayoutLegal` (split into four named sub-checks
   — floors, edge-clipping, text-text collision, occupied-box collision —
   purely to keep cognitive complexity under this repo's own lint ceiling,
   no behavior change) plus the 2%-short-side dilation and a 3% safe-rect
   margin (this seat's own disclosed default; no prior comicCover safe-rect
   standard existed to inherit).
5. **Independent post-render probe.** `probe-painted-bounds.mjs` — see s5
   for the full, honest account including what it does NOT yet catch
   reliably.
6. **Stable machine-readable refusal.** `IllegalCoverDesignError` (code
   `ILLEGAL_COVER_DESIGN`) at the plan/gate level;
   `UnsupportedCoverDesignTargetError` (code `NO_COMPATIBLE_COVER_DESIGN`)
   at the declared-support level. Auto-selection (`registry/pickDesign.ts`'s
   new, optional, trailing `isLegal` parameter) filters illegal candidates
   before ranking; an explicit override is planned+gated downstream instead
   of being pre-filtered (an explicit request either renders legally or
   refuses named — it is never silently substituted for a different
   design).
7. **Proven-to-fail controls.** 19 tests in
   `assertComicCoverLayout.test.ts` plus targeted cases in
   `legalPlan.test.ts` and `registry.test.ts` — full list in the ledger's
   `collision-graph-fails-closed` entry.
8. **Nine-command fixture re-run.** s4.

## 2 — Blast-radius constraints, closed

Master named three real risks before this stream touched a byte. All three
are closed, with the monorepo's own test suite as the receipt:

- **`registry/pickDesign.ts`'s three-way fan-out.** The new `isLegal`
  parameter is a trailing, OPTIONAL 4th argument to `pickDesignFrom`, not a
  field on `PickDesignFromInput`. `episodeCover/pickDesign.ts` and
  `videoCover/pickDesign.ts` call sites are byte-identical text, pass
  nothing for it, and `isLegal` defaults to `undefined` — the filter is
  skipped entirely, so `byAspect`/ranking behavior for those two surfaces
  is unchanged. `registry/pickDesign.test.ts` gained 7 new tests exercising
  the parameter directly (SOW-03's own proof-sequence item 7: supported-
  but-not-preferred wins when nothing outranks it; preferred-but-illegal is
  skipped; an explicit override is never filtered) without touching a
  single pre-existing test's assertions.
- **`videoCover/render.ts` also calls `assertDesignSupportsTarget`.**
  Unmodified. Its call site passes video designs whose metadata rows
  declare only `bestAspects` (confirmed by direct read of
  `videoCover/designs/metadata.ts` — no `supportedAspects` field added
  there, out of this packet's scope). `assertDesignSupportsTarget`'s new
  `declared = design.supportedAspects ?? design.bestAspects` falls through
  to `bestAspects` for exactly this case — the same value, same branch,
  same outcome as before this packet existed.
- **`routingArchitecture.test.ts`'s literal source-text assertion.** NOT
  edited. This packet deliberately kept `assertDesignSupportsTarget(design,
  target)`'s call-site text and signature unchanged in both
  `comicCover/render.ts` and `videoCover/render.ts` — the new
  PLANNED_LEGALITY check (`planComicCoverLayout` +
  `assertComicCoverLayoutOrThrow`) is a SEPARATE call, added alongside, not
  folded into that one. `targets/registry.test.ts` and
  `routingArchitecture.test.ts` both still pass, unedited.

`make test -w @sa/covers`: **43 test files, 690 tests, 0 failures** (629
pre-existing + 61 new, zero regressions). `npm run typecheck` and
`npm run lint:ci` (ESLINT_STRICT=1, max-warnings=0) are green on both
`@sa/covers` and `@sa/image`.

## 3 — Two real production bugs found by actually running the pipeline (not by inspection)

Modification 3/4's own arithmetic passed every unit test against synthetic
data before either of these were caught — both were found ONLY by rendering
the real fixture through the real Playwright pipeline and looking at the
real PNG, exactly the "the render is the verdict" discipline this doctrine
names. Both are fixed, and both fixes are now load-bearing parts of
`comicCover/legalPlan.ts`, documented in-line with the real bug that forced
them (not scrubbed from the code — the wrong turn is the evidence the fix
was actually needed):

1. **CSS `letter-spacing` is invisible to glyph-advance summing.** Every
   metadata run in all three designs paints a tracked-caps treatment
   (`letterSpacing: 0.15em`–`0.28em`). The real render of
   `001/linkedin-carousel/hero-spotlight` showed the "series" run clipped
   at the canvas edge — text that measured legal by bare glyph-width
   summing physically ran wider once real letter-spacing painted. Fixed:
   `measureTextWidthPx`/`wrapLinesByMetrics`/`fitTierFontSize` all gained
   an optional `letterSpacingEm` parameter, applied at every metadata/dek
   call site where the design's own CSS uses it — conservative in the
   under-tracked (title) direction, where the default 0 can only ever
   over-estimate width, never hide a real overflow.
2. **A ribbon's own CSS padding is invisible to a text-only fitted box.**
   The pillar ribbon (HeroSpotlight and EnsembleStage both) paints real
   `padding` well beyond its fitted text — 1.9x/2.4x fontSize left/right
   for HeroSpotlight, `width*0.03`/`width*0.055` for EnsembleStage. The
   real render of `001/instagram-story/hero-spotlight` showed the ribbon's
   own arrow-tail chrome visually covering the "N°" issue-label entirely
   and clipping "001" — a real collision the pre-fix gate could not see
   because it only ever reasoned about the bare text box. Fixed:
   `inflateRunBoxWidth` widens a fitted pillar run's DECLARED box (for
   collision-gate purposes only, never for the font-size search itself)
   by the design's own real CSS padding, verified against each
   component's literal padding value at each call site. Band geometry
   (`bands.pillar`/`bands.issue`, EnsembleStage's own pillar band) was
   then re-tuned against the corrected, wider real footprint until the
   gate and the real render agreed — both are re-rendered and re-verified
   clean in s4.

Both bugs are now covered by this seat's real render evidence in s4 (the
SAME cells, before-and-after screenshots implicitly captured by the git
history of `legalPlan.ts`'s own band constants) — not merely by a unit
test against a synthetic box.

## 4 — The nine-cell fixture, re-run end-to-end

Ground: `npm run build-bundle -w @sa/image` (fresh bundle, this worktree),
`SA_MEDIA_ROOT=/Users/rodbot/Documents/SA_Media`, every command via
`npm run cli -w @sa/image -- generate-animated-comic-cover`, `--brand=zero-employee`
pinned explicitly on every invocation, output under
`$SA_MEDIA_ROOT/renders/zero-employee/covers/cover-containment-20260901/`.
Every command and its real, directly-captured exit code (never piped) is in
`generation-log.txt` beside the PNGs.

| Cell | Verdict | Reason (if refused) |
| --- | --- | --- |
| 001/linkedin-carousel/hero-spotlight (auto) | **LEGAL** | — |
| 001/linkedin-carousel/hero-spotlight (explicit `--design`) | **LEGAL**, byte-identical to auto (sha256 verified) | — |
| 001/linkedin-carousel/ensemble-stage | **LEGAL** | — |
| 001/linkedin-carousel/typographic-drama | **LEGAL** (was Operator-rejected; now renders, does not merely refuse) | — |
| 001/instagram-story/hero-spotlight | **LEGAL** (the hero-9x16 dependency) | — |
| 975/linkedin-carousel/ensemble-stage | **LEGAL** | — |
| 001/youtube-thumbnail/hero-spotlight | refuses | `NO_COMPATIBLE_COVER_DESIGN` — see q6 |
| 975/linkedin-carousel/hero-spotlight | refuses | `ILLEGAL_COVER_DESIGN` / `SUB_FLOOR_TITLE` — the 61-char title does not fit hero-spotlight's own title band (961.2x151.2px) even at the 24 CSS px floor |
| 975/linkedin-carousel/typographic-drama | refuses | `ILLEGAL_COVER_DESIGN` / `SUB_FLOOR_TITLE` — the same 61-char title does not fit typographic-drama's own (narrower, character-clearing) title band (745.2x291.6px) even at the 24 CSS px floor. The 260-char dek, by contrast, DOES fit this design at its own floor once the title band is sized correctly — the refusal here is on title, not dek. |

**Five of the charter's clean five are legal; the sixth "clean" fact
(001/linkedin-carousel/hero-spotlight's auto/explicit pair counting as one
cell) is the proven byte-identical determinism finding, reproduced under
the new pipeline.** One of the four Operator-rejected cells
(001/linkedin-carousel/typographic-drama) now renders LEGALLY — better than
the charter's own "contained-and-legible OR refuse" floor. The other three
rejected cells refuse for real, stable, machine-readable reasons — none of
the three refusals are a crash, a hang, or a silent fallback.

## 5 — The independent probe, reported with its real limitation named

`packages/covers/scripts/probe-painted-bounds.mjs` decodes real PNG bytes
(sharp) and reasons about actual pixels, never the descriptor's own claimed
numbers. Its own file header records TWO real, byte-verified wrong turns
before the shipped version (kept in the file, not scrubbed — the wrong
turns are the evidence the right one was actually tested against real
bytes):

- **v1** (global-median deviation) failed on every ribbon/kicker run —
  a solid decorative fill behind text creates TWO backgrounds in one
  window, which a single median cannot separate from text ink.
- **v2** (gradient + row/column density projection) also failed — a
  ribbon's own straight rectangular BORDER is the densest possible
  single-line signal, denser than real text, and tripped the same filter
  meant to exclude it.
- **v3 (shipped)** checks three narrower, independently-tractable things:
  ink presence in a run's own box, a gap-contamination check on the strip
  between adjacent declared items, and mobile-scale ink sparsity.

**All six real legal renders from s4 pass v3 clean at both canonical and
200-CSS-px mobile scale.** Three synthetic proof attempts (planted
descriptor mutations against the real `001/linkedin-carousel/hero-spotlight`
PNG) were run this session:

- **NO_INK_PAINTED** — proven RED (a run's box moved to a genuinely blank
  region) then GREEN (moved back). **Solid.**
- **INK_TOO_SPARSE_AT_MOBILE_SCALE** — proven RED (same mutation, checked
  at 200px) then GREEN. **Solid.**
- **GAP_CONTAMINATION** — two independent synthetic-mutation attempts
  (shrinking a run's declared width, then its declared height) did NOT
  reliably trip this reason code, though the check itself passes clean
  (no false positives) across all six real renders and its threshold
  (0.30 edge-density) is calibrated against the REAL measured background-
  texture noise floor (6%–16%) these designs' own `LivingBackgroundStatic`
  patterns produce. **This is an honest, disclosed partial verification,
  not a hidden gap:** the check is real and shipped, its non-false-
  positive behavior is verified against real renders, but this seat could
  not construct a clean synthetic RED proof for it within this packet's
  time budget, and says so rather than fabricating one. The real defect
  this check exists to catch (s3 item 2, the ribbon-covering-issue-number
  bug) was found and fixed by direct visual inspection and manual pixel
  measurement THIS session, not by this specific automated check —
  recorded honestly as the actual discovery path.

## 6 — Escalation (q6, the one open item)

See the frontmatter `open_questions` entry. Stated plainly: cell
`001/youtube-thumbnail/hero-spotlight` refuses with a real, stable,
non-crashing reason (`NO_COMPATIBLE_COVER_DESIGN`) because hero-spotlight
has never declared 16x9 support — its own design header has said "the 16:9
aspect belongs to video thumbnails, not animated-comic covers" since before
this packet existed. This seat did not build a legal 16x9 layout for
hero-spotlight and was explicitly instructed not to decide whether that is
required. **Routed to Master/Sparring, not decided here.**

## 7 — What this seat did NOT do (scope discipline)

- Did not touch `@sa/covers` public barrel (`src/index.ts`) — Master's
  fence flagged it as a shared conflict point; this packet needed no
  export from it.
- Did not touch `videoCover/designs/metadata.ts` or any videoCover design
  file — s2 shows why none was needed.
- Did not perform the `@sa/covers` compiler consolidation, the brand-first
  render-taxonomy migration, the S6 carousel containment fix, or D5-P3 —
  all explicitly out of scope per SOW-01 s5, none touched.
- Did not request Operator eyes — that checkpoint is Sparring's to open
  after grading, per the charter's own gate order.
- Did not decide q6 (s6) — escalated, not resolved unilaterally.

## 8 — Gate

`make verify-full`, full depth (clean install → build-brand →
generate-tool-tokens → content-gen → capabilities census → verify
[hygiene-check + lint:ci + typecheck + test, every workspace] → full build),
run to completion, exit code captured directly to a file
(`echo "EXITCODE=$?" >> log`, never through a pipe):

```
EXITCODE=0
```

Full-log enumeration (3200 lines), not marker-filtered: **zero** `FAIL`,
zero "N failed" test summaries, zero nonzero `npm error code` anywhere in
the whole log. 37 `Test Files` summary lines across every workspace; 36 read
`... passed ...`, one reads `1 skipped (1)` (`apps/preview`'s own
pre-existing visual-regression suite, 11 tests, already gated behind
browser/golden-image setup this repo does not provide by default — not
introduced by this packet, not in `@sa/covers`/`@sa/image`). One benign,
unrelated noise item: `apps/preview`'s own `palette-session-server.test.ts`
logs a `WebSocket server error: Port 24678 is already in use` to stderr
(a port collision with another process on this shared multi-seat host) —
the same test file still reports `✓ ... (5 tests)`, real pass, not masked.

`sow-lint` self-check run clean before filing (see this SOW's own commit).
