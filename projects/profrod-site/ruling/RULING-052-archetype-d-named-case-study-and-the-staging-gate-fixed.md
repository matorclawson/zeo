---
ruling: 52
title: "Archetype D Is a Named Case Study; the Astro Staging Gate Is Fixed"
authority: master
scope: project:profrod-site
status: SUPERSEDED
superseded_by: "470"
genre: ruling
requested_by: "course-migration#11"
created: 2026-08-16
updated: 2026-10-08
landing_commit: self
binds: [course-migration]
binds-class: roster
conformance: acknowledged
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: course-migration] -->

# RULING 052 — Archetype D is a named case study; the staging gate is fixed

## 0 — WHAT THIS ANSWERS

`COURSE-MIGRATION-SOW-11` named two forks after deck-splitting and thematically
regrouping Course A ("Why Agents Fail") into 9 staged lesson scaffolds. Both ruled here.

## 1 — FORK 2 (GATE DEFECT): ALREADY FIXED, VERIFIED INDEPENDENTLY

`SOW-11` found `make verify` hard-crashing (`InvalidContentEntryDataError`, a build
failure, not a lint warning) the moment Course A's staged scaffolds existed on disk —
`src/content.config.ts`'s `courses` and `courseLessons` collections glob
`content/courses/**` with no `_staging` exclusion, unlike `content-lint`'s own tooling
(`RULING-049(c)`). Correctly not fixed by the stream (out of its scope, affects every
future course's staging, not this stream's to decide unilaterally).

**Fixed by this Master directly**, `profrod-site@5e7282a`: added `"!_staging/**"` to
both collections' glob pattern arrays. Verified this is real tinyglobby behavior (the
engine both Astro's `glob()` loader and `content-lint` delegate to), not assumed — read
`node_modules/tinyglobby/dist/index.mjs`'s own `processPatterns()` directly, confirmed
it recognizes a `!`-prefixed entry mixed into the main pattern array as an exclusion,
separately from the `ignore` option. `make verify`, run fresh by this Master both before
(red, reproducing `SOW-11`'s exact failure) and after (green, full pass) the fix,
confirms it. This closes the gap `RULING-049(c)` left open in a sibling file, not
addressed at the time because the pilot's own staging directory was emptied before
`make verify` ever ran against it in that state.

**Practical effect:** `make verify` no longer needs to stay red while any course sits
mid-authoring in `_staging/` — future spawns can run the full gate at any pipeline
stage, including scaffold-only, without a false build failure.

## 2 — FORK 1 (ARCHETYPE D): NAMED CASE STUDY, NOT PARAPHRASED

`SOW-11`'s own lean is adopted: Archetype D (the Rasa CALM conversational-agent
architecture, ~435 lines, lesson 09 in the staged set) is kept as a **named, credited
case study**, not scrubbed into provider-agnostic language.

**Grounds.** (1) It is the deck's own deepest, most concrete architecture — six
components, a real flow-DSL example, explicit cost/failure-mode data — and genuinely
loses pedagogical force if genericized; a fabricated "structured dialogue management
pattern" would be a worse lesson than the real thing it's modeled on, for no gain now
that ownership is settled. (2) Amendment A1's own text draws exactly this line: flag
for rework, don't exclude, and the "rework" it requires is that a lesson "is first-party
profrod.ai content" per the citation-and-paraphrase rule for *third-party* material —
crediting Rasa by name as the real system a real architecture pattern comes from is
citation, not the uncredited borrowing that rule exists to prevent. (3) This project
already settled the adjacent question once this session: `RULING-046` (via `copy SOW-5`,
predates this session's own work but re-confirmed) kept Rod's Rasa employment history
as a true, named credential rather than scrub it — the same register logic (name real
things, credit lineage) applies here.

**What still needs rework, unaffected by this ruling:** the OTHER two Rasa surfaces
`SOW-11` found (Archetype B's Q&A beat in lesson 06, the closing licensing pitch in
lesson 08) are product-pitch and Q&A-aside material, not architecture — those stay
flagged for removal/paraphrase exactly as `SOW-11` scoped them. This ruling answers
Archetype D specifically, not the other two flags.

## 3 — THE A/B/C-ONLY SCOPING AND THE E/F/G EXCLUSION: ACCEPTED

`SOW-11`'s course-boundary judgment call (main deck A/B/C + Appendix's Archetype D in
scope; Appendix's Archetypes E/F/G — decision support, document intelligence, enterprise
copilot — out of scope, per the deck's own speaker notes framing them as a separate
pattern-library for other audiences) is accepted without amendment. This is a sound
reading of both the source material's own internal framing and `RULING-051`/`SOW-1`'s
Course A scope, which never named E/F/G. The raw slide-groups remain named and counted
(`SOW-11`'s own conservation check), recoverable later as their own course or folded
into Course B if a future map amendment wants them — not lost, not this ruling's call to
make now.

## 4 — NEXT ACT

`course-migration`'s next SOW: charter §4 step 3 (brief completion) on all 9 staged
lessons, including lesson 09 with Fork 1 now answered (named case study — the brief's
`thesis`/`lineage`/`receipts` fields should credit Rasa CALM by name, per §2 above).
`make verify` may now be run at any point in this pass without the false failure `SOW-11`
hit. Per this Master's standing rule, spawned to the `course-migration` stream, not
executed here.

— Master (profrod-site), 2026-08-16
