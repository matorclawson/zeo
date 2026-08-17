---
ruling: "290"
title: "The COVERS-DESIGN-01 fix was real but partial: it only derives background/pose variety
  for episodes WITHOUT hand-authored coverPoses/coverBackground frontmatter -- 11 episodes
  DO hand-author it, 8 of them independently picked the identical variant: drift-field
  (a copy-paste-default pattern, confirmed at bytes: 958 and 981 collide exactly), and a
  genuinely richer 3-design comic-book-cover-layout system already exists and ships for
  comic-slides and HUD content but was never adopted by the numbered-episode pipeline;
  separately, the companion-PNG feature has only actually run on 9 of 66 episodes"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session (2026-08-17): direct visual inspection naming
  958-fixture-furniture-depth and 981-fixture-matern-residual-channels as sharing a cover,
  and naming that comic-slides/HUD cover-design machinery already exists and is not
  reaching the numbered-episode pipeline"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [covers]
binds-class: role
conformance: "covers' next SOW(s) ship: (a) a non-destructive lint/verify gate flagging
  hand-authored coverBackground.variant(+palette) combos shared by more than a stated
  threshold of episodes, per this ruling's own rejection of silently overriding
  hand-authored frontmatter; (b) a real design assessment (not just a recommendation) of
  whether packages/image/src/covers/comicCover's 3-design registry (EnsembleStage/
  HeroSpotlight/TypographicDrama) can be adapted for the numbered-episode cover path, with
  a genuine scoped build if the assessment says yes, or a clearly-reasoned charter-level
  decision to build an equivalent design-registry natively for episodes if porting proves
  a rewrite in disguise; (c) a real re-render sweep plan covering the accurate target list
  (57 of 66 episodes never re-rendered since the derive-from-IR fix or the companion-PNG
  feature shipped, not the smaller bubble-only sweep list), batched sensibly, executed at
  least in a first real batch, not merely planned"
genre: ruling
---

# RULING-290 — covers, read again: partial fix, real remaining gaps

## 0 — what happened

`COVERS-DESIGN-01`/its charter fixed a real defect this session: episodes with NO
`coverPoses`/`coverBackground` frontmatter used to collapse to one hardcoded default. That fix
is real, merged, and independently re-verified (5-episode before/after comparison, viewed
directly). But the operator, watching real output again, found the underlying complaint —
"covers all look the same" — still true in practice, for two reasons the earlier work's own
scope correctly, but incompletely, left standing:

**(1) Hand-authored frontmatter is immune to the fix by design, and is where the real
collisions live.** `958-fixture-furniture-depth.md` and `981-fixture-matern-residual-
channels.md` BOTH hand-author `coverBackground: {variant: drift-field}` — confirmed directly at
bytes, not inferred. A corpus grep found 11 episodes with hand-authored cover frontmatter; 8 of
them independently picked `variant: drift-field`, a clear copy-paste-default pattern across
episodes authored at different times, not deliberate per-episode choice. `956-fixture-source-
card-github-outlet` has NO cover frontmatter at all and has never been re-rendered since the fix
landed, so it still shows pre-fix output. The earlier charter's own design choice — "an author's
explicit choice still wins outright" — was correct given its scope (don't silently override
human intent), but it means the 11 hand-authored episodes are now the WORST-performing group for
visual uniqueness, since they are the one category the automatic-derivation fix cannot touch.

**(2) A genuinely richer cover-design system already exists, ships for other content types, and
was never adopted by the numbered-episode pipeline.** `packages/image/src/covers/comicCover/
designs/` has THREE distinct real React layout components (`EnsembleStage.tsx`,
`HeroSpotlight.tsx`, `TypographicDrama.tsx`) plus real selection logic (`pickDesign.ts`),
serving the comic-slides/`content/protocols/` pipeline via `generate-animated-comic-cover`. A
structural sibling, `packages/image/src/covers/videoCover/` (`PullQuote.tsx`/`HUDHeadline.tsx`/
`DataCallout.tsx` + `pickVideoDesign.ts`), serves the HUD daily-post pipeline. The numbered-
episode cover system (`ComicCover.tsx`/`EpisodeCover.tsx`) has exactly ONE layout — it varies
background variant/palette/pose (what this session's earlier fix improved), never the
COMPOSITION itself. This is real, substantial, already-built capability the operator correctly
identifies as not reaching the content type that most needs it.

**Confirmed, not assumed: porting the existing 3 designs is a real engineering decision, not a
config flag.** A direct comparison of `HeroSpotlight.tsx` against `ComicCover.tsx` found
different rendering roots (Remotion `AbsoluteFill`/cross-fade vs. a plain Playwright-still div
tree), different character-count models (`ComicCover`'s 3-branch 1/2/3+-character layout logic
vs. `HeroSpotlight`'s single-character-only slot), and different prop shapes
(`ComicCoverDesignProps{width,height}` vs. `ComicCoverProps{aspectRatio}`). The character-
rendering substrate underneath (`@sa/render-remotion`'s `RemotionMator`/`toMatorVariant`) IS
shared. This is a real, scoped, non-trivial build — not a rewrite of the whole pipeline, but not
a drop-in either.

**Separately confirmed: the companion-PNG feature (also shipped this session) has barely been
exercised.** Real count: 9 of 66 `content/episodes/*.md` files have a real `_cover.png` on disk,
all 9 as an incidental side effect of the speech-bubble fix's own re-render sweep, not a
deliberate cover-sweep. 57 episodes have never been re-rendered since either the derive-from-IR
fix or the companion-PNG feature shipped — a materially larger and different target list than
the bubble-only sweep's 6-7 episodes.

## 1 — the ruling

**(a) Detect hand-authored collisions; do not silently override hand-authored intent.** A
non-destructive lint/verify gate (this project's existing `verify-*` Makefile pattern, e.g.
`verify-variant-coverage`, is real precedent to follow) flags when N-or-more episodes' hand-
authored `coverBackground.variant`(+`palette`) combination collides, past a stated threshold.
This surfaces the punch list for human re-authoring rather than silently rewriting an author's
explicit choice — the same restraint the earlier charter correctly applied, extended to
DETECTION rather than override.

**(b) A real assessment, and a real scoped build if it holds, of design-registry adoption for
episode covers.** The implementing stream must go further than naming the tradeoff (already
done, see §0) — it must either (i) build a genuinely scoped adaptation letting numbered episodes
select among multiple real cover LAYOUTS (not just background variant), reusing the shared
character-rendering substrate and the `pickDesign`-style registry pattern already proven by the
comicCover/videoCover systems, or (ii) if the stream's own deeper investigation finds this is
actually a disguised rewrite not worth this charter's scope, say so explicitly with real
evidence, and this ruling's conformance is met by that honest finding plus a named follow-up
charter, not by silently deferring the whole question again.

**(c) A real re-render sweep against the ACCURATE target list.** 57 episodes, not 6-7. Batch
sensibly (the bubble-fix sweep's own group-1/group-2 batching precedent applies), execute at
least a genuine first batch as part of this ruling's own closure — a plan alone, with zero
episodes actually re-rendered, does not close this ruling, mirroring RULING-288(e)'s own
"required, not merely permitted" framing for its sweep.

## 2 — what this does not decide

Whether (a), (b), and (c) land in one SOW or several, and whether they run as one stream or
several concurrent ones, is Master's ordinary dispatch call. Whether the design-registry
adoption (b) becomes its own separate charter with its own operator-facing checkpoint (a new
visual system is exactly the kind of decision that may warrant a real design-genre filing per
RULING-286, comparing "port the 3 existing designs" against "build an episode-native registry
from scratch" as real approaches) is left to Master's judgment at charter-writing time, not
fixed here.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
