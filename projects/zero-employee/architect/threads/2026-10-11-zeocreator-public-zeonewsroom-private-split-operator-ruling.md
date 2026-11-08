# 2026-10-11 zeocreator public fundamentals, zeonewsroom private opinion (operator ruling)

**Created:** 2026-10-11 · **Status:** RULED by the operator, routed to zeocreator and zeonewsroom · **Author:** the Architect

## Operator's words
"zeocreator is also a public repo and zeonewsroom is private, we must decide what we put in zeocreator, as it is in pip https://pypi.org/project/zeocreator/, likely the separation is similar to zeocore and zeoconnect where zeoconnect is an opinionated, instantiated and improved version of zeocore, which is closed-source, and zeocore only provides the basics, this way, zeocreator can provide the fundamentals, but the opinionated implementation, the specific gates and rankings, the categories to benchmark for, the personas, etc, all of that goes into zeonewsroom"

## The split (zeocore : zeoconnect :: zeocreator : zeonewsroom)
**zeocreator, public and on PyPI: fundamentals only.**
- Contract shapes: ContentBrief, ArtifactManifest and attestations, DeliveryReviewBundle, EditorialReview, and the generic ReviewRubric and RubricScorecard shapes.
- A pure evaluation engine (evaluate_rubric): it applies ANY rubric and returns findings; it holds none.
- Generic capabilities and plugin interfaces (a scorer protocol), with neutral, synthetic examples only.

**zeonewsroom, private: everything opinionated.**
- Rubric INSTANCES, with their criteria, weights, thresholds and floors.
- The concrete scorers and rankings: SEO, audience and persona, human-language / AI-slop with its lexicons and signals, plain language, quality, and educational value.
- Benchmark categories, personas and publication profiles.
- The standards book, the calibration labels and the operator's verdicts.
- The desk.

## Corrections this causes
- zeocreator's proposal to put "the comic rubric as a data instance in reference/" is withdrawn. Instances live in zeonewsroom.
- zeocreator audits its current public tree for opinionated material and lists what should move: specific thresholds, publication names, personas, real profiles, house lexicons. Moves go forward-only: removing from public, adding to private, in one coordinated pair of PRs.
- A test in zeocreator refuses org-specific identifiers (publication ids, persona ids, profrod, rasa, cosmovitral, portaldiario) in src.
