---
sow: covers
project: ducktyper
rev: b
n: 9
schema_rev: 17
created: 2026-08-18
supersedes:
status: DRAFT
lifecycle: DECISION-RECORD
done_when: "one real fixture renders clean through the new slot system at all 3 aspects
  (9:16/16:9/1:1) from one config with no manual per-aspect adjustment, RULING-294 s7
  acceptance criteria #1-#7 pass and are recorded with real evidence (200px export viewed,
  badgeReserve intersection assertion in code, no boundary-crossing, title-fit + build-time
  rejection proven, byte-identical across 2 runs), and make hygiene-check / npm run
  typecheck / make lint-ci / make test all exit 0 in a fresh worktree rebased onto current
  origin/main"
restaufwand: 4
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: TBD
last_host: rodbot
issue_first: true
requested_by: "RULING-294 (covers slot-based thumbnail redesign chartered), superseding
  RULING-293. Grounded in real evidence from covers-SOW-8 (5 real fixture renders: 900,
  943, 954, 962, 981, all viewed directly by the operator and Master before this charter)
  and two independent design-literate reviews relayed verbatim by the operator."
genre: sow
---

# Charter — covers slot-based thumbnail redesign (RULING-294)

## 0 — what this is

`episodeCover` (the numbered-episode-thumbnail rotation in `packages/comic-episodes/src/
components/EpisodeCover.tsx`, currently selecting between `@sa/covers`'
`episodeCover/designs/DossierRow.tsx` and `SignalSplit.tsx`) is rejected on real evidence:
5 real renders (900, 943, 954, 962, 981 — `covers-SOW-8`, all viewed directly, not taken on
report) show dead-canvas whitespace (up to ~65% of frame), cropped character limbs at frame
edges, title text overflowing its color field, a tiny corner-placed full-body character
sticker doing none of the click-work a face could, and zero per-episode subject information
once text is stripped. RULING-290's collision-detection fix (real and still necessary) never
addressed any of this — it solved token-distinctness, not human-eye distinctness.

**This charter is RULING-294 made dispatchable.** Read RULING-294 in full before starting —
it is not optional background, it IS the spec: exact per-aspect slot geometry (§2), slot
content rules (§3), the brand/engine placement boundary (§4), the build sequencing that
must not be reordered (§5, composition before texture), what to keep vs. redesign from the
existing corpus (§6), and the acceptance criteria that gate every claim of "done" (§7).

## 1 — scope, this SOW (RULING-294 §5 steps 1-2 only)

Build **only** RULING-294 §5's steps 1 and 2:

1. The 4-slot system (`chrome`/`title`/`subject`/`face`) plus the `badgeReserve` no-content
   region, with the exact per-aspect geometry tables from RULING-294 §2.1-2.3, ported into
   the real live cover-render config contract — **read the actual current bytes first**
   (`grep -rn "cover" packages/*/src --include=*.tsx -l`, find the real `EpisodeCover.tsx`/
   `@sa/covers` config shape, confirm `SCHEMA_VERSION` in `packages/episode-ir/src/
   constants.ts`) and file drift honestly if this ruling's spec and the live bytes
   disagree — do not silently pick one.
2. A hard-typed `title` contract (RULING-294 §3): a builder that rejects (typed failure,
   not silent shrink or overflow) a `displayTitle` exceeding 5 words / 28 characters. New
   `displayTitle` config field, never derived from episode slug/filename.
3. `face` slot re-cropped to bust framing at real visual weight (RULING-294 §3's ~30% of
   9:16 frame height) — **use the existing full-body Rod sticker asset SCALED/CROPPED as an
   explicit placeholder** (RULING-294 §5 step 1 explicitly permits this; the 5-expression
   asset set is step 3, NOT this SOW's scope). Do not ship the current small full-body
   corner placement unchanged.
4. `badgeReserve` intersection assertion in the renderer — checked in code (RULING-294 §3,
   conformance (d)), not left to eye review.
5. One real fixture rendered end-to-end through the new slot system, all 3 aspects (9:16,
   16:9, 1:1), from the same config, no manual per-aspect adjustment.
6. RULING-294 §7's acceptance criteria run and recorded for that one fixture — at minimum
   #1 (200px test), #2 (badgeReserve assertion), #3 (no boundary crossing), #4/#5 (title
   fit + build-time rejection), #6 (3-aspect render from one config), #7 (byte-identical
   across 2 runs). #8 (fixture exercising every slot + a negative case) and #9 (8-episode
   feed mock) may be deferred to the next SOW in this chain if time-boxed, but if deferred,
   name that explicitly as restaufwand — do not claim #7's acceptance criteria complete if
   #8/#9 are skipped without saying so.

**Out of scope for this SOW** (RULING-294 §5 steps 3-6, explicitly later work, name as
restaufwand if not reached): the 5-expression asset set, per-episode subject-object
authoring for the live backlog, the curiosity-mark config field, and all procedural
texture (wedge-contour GP perturbation, blue-noise particle scatter, correlated 2D field
modulation). **Do not build texture work in this SOW even if time permits** — RULING-294
§5 is explicit that building it before composition lands and passes is polishing the wrong
layer, and both source reviews independently warned against this ordering mistake.

Also out of scope: resuming `covers-full-sweep-batch1-v2` (stays paused, RULING-293
disposition still binding per RULING-294 conformance (f)); touching `comicCover`'s or
`videoCover`'s own live pipelines (this is `episodeCover` scope only); any `SCHEMA_VERSION`/
IR schema bump (if this work seems to need one, STOP and escalate to Master rather than
proceeding — RULING-294 §8).

## 2 — what to keep from the existing corpus (RULING-294 §6 — do not delete wholesale)

- The archival chrome system (category label / `FILE №` / wedge) — real and working, just
  shrink its weight (~60% of current) so it stops competing with the focal point.
- The `pickDesignFrom` shared registry pattern (`covers-SOW-7`) — the selection mechanism
  is sound; keep it, just point it at slot-based designs.
- `comicCover/designs/HeroSpotlight.tsx`'s torn-flag diagonal, atom-ring ornament, and
  issue-marker-as-visual-peer device — real reusable chrome material, read this file before
  redesigning `chrome` from scratch.
- The Rod sticker asset itself — kept, re-cropped, not replaced (this SOW just crops it;
  the real expression set is later work per §1 above).
- `verify-cover-variant-collisions.mjs` — still correct and required; this work adds a
  stricter bar on top, not a replacement.

## 3 — the gate

RULING-294 §7's acceptance criteria, at the scope named in §1.6 above. Real renders, real
frame extraction, real 200px-scale viewing (not "the geometry table implies it would look
right at 200px" — actually export and look, per this corpus's own textual-vs-behavioral
discipline). `make hygiene-check`, `npm run typecheck`, `make lint-ci`, `make test` all
green in a fresh worktree, re-verified after rebase onto current `origin/main` at merge
time (main has moved twice today already — `pillarMaps` burndown and `font-infra SOW-09`,
both touching `packages/brand-descriptor/src/schema.ts` and/or `@sa/atmospherics` — check
for real overlap before assuming a clean rebase).

## 4 — resume pointer for whoever picks this up

Start at RULING-294 §0's own first-moves block: grep for the real cover-render entrypoint,
read it in full, confirm `SCHEMA_VERSION`, and treat the live bytes as authoritative over
this document wherever they disagree. Then RULING-294 §2's geometry tables are the literal
spec to port. Do not skip straight to building without reading RULING-294 end to end —
it is dense on purpose; every number in it is load-bearing (both source reviews were
independently precise, and the precision is why this charter exists instead of a vaguer
"make it prettier" instruction).
