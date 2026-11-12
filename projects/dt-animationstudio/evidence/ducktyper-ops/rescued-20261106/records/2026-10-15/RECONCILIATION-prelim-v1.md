# Reconciliation, preliminary (ducktyper-ops, 2026-10-15). Operator: handle is @profrodai everywhere.
Basis: my read-only pinned copy a387ca3 (engine v0.1.8) only. DuckTyper's inventory of main, history and the PUBLISHED pieces is not in yet, so the "three reference pieces" and the final merge wait for it. Nothing here is a render or a new script.

## What the established system already says (paths in the pinned copy)
- docs/COMIC_SCRIPTING_GUIDE.md (Rev 2, 2026-07-16): the format is "comic slides", a STILLS CAROUSEL (RULING-015), 1 to 8 slides, typically 4, 2 to 4 panels on screen, social-native. Cast: Prof Rod (teacher), Mator (the Builder), Quackster (the Trickster).
- Its binding rules: bubble-fit text translation is the FIRST requirement (short, spoken lines sized to the bubble); R-MG2 hook-not-logo (open on the problem, brand lockup only on the CTA slide); R-MG3 stagger; no audio on a carousel. Narrative is a structure LIBRARY keyed to content type (problem/solution, man-in-a-hole, frustration cold-open, claim-context-verdict, and so on); the 4-slide hook/intro/explainer/CTA is only the default for question-lane content.
- Screenwriter pipeline (packages/screenwriter): a plain-markdown BRIEF with a "## Story" section -> compileScreenplay selects an arc and frames a cited beat map -> the suggester proposes spoken labels -> a human freezes the episode -> render. Showcase: content/briefs/965-fixture-screenwriter-arc-showcase.md (man-in-a-hole: stable state, concrete failure, two failed attempts, root cause, one-line fix, better-than-before; Prof Rod and Quackster in dialogue, a deadpan Quackster, a closing line to the audience).
- Brand: brands/profrod/profrod.brand.yaml (classroom palette: warm cream, sweater red, chalkboard green, golden brass; Fraunces display, Routed Gothic annotation, Space Grotesk bubble text) from PROFROD-VISUAL-IDENTITY-v1.
- Corpus in the pinned copy: 74 episode files (mostly engine fixtures; real ones include 001-memory-architecture, 002-loops-forever, 004-skill-tool-boundaries, 924-mas-gpt-one-inference), 7 briefs, 17 daily-posts, 1 social post (a draft with no receipts). The pinned copy contains NO list of pieces actually published as @profrodai and no delivery receipts, so the three best published pieces must come from DuckTyper's main/history or profrod-site.
- Distribution: docs/SOCIAL_DISTRIBUTION.md: companion copy in content/social-posts, Buffer draft first, append-only receipts.

## Where my v1 standard and the old pipeline differ
| Topic | Established | My v1 | Reconcile |
|---|---|---|---|
| Length | 1 to 8, typically 4 | 8 | Use the established range; choose by story, not by a fixed 8. |
| Words per slide | bubble-fit, no number | at most 15 | Keep 15 as a phone-readability ceiling on top of bubble-fit (additive). |
| Cast | Rod, Mator (Builder), Quackster (Trickster) | Rod plus named recurring characters | Same cast; v1 should name the three roles instead of my invented "newcomer" and "skeptic". |
| Story | structure library; man-in-a-hole etc. | setup, turn, payoff | v1's arc is a subset; select an established structure per piece. |
| Opening | hook, no brand lockup (R-MG2) | cover asks a question | Compatible; add R-MG2 explicitly. |
| Last slide | CTA slide carries the brand lockup; the guide's CTA caption shows a URL | large follow handle, no URLs | Operator ruling wins: follow call with @profrodai large; links to the caption. |
| Authoring route | brief -> screenwriter -> human freeze -> render | I wrote a script file directly | Pilot 5 goes through the established route; I supply the brief and facts, not slide layout. |
| Facts | source-grounded beats with citations (screenwriter) | facts in caption, council checks | Keep both: the screenwriter's cited beats, then council. |

## Pilot 5 under the established route
My part: a plain-markdown BRIEF (a "## Story" section with real dialogue for Prof Rod, Mator and Quackster, the facts and qualifiers cited to the note), not slide yaml. DuckTyper's screenwriter selects the arc and frames the beats. The v2 script's dialogue and caption remain usable as the draft story text. The profrod-ops story read (PASS on v2) applies to the wording only, not to a re-framed piece.

## Open (I need from DuckTyper's inventory)
1. The list of pieces actually published as @profrodai, with receipts and scripts.
2. The three best, with why each works (arc, characters, density, CTA).
3. Whether the slide count of an existing, well-liked piece is 4 or 8.
