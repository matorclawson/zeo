---
ruling: 060
title: "Social card title sizing: design for SEO-length titles (~60 chars) as the PRIMARY case, not this repo's current observed max"
authority: master
scope: stream:social-cards
status: SUPERSEDED
superseded_by: "470"
supersedes: 059
requested_by: operator directive 2026-08-18 (transformation-tracker-with-claude-code.webp still hard to read at thumbnail size after the RULING-059 fix; titles are SEO-optimized, design must assume that length class as normal, not edge-case)
created: 2026-08-18
updated: 2026-10-08
landing_commit: self
binds: [social-cards]
genre: ruling
conformance: "the social-cards stream's next SOW cites this ruling and its ledger's SHIPPED claim names the new design-target character count and shows a thumbnail render at or near that length judged legible"
---

## 1 — THE FORK, AS POSED

RULING-059 shipped (`profrod-site@974e78b`) with a real algorithm fix — `fit_title` now finds
the largest font size that fits, not the first, and centers the block vertically. Verified at
the time against a 300px downscale and judged legible. The operator reviewed the actual
56-character title's card again and found it **still hard to read at thumbnail size** — not
because the RULING-059 fix regressed (it didn't; re-confirmed this session, see §2 below), but
because the verification benchmark itself was not conservative enough, and more importantly:
**this repo's current 56-character title is not the design ceiling. SEO-optimized titles are.**

Re-tested this session at 200px width (a realistic small-thumbnail size — some real feed/
messaging surfaces render link previews smaller than the 300px this stream tested against):
the 56-char, 3-line title genuinely blurs together and is hard to parse quickly, even though it
passed at 300px. And separately, a real content-inventory check this session found this site's
own **article** titles already run up to **75 characters** (`content/articles/*.md`, grepped
directly) — well past the 56-char "longest" the social-cards stream designed and verified
against, which only looked at courses/lab/videos/stack, not articles' own title-length style.
Google's own title-tag guidance commonly cites ~50-60 characters as the width that survives
search-result rendering without truncation — the operator's instruction to "act under that
assumption" means treating something in that range as the NORMAL case a card must render well,
not a rare tail case the algorithm merely survives without breaking.

## 2 — THE RULING

**This ruling SUPERSEDES RULING-059.** RULING-059's §2a/2b/2c/2e (technical approach,
commit-time generation, four-collection scope, output path) are UNCHANGED and carried forward
as-is. Only the TITLE sizing target within §2d changes — the headshot-shrink and url-mark-grow
decisions from RULING-059 are correct and stay exactly as ruled.

**2a-2c, 2e: unchanged from RULING-059.** See that ruling (superseded but bytes preserved) for
the full text; not restated here to avoid drift between two copies of the same unchanged
clause.

**2d-title (REVISED). The design target for title legibility is a ~60-character title,
treated as the PRIMARY case to optimize for — not this repo's current observed longest title,
and not a rare edge the algorithm must merely avoid breaking on.** Concretely:

- **Re-baseline the auto-fit's size ceiling and step table against a 60-character reference
  title**, not against whatever the actual current content happens to contain. A stream must
  construct a real test string at approximately that length (e.g. reuse the existing
  56-character title, or compose a synthetic ~60-char string if a closer real example doesn't
  exist) and tune the largest-usable font size for THAT length to be genuinely comfortable —
  not merely "fits in 3 lines without overflowing the box." Comfortable means: legible at a
  small-thumbnail downscale per the test below, not just non-overlapping at full resolution.
- **The mandatory downscale verification width is now 200px, not 300px** (the prior
  benchmark). 300px was not conservative enough — confirmed this session by direct comparison:
  the 56-char title passed a 300px look and failed a 200px look. Some real surfaces render
  link-preview thumbnails at or below 200px; the design must hold there.
- **If a genuinely comfortable fit at 60 characters and a 200px downscale cannot be achieved
  within the current TITLE_BOX_W/TITLE_BOX_H region at any reasonable font size, the box
  itself is undersized for the real content this template must serve — widen or reshape
  TITLE_BOX_W/TITLE_BOX_H rather than continuing to shrink the font to fit an unchanged box.**
  RULING-058/059 fixed the box's position and size as part of the template spec; this ruling
  explicitly reopens that specific dimension because the operator has now supplied the
  information (titles are SEO-length by design) that the original box sizing didn't account
  for. The headshot's already-shrunk footprint (RULING-059, 28-35% of canvas height) likely
  leaves more usable width above the headshot's vertical position than the current fixed
  TITLE_BOX_W assumes — a stream should re-examine whether the box can use that space rather
  than only shrinking type.
- **The no-truncation rule from RULING-058 carries forward unchanged**: even at the new
  60-char design target, if a real title runs longer still, degrade gracefully (smaller font,
  not an ellipsis) — this ruling raises the PRIMARY design target, it does not lower the
  ceiling of what the algorithm must handle without truncating.

## 3 — WHY (so a future Claude does not re-litigate this)

The mistake in both RULING-058's original build and RULING-059's fix was the same shape twice:
verifying against *this repo's current content* rather than against *what the feature is
actually for*. A social-card generator for an SEO-driven content site will be handed
SEO-length titles as routine input, indefinitely — designing against "the longest title that
happens to exist right now" quietly bakes in an assumption that content stays short, which is
false by the site's own stated content strategy. The fix is to name the real target explicitly
(≈60 chars, matching common search-result title-length guidance and this site's own article
titles which already reach 75) and verify against it directly, rather than re-discovering the
same gap a third time as titles get longer in the future.

## 4 — WHAT THIS RULING DOES NOT DECIDE

Does not specify the exact new font-size numbers, box dimensions, or line-count ceiling — a
stream derives those against the real 200px-downscale test, same discipline as before. Does
not reopen the headshot size or url-mark size (RULING-059's values there are confirmed correct
and unrelated to this specific complaint). Does not change scope, technical approach, or
output format.

## 5 — EXECUTION ORDER THIS CLEARS

The social-cards stream re-tunes title sizing against the ~60-char / 200px-downscale target,
re-generates every affected card (all four collections — a change to the shared template
affects every card, not just the one the operator flagged), and re-verifies. If the box itself
needs to grow per §2d's third bullet, that is in-scope for this rev, not a further escalation.
