---
ruling: 059
title: "Social cards: thumbnail-scale legibility (smaller headshot, larger title, larger url mark) and scope extends to lab/videos/stack now"
authority: master
scope: stream:social-cards
status: SUPERSEDED
superseded_by: 060
supersedes: 058
requested_by: operator directive 2026-08-18 (viewed the shipped RULING-058 cards; headshot too large, title and url mark unreadable at thumbnail scale; extend scope to lab/videos/stack now)
created: 2026-08-18
updated: 2026-08-18
landing_commit: self
binds: [social-cards]
genre: ruling
conformance: "the social-cards stream's next SOW cites this ruling and its ledger's SHIPPED claims name both the resized template and the lab/videos/stack card outputs"
---

## 1 — THE FORK, AS POSED

RULING-058 shipped (`profrod-site@067704d`) and the operator reviewed the actual rendered
cards — not a mockup, the real `public/social/*.webp` output. Two corrections, both real,
both binding:

1. **The template was proportioned for a large preview, not the thumbnail scale social
   platforms actually render it at.** A feed thumbnail is small — the operator's own words:
   "the url is not readable at all at thumbnail size." §2d's headshot at 55-65% of canvas
   height and a url mark sized as "small... a signature mark, not a headline" were both
   reasonable at full 1200×630 preview scale and both wrong at the scale a viewer actually
   encounters this artifact.
2. **"Implement everything, we will forget about this later"** — the operator wants the
   lab/videos/stack follow-on (RULING-058 §2c named it, deliberately deferred) folded in NOW,
   not left as a second charter round someone has to remember to open. "We must have a
   consistent user experience" — a share card on courses but not on lab/videos/stack is an
   inconsistent experience across the same site, and the operator is closing that gap in one
   move rather than risking it sitting half-done.

## 2 — THE RULING

**This ruling SUPERSEDES RULING-058 in full** (per the ruling-authoring skill's own rule: a
decision change, not a wording clarification, gets a new number — RULING-058's §2c scope
line and §2d proportions are both changing, not just being explained better). RULING-058's
§2a (Python+Pillow), §2b (committed-artifact, pre-commit generation), and §2e (output path/
`.webp` format) are UNCHANGED and carried forward as-is — restated below for a single
complete reference, not re-argued.

**2a. Technical approach: unchanged from RULING-058 §2a.** Python + Pillow,
`scripts/social_card.py`, same convention as `svg_to_webp.py`/`fit_card_webp.py`, same
`--check` gate contract.

**2b. Generation trigger: unchanged from RULING-058 §2b.** Committed artifact, pre-commit,
folded into `make images`/`images-check`. No runtime/edge rendering.

**2c. Scope: ALL FOUR collections now — courses, lab (backed by `content/workflows/*.md`,
confirmed this session — the URL segment is `/lab/` but the content directory and
`src/data/workflows.ts` loader are named `workflows`; a stream must not create a
`content/lab/` directory by mistake), videos, and stack. articles/notes remain OUT OF SCOPE —
still correctly wired from before RULING-058, do not touch.** None of lab/videos/stack
currently declare an `image` field in their zod schema (`src/data/workflows.ts`,
`src/data/videos.ts`, `src/data/stack.ts` — confirmed by grep this session) — this is NOT a
blocker: the generated social card is keyed by `slug` + `title` alone (exactly how the
courses card already works, keyed off `course.slug`), so no schema change is required. Wire
`image={`/social/${item.slug}.webp`}` into each collection's `[slug].astro` the same way
courses now does it (`src/pages/courses/[slug].astro`'s current line is the reference
pattern). Content volume is currently sparse in these three collections (1 workflow, 1 video,
a handful of stack tools, measured this session) — build for the real schema regardless;
sparse today does not mean sparse permanently, and a stream should not special-case "only one
item" logic that breaks the moment a second one is added.

**2d. The template, REVISED — thumbnail-scale legibility is now the binding constraint, not
full-preview aesthetics:**

- **Canvas: unchanged, 1200×630px.**
- **Background: unchanged from RULING-058** — the `.chalkboard-panel` wash replicated in
  Pillow, same colors, same soft radial highlight character.
- **Headshot: SIGNIFICANTLY SMALLER.** Was 55-65% of canvas height; now target **28-35% of
  canvas height** — small enough that it reads as a recognizable mark/signature presence in
  the corner, not a co-equal visual element competing with the title for attention at
  thumbnail scale. Still right-aligned, bottom-anchored, still bleeding off the bottom/right
  edge rather than a centered inset — that framing choice from RULING-058 was correct and is
  kept; only the SIZE changes. The title's available width should grow to fill the space this
  frees up.
- **Title: SIGNIFICANTLY LARGER,** the dominant element of the card. Re-run the auto-fit/wrap
  algorithm's size ceiling upward now that the headshot takes less width — the title block
  should be sized so it is unmistakably legible when the entire 1200×630 card is displayed at
  roughly 300×157px (a realistic feed-thumbnail size — Twitter/X, LinkedIn, and Slack link
  previews commonly render in this range or smaller). Concretely: increase the auto-fit's
  maximum font size meaningfully above RULING-058's shipped values (the stream should measure
  its own prior output's actual point sizes and scale up from there, verified by rendering a
  card, shrinking the PNG to ~300px wide, and confirming the title is still readable at that
  size — not just readable at full resolution). Wrap-to-2-3-lines and no-truncation rules
  carry forward unchanged from RULING-058.
- **URL mark: SIGNIFICANTLY LARGER — this is the operator's most specific, most concrete
  complaint** ("the url is not readable at all at thumbnail size"). RULING-058 §2d called it
  "small... not a headline, does not participate in auto-fit sizing" — that instruction is
  RESCINDED. The url mark must be sized to survive the same thumbnail-legibility test as the
  title: render, shrink to ~300px wide, confirm `profrod.ai` is still actually readable, not
  merely present. It does not need to match the title's size, but it must clear a real
  legibility floor at thumbnail scale, not just look proportionate at full resolution. Keep
  Golden Brass, keep bottom-left placement, keep Routed Gothic.
- **No other structural change** — still title + character mark + url mark, no content-
  specific thumbnail/emoji compositing.

**2e. Output path and naming: unchanged from RULING-058 §2e**, extended to the new
collections' own slugs — `public/social/<slug>.webp` for every course, workflow (lab), video,
and stack-tool entry. `.webp` throughout.

## 3 — WHY (so a future Claude does not re-litigate this)

The RULING-058 template was designed and verified by viewing the rendered `.webp` at its
native 1200×630 resolution — a reasonable-looking card at that size can still fail completely
at the ~300px width a feed actually displays it at, because font x-height and fine detail
(exactly what a thin url mark is) degrade disproportionately faster than large shapes when
downscaled. This is the actual mechanism behind the operator's complaint, not a taste
disagreement: the previous verification step (view the full-resolution render) was
insufficient to catch a thumbnail-scale legibility failure, and this ruling's §2d instructs
the NEXT verification pass to explicitly include a downscale test, not just a full-res look.

Folding lab/videos/stack in now (§2c) rather than leaving them as a second charter round
follows the operator's own stated reasoning directly: a partially-applied site feature (cards
on courses, generic fallback everywhere else) is an inconsistent user experience across a
single site's own detail-page family, and the operator explicitly wants that risk closed now
rather than depending on someone remembering to reopen it later.

## 4 — WHAT THIS RULING DOES NOT DECIDE

Does not specify exact point-size numbers for the enlarged title/url mark or the exact percent
for the shrunk headshot — those are real implementation values a stream derives against real
downscaled-render verification (§2d's binding test), not values this ruling can correctly
guess without seeing them rendered. Does not change RULING-058's stance on articles/notes
(still out of scope) or on the graduation-headshot pose question for non-course collections —
§2c's wiring is now in-scope, but if the stream judges the graduation pose specifically wrong
for e.g. a stack-tool card, that is a real design question to surface in its SOW, not silently
override.

## 5 — EXECUTION ORDER THIS CLEARS

The social-cards stream proceeds directly to: (a) resize the template per §2d, (b) extend
generation + `[slug].astro` wiring to lab/videos/stack per §2c, (c) regenerate every existing
course card under the new proportions (the RULING-058 course cards are now STALE under this
ruling's template — regenerate, don't leave two proportions live side by side), (d) verify
with a real downscale test before calling this done. No further ruling round needed inside
these bounds.
