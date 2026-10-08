---
ruling: 061
title: "Per-lesson social cards: card names the lesson within its course, click always lands on the course page, new Kit placement tag, only isPreview-eligible lessons get a card in v1"
authority: master
scope: stream:lesson-sharing
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "projects/profrod-site/sow/lesson-sharing/CHARTER-lesson-sharing-social-cards-and-registration-funnel.md (CHARTER genre, no n — charters assign work and carry no SOW identity number by design)"
created: 2026-08-18
updated: 2026-10-08
landing_commit: self
binds: [lesson-sharing]
genre: ruling
conformance: "the lesson-sharing stream's first SOW cites this ruling and its ledger's first SHIPPED claim names the lesson-card render path and the course-page redirect mechanics"
---

## 1 — THE FORK, AS POSED

The operator asked for a real, unresolved design question, not a bug: individual lessons (96
real ones, confirmed on disk) already have their own shareable URLs, but share with the
generic site default image (same bug class as courses, already fixed elsewhere), and there is
no ruled answer for what a lesson's social card should show or where a click should land — a
real question given there is no backend enrollment gate, only a client-side
`isPreview || isAuthenticated` check that shows real content for 6 lessons and a signup prompt
for the other 90.

**The click-destination question is ALREADY DECIDED, by the operator directly, via
AskUserQuestion this session — this ruling records that decision, it does not re-derive it.**
Selected: a shared lesson link always routes to the course's own landing page
(`/courses/<slug>`), never straight to the raw lesson route. Reasoning the operator affirmed:
the course page is built to convert (hero, CTA, sidebar); a cold visitor landing directly on a
gate/signup prompt with no context converts worse than one landing on a real pitch.

Three sub-decisions remained for this ruling to make:
1. **What does the card render** — lesson title alone (loses course context, a lesson card
   that then clicks through to a DIFFERENT page's course pitch could read as a bait-and-switch
   if the lesson isn't clearly framed as part of something bigger) vs. lesson + course title
   together (states plainly what the visitor is being invited into).
2. **The URL/meta mechanics** — how "card names the lesson, click lands on the course page"
   is implemented without either lying to a crawler or breaking canonical-URL semantics for
   the lesson page's own SEO standing.
3. **Which lessons get a card at all** — all 96, or a scoped subset.

## 2 — THE RULING

**2a. The card renders BOTH the lesson title and its parent course title, in a clear
hierarchy — the lesson is NOT presented as a standalone piece.** Concretely: the course title
(smaller, a "kicker" line — e.g. rendered above or below the main text at a fixed, secondary
size, Golden Brass or a similarly de-emphasized treatment) plus the lesson title (the dominant
text, same auto-fit/wrap/vertical-centering machinery RULING-060 already built, same ~60-char
design target and 200px downscale-legibility test). This is not a stylistic choice — a card
that says only "Felt vs. Measured Transformation" with no course context, that then clicks
through to a course page about a 12-week tracker, reads as a mismatch a skeptical visitor
notices; a card that reads "Lesson · The 12-Week Transformation Tracker" (kicker) /
"Felt vs. Measured Transformation" (headline) sets the correct expectation before the click
happens, which is also the more honest design given 2b's mechanics.

**2b. Mechanics: the card names the lesson; the URL a crawler/visitor actually follows is the
course page's own URL — no runtime redirect required, because the share surface is generated,
not inherited.** This is simpler than it sounds and does not require the lesson page's own
`canonicalPath`/`og:url` to lie about its own address for on-site visitors:
- The GENERATED CARD IMAGE (`public/social/lessons/<course-slug>--<lesson-id>.webp` or similar
  — a stream's own naming call, RULING-058 §2e's `.webp` discipline applies) is
  lesson-specific, per §2a.
- The URL embedded in the actual share/link surface — wherever a "share this lesson" action
  lives, or the URL a lesson's own `og:url`/`twitter:url`/canonical resolves to — points at
  `/courses/<slug>`, the course page, NOT `/courses/<slug>/lesson/<lessonId>`. A stream
  implements this by having the LESSON page itself declare `canonicalPath="/courses/<slug>"`
  in its `BaseLayout` call while still passing the lesson-specific `image=`. This is legitimate
  or-URL-canonicalization, not deception: the lesson page's own primary identity for
  discovery/sharing purposes IS the course it belongs to (consistent with the operator's own
  reasoning in the AskUserQuestion selection — the course page is the intended landing
  experience). A stream should confirm this doesn't create a canonical-URL fight with the
  lesson page's own existing SEO indexing goals; if `[lessonId].astro` currently declares its
  own real canonical for search-indexing reasons independent of social sharing, that is a real
  tension to surface in the SOW, not silently override — `og:url` and `<link rel=canonical>`
  can be split if genuinely needed (crawler share target vs. search canonical), but a stream
  should not do that silently either; name the choice made and why.

**2c. Scope for v1: only the 6 `isPreview: true` lessons get a generated card.** The other 90
lessons are NOT wired with lesson-specific cards in this rev — sharing one of those (if a share
affordance exists or is added later) falls back to the parent COURSE's own already-shipped
card (`social-cards` stream's output), not a broken/missing lesson-specific asset. Reasoning:
a card for a gated lesson that then routes to the course page is coherent regardless of
preview status (2b's mechanics work the same either way), BUT prioritizing the 6 real,
readable-without-a-gate lessons for v1 gives the strongest, most honest hook — these are
lessons a shared visitor can actually read something true and substantial from even before any
signup, which is the best conversion argument available. Extending to all 96 is a named,
explicit follow-on (not silently dropped), the same discipline RULING-058 used for the
lab/videos/stack scope question — a future rev may extend coverage once this smaller, stronger
set is verified and live.

**2d. A new, dedicated Kit placement tag for this funnel entry point.** Add
`lesson_share_click` (or a stream's own well-named equivalent) to `KIT_TAG_IDS`/
`PLACEMENT_TAG` in `src/lib/kitCatalog.ts` — additive only, do not renumber or touch any
existing tag ID. This makes "someone arrived via a shared lesson link and then subscribed"
measurable as its own segment, separate from every other capture surface already tagged
(`place_home_hero_tray`, `place_article_island`, etc.) — without a distinct tag, this whole
feature's actual conversion contribution would be invisible in Kit's own data, defeating the
"maximize registrations" goal's own ability to be measured.

## 3 — WHY (so a future Claude does not re-litigate this)

The core tension the operator named — "maximize registrations" with "no hard gate behind a
backend" — resolves cleanly once the actual mechanism is understood: because there is no real
server-side content lock, the ONLY thing standing between a shared link and a real
registration is whether the page the visitor lands on is built to convert. A raw lesson URL for
one of the 90 gated lessons is NOT built to convert — it shows a generic unlock/signup
interstitial with no course-level pitch, no social proof, no "what you get" framing. The
course page IS built for exactly that job. Routing every lesson-share click there, while still
using the LESSON's own specific title as the hook that got the click in the first place,
captures the best of both: a specific, compelling reason to click (this exact lesson looked
interesting) landing on the page actually designed to convert that interest into an email.

## 4 — WHAT THIS RULING DOES NOT DECIDE

Does not decide exact card layout pixel values (kicker size, position) — a stream derives those
against real screenshots, same discipline as every prior social-card rev. Does not decide
whether/how a "share this lesson" UI affordance is surfaced in the product itself (a share
button, a copy-link action) — that may already exist or may be a separate, later scope; this
ruling only binds what happens once a lesson URL/card IS shared, by whatever means. Does not
decide the all-96-lessons follow-on's own scope or timing. Does not touch the 6 `isPreview`
lessons' actual unlock logic or the `isAuthenticated`/Kit-capture flow itself.

## 5 — EXECUTION ORDER THIS CLEARS

The lesson-sharing stream proceeds to Phase 2 of its charter bound to §2's four sub-decisions.
Coordinate with `social-cards`' current file state in `scripts/social_card.py` — extend, don't
fork, and read that stream's latest SOW before starting if it's still active. Any real
ambiguity inside these bounds is the stream's own implementation judgment, verified by
screenshot and a crawler-facing HTML check per the charter's Phase 3.
