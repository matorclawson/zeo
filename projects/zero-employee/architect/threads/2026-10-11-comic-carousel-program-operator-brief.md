# 2026-10-11 Comic carousel program: operator brief (DuckTyper and profrod)

**Created:** 2026-10-11 · **Status:** ROUTED · **Author:** the Architect, relaying the operator

## Operator's words, essentials
"every note here https://www.profrod.ai/notes must have an engaging comic that we can proudly share on social media but also makes the post more interesting, as currently, they are ugly text walls ... a slider component such that someone can read through the comic and that the slider looks in-world and on-brand ... each piece of content that we publish has its own comic slides now, and in the near future an animated episode ... all of them look unique, their background, the character poses, the stories ... can't look like ai-slop or automatically generated ... track which pieces in the content-collections already have a comic slide ... coverage ... quickly review what was published and provide feedback ... programmatic and agentic ... Ducktyper must expose a way in its cli for you ... to review the IR of a comic slide or an animated comic, or a hud, and that you can score it and approve it ... hard gates like in profrod-site where we score a content piece based on criteria and if it does not pass that score, it has to go back to the review and be amended"

## Measured
- 77 note pages are live at /notes (link count on 2026-10-11).

## Split
**DuckTyper (comic production, review CLI, gate, coverage):**
- D1. Coverage. `ducktyper coverage --collection <name>` lists every item in profrod's content collections with its state: none, draft, in-review, amend, approved or published. It shows the counts and the percentage, as JSON plus a table. The source of truth for the item list is profrod's collection manifest, read from profrod's published contract, never scraped from the site.
- D2. Review CLI. `ducktyper review <id>` prints the IR (comic slides, animated episode or HUD) and renders a contact sheet of every slide to a path. `ducktyper score <id> --rubric <name> --scores <file>` records a scored review with the reviewer identity and a reason per criterion. `ducktyper approve <id>` is refused unless the latest score passes the gate. `ducktyper amend <id> --feedback <file>` sends the piece back. Every act is an append-only record.
- D3. Hard gate. The rubric is versioned, and each criterion has a threshold and a weight. Below threshold the piece goes to AMEND automatically and cannot publish. Criteria at minimum:
  - story relevance to the note;
  - engagement or hook on slide 1;
  - character acting, meaning poses that fit the beat;
  - composition and readability on a phone;
  - brand and world fidelity;
  - text legibility and spelling;
  - uniqueness against the corpus (D4).
- D4. Uniqueness, measured and not just asserted. Each piece records its background or setting, the pose ids per character per slide, the panel layout, the palette, and the story beat structure. The gate refuses near-duplicates: for example, the same background and the same pose sequence as any published piece. It shows the nearest neighbours in review.
- D5. Perceptual verdict. A passing agent score is necessary but not sufficient. The operator's eyes approve the first pieces, until he says agent approval alone is enough for a class.
- D6. Order:
  - (1) coverage, plus the review, score and amend CLI with the gate, on the existing slides;
  - (2) a pilot of 3 notes, which the operator reviews;
  - (3) scale out to the remaining notes in batches, with a coverage report per batch;
  - (4) animated episodes later, through the same gate.

**profrod (site):**
- P1. A carousel or slider component on note pages: swipe on a phone, keys on desktop, alt text per slide, and lazy-loaded images. It must look in-world and on-brand, and the operator gives the preview verdict.
- P2. A published content-collection manifest (ids, titles, URLs, publish dates) as the contract DuckTyper's coverage reads.
- P3. Note pages show the comic when an approved one exists. No placeholder is shown when none exists.
- P4. Share images per slide for social media (Open Graph).
- P5. Share the criteria of profrod-site's existing content-scoring gate with DuckTyper, so the two gates use one rubric shape.

## Must-NOTs (each a check)
- Nothing is published below the gate.
- No two published pieces share the same background and pose sequence.
- No text wall carried onto a slide: a word limit per slide, checked by the gate.
- No invented voice ids when the animated episodes come; audited voices only.
- No real person depicted except Prof Rod's own persona.

## Rev 2, 2026-10-11: dogfood zeocreator and zeonewsroom (operator: "this is like a comic designer coming with a proposal to a newspaper for publication and going through a review process")
Verified in source: zeocreator at 6f4134e, zeonewsroom at PR 35 head b0daecbf. These already exist:
- zeocreator capabilities: create_content_brief (the commission), plan_content_portfolio (coverage), validate_delivery and prepare_distribution (social variants), update_story_revisions (amend).
- zeocreator contracts:
  - ArtifactManifest, ArtifactAttestation and ArtifactDigestProof (the submitted artifacts, by digest);
  - DeliveryReviewBundle, which fails closed: identity_match, required_attestations_pass, brand_constraints_pass, artifact_integrity_pass, BLOCKING/ADVISORY findings, ready_for_approval and approval_digest;
  - EditorialReview, which fails closed with a required qualified-human review.
- zeonewsroom EditorialLedger: append-only events MODEL_CANDIDATE, ACCEPTED, HELD, RELEASED, REJECTED, CORRECTED, REVOKED and EDITOR_CHANGED, with actor roles such as desk-editor, human_participation_ref, and claim verification.

So D2 and D3 of rev 1 are SUPERSEDED. DuckTyper does not build its own review, score or approve ledger. The roles:
- **DuckTyper = the comic designer (contributor).**
  - It takes a commission (a content brief for a note), produces the comic, and submits it as an ArtifactManifest with attestations.
  - Its CLI exposes `ducktyper review <id>` (the IR plus a contact sheet) and its producer attestations: uniqueness against the corpus (background, poses, layout, palette, beats), words per slide, and phone legibility.
  - It amends on CORRECTED or REJECTED feedback.
- **zeocreator = the contracts.**
  - Gap to add: a versioned scored rubric. Per-criterion scores with thresholds and weights, recorded by the reviewer with a reason per criterion. Below threshold it yields a BLOCKING finding, so ready_for_approval is false.
  - It is generic for any medium (comic slides, animated episode, HUD, article). The comic criteria are a rubric instance, not code.
- **zeonewsroom = the publication's desk.**
  - It runs the phases on its ledger: commission, then candidate submitted, then review scored, then accepted, held or rejected with feedback, then amended, then published, then corrected.
  - Its CLI or API is what I and other agents use to review, score and decide. The operator gives the human verdict through human_participation_ref.
  - Coverage per collection comes from plan_content_portfolio against profrod's collection manifest.
- **profrod = the publication's site.** The slider, the collection manifest, and showing only ACCEPTED and published comics. P1-P5 are unchanged.
Must-NOTs are unchanged.

## Rev 2 corrections, 2026-10-11, from zeocreator and zeonewsroom (accepted)
- An amend is a new ArtifactManifest for the same brief_id, not update_story_revisions.
- Coverage is a projection of the zeonewsroom ledger over profrod's manifest. plan_content_portfolio picks the next commissions.
- zeocreator PR 1: ReviewRubric, RubricScorecard and evaluate_rubric. PR 2 folds them into validate_delivery. They must also carry must-pass criteria and quoted evidence, for the standards program.
- Release: a zeocreator full-sha git pin is allowed for tests and the offline pilot only. Production uses a PyPI minor release through the release authority (SOW-18 C8), routed to the operator.
- zeonewsroom PR 1: the desk events SUBMITTED, REVIEWED, AMEND_REQUESTED and PUBLISHED, guards bound to the exact manifest and review, and the desk CLI.
- Dependency: the production human-verdict resolver from zeo-rt.
- Open: the canonical publication id (prof-rod vs profrod.ai), which profrod names.
- Gate: the one combined interface note, compiled by zeonewsroom, before anyone builds.
