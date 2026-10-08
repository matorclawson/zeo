---
ruling: "074"
title: "The Cursor course's slug and directory rename from agentic-workflows-with-claude to something that actually says Cursor, closing the mismatch RULING-073 s1a flagged and did not fix"
authority: master
scope: stream:course-taxonomy-rename
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20: if it teaches cursor and not claude, then we must update this, that is so sloppy oversight"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [course-taxonomy-rename, master]
genre: ruling
conformance: "the course previously at content/courses/agentic-workflows-with-claude/ is renamed to a slug naming Cursor, every cross-reference (site nav, courses index, social cards, sitemap) resolves to the new path, the old path either 404s honestly or redirects, and render-check confirms the new route live"
---

# RULING-074 — fix the slug, don't just note it

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (charter).

Cites: `RULING-073` s1a (found and named the mismatch — a course at
`content/courses/agentic-workflows-with-claude/` whose live title is "Agentic
Coding with Cursor," teaching Cursor's own mechanics throughout, confirmed by
direct read of the course body, pre-dating tonight's Week 0 work entirely —
named as "a rename candidate — a separate act, never silent," but not itself
authorized to act). This ruling is that act.

## 0 — WHY THIS IS WORTH ITS OWN RULING RATHER THAN A QUIET FIX

A Claude-branded directory teaching a competitor's tool, with no comment, is
exactly the kind of drift this program's whole first-party-honesty posture
exists to catch — RULING-073 named it rather than smoothing it away, and the
operator's own instruction just now is equally direct: fix it, don't leave it
noted. Filed as its own ruling rather than folded into `RULING-073` because a
rename is a mutation with real blast radius (nav, sitemap, social cards,
anything that might already reference the old path) and deserves its own
verified, reversible act — not a same-session amendment to a ruling that was
correct to flag-not-fix in the moment.

## 1 — THE ACT

1. **Rename the directory and the `slug:` field together.** `content/courses/
   agentic-workflows-with-claude/` → a slug that actually names Cursor (e.g.
   `agentic-coding-with-cursor` — matching the course's own live title almost
   verbatim; the stream's own call if a cleaner slug fits this site's naming
   conventions better, stated with reasoning).
2. **Confirmed this session: no routing config hardcodes the old slug** (Astro's
   file-based routing derives it from the directory; `astro.config.mjs` and
   `src/pages/` grepped clean) — but the stream re-verifies this itself before
   relying on it, not assumed from this ruling's own claim.
3. **Sweep every cross-reference**: the courses index/catalogue listing, any
   nav menu entry, social-card generation (`make social-cards` regenerates
   under the new path), the sitemap, and this session's own `RULING-072`/`073`
   text if either hardcodes the old path anywhere retrievable (grep first,
   don't assume).
4. **The old path**: confirmed this session that nothing outside the course's
   own directory references it, so a bare rename (old path 404s) is the
   default — but the stream checks one more time at execution time (things
   may have changed since this ruling was written) and, if anything external
   now points at the old path, adds a redirect rather than silently breaking
   a live link.
5. **Verify with `make render-check`** against the NEW route before calling
   this done — not just that the directory exists, that the page actually
   renders with the corrected slug live.
6. **Genre-tag it per `RULING-073`'s own taxonomy while touching this course
   anyway** — TOOL, teaching Cursor, per that ruling's own s1a assignment —
   since the stream is already in this course's `_course.md`, this is the
   cheap moment to also land the `genre: TOOL` field `RULING-073` s1 requires,
   rather than a second pass later. Not required by this ruling alone, but
   free to do here and worth doing.

## 2 — WHAT THIS DOES NOT AUTHORIZE

Does not touch the course's actual lesson content — the Cursor material stays
exactly as written, it was never the problem. Does not touch any other
course's slug. Does not require the fuller `RULING-073` taxonomy retrofit
(genre fields on the other nine courses) as part of this act — that is its
own, larger, future-sequenced work per `RULING-073` s7's phasing.

*The content was honest. The address wasn't. Fix the address.*

— PROFROD Master, 2026-08-20, at the operator's direct instruction.
