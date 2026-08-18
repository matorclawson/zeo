---
ruling: "293"
title: "covers-SOW-7's fix solved collision-uniqueness, not comic-cover quality: the operator's
  own eyes reject the shipped episodeCover rotation (DossierRow/SignalSplit) as flat,
  sparse, 'low budget' -- CTR-grade comic-cover polish is a distinct, unmet bar from
  variant-distinctness, and the richer comicCover/ design set that might clear it has
  never actually been rendered to a real PNG"
authority: operator
scope: "project:ducktyper"
status: SUPERSEDED
superseded_by: "294"
supersedes:
requested_by: "operator, live in-session (2026-08-18): direct visual inspection of the
  covers-full-sweep-batch1-v2 stream's real rendered output (900, 943, 954, 962) -- verdict
  'covers are not unique' (954/962 share the drift-field diagonal template, palette-swap
  only) and, independently and more importantly, 'they look so basic... not at all like a
  comic cover... low budget and not ultra polished,' explicitly against a CTR / 4-figure-
  cohort-sales bar, contrasted with 'the old ones... were always the same, but they did
  look pretty'"
created: 2026-08-18
updated: 2026-08-18
landing_commit: self
binds: [covers]
binds-class: role
conformance: "covers' next SOW ships: (a) a REAL render (not source-reading) of at least
  HeroSpotlight, EnsembleStage, and TypographicDrama from comicCover/designs/ against a real
  fixture episode, at delivery resolution, viewed directly -- these have never reached a PNG
  anywhere on disk per this ruling's own check (find across SA_Media returned zero hits);
  (b) an honest verdict on whether that set clears the CTR/comic-cover bar as-is, ports with
  modification, or the whole vocabulary needs a genuine redesign pass -- not a default
  assumption that 'more designs exist so wiring them in is the fix'; (c) if redesign is
  needed, the redesign explicitly borrows or matches whatever made the legacy
  comic-primitives/ComicCover.tsx (695 lines, comparatively feature-dense: gradient-
  atmosphere backgrounds, layered composition) read as 'pretty' to the operator historically
  -- treat that component as a real design reference, not dead weight to delete; (d) the
  episodeCover rotation is not resumed/expanded to more of the 66-episode sweep until a
  design change lands and gets its own operator eye-verdict on a small batch (3-5 episodes),
  not a blind continuation of the paused sweep on the current 2-design set"
genre: ruling
---

# RULING-293 — covers pass the collision check, fail the eye: flat is not comic-grade

> **SUPERSEDED by RULING-294** (2026-08-18, same day). Two independent design-literate
> reviews arrived after this ruling landed, delivering a precise diagnosis and an
> implementable slot-based spec that supersedes this ruling's own looser "go render
> HeroSpotlight and see" conformance line. This ruling's §0/§1 findings (dead whitespace,
> corner-sticker character, flat single-diagonal composition, comicCover designs never
> rendered) stand as correct and are incorporated into RULING-294's diagnosis. Kept on
> disk per this corpus's own discipline (RULING-291's `supersedes:` chain precedent) --
> not deleted, not edited to pretend it said something else.

## 0 — what happened

`covers-SOW-7` (merged, RULING-290's charter) built `@sa/covers`, a shared `pickDesignFrom`
registry, and two new Remotion-native `episodeCover` designs (`SignalSplit`, `DossierRow`) to
replace the single hardcoded fallback RULING-290 diagnosed. Its own gate was collision
detection: a `verify-cover-variant-collisions.mjs` tool confirming no two episodes land the
same `(variant, palette)` pair. That gate passed and I verified it myself last session
(viewed real PNGs, ran the tool).

The `covers-full-sweep-batch1-v2` stream (dispatched this session to re-render episodes after
the disk-full incident wiped `renders/episodes/` entirely) has been producing real output
against that same 2-design rotation: 900, 943, 954, 962 rendered clean, collision-free per
the tool.

The operator reviewed those actual renders directly and rejected them on two grounds:

1. **954 and 962 still read as the same cover.** Both use the `SignalSplit`-family diagonal
   cut, same character pose and corner placement, same thin underline accent -- only the
   accent/background color differs (orange/teal vs. orange/teal-adjacent). The
   collision-detector's `(variant, palette)` key treats these as distinct because the
   *palette* token differs, but a human glancing at an Instagram grid does not parse palette
   tokens -- they parse composition. **Passing the mechanical uniqueness gate and passing the
   human eye are different bars**, and RULING-290's conformance line never separated them.

2. **Independent of duplication, the covers "look so basic... not at all like a comic
   cover... low budget."** I viewed 900, 943, 954, 962 myself before this ruling: 943 has a
   large dead-whitespace gap consuming roughly the middle third of the frame; all four use a
   small corner-placed character sticker, thin sans-serif headline type, and a single flat
   diagonal color block as the only compositional device. Against a CTR / 4-figure-cohort
   sales bar, this reads as a slide-deck title card, not a comic-book cover.

## 1 — what I checked before ruling (textual, pending behavioural proof in §2)

`packages/comic-episodes/src/components/EpisodeCover.tsx` rotates only between two
`episodeCover/designs/`: `DossierRow.tsx` (280 lines) and `SignalSplit.tsx` (329 lines) --
both flat single-diagonal-block layouts per direct read. `comicCover/designs/` holds three
more built-out designs never wired into this path: `HeroSpotlight.tsx` (347 lines --
torn-flag diagonal, an issue-marker circle sized as a genuine visual peer to the title per
its own inline design-rules comment, an atom-ring ornament, and a hero-scale character at up
to 0.76 of frame width on 9x16, vs. the small corner sticker the shipped designs use),
`EnsembleStage.tsx` (273 lines), `TypographicDrama.tsx` (216 lines). A fourth option,
`comic-primitives/ComicCover.tsx` (695 lines -- "legacy," explicitly kept as "real prior art,
still a fully valid layout" per `EpisodeCover.tsx`'s own comments), is wired in as an explicit
`design: "comic-cover"` override but is not part of the auto-rotation the sweep is using.
This is very likely what the operator means by "the old ones... were always the same, but
they did look pretty" -- RULING-290's own original complaint was that this component *never
varied*, not that it looked bad.

**I attempted to render `HeroSpotlight` directly this session to confirm or refute that it
actually clears the bar, and could not** -- `sa-image generate-animated-comic-cover
--design=hero-spotlight` failed twice on `page.goto: Target page, context or browser has
been closed`, consistent with genuine Playwright/Chromium resource contention (27 live
`chrome-headless-shell` processes running concurrently from the paused sweep stream and two
other in-flight streams at the time of the attempt, confirmed via `ps aux`), not a code
defect. **This is explicitly a textual claim pending behavioural proof** -- source code
reading a design as "richer" does not establish that it renders well or reads as
comic-grade. §2 below charters the actual render as the next act, in a clean stream
worktree rather than Master's own congested session.

A repo-wide search (`find /Users/rodbot/Documents/SA_Media -iname "*comicCover*" -o -iname
"*HeroSpotlight*" -o -iname "*EnsembleStage*"`, and `find . -path "*/renders/comics*"
-iname "*.png"`) returned **zero PNGs** for any comicCover design, anywhere. This set has
never been rendered and judged, only written and read. Same trap RULING-290 named once
already (designs existing on disk but never reaching a real render) -- recurring in a new
location.

## 2 — what this does NOT do

Does not declare `HeroSpotlight`/`EnsembleStage`/`TypographicDrama` the fix. Does not
declare a from-scratch redesign necessary either. Both are live possibilities; §2's
conformance line above requires the actual render-and-look before either is decided. Does
not touch `comicCover`'s or `videoCover`'s own live pipelines (unaffected by this finding --
this is specifically about the `episodeCover` numbered-episode rotation). Does not re-open
`covers-SOW-7`'s collision-detection work, which remains correct and necessary -- just not
sufficient on its own.

## 3 — disposition

The paused `covers-full-sweep-batch1-v2` stream stays paused (Master's live instruction,
predating this ruling by minutes) until a design change lands and clears a small
operator-reviewed batch (3-5 episodes) -- not resumed blind on the current rotation. A new
SOW is chartered against this ruling's conformance line next.

## CHANNEL AUDIT

Operator's verdict is a direct quote, recorded verbatim in `requested_by`. The rendered
PNGs I compared against were viewed directly this session (900, 943, 954, 962), not taken on
a stream's report. The "never rendered" claim for comicCover designs is a real `find`
across the actual media root and repo, re-runnable. The render-attempt failure is recorded
honestly as inconclusive/contention-caused, not silently dropped or claimed as a negative
finding about the design itself.
