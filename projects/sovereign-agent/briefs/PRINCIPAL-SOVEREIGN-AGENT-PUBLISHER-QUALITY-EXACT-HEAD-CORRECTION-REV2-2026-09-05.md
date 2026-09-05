**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HANDOVER`

# Publisher-quality exact-head correction Rev 2

## Supersession

This document supersedes only the site-head binding in
`PRINCIPAL-SOVEREIGN-AGENT-PUBLISHER-QUALITY-EXACT-HEAD-CORRECTION-2026-09-05.md`.
That correction remains the record of the malformed parenthetical and its
repair. Its profrod-site head `68dfab8...` is now historical.

## Additional adversarial finding

A normal production-clock build generated all 13 chapter routes. Reading the
actual Chapter 0 HTML then showed that the newly repaired description was not
the page's meta description. `scripts/derive-book.mjs` generated it and the
score instrument graded it, but `src/data/book.ts` omitted `description` from
the runtime chapter schema and mapper. `src/pages/book/[slug].astro` therefore
used `chapter.title` for the description. The score measured an unused field.

This is a Level-4 wiring failure: source, derivation, frontmatter, and score
existed, but the data path ended before the reader-facing metadata.

## Correction and final binding

profrod-site PR #48 now has exact head
`84bd5a1eb3a0499edd3d1b12dfbbe0332be276e2`. The final commit:

- admits non-empty `description` to `BookChapterSchema`;
- maps it from derived frontmatter;
- uses it in chapter HTML metadata and Chapter JSON-LD; and
- adds a real-content regression proving Chapter 0 carries the repaired
  description and not its title.

Targeted derivation and component tests passed, typecheck reported zero
errors, and a normal-clock production build emitted all 13 real chapter
routes. Direct inspection of the built Chapter 0 HTML found the complete
derived description ending `and a fact about the world.`.

Use these exact heads for review:

- Sovereign Agent PR #84:
  `decff5e6150e01d001bcb28b4d20819e57b8e30a`;
- profrod-site PR #48:
  `84bd5a1eb3a0499edd3d1b12dfbbe0332be276e2`.

The source-first ordering and Vercel perceptual hold are unchanged.
