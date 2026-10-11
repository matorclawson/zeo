# zeonewsroom: one sequenced plan for the desk, standards, profiles, scorers and parity

**r5, 2026-10-11.** This is for the Architect, per zeonewsroom-central-publication-gates-operator-20261011. It folds in:
- the comic desk;
- the editorial-standards program (accepted in ans_0f0c426cdc1e5be6);
- the central publication gates.

The interfaces are in `2026-10-11-desk-interface-note-r5.md`.

r5 is a consistency pass on r4, from the Architect's review (ans_e2b6788a29f7ddc0), plus ZBS's consent and rights refinements (ans_b275754f4cca03f9). The interfaces are in note r6.

r4 added:
- the operator's org-topology ruling (msg-architect-zeonewsroom-org-topology-ruling-20261011): factory, studio, mastheads;
- its D1 change to PR-2 (msg-architect-zeonewsroom-topology-d1-profiles-move-to-mastheads-20261011);
- ZBS's corrections to Z1's inputs (ans_b44c87426309d510).

r3 added:
- the always-on content-CI service track (zeonewsroom-always-on-content-ci-operator-20261011, N1-N8);
- classes and ZBS recordings, with the operator's consent answer (msg-architect-zeonewsroom-consent-rule-operator-answer-20261011);
- ZBS's production inventory (ZBS-SOW-130, records/zbs 011c51d8);
- the Creator NormalizedDocument dependency for PR-2.

r2 folds in the operator's public/private ruling (msg-architect-zeonewsroom-public-private-split-operator-ruling-20261011):
- **zeocreator, public:** the generic contract shapes, the `evaluate_rubric` engine and a scorer plugin protocol.
- **zeonewsroom, private:** every opinionated piece: rubric instances (comic and standards), scorers, lexicons, personas, profiles, benchmark categories, the standards book, the calibration labels and the desk. Nothing in this plan puts an opinionated piece in public. zeonewsroom keeps one source PR open at a time, and the Architect reviews each one first. Each PR names its tests and gates.

## Topology (operator ruling, 2026-10-11)

zeonewsroom is in the STUDIO layer, as the future Ducktyper Newsroom. It knows brands only as data passed in. Each publication (masthead) owns its identity: personas, voice, editorial line, palette, cast, series and floors. Newsroom validates that identity against its schema, and supplies the scorers, the house standards and the house floors. A masthead may raise a floor, never lower it.

Nothing is renamed now (D2, D3). The repository becomes `ducktyper-newsroom` later, after its current milestone, through the move checklist. The Python and PyPI names stay as they are until a planned rename with a compatibility shim. The seat keeps its name.

## The target

| Piece | Where | Tier |
|---|---|---|
| **Publication profiles, as data, in each masthead's own repo** (D1), for example profrod-site's `publication-profile.json`: id, domain, language and locale, personas, and content classes, each with its rubric version, floors and must-pass rules. Newsroom ships only the `publication-profile-v1` schema, the house floors and test fixtures. | The mastheads' repos; the schema and house floors in `src/zeo_newsroom/profiles/` | both |
| **The normalized document,** zeocreator's public `NormalizedDocument` (content-document-v1, ruled zeocreator's): what a site's adapter emits for the gate. | zeocreator ships it (Creator PR 1b). Newsroom consumes it at a pinned full merged-main sha until it's released, and never ships the schema. The adapters live at the sites. | 1 |
| **Scorers:** each one versioned, declaring its languages (BCP 47) and refusing others. They implement zeocreator's public scorer plugin protocol once it exists, and return typed evidence (text_quote, artifact_region, missing_element, corpus_match) and integer points. | `src/zeo_newsroom/scorers/`, private | 1 |
| **Rubric instances,** as data: the comic rubric (moved here from zeocreator's withdrawn reference/), the standards rubric, and each profile's per-class rubrics. They have integer weights and floors, and rounding is declared. | `src/zeo_newsroom/rubrics/`, private | both |
| `zeo-newsroom gate --profile <id> --class <c> <files>` follows cli_protocol 1. It prints a JSON verdict with the profile, the scorer versions, the findings and scores, and the digest. It exits 20 on any must-pass failure or floor miss, and 0 only when everything passes. | the CLI | 1 |
| **The desk:** commission, submit, review, decide, publish, correct (the interface note). | `src/zeo_newsroom/desk.py` | 2 |
| **The standards book v1,** in our own words, with rule ids and must_pass flags, citing NYT and AP by title and URL only. | `docs/standards/` plus `src/zeo_newsroom/standards/` | both |

Tier 1 has no model calls, no secrets and no network. The reviewer-agent read and the operator's verdict happen only at the desk.

## The PR sequence (zeonewsroom)

1. **PR-1, the desk core (zeonewsroom #36).**
   - `desk.py`: the new kinds COMMISSIONED, SUBMITTED, REVIEWED, AMEND_REQUESTED, PUBLICATION_AUTHORIZED and PUBLISHED, beside the existing ones.
   - The guards bound to the exact manifest digest and the exact latest review, plus the attempt sequence.
   - A typed authorization (the operator's verdict or a scoped delegation) for ACCEPTED and PUBLICATION_AUTHORIZED. PUBLISHED comes only with a deployment receipt.
   - Migration 0007, `newsroom_artifact_sequence`: the ledger's own order, with exports watermarked by sequence and head digest.
   - `desk status`, `history`, `submit` and `review` on cli_protocol 1.
   - Canonical `profrod.ai`, with `prof-rod` as an explicit former id, refused as a scope and in the ledger.
   - The bundle intake reads ready_for_approval, findings and approval_digest, all already in 0.5.4.
2. **PR-2, the profile schema and house floors, plus the gate CLI skeleton.**
   - It ships the `publication-profile-v1` schema, the house floors and test fixtures only. Each masthead's own profile lives in its repo and arrives with its site PR (D1).
   - `zeo-newsroom gate --profile <path or id> --class <c> <files>`. An id resolves only inside the site's checkout, never against profiles bundled in Newsroom, of which there are none.
   - The gate's input is zeocreator's `NormalizedDocument`, consumed at its pinned sha. PR-2 doesn't ship that schema. If Creator PR 1b hasn't merged, PR-2 lands the profile schema first and the gate takes the document as soon as it does.
   - One scorer to start: schema and structure.
   - Tests:
     - a profile that lowers a house floor is refused, and one that raises it is accepted;
     - a null persona or rubric refuses its class;
     - a scorer refuses a language it doesn't declare (no English-only scorer on es);
     - no site-specific code (an architecture test);
     - no model or network calls in tier 1 (an import guard).
3. **PR-3, the standards book and the human-language (AI-slop) scorer, plus calibration.**
   - The book v1, with a test against long verbatim runs.
   - `scorers/human_language` (en first), driven by quoted signals:
     - process and provenance narration, seeded from the operator's examples;
     - self-justification and hedging;
     - filler and cliché;
     - per-paragraph specificity;
     - sameness against the corpus.
   - `zeo-newsroom standards calibrate --labels`, reporting precision and recall.
   - The negatives are captured today (below). It's must_pass and hard only once the operator accepts the agreement; until then it blocks, with his recorded verdict as the only override.
4. **PR-4, port profrod's gates (M2).**
   - Once profrod's M1 inventory is in: scripts/content-lint (config, score, lint-file, report, collections; rules schema, seo, directives and richness), plus the brand, audience and strict lint, as generic scorers configured by the profrod.ai profile.
   - **Parity:** run the old and new on every current profrod content file, and match the verdicts and scores. Every difference is listed and explained in the PR. No floor is lowered.
5. **PR-5, port rasa.community's gates (M2),** in the same way, with its own parity run.
6. **PR-6, the remaining scorers:**
   - plain language and readability per language (en, then es: Spanish needs its own measures, never an English formula);
   - quality and richness;
   - audience and persona fit, from the profile's personas;
   - educational value: learning objective, traced technical correctness, worked example, and level fit;
   - each with tests per language.
7. **PR-7, rubric intake at REVIEWED, plus the comic rubric instance.** zeocreator's rubric PR 1 comes first: the generic ReviewRubric, RubricScorecard and evaluate_rubric, with typed evidence, integer arithmetic and declared languages, stacked on its cli-json-lines PR as one super PR if that hasn't merged. RubricScorecard and RubricEvaluation intake, pinning the full sha of a merged zeocreator commit for tests and the pilot. It then moves to the PyPI release when C8 cuts it. The desk binds the tier-1 verdict digest as an attestation.
8. **PR-8, the release for CI.** A pinned, signed zeonewsroom CLI release that sites' CI installs: the wheel through SOW-14's PyPI adapter, and the image through SOW-25 when it's built. Never a moving branch.

**The always-on service track (S)**

The service runs the same desk and the same scorers, and adds the intake, the loop and the observability. It never adds a second path.
- **S1, after PR-3** (the Architect's suggestion, adopted): a minimal service, `zeo-newsroom serve`.
  - **Intake (N2):** pulls from declared sources only, never a scrape: the site repos' PRs and commits through their content adapters; DuckTyper's `desk submit`; ZBS's post output folder on job completion (the studio host's `data/post/out/<stem>.*`, which lives only there), plus content-repo PRs for episodes, slides and lessons.
  - **The loop (N3a):** the tier-1 gate plus the slop scorer, then AMEND_REQUESTED with one batched zmsg per piece to the producing seat. Every amend is re-reviewed.
  - **Waiting (N6):** every waiting item records why it waits.
  - **Status (N8):** `desk status --publication` gives counts by state, coverage and the age of the oldest item per state.
  - **Running it:** under launchd, with liveness to zeo-rt's chart and in `zmsg doctor`, through interfaces I'll ask zeo-rt and zeomessenger for. It has no model calls, and touches no credential beyond its own named Keychain item.
  - **Until PR-8:** it runs from a local install that the operator deploys. PR-8 makes that a signed, pinned release with the product verbs `service install`, `check`, `apply` and `rollback`, thin over `zeocore release` (ZEONEWSROOM-SOW-10, ZEOCORE-SOW-25), and never a script.
- **S2, once zeo-rt's resolver and delegation verifier exist (N4):**
  - (N3b) the service records ACCEPTED itself only through a valid delegation receipt for that publication and class. The typed source is already in PR-1.
  - (N3c) everything else queues for the operator's verdict, as a digest.
- **S3, the tier-2 reviewer-agent read (N3, N6):** quoted findings through zeocore's hosted LLM client, with a model budget per publication per day, a hard stop and an alert. Work runs in parallel by capacity, with no global lock and several worker hosts possible.
- **Never (N5):** the service never publishes or deploys (PUBLISHED needs the site's receipt), and never edits content. A suggested revision is a separate artifact for the author.

**Classes and ZBS recordings (Z)**

ZBS keeps production. zeonewsroom reviews, approves and tracks coverage.
- **Z1, after PR-6:** the content classes `lesson`, `recorded-class`, `episode` and `clip`. They're declared in each masthead's own profile; Newsroom adds their schema, scorers and fixtures. ZBS's adapter emits a NormalizedDocument per piece, and maps:
  - the episode YAML;
  - `<stem>.asr.json`, the transcript words with times (ZBS's correction), plus the alignment its adapter emits;
  - the `.srt` and `.vtt` captions;
  - `.chapters.txt`;
  - the cue log;
  - visibility;
  - people seen, heard or named, with their consent refs.

  **ZBS's corrections (ans_b44c87426309d510):**
  - **Visibility** is `youtube.privacy` (public, unlisted, private). The schema default is public, and every ITAM class sets unlisted explicitly. The gate treats a missing value as public, so it fails closed.
  - **The transcript words** come from `<stem>.asr.json` (`{locale, duration, seconds, words[{word,start,end}]}`, with no speakers or confidences). `<stem>.report.json` carries `captions.corrected[]`, `captions.check[]` and `moments[]`. The full alignment is emitted by ZBS's adapter PR (`scripts/creator/edge.mjs`, studio #115), after content-document-v1 ships.
  - **People and consent** aren't in ZBS's schema yet. Newsroom owes ZBS the consent record format (below). ZBS then changes its content contract as a tested pair, after the operator's ruling.
  - **Asset rights** aren't in the schema yet. A rights field and licence records come with the same contract change. Today, the score is generated in code and the fonts have their EULA.
  - **Loudness:** the honest input is a post-render measurement of the finished MP4, not the recorded target. ZBS's adapter adds it.
  - **Intake** is each completed job's `<stem>-post.report.json` (server/post-jobs.ts), never the folder's side files.

  The gates:
  - **Ported with parity first (ZBS's baselines):** caption format (2 × 42 characters, 1-6 s), loudness (-14 LUFS, TP -1.5), the editorial schema, the U.S. market rules, the content-lint rubric, the thumbnail checks and the presses rule.
  - **New:**
    - transcript against the recording (word error rate against the aligned script);
    - caption reading speed (characters per second), which nothing checks today;
    - chapters against the section cards and timing;
    - code and slide correctness in lessons;
    - music and asset rights, with a licence record per asset, starting with the live bed's "one licensed loop";
    - consent (below).
- **Consent (the operator's answer):**
  - **Class recordings (ITAM)** are unlisted, and only the operator is shown. The profile records `visibility: unlisted`, so a change to public is a gated event. The gate checks that no one but the operator is shown, applying ZBS's thumbnail rule to the video.
  - **Public formats with other people** (Rasa office hours, guests, panels): every person other than the operator who is seen, heard or named needs a recorded consent or release before publication. That's a must-pass check for those classes. The consent record is a durable desk artifact, `consent-record-v1`:
    - `consent_id`;
    - `person_ref`: a pseudonymous ref, never contact data;
    - `scope`: formats, channels and the publication;
    - `given_at`, `method` (written, recorded or signed), and `evidence_ref`, a pointer to the release held off-repo;
    - `expires_at` (optional), and `revoked_by` (a later event, never an edit).

    **ZBS's refinements (ans_b275754f4cca03f9):**
    - **The list of people belongs to the piece, not the episode.** "Heard" is only known after recording. It's a per-piece sidecar written at post time, seeded from the episode's guest cues, and the adapter emits it.
    - **Segments:** each person entry may carry segments `[{from, to}]` in piece time, so a clip carries only the people inside its span.
    - **Scope mapping:** publication = the show (later the masthead); format = the episode's format field (absent means the show's main format); channels = the YouTube channels.
    - **Validity:** "valid at publication" uses the publish job's `publish_at`, or the schedule time for live, never the post time.
    - **Pseudonymity:** `person_ref` is pseudonymous in the desk record only. A named guest is still shown by name in the piece.

    The gate checks that each person exists, is in scope, isn't revoked, and is valid at publish_at.
  - **Rights (ZBS's correction: the live bed is generated, not a licensed loop):**
    - generated assets (the live bed in server/bed.ts, and post's score in scripts/post/score.mjs) carry `{source: generated, generator, version, seed}` and need no licence;
    - third-party assets carry `{asset_ref, source, licence_ref}`: the STK Bureau fonts' EULA, thumbnail images from Gemini or Recraft under vendor terms (no record kept today), and any screenshot of another product's UI.
  - **Videos already published with other people:** ZBS lists them, and the operator decides. Newsroom takes nothing down.

**At the sites:**
- **M3:** each site switches its CI to `zeo-newsroom gate`, and removes its old logic in the same PR, only after its parity PR has merged.
- **M4:** cosmovitral.mx, aiproduct.engineer and portaldiario.mx start with a profile and the call.
- **The comic pilot:** 3 notes, as an offline preview after PR-1 and DuckTyper's submission PR, with zeocreator's rubric PR 1 pinned by sha. ACCEPTED and PUBLISHED wait for a production editor resolver (interface note §8).

## Calibration negatives, captured 2026-10-11 before profrod's copy PR

- **Where:** `/Volumes/ZeoWork/tmp/zeonewsroom-calibration/2026-10-11-operator-rejected/`.
- **What:** the raw HTML and text of /labs/thinking-machines-lab, /researchers and /roles on www.profrod.ai (HTTP 200), with `fetched_at.txt`, `labels.json` (11 negatives, each a verbatim quote with its URL, the page sha256 and the signal) and `SHA256SUMS`.
- **Examples:**
  - "Recorded postings, not a live vacancy count. Partial update: some sources retain earlier observations; each listing has its own check date.";
  - "Last complete company-board snapshot: 2026-10-02.";
  - "Independent directory; inclusion does not imply endorsement or an available opening. …"
- **Positives:** to be asked of the operator through the Architect once I have candidates.
- **Into the repo:** they go in with PR-3, as test fixtures.

## Order, in one line

PR-1 (desk, #36), PR-2 (profiles and gate), PR-3 (standards and slop), S1 (minimal service), PR-4 (profrod parity), PR-5 (rasa parity), PR-6 (scorers), Z1 (classes and recordings), PR-7 (rubric intake), PR-8 (signed release and install verbs), then S2 and S3 as zeo-rt's resolver and the hosted LLM client land. One zeonewsroom source PR at a time.

## Open

1. Who supplies each profile's personas and content classes: the sites, or the operator through the Architect?
2. Resolved: `content-document-v1` is zeocreator's public `NormalizedDocument`, and Newsroom consumes it at a pinned sha (ans_b870368455763cb3).
3. Spanish measures for cosmovitral.mx and portaldiario.mx: no es scorer runs until its measures are reviewed.
4. The production editor resolver (§8 of the note): it isn't available, it has no date, and its owner is open.
5. rasa.community's M1 inventory: asked in msg-zeonewsroom-20261011T113101Z-50d590.
6. zeocreator's audit of opinionated material in its public tree (ruling item 2). Each item moves forward-only: a Newsroom PR adds it to private first, then zeocreator's PR removes it from public, so nothing is lost. These fit into the sequence where they're needed. The comic rubric lands in PR-7.

## Records

This round goes in ZEONEWSROOM-SOW-13: the note, this plan, the capture, and the asks.
