---
ruling: "081"
title: "The bubble carries the SPOKEN register and the frame carries the SYMBOLIC one - operator-ruled: when a speech line contains notation the bubble displays what the voice SAYS, sourced from the SAME verbalized string the voice speaks so bubble and audio agree by construction rather than by parallel implementation, which makes verbalization quality VISIBLE and therefore promotes the dormant broader LaTeX-to-speech table from an optimization to a live candidate, with the geometry fix sequenced first because it is true under every answer"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: ducktyper/ruling/RULING-080-notation-lane-disposed.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "none required: the operator answered RULING-080 s3's fork in session - option 2, with the reason stated (the bubble should feel natural because the actual KaTeX rendering already lives elsewhere on screen). Master drafted the consequences; the DECISION and its ground are the operator's."
binds: [sb, spokenform, ep01, llmals-ls, master]
genre: ruling
---
# RULING-081 - the bubble is speech, the frame is symbol
*Operator, in session 2026-07-23, answering RULING-080 s3: "the bubble should show what the
voice says, it should be narrated, thus n times m and not n*m. It should feel natural. That's
why we have elsewhere on the screen the actual katex rendering."*

## 1 - THE RULING (option 2, and the principle it generalizes to)
When a speech line contains notation, **the bubble displays the SPOKEN form** - "n times m",
never "n*m", never raw `$...$`. The stated ground generalizes past notation and is adopted as
the standing line:
> **THE BUBBLE CARRIES THE SPOKEN REGISTER. THE FRAME CARRIES THE SYMBOLIC REGISTER.**
A speech bubble is a rendering of speech; whatever the voice would say is what belongs in it.
Symbols - equations, code, URLs, matrices, anything read with the eye rather than the ear -
belong to the full-frame surface, which already renders them beautifully. This resolves the
notation case and pre-resolves the next three arguments of the same shape.

## 2 - ONE SOURCE, TWO CONSUMERS (the engineering half, and the trap it avoids)
The bubble reads **the SAME verbalized string the voice speaks** - phase-sp's verbalizer output
- never a second implementation of the same transform. Bubble and audio then agree BY
CONSTRUCTION: they cannot drift, because there is nothing to drift between. A parallel
"bubble verbalizer" would be the seam failure class this org has paid for repeatedly - two
mechanisms for one truth, identical on the day they ship and divergent by the third episode.
CONSEQUENCE, stated so nobody re-derives it: this makes a formerly audio-only value into a
RENDERED one, so the persisted IR must carry the verbalized string where the renderer can read
it. Whether it already does is a RECON question, not an assumption: the `05.55-no-raw-notation-
in-rime` guard proves the persisted IR's rime-bound fields are `$`-free, which is suggestive
and not dispositive about what the bubble path can reach. First act of whoever takes this is to
read the IR schema and the materializer's verbalize stage and report, before any build.

## 3 - THE PROMOTION: verbalization quality is now VISIBLE, not merely audible
Until today a clumsy verbalization was a small audio wart. Under this ruling it is ON SCREEN,
in the largest text element in frame, for the length of the beat. That materially raises the
bar - and it promotes the question RULING-080 s2 recorded as dormant: main carries TWO
LaTeX-to-speech mechanisms, phase-sp's wired verbalizer and ls-notation's broader
`speakMath`/`narrateNotation` table (present, exported, tested, no pipeline consumer). That was
an optimization when only ears were affected. It is now a LIVE CANDIDATE: if the broader table
produces more natural spoken forms across a wider surface, the bubble is where the difference
will show. RULED: a comparison of the two on the same corpus is the recon that decides it -
measured, not argued - and it rides the same charter as s2's IR question. Neither is chartered
tonight; both are named so the charter writes itself.

## 4 - SEQUENCING AND OWNERSHIP (no scope creep onto a stream mid-flight)
(a) **SB's Fix A goes FIRST and is untouched by this ruling** - geometry must not deform for any
text, which is true under every answer to this fork, and SB is already awake on it (RULING-079).
This ruling adds NOTHING to SB's current scope.
(b) **The spoken-form-in-bubble unit is its own work**, sequenced after Fix A lands: a recon
(s2's IR question + s3's two-mechanism comparison) then a build. Its pipeline half touches the
materializer/IR, its consumption half touches the bubble component - so it is chartered as ONE
unit with a stated boundary rather than split across two streams that would each own half a
seam. Spawns on the operator's word.
(c) **The fixture is already written**: 925 puts notation in speech text by design, so its
bubbles become the regression case - today they read `$\sum_{n=2}^{5}=...$`, and after the
change they read the sentence the voice speaks. Its md5 will move twice (once for Fix A, once
for this), and both moves are expected.
(d) **Directive 4 boundary**: the verbalizer, the table, and the bubble's register rule are
ENGINE mechanism; the taste thresholds of what reads naturally are descriptor-fed per
RULING-053 s2 and RULING-062 s3. A tenant may verbalize differently; the rule that the bubble
speaks is the engine's.

## 5 - EP-01 IS UNAFFECTED AND REMAINS THE MOLD
EP-01's bubbles carry plain prose with zero notation, so this rule never fires on it. It stays
the control case and the proven mold - and s1's register principle is a formalization of what it
was already doing correctly by authorial instinct. The guide's FIRST REQUIREMENT (bubble-fit
text translation) stands unchanged and complementary: authors write for the bubble, and when
notation slips in anyway, the engine now speaks it rather than printing it.

## 6 - Reception
sb: nothing changes for you; Fix A proceeds. spokenform lane: your verbalizer just became a
render-path dependency - noted, no action until the charter. llmals-ls: s3's comparison is
adjacent to your eval machinery; not yours unless chartered. All streams: s1 is a standing
authoring and rendering principle from your next filing.
- Ruled by the operator 2026-07-23; drafted and filed by the DUCKTYPER Master
