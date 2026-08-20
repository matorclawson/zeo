# 2026-08-20 — wrong primitive reused for a different ruling's purpose

**Stream:** covers-palette-f1-prime-eyes-prep
**SOW:** covers-palette-f1-prime-eyes-prep-SOW-1 (caught the mistake; SOW-2 fixed it)
**Ground:** operator directly viewed GRID.png (rev 1) and rejected it on sight — every
cell showed a generic, featureless person-icon silhouette, ProfRod/Mator/Quackster
visually indistinguishable from one another.

**Count: 1.** One reused primitive picked without reading its own governing ruling's
scope first.

**What happened:** `renderSwatchSvg` (`packages/covers/src/coverFrame/palette/
renderSwatch.ts`) was reused as "the swatch renderer" because it is the exact function
the real, live `apps/preview` pairwise palette session already calls. That fact is true
and was verified by direct read — but a second fact, sitting in the SAME file's own
header comment, was not weighted correctly: the header explicitly says this renderer is
a deliberate PLACEHOLDER, built under a DIFFERENT ruling (RULING-304 s2 item 3) for a
lightweight 15-minute operator tool, specifically scoped to avoid touching real character
art. "This function is what the live tool calls" was treated as sufficient evidence of
fitness for a NEW purpose (judging whether a color separates from a character's real
face/costume detail) that the function's own docstring says it does not serve.

**The gate that should have caught this and didn't:** none, mechanically — this is a
taste/fitness-for-purpose judgment a human caught by looking at the actual rendered
pixels, not something a lint or type check would flag (the code ran, typechecked, and
produced a syntactically valid PNG; the defect was entirely in what that PNG showed).
Rev 1's own SOW ledger even recorded a "sanity check" step (viewing a small crop) — but
that check only confirmed the PNG was non-corrupted, not that the CONTENT was fit for
purpose, because the reviewer (this stream) did not know to look for character
distinguishability specifically until the operator's rejection named it.

**The fix, mechanically:** `resolveVariantSvgPath(characterId, variant)` (same module)
resolves the REAL character SVG file path. Composite it via `sharp` (rasterize the SVG to
a PNG buffer, `sharp({create:...background:groundHex}).composite([{input: charPngBuffer}])`)
over a flat rect at the candidate's real ground OKLCH color, converted via `oklchToHex`.
Same output convention (200px cells, GRID.png contact sheet), same 43-pair sample,
verified this time by the AUTHORING stream actually extracting and viewing multiple grid
rows itself before re-filing — not just spot-checking one corner crop for corruption.

**The generalizable lesson, if this recurs a second time from an independent stream:**
"this function is what the live/production tool calls" is necessary evidence a primitive
is real and shipped, but it is NOT sufficient evidence the primitive fits a NEW caller's
purpose — the primitive's own governing ruling/header comment must be read for its
STATED SCOPE before reuse, not just its call-site. A reused primitive's docstring
disclaiming exactly the property the new caller needs is a specific, checkable defect
class, not a vague "read more carefully" instruction. Filed as a diary entry per this
count; not yet a gate — one instance, not the two-independent-streams or one-named-
paid-failure bar this corpus's own doctrine sets for minting a new check.
