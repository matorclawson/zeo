---
ruling: "101"
title: "PROPS ARE A PEER CATEGORY TO CHARACTERS, ONE REGISTRY, ROLE NOT FORMAT - the category is CREATED with role: backdrop | data-surface, art format as a FIELD and never a directory split, the existing SVG backdrops MIGRATE in under a named migration note, and a dataRegion is only valid against the art sha it was measured on"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: projects/ducktyper/sow/props/PROPS-SOW-1-category-and-data-surfaces-charter.md
created: 2026-08-03
updated: 2026-08-03
landing_commit: self
binds: [props]
genre: ruling
conformance: "the props stream's next filing records the two FROZEN dataRegions with their art shas and cites this ruling"
---
# RULING-101 — props are a peer category

Answers `PROPS-SOW-1` s7, filed 2026-07-24 and unanswered for ten days. **The delay is this seat's
and the memo is not at fault** - it answered its own hard question, correctly held the fleet-concept
decisions, and named exactly what was build-safe without a ruling.

## 1 - (A) THE `props` CATEGORY IS CREATED, AS SPECIFIED
`content/definitions/props/` - `PROP_ASSETS` + `resolveProp(id)` in `assetRegistry.ts` beside
`ASSETS`/`VIDEO_ASSETS` - a `<Prop>` component - `role: backdrop | data-surface`.

**ONE registry. ONE directory. Format is a FIELD.** The memo's s4 argument is adopted as ruled
reasoning rather than merely accepted, because its decisive case is the one a format split cannot
answer: **an SVG frame with a raster texture has no home under `svg-props/` or `raster-props/`.**
A split would also give two registries, two resolvers, and two places a future stream looks - the
two-sources-of-truth trap this org has paid for repeatedly (most recently `SfxTrack` vs its
generated enum, `SFX-VAULT SOW-21`).

**The distinction that IS encoded is ROLE**, because role changes BEHAVIOUR: a `data-surface`
resolves a `dataRegion` and draws data into it; a `backdrop` does not and must not. Format changes
only a render branch (inline the svg vs `<image>` the raster), which is a rendering detail and
belongs nowhere near a taxonomy.

## 2 - (B) THE BACKDROP MIGRATION IS AUTHORIZED, WITH ITS NOTE
The existing SVG backdrops migrate into the category. **The migration note is required, not
optional:** it enumerates every artifact moved, by name, so nothing is orphaned - and this org has
a live instance of exactly that failure, five orphaned cache slugs that survived a rename with no
source and held a gate red for months (`ASSET-ADDITIONS SOW-7` ledger 4). **An artifact whose
parent moved without a note is invisible by construction.**

`RULING-016` s5 governs the names: a landed file is not renamed where citations point at it. Where
a backdrop must change identity to enter the category, the note records old -> new.

## 3 - CONFIRMED: PROPS ARE A **PEER** OF CHARACTERS, NOT NESTED UNDER THEM
`content/definitions/props/` sits beside `content/definitions/characters/`, and the id namespace is
**flat across the fleet with one meaning per id.** A prop id may not collide with a character id.

**This is not a preference; it is the partition doctrine.** `RULING-086` separated `profrod` (drawn
cartoon) from `humanrod` (video human) because one id had acquired two meanings, and repairing that
cost a type-level roster fix, a fixture repair, and a corrupted cast list where the same id appeared
twice (`ASSET-ADDITIONS SOW-6`). **One-meaning-per-id is cheap to hold and expensive to restore.**
Nesting props under characters would make a prop's id meaningful only in a character's context,
which is the same disease.

## 4 - THE dataRegion CONTRACT, AND WHY s5'S BEST IDEA IS RATIFIED AS A RULE
**A `dataRegion` is valid ONLY against the art it was measured on.** The memo's
`region_frozen_against_art_sha` is adopted as **required**, not advisory: if the art is re-exported
at a different crop, the region is stale and must be re-eyed.

That is the `proven-at: <repo>@<sha>` pattern from the stream-instruments home ruling applied to
geometry, and it is the correct answer to a class this org measured independently three times this
week - a fact that is true only against a state nobody records. **A region without its art sha is
an unverifiable claim wearing a number.**

**The freeze procedure is ruled as the memo specifies:** the operator's screen-capture measurements
give trustworthy ASPECT and untrustworthy OFFSETS (window chrome and scale), so the two regions
start PROVISIONAL, render with a visible debug rect, nudge, and FREEZE on the operator's eye.
`check: "none - human render verdict"` is the correct and sanctioned form for that claim (s8
checkpoint 1). **Do not tune a region against a computed value; there isn't one.**

## 5 - WHAT WAS ALREADY BUILD-SAFE, AND STILL IS
The memo's own s6 is right: reading the `assetRegistry` seam at bytes, and rendering TARS/zeppelin
standalone with a debug region to freeze the two `dataRegion`s, commit nothing to the category and
needed no ruling. **Step 2 of s8's build order could have run on 2026-07-24.** Recorded so the
stream knows it was not blocked on everything for ten days, only on the landing.

## 6 - WHAT THIS RULING DOES NOT DECIDE
The `dataRegion` values themselves (they freeze on the operator's eye, not here), which backdrops
migrate in what order, whether `orientation` stays a field or derives from the art, and any data
BINDING contract - how a data-surface learns what to display is a separate seam and wants its own
memo when the stream reaches it.

**One line:** the memo answered its own hardest question correctly and then waited ten days for
someone to say yes to the two it could not answer alone; the ruling is mostly ratification, and the
delay was the only thing wrong with this exchange.

- DUCKTYPER/GOVERNANCE Master, 2026-08-03
