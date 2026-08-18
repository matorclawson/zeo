---
sow: covers
project: ducktyper
rev: d
n: 12
schema_rev: 17
created: 2026-08-18
supersedes:
status: DRAFT
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: TBD
last_host: rodbot
issue_first: true
done_when: "step 1 of RULING-297 s6 lands and is proven first (one cover rendered from an
  episode's own richest real moment through compile()/the episode renderer, not the
  standalone cover renderer) before any later step is claimed done; a real batch of >=20
  episodes' covers regenerated under the new architecture; the feed-distance gate
  demonstrably rejects a deliberately-duplicated cover in a fixture test; RULING-297 s7's
  acceptance criteria run and recorded with real evidence (grid test, badge-reserve
  assertion, byte-identity, title legibility at 200px); make hygiene-check / npm run
  typecheck / make lint-ci / make test all exit 0 in a fresh worktree"
restaufwand: 2
requested_by: "RULING-297 (covers v2 -- a cover is a frame, not a form), superseding
  RULING-294/295 in full. Marked URGENT by the operator."
genre: sow
---

# Charter — covers v2: a cover is a frame, not a form (RULING-297)

## 0 — what this is, and why it supersedes the last two charters

RULING-297 supersedes RULING-294 and RULING-295 in full — not an amendment, an
architectural pivot. **Read RULING-297 in full before starting; it is dense on purpose,
every section is load-bearing.** The short version: the just-merged slot system
(`covers-SOW-10`, `covers-SOW-11`) was built correctly against its own spec and still
produced 24 covers that read as one cover, because the spec never included a mechanism that
FORCES novelty — it only asked for it in prose. RULING-297's fix: covers become one-frame
episode renders through the SAME `compile()`/renderer pipeline every episode already uses
(no separate cover-specific renderer to keep rich), plus a feed-distance gate that makes a
too-similar cover an actual build error.

**This is marked urgent by the operator. Move fast, but the sequencing in RULING-297 §6 is
explicit that step 1 alone is expected to fix most of the problem — land and prove that
first, in isolation, before building the rest on top of it.** A fast wrong foundation is
slower than a right one.

## 1 — scope (RULING-297 §6's 7 steps — this charter dispatches all 7, sequenced)

1. **Delete the glyph library and the standalone cover renderer path. Wire covers through
   `compile()` as one-frame IRs, rendered by the SAME renderer episodes use.** Prove ONE
   cover renders from a real episode's own richest moment before touching anything else.
   This is the highest-priority, highest-leverage step — budget real time here even if later
   steps get compressed.
2. Six archetype geometries (face-hero/scene-hero/object-hero/split/silhouette/text-hero) ×
   3 aspects = 18 real geometries. Chrome overlay plane. Title plate per archetype.
3. Character variant + expression rotation (verify the real variant count/registry against
   actual bytes — RULING-297 does not claim an exact number, don't invent one either).
   Remove the character's rounded-rect frame box; sticker sits in the world with its own
   cut-line + soft ground shadow.
4. Background rotation: hue schedule across the brand's palette + the dynamical field
   (`@sa/dynamics`), full bleed, cream as one world among several not the default.
5. **The feed-distance gate** — `CoverSignature` (archetype/dominantHue/characterVariant/
   expression/world/phash), build-time rejection with a stated reason on any axis match
   against the last N covers, deterministic re-roll on rejection
   (`hash(episodeId, 'cover', attempt)`). This is not optional scope — RULING-297 names it
   as the mechanism v1 structurally lacked.
6. Texture pass — extend `@sa/motion`'s existing contour-perturbation-adjacent machinery
   (already built and operator-approved for the motion-residual work, don't rebuild),
   Poisson-disk particle placement + correlated field, baked film grain. LAST, per
   composition-before-texture (already-established, still binding).
7. Regenerate a real batch — ≥20 episodes' covers under the new architecture, laid out as a
   200px grid for the operator's own review.

## 2 — what NOT to do

Do not build texture (step 6) before steps 1-5 land and pass — RULING-297 §6 and its own
predecessor RULING-294 §5 both warn against this exact ordering mistake, twice now. Do not
keep the old `SubjectDevice.tsx`/`subjectLibrary.ts` path running alongside the new one "just
in case" — RULING-297 conformance (b) requires deletion as a cover-subject source, not a
parallel option. Do not touch `comicCover`'s own live pipeline (still out of scope). Do not
let this block on or get blocked by the concurrent rename work (`rename-sovereignagents-
zeroemployee-v1`) — independent, no real dependency between them. Do not skip the feed-gate
fixture test (RULING-297 §7 item 7) — a gate that exists but is never proven to actually
reject anything is not a real gate.

## 3 — gate

`make hygiene-check` / `npm run typecheck` / `make lint-ci` / `make test`, all green, fresh
worktree rebased onto current `origin/main` (moved many times today — check real drift, not
just conflict-free rebase; the covers package itself has been touched by 3 prior merges
today alone). Real render evidence — actual images, actually viewed at 200px, per
RULING-297 §7's acceptance bar, judged against real episode content not reasoned about from
architecture.

## 4 — resume pointer

Read RULING-297 in full first. Then read `covers-SOW-11`'s own filed SOW (what you're
replacing — understand what worked structurally about it, e.g. the `displayTitle` contract
and `badgeReserve` assertion, both explicitly KEPT per RULING-297 §0/§4, before deleting
what doesn't carry forward). Then start at RULING-297 §6 step 1 — prove the one-frame
compile()-path render works for a single real episode before building anything else.
