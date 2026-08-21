---
sow: rasa-hud
project: ducktyper
rev: d
n: 4
schema_rev: 17
incarnation: 642ad655
created: 2026-08-21
updated: 2026-08-21
supersedes: 3
requested_by: "operator directive 2026-08-21 (Master spawn, stream id hud-shorts-brand-and-safearea): 'the hud is still broken, it rendered for zeroemployeeorg and not for profrod, the text is bleeding on the top, on the bottom, everywhere' — RULING-343 §Priority-1/§4"
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/hud-shorts-brand-and-safearea
branch: stream/hud-shorts-brand-and-safearea
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: 5cdff2c66480280465221528e884c5a8b754e246
issue_first: true
ledger:
  - claim: dt-hud-render-brand-flag-real-and-working
    state: SHIPPED
    commit: "ducktyper@5cdff2c6"
    check: "dt hud-render --post=2026-08-21 --brand=profrod, fresh render, ffmpeg frame extraction, 17+ frames viewed directly across 9x16/4x5/1x1/16x9: PROF ROD / @PROFRODAI (x5 handles) / PROFROD.AI appear correctly everywhere brand chrome renders — title bar, social footer, CTA card. Separately re-ran with no --brand flag: ZERO EMPLOYEE ORGANIZATIONS / @zeroemployeeorg confirmed correct on the default path, unregressed. dt hud-render --help shows the --brand flag with its own description."
    gate: "direct frame extraction + visual inspection (operator-eyes-shaped check, no automated brand-string gate exists on this surface) — both brands independently re-rendered and viewed, not asserted from one render"
  - claim: safe-area-fit-check-fixes-confirmed-clipping-and-collision
    state: SHIPPED
    commit: "ducktyper@5cdff2c6"
    check: "fresh 9x16/4x5 renders (both --brand=profrod and default) on content/daily-posts/2026-08-21-skill-tool-boundaries.md — the exact post that showed the operator-flagged defect. Every MainScene frame across the full scene span viewed directly: zero text clipped at any frame edge (title now clears TopChrome with real margin on both ratios), zero character-overlapping-text collisions (the byline character sits clear of the 'why it matters' block on whichever side it occupies, confirmed on both 9x16-lower-left and 4x5-lower-right geometries). 1x1/16x9 (untouched by this fix, not exercised by the confirmed defect) independently re-verified clean, no regression."
    gate: "direct frame extraction + visual inspection at 1fps across full MainScene span, both aspect ratios, both brands — 4 separate render+verify cycles run this session as the fix was tightened, each one re-viewed on real bytes, not assumed from the code diff"
  - claim: safe-area-unit-tests-real-behavioral-assertions
    state: SHIPPED
    commit: "ducktyper@5cdff2c6"
    check: "npm test -w @sa/hud-sm-shorts -> 127/127 passing (24 new tests in tests/safeArea.test.ts: trivial-content-fits, realistic-overflow-caught using the operator-flagged post's own real content shape, byline-reserved-bottom exceeds bandBottom, byline-reserved-side matches BylinePortrait.tsx's own onLeft/sidePad geometry). Every assertion is behavioral (fit/scale/overflow outcomes against real geometry), not presence-only."
    gate: "npm test -w @sa/hud-sm-shorts"
  - claim: dt-verify-green-clean-after-a-real-self-correction
    state: SHIPPED
    commit: "ducktyper@5cdff2c6"
    check: "dt verify -> '✓ verify complete: pre-push gates pass' (doctor, hygiene-check, sfx-enum-check, capabilities-check, lint:ci across every package, full monorepo typecheck, full monorepo test suite, viz-discovery audit, verify-variant-coverage — all green). A real, named self-correction on the way here: after rebasing onto fresh origin/main, dt verify first failed with 14 @typescript-eslint/no-unsafe-* errors in packages/covers/src/protocolCarousel/assembleCarouselPdf.ts, a file this stream never touched. Initially suspected as a pre-existing trunk defect (that file's only author is an already-merged, unrelated commit); dispatched a background research agent to verify against a CLEAN throwaway worktree of origin/main with a fresh npm ci before accepting that conclusion — the agent found origin/main's own lint is clean, and the real cause was this worktree's own stale node_modules (pdf-lib, added by that same commit, was never installed here after the rebase pulled in the new dependency) plus a stale eslint cache file compounding it. Fixed with npm install (root) + invalidating node_modules/.cache/eslint; dt verify then passed clean end-to-end with zero exceptions needed."
    gate: "dt verify (full pre-push gate) — genuinely green, not a narrower substitute proof, after the real root cause (stale local install, not a trunk defect) was found and fixed"
open_questions: []
next_three_acts: ["report Priority 1 + Priority 2 fixes and both render paths to Master with this SOW's path", "if asked to extend safe-area coverage: MainScene169/MainScene11 (16x9/1x1) were NOT touched — not exercised by the confirmed defect, real disclosed restaufwand for a future rev if a post's content ever grows long enough to overflow those layouts too", "RULING-343 items 1/2/3/5 (narration-as-clock, screens/retirement, demo layer — item 4/character-stage-slot already confirmed satisfied by SOW-2) remain real, separate, still-deferred multi-session work — this dispatch was explicitly scoped to brand flag + safe-area/clipping only, per its own spawn instruction"]
restaufwand: 4
done_when: "MET this rev, scoped exactly to the spawn's own Priority 1+2: dt hud-render --brand=<id> resolves every visible brand string correctly (SHIPPED, frame-verified both brands) + zero text clipped/zero character-text collision on the operator-flagged post across all four aspect ratios (SHIPPED, frame-verified). NOT met, explicitly out of scope per spawn: RULING-343 items 1/2/3/5 (narration clock, screens/retirement+ink-budget, demo layer) remain deferred exactly as SOW-2 sized them — this rev did not touch them."
---

# SOW — rasa-hud · Rev D (n:4) · RULING-343 Priority 1 (real --brand flag) + Priority 2 (safe-area fit-check)

## Continuing this chain, new worktree, distinct from SOW-2's and SOW-3's

Dispatched under stream id `hud-shorts-brand-and-safearea`, a fresh worktree/branch
(`stream/hud-shorts-brand-and-safearea`, cut clean from `origin/main` at `bfbfb076`,
same base SOW-3 branched from) per `.claude/WORK-REPO.md`'s one-worktree-per-stream
rule. `zeo --locate rasa-hud` at session start reported `n: 3` as my next slot; by the
time I went to file, `rasa-hud-SOW-3-sparring-urgent-off-catalog-four-demands.md` had
already landed on `origin/main` from a concurrent stream (`hud-incident-ingress-trace`)
— re-ran `zeo --locate` fresh before filing and it correctly reports `n: 4`. Filed
under the existing `rasa-hud` chain because the spawn instruction named it directly
and RULING-343's own `folds_into:` anchors here.

## The real problem, exactly as the operator flagged it

The operator directly looked at `$SA_MEDIA_ROOT/renders/hud/2026-08-21/
2026-08-21_9x16_social.mp4` and reported: "the hud is still broken, it rendered for
zeroemployeeorg and not for profrod, the text is bleeding on the top, on the bottom,
everywhere." Two confirmed, separate defects:

1. **No brand flag/mechanism at all on `dt hud-render`.** `packages/cli/src/commands/
   render.ts`'s `runHudRender` had zero `--brand` handling (grep-confirmed), while its
   sibling `runComicSlidesRender` already had a real, working `--brand` flag following
   RULING-341 §3's own contract.
2. **Title text clipped at the top frame edge, content overlapping the character
   mid-paragraph.** Confirmed on real extracted frames from a fresh render, matching
   the operator's own description exactly.

## Read before this SOW

- `RULING-343-hud-shorts-brand-safety-incident-narration-clock-screens-demos.md` —
  full text, §4 (layout/chrome/safe-area).
- `RULING-341-comic-slides-chrome-v2-brand-contract-carousel-cover-gate-transcript.md`
  §3 — the shipped, proven brand-contract precedent for comic-slides
  (`packages/covers/src/protocolCarousel/resolveBrand.ts`).
- `rasa-hud-SOW-2-ruling-343-charter-incident-fix-plus-content-engine-rebuild.md` —
  this chain's own prior rev, which shipped RULING-343's priority-zero incident fix
  (the `act-engaged` asset removal + default-fallback root-cause fix) and did REAL,
  file:line-grounded recon on items 1-5 without shipping code for them — that recon
  (especially item 1's finding that `platformSafeZones()` is a fixed-fraction band
  with NO actual measurement pass) is exactly what this rev built the real fix from.
- `rasa-hud-SOW-3-sparring-urgent-off-catalog-four-demands.md` — a concurrent,
  unrelated rev on this same chain (Sparring's four off-catalog demands), landed
  between this stream's start and its own push. No overlap in files touched.

## Priority 1 — the real fix was smaller and more surgical than expected

Traced the full chain before writing any code, per the spawn's own instruction to
trace exactly why `SA_ACTIVE_BRAND` didn't work rather than assuming a novel
mechanism was needed:

1. **`packages/hud-sm-shorts/src/render/render.mjs` and `still.mjs` ALREADY had a
   working `--brand` arg**, wired to `SA_ACTIVE_BRAND` (`const brand = arg("brand",
   ""); if (brand) process.env.SA_ACTIVE_BRAND = brand;`) — the actual brand
   resolution mechanism (`@sa/brand-descriptor/select`'s `resolveActiveBrand()`, the
   ONE read site per R5a) was already real and already correctly wired through
   `hudBrand` in `descriptor.ts`, consumed by `BrandCharacter.tsx`, `BrandWatermark.tsx`,
   `VideoShell.tsx`'s status ticker (`hudBrand.descriptor.links`), and `CtaScene`'s
   close URL — all genuinely brand-descriptor-driven, not hardcoded, confirmed by
   direct grep across the package for `zeroemployee.org`/`Zero Employee
   Organizations` literals (the only hits found are dev-only `DEFAULTS` fixture
   content in `registry.ts`, gated behind `defaultProps` and unreachable for any real
   post render — confirmed by tracing `extract-post.mjs`, which has zero brand
   handling and supplies real content for every actual render).
2. **The entire gap was one layer up: `dt hud-render` (`packages/cli/src/commands/
   render.ts`'s `runHudRender`) never read a `--brand` flag and never passed it
   through to the npm script** — confirmed by direct read next to
   `runComicSlidesRender`, which already threads `--brand` exactly per RULING-341 §3's
   pattern (env pinned on the child process + a literal `--brand=` CLI arg).

**Fix:** threaded `--brand` through `runHudRender` (and, for consistency, `hud-still`
— `still.mjs` already parsed the same flag) the identical way `runComicSlidesRender`
already does. Zero new brand-resolution mechanism invented — this is pure CLI
plumbing closing a gap that was one layer removed from an already-correct system, not
a rebuild.

**Not touched, named honestly:** `dt ship --surface=hud` has no `--brand` flag either
(neither does `--surface=comic-slides`, on inspection) — a pre-existing, separate gap
in the `ship` command not named in this dispatch's own scope, real disclosed
restaufwand if `ship` is ever expected to carry brand selection.

## Priority 2 — safe-area fit-check, scoped to the confirmed defect

### Root cause, confirmed by direct code read + real frame extraction

`packages/hud-sm-shorts/src/brand/SceneBand.tsx` composes scene content with
`justifyContent: center` inside a fixed-pixel band (`hudScale.ts`'s `hudLayout()` —
`bandTop`/`bandBottom`/`padH`, hardcoded per aspect ratio). `fitDisplaySize`/
`fitSlamSize` (also `hudScale.ts`) are explicitly documented as "pure function(s) of
(ratio, text) — no measurement pass." When a scene's real content (tagline + heading +
bullets + hairline + "why it matters" block, on `content/daily-posts/2026-08-21-
skill-tool-boundaries.md`, `format: tool-of-the-day`) is taller than the band,
centering pushes overflow past BOTH edges — precisely the confirmed top-clipping, and
— because `BylinePortrait` renders on top (`zIndex: 100`) for this scene's entire
lifetime — a bottom overflow visually collides with the character.

### Comic-slides solver precedent: recon done, not ported

Per RULING-343 §4's own instruction to reuse the comic-slides occupancy model
(`packages/comic-primitives/src/layout/solver.ts`, RULING-338/341), dispatched a
research agent to read it in full before designing anything. Verdict, grounded in the
agent's own file:line citations: `solver.ts` is a 2,312-line discrete combinatorial
placement engine over character/bubble/lane/ring geometry — `Candidate` = lane × xSlot
× scale × ringAnchor × textWidth × split, ~700 lines of hard filters (H1-H18) specific
to "a character standing in a ground plane with a speech bubble on a ring around their
head." None of this is reachable or meaningful for HUD's actual need (a text stack in
a fixed band + one character stage slot, no bubbles, no lanes). **What genuinely
transfers as DESIGN, not code:** (1) real content measurement feeding the sizing
decision before render, not a heuristic trusted to "probably fit"; (2) fail-CLOSED —
log loudly rather than silently ship overflow. Built a new, much smaller (~220-line)
HUD-specific module on that design, not a port.

### What shipped

**`packages/hud-sm-shorts/src/brand/safeArea.ts`** (new): `fitSafeArea(ar, blocks,
opts)` — a synchronous, character-count-driven height estimator (same technique
`hudScale.ts`'s own `fitDisplaySize`/`fitSlamSize` already use for width-fitting,
extended to a real per-block line-count/height budget) that computes a uniform font
scale so a scene's content stack never exceeds its real available band height. Fails
loud (`fits: false`, dev-console warn) rather than silently shipping overflow past the
scale floor (0.72×, below which type would read as illegibly small on a phone screen
— a genuinely-too-long post should trim content, not shrink font indefinitely).

`bylineReservedBottomPx(ar)` / `bylineReservedSidePx(ar)`: the byline character slot's
REAL footprint, measured the same way `BylinePortrait.tsx` itself computes its own
position (bottom offset + 1.15× crop factor; bust width + side padding) — confirmed
this dispatch to be substantially larger than `hudLayout()`'s own `bandBottom` (on
9x16: ~711px real footprint vs. 420px `bandBottom`, even though `bandBottom` and
`platformSafeZones()`'s 22%-of-frame-height figure LOOK coordinated on paper). This
divergence is precisely why content sized to fit the nominal band still visually
collided with the character — the band and the byline's real reservation were two
separate, uncoordinated numbers.

**`SceneBand.tsx`**: added an optional `reservedBottomPx` prop (the real byline
footprint takes precedence over the nominal `bandBottom` in the CSS padding itself,
not just in the upstream fit-check's own estimate) and switched `MainScene916`'s
`align` from `"center"` to `"start"`. Centering was found empirically this dispatch to
redistribute "slack" space in a way that still crowded the top edge and the byline
corner even with a correctly-computed fit scale, when total content height sat close
to the band's own height — anchoring to `bandTop` (a reading column) is predictable
regardless of content length; centering is not, for a scene whose content length
varies a lot post-by-post.

**`ToolOfTheDay.tsx`**: wired `fitSafeArea` into `MainScene916` (the exact scene that
showed the confirmed defect), applying the resulting scale to every font size in the
stack; added a geometric side-exclusion margin on the "why it matters" block (the
last, tallest block, closest to the byline's row) on whichever side the byline
actually occupies — belt-and-braces with the vertical reservation, since a pure
height-estimate-based fix alone still left a one-line graze on real renders (this
dispatch's own iterative finding, see Discipline ledger below).

**A real, pre-existing bug found and fixed as a PREREQUISITE, not a drive-by:**
`MainScene` (the dispatcher) hardcoded `<MainScene916 ...>` for both `9x16` AND `4x5`,
but `MainScene916` internally hardcoded `hudType("9x16")`/`hudLayout("9x16")`
regardless of the real `ar` — so every 4:5 render silently used 9x16's type scale and
band geometry, meaning `LAYOUT["4x5"].bandTop` (120px) was NEVER actually exercised by
a real render until this dispatch's own routing fix exposed it. Once exercised, 120px
turned out not to clear `TopChrome`'s own real footprint (~140px) at all — raised to
170px, tuned alongside the `align="start"` fix (the two are not independent: an
`align="center"` scene can visually crowd the top edge regardless of `bandTop`'s
nominal value when content height sits close to the band's own height, which is what
made this bug hard to isolate — see the Discipline ledger's iterative account).

### Verified on real bytes, four separate render+verify cycles this session

Not a single-shot claim — the fix was tightened three times based on what real
extracted frames actually showed, each time re-rendered and re-viewed before moving
on (see Discipline ledger). Final state, confirmed on fresh renders under BOTH
`--brand=profrod` and the default, across `9x16`/`4x5`/`1x1`/`16x9`, sampling every
frame across the full `MainScene` span at 1fps:

- Title fully inside frame on both `9x16` and `4x5`, real margin under `TopChrome`,
  no more mid-glyph cut at the top edge.
- "Why it matters" heading/border/paragraph fully clear of the byline character on
  both the 9x16-lower-left and 4x5-lower-right geometries — zero overlapping text on
  every sampled frame.
- `1x1`/`16x9` (not touched by this fix — different template branches, not exercised
  by the confirmed defect) independently re-verified clean, no regression.
- Both brands (`profrod`: "PROF ROD" / "@PROFRODAI" / "PROFROD.AI"; default:
  "ZERO EMPLOYEE ORGANIZATIONS" / "@zeroemployeeorg") confirmed correct on the exact
  same fixed layout.

**Render paths for operator-eyes re-verification:**
- `--brand=profrod`: `$SA_MEDIA_ROOT/renders/hud/2026-08-21/2026-08-21_{9x16,4x5,1x1,16x9}_social.mp4`
- default (zero-employee): `$SA_MEDIA_ROOT/renders/hud/2026-08-21-zero-employee/2026-08-21_{9x16,4x5}_social.mp4`
  (a distinct directory this stream created — `dt hud-render`'s own output path has no
  brand suffix, so the default-brand render had to be copied out before re-rendering
  profrod back into the canonical `2026-08-21/` path).

## Discipline ledger — the iterative real story, not a clean-first-try narrative

This fix took four render→extract→view→adjust cycles to reach zero-collision, and
each wrong turn is named here rather than smoothed over:

1. **First render** (`bandTop` unchanged, `reservedBottomPx` wired,
   `align="center"` unchanged): title clipping fixed on 9x16, but the "why it
   matters" block's last line still grazed the byline's top pixels — the vertical
   reservation alone, with centering, wasn't quite enough margin.
2. **Increased `BYLINE_JITTER_MARGIN_PX` 48→90px, re-rendered**: 9x16 clean. But
   4x5 (untested until this point — `MainScene916` was still silently using 9x16's
   own `bandTop`/`hudType` at this stage) showed a DIFFERENT, worse defect: the title
   fully overlapping `TopChrome`, confirmed on real bytes. Traced this to the
   pre-existing `MainScene`-hardcodes-9x16-for-4x5 routing bug, named above.
3. **Fixed the routing bug** (passed real `ar` through), **raised 4x5's `bandTop`
   120→170/260px experimentally, re-rendered**: an extreme diagnostic value (600px)
   proved the mechanism worked at all; a tuned value (170px) with `align="center"`
   still unchanged produced a NEW top-clip/byline-collision tension — raising
   `bandTop` enough to clear the chrome bar pushed centered content low enough to
   re-collide with the byline, and vice versa. This is what surfaced that centering
   itself, not just the margin constants, was the structural problem.
4. **Switched `align` to `"start"`, `bandTop` back to 170px, re-rendered**: title
   clipping fixed cleanly on both ratios. But the byline collision partially
   returned on the RIGHT side (4x5) since `align="start"` anchors from the top and no
   longer "spends" slack space fighting toward the bottom — meaning the vertical
   reservation's own height-ESTIMATE (not a live DOM measurement) needed to be
   exactly right, and it wasn't quite. Rather than keep inflating a single margin
   constant, added the geometric side-exclusion (`bylineReservedSidePx`) as a
   belt-and-braces mechanism that holds regardless of the estimate's exact accuracy —
   confirmed this needed to apply on BOTH sides (9x16-left collided on its own
   heading/first-lines, 4x5-right on its paragraph's last lines), not just the one
   side first suspected.
5. **Final render, all four cycles' fixes combined**: zero clipping, zero collision,
   confirmed across all sampled frames, both brands, both affected ratios.

A separate, smaller finding: a stalled `npx vitest run -w @sa/hud-sm-shorts` (piped
through `tail`, wrapped in `npm exec`) sat with near-zero CPU for several minutes with
no output — traced to the npm-wrapper's own overhead/buffering, not a real hang;
running `vitest` directly inside the package directory completed the full 127-test
suite in under 5 seconds every time thereafter. Named so a future rev doesn't
misdiagnose the same wrapper behavior as a real stall.

## `dt verify` — genuinely green, after a real self-correction on the way

`dt verify` passes clean end-to-end: doctor, hygiene-check, sfx-enum-check,
capabilities-check, `lint:ci` across every package, full monorepo typecheck, full
monorepo test suite, viz-discovery audit, and `verify-variant-coverage` all green.

**A real self-correction, named plainly rather than smoothed over:** after rebasing
onto fresh `origin/main`, `dt verify` first failed with 14
`@typescript-eslint/no-unsafe-*` errors in `packages/covers/src/protocolCarousel/
assembleCarouselPdf.ts` — a file this stream never touched. The initial hypothesis was
that this was a pre-existing trunk defect: `git log` on that file shows its only
author is commit `0e327e06`, "feat(comic-slides): carousel cover (S0), outro slide,
and PDF export — RULING-341 §4," already on `origin/main` before this stream's own
rebase, and this chain's own immediately-prior rev (`rasa-hud-SOW-3`) reports `dt
verify` green at `aea7b14c` cut from `bfbfb076` — `0e327e06` landed strictly after
that push. Rather than accept that hypothesis and report a broken trunk to Master
unverified, dispatched a background research agent to check it against a CLEAN
throwaway worktree of `origin/main` (fresh `npm ci`, zero branch changes). **The
hypothesis was wrong**: `origin/main`'s own lint is genuinely clean. The real cause
was local — this worktree's `node_modules` was stale (`pdf-lib`, the dependency
`0e327e06` added, was never installed here after the rebase pulled in the new
`package.json` entry, so type-aware ESLint rules fell back to `any` on every pdf-lib
call), compounded by a stale `node_modules/.cache/eslint` cache file masking the fix
even after a root `npm install`. Fixed with `npm install` (root) to pick up `pdf-lib`,
then invalidating the stale eslint cache file — `dt verify` then passed clean with
zero exceptions needed, the genuine full gate, not a narrower substitute.

This is named at this length deliberately: the almost-mistake here was filing a
"pre-existing trunk defect, not my problem" finding without independently verifying
it first — exactly the discipline RULING-292 names for a bypass citation applies
equally to a defect-attribution claim. Verifying before reporting caught a real
process error before it became a false report to Master.

## RULING-343 items 1/2/3/5 — explicitly NOT this dispatch's scope

Per the spawn's own explicit instruction: narration-as-clock, screens/retirement +
ink budget, and the demo layer remain real, separate, multi-session subsystem work,
sized honestly by `rasa-hud-SOW-2`'s own recon (8,525-line package, real gaps at every
item, zero shallow-implementation attempted). This dispatch did not touch them. Item 4
(character stage slot) was already confirmed satisfied by SOW-2's own finding
(`BylinePortrait.tsx` is already a reserved, fixed-position slot) — this dispatch's
own work on `bylineReservedBottomPx`/`bylineReservedSidePx` extends that finding by
giving OTHER content a real way to respect that reservation, not by building a new
character-placement mechanism.

## Merge ritual — explicitly NOT done by this stream

Per `.claude/WORK-REPO.md` and root doctrine: this stream does not merge to main.
Branch `stream/hud-shorts-brand-and-safearea` cut fresh from `origin/main` at
`bfbfb076`, rebased cleanly onto `origin/main` at `dd61f43a` before push (zero
conflicts), committed at `5cdff2c6`, `dt verify` green (genuinely, after the
node_modules/eslint-cache self-correction above), pushed to
`origin/stream/hud-shorts-brand-and-safearea` — the pre-push hook's own full `dt
verify` gate passed on the actual push. Master's own independent re-verification is
expected and welcomed.

## Resume pointer (if a fresh Claude picks this up)

1. Read this SOW in full, then `RULING-343` in full, then `rasa-hud-SOW-2` for items
   1/2/3/5's own real recon (unchanged, still accurate) if continuing that work.
2. `MainScene169`/`MainScene11` (16x9/1x1) were not given the safe-area fit-check —
   they were not exercised by the confirmed defect and read clean on direct frame
   inspection this rev, but they have no structural protection against a future post
   whose content grows long enough to overflow them. Applying `fitSafeArea` there
   would follow the exact same pattern this rev used for `MainScene916`.
3. `dt ship --surface=hud` (and `--surface=comic-slides`) have no `--brand` flag —
   a separate, pre-existing gap, real disclosed restaufwand.
4. If `dt verify` ever fails on a file you never touched right after a rebase: check
   `npm install` was re-run and consider invalidating `node_modules/.cache/eslint`
   before concluding trunk is broken — this rev's own near-miss (see the `dt verify`
   section above) was a stale local install, not a real defect, and independent
   verification against a clean worktree caught it before it became a false report.
5. `work_worktree` above is still provisioned, on the pushed branch — either continue
   on it or provision a fresh worktree per `.claude/WORK-REPO.md`.

## Channel audit

All decisions this session filed in this SOW. No side-channel chat decisions.
`open_questions: []` — the `align="center"`-vs-`"start"` fork and the vertical-vs-side
exclusion design were genuine mid-session judgment calls, resolved and documented in
the Discipline ledger above (with the full iterative reasoning, not just the final
answer), not escalated, since RULING-343 §4 delegates the exact layout mechanism to
the build stream and names only the acceptance bar (zero clipping, zero collision).
