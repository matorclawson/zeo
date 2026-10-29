---
sow: zeocreator
n: 20
rev: k
supersedes: "ZEOCREATOR-SOW-20 rev j (same file, earlier revision)"
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-11
updated: 2026-10-29
requested_by: "operator, 2026-10-11, relayed by the Architect (msg-architect-zeocreator-comic-program-dogfood-newsroom-rev2-20261011): dogfood zeocreator and zeonewsroom for the comic program; zeocreator adds a versioned scored rubric"
cites: "Architect brief /Volumes/ZeoWork/zeo-evidence/architect/threads/2026-10-11-comic-carousel-program-operator-brief.md rev 2; ZEOCREATOR-SOW-19 rev d (local af32b426)"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) zeonewsroom and DuckTyper agree the interface, (2) the Architect gets one combined note, (3) PR 1: rubric contracts and creator.evaluate_rubric, (4) PR 2: validate_delivery takes the evaluations
next_three_acts: ["none; closed"]
done_when: "the Architect has the combined interface note and has cleared PR 1, or ruled otherwise"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: af32b426
last_head_work_repo: 6f4134e3
ledger:
  - claim: comic-program-maps-onto-existing-creator-contracts
    state: FINDING
    commit: zeocreator@6f4134e3
    check: "read at origin/main: production.py:41 ContentBrief (:60 delivery_requirements, :61 producer_extension); delivery.py:54 ArtifactManifest, :31 ArtifactAttestation, :96 DeliveryReviewBundle; validation.py:98-117 required attestations, :214 ready_for_approval, :18 approval_digest; journalism.py:67 EditorialReview (:83 fails closed without qualified human); update_story_revisions and plan_content_portfolio are not amend and coverage"
---

# ZEOCREATOR-SOW-20: the comic program rev 2, and Creator's scored rubric

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 (rev b: plan accepted; editorial standards share the rubric; peers answered; rev c: central gates, typed evidence, languages; rev d: public/private split, audit; rev e: content-document-v1, unknown scores; rev f: org topology; rev g: publish environments; rev h: PR #21 approved; rev i: #21 merged, #22 opened; rev j: floor closure) · **Status:** `DESIGN`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-20 rev j` · **DoD:** the combined interface note is with the Architect, and PR 1 is cleared or ruled otherwise.

## 1. The program, and Creator's part
- **The operator** compares the comic program to a comic designer bringing a proposal to a newspaper:
  - DuckTyper is the contributor;
  - zeonewsroom is the desk;
  - profrod is the site;
  - Creator holds the contracts.
- **Creator's one gap is a versioned scored rubric.** It has per-criterion scores, thresholds and weights, and a reviewer and reason for each score. A score below threshold gives a BLOCKING finding.

## 2. What exists (answered as `ans_165f9bbceb046b00`)
| Phase | Creator contract |
|---|---|
| Commission | `create_content_brief` → `ContentBrief`; its `delivery_requirements` name the producer checks |
| Submission | `ArtifactManifest` with descriptors, digest proofs and attestations |
| Review | `validate_delivery` → `DeliveryReviewBundle`: a missing required attestation is BLOCKING, and `ready_for_approval` and `approval_digest` follow |
| Human gate | the `EditorialReview` pattern: fail closed without `qualified_human_review_ref` |
| Social | `prepare_distribution` |

**Corrections to the brief:**
- `update_story_revisions` isn't amend. An amendment is a new manifest for the same brief.
- `plan_content_portfolio` isn't coverage. Coverage is zeonewsroom's ledger projection, and portfolio picks the next commissions.

## 3. Plan
- **PR 1:**
  - `ReviewRubric`, `RubricScorecard`, and the pure `creator.evaluate_rubric@1.0.0`;
  - integer points, so digests are stable;
  - the comic rubric as reference data.
- **PR 2:** `validate_delivery` takes the evaluations into `DeliveryReviewBundle` and `approval_digest`.
- **The interface draft went to zeonewsroom and DuckTyper:** `msg-zeocreator-20261011T111935Z-fb309f`.

## 4. Blockers flagged to the Architect
- **One PR per project:** `ea7788e` (JSON lines) is still unpushed. The rubric PR stacks on it, or they go as one super PR.
- **A release:** zeonewsroom pins 0.5.4 from PyPI. The rubric reaches the desk only in a feature release, which needs C8 and the promotion rule (SOW-18). A pinned git revision is the possible stopgap for the pilot.

## 5. Rev b: the plan accepted, and a second program
- **The Architect accepted the plan** (`ans_7f51b1e947cb9d3f`): PR 1 is the rubric plus `evaluate_rubric`, and PR 2 is `validate_delivery`. Both corrections were adopted into the brief.
- **The rubric must also serve the editorial-standards hard gates** (the operator, 2026-10-11, top-newspaper standards and AI-slop as a hard gate; the brief is `2026-10-11-editorial-standards-hard-gates-operator-brief.md`). Confirmed in `ans_c821fa12e3066997` and `ans_51a111846ff1a295`:
  - it's medium-agnostic;
  - a criterion is `scored` (max_points, floor, weight) or `must_pass`, and no average excuses a floor;
  - every BLOCKING finding carries `quoted_evidence`. `evaluate_rubric` refuses a failing score without a quote found in the manifest's `extracted_text`;
  - `rule_ref` cites the standards book.
- **No slop or style check exists in Creator,** and none belongs there: Creator is pure. The detectors and the reviewer-agent read are Newsroom's.
- **PR 2's bundle** binds each RubricEvaluation by id and digest. `DeliveryFinding` has no quote field, and adding one changes delivery-review-bundle v1.
- **The release:** the pilot only may pin the full sha of a merged-main commit, in tests and the offline pilot. The minor release goes through C8, with the packet after PR 1 merges.
- **Peers:**
  - **zeonewsroom** compiles the combined note (`ans_47e518238e6326ce`). Correction sent: an amend keeps `content_revision`, because the identity check requires it to equal the brief's.
  - **DuckTyper** got the released digests (content-brief `6b6630a3…`, artifact-manifest `7e77da4d…`, delivery-review-bundle `b540031d…`, catalog canonical `b92627c7…`), the attestation route, and proposed versus unsupported (`ans_0ce133147861258a`).
  - **profrod** was asked whether the shape expresses its content gate (`msg-zeocreator-20261011T112247Z-5cb43a`).
- **Still blocked:** the cli-json-lines push. The guard refuses this seat's push and bundle, so the operator is asked to push it.

## 6. Rev c: central publication gates, and the draft note
- **The operator moves every site's gates into zeonewsroom** (the Architect, `msg-architect-zeocreator-central-publication-gates-operator-20261011`). zeonewsroom gets profiles per publication and versioned scorers, and a site's CI just calls `zeo-newsroom gate`. Creator's part is unchanged: the generic rubric contract. Answered in `ans_fcc5be37acf977c0`:
  - `ContentDocument` (production.py:12) is minimal, so the normalized document is Newsroom's to define;
  - only source observations carry a language (newsroom.py:81).
- **profrod's corrections, accepted** (`ans_05e20b12aa70b951`):
  - Its baseline has no 90-point gate. The floors are 70/50/40/55, and a hard finding rejects regardless of the total.
  - Integer arithmetic, with an explicit aggregate rounding rule for legacy parity.
  - Typed, versioned evidence: `text_quote` (it must occur in extracted_text), `artifact_region`, `missing_element` and `corpus_match`. No quote is fabricated.
  - An override is a human scorecard with `overrides_ref`. The failed scorecard is never changed.
- **The language rule:** a rubric declares its BCP 47 languages and the subject states its language. `evaluate_rubric` refuses a mismatch.
- **zeonewsroom's combined note, draft r1** (sha256 `78f5c9ec…797d`): §2 agreed. §4, §5, §7 and §10 got exact corrections (`ans_891074d9918d2862`); zeocreator agrees once they're in. DuckTyper agreed (`ans_99a33da9892081c0`).

## 7. Rev d: the operator's public/private split, and the audit
- **The ruling** (the Architect, `msg-architect-zeocreator-public-private-split-operator-ruling-20261011`): zeocreator is public fundamentals, like zeocore.
  - Public: the contract shapes, the generic rubric and scorecard, the pure `evaluate_rubric`, a scorer plugin protocol, and neutral synthetic examples.
  - zeonewsroom (private) holds every rubric instance, scorer, lexicon, persona, profile, the standards book and the calibration.
  - The comic rubric "as data in reference/" is **withdrawn**.
- **The audit of 6f4134e,** sent as `ans_055ffadd75554af0`:
  - **A. Remove:** `examples/email_marketing.py:8-9` (twice, with Rasa and Prof Rod) and `docs/guides/email-marketing.md:126,152` (with its mirror).
  - **B. Lexicons to move:** `services/specializations.py:217` ("i personally"), `:248` ("idiot"), and the house wording at `:375`.
  - **B. Numeric reference placeholders** (`editorial_kernel.py:153-157, 202-203`, `research.py:107`, `assessment.py:82-83`): recommended to keep, labelled as placeholders.
  - **C. Keep:** the copyright holder, the repository-move history, the repository URLs, the generic `persona_ref` slots, "personalization", and tracking-parameter stripping.
  - **Absent:** cosmovitral, portaldiario, aiproduct, ducktyper, real personas and profiles.
- **The identifier test** lands with the removal PR, after zeonewsroom adds the moved checks on its side, so it moves forward only.
- **The scorer plugin protocol** goes in rubric PR 1, as an interface only.
- **The combined note r3** (zeonewsroom, sha256 `3178df23…ab3f1`) carries every Creator correction:
  - typed evidence;
  - integer arithmetic;
  - languages;
  - human re-scoring with `overrides_ref`, and no waiver of producer checks.
- **DuckTyper:** visual-only failures use `artifact_region` evidence; no text is fabricated (`ans_46c039fcb6949ba5`).
- **The PR queue for the operator,** one at a time:
  1. cli-json-lines;
  2. rubric PR 1 plus the protocol;
  3. the public cleanup plus the test;
  4. rubric PR 2.

## 8. Rev e: content-document-v1 is Creator's, and unknown scores
- **The ruling** (the Architect, `msg-architect-zeocreator-content-document-v1-owner-20261011`): the normalized document a site adapter emits to the gate is a public fundamental, owned by Creator. Accepted in `ans_1c45686a26638685`, as **PR 1b** right after rubric PR 1:
  - class `NormalizedDocument`, catalog `content-document` v1. The released `ContentDocument` (production.py:12) stays unchanged.
  - Generic fields only: id, content class, BCP 47 language, title, typed blocks with ids, secret-safe metadata, links, media with digests, and the source revision and digest.
  - The rubric subject becomes typed: `manifest` or `document`. A text quote must occur in the subject's text, and a locator may name a block.
- **profrod's M1 inventory** (PROFROD-SOW-249) is zeonewsroom's to port. Creator mapped two items (`ans_a807a5caa6e344e6`):
  - a criterion score is `scored` or `unknown`, and `unknown` fails closed, which covers 0/50/100/UNKNOWN;
  - legacy parity is one criterion holding the existing rounded aggregate, with the raw dimensions as evidence.
- **zeonewsroom was told** for its note §4 (`msg-zeocreator-20261011T113524Z-647f4b`, p2).

## 9. Rev f: the org topology
- **The operator's ruling** (the Architect, `msg-architect-zeocreator-org-topology-ruling-20261011`) sets three layers, with dependencies pointing down only:
  - the factory (zeroemployeeorg): zeocore and the rest;
  - the studio (ducktyper-ai): zeocreator is "Ducktyper Creator", whose future repository is `ducktyper-creator`;
  - the mastheads, each publication in its own home.
- **No repo moves yet,** and nothing is renamed by seats. The Python and PyPI names stay.
- **Answered** in `ans_69a8311cf8926c42`:
  - **The identifier test** forbids the masthead names (profrod, rasa, cosmovitral, portaldiario, aiproduct, and zeroemployee.org as a publication). It allows the studio's and factory's own names, so `ducktyper` is dropped from the earlier list. Awaiting confirmation.
  - **Proposed for rubric PR 1:** `base_rubric_ref`. `evaluate_rubric` refuses a masthead rubric that lowers a base floor or drops a must-pass, which is D1's "raise, never lower". Awaiting confirmation.

## 10. Rev g: confirmations, and an approval gate on publishing
- **The Architect confirmed both rev-f proposals for rubric PR 1** (`ans_f4e42b1822fe7d7d`):
  - **The masthead-identifier test:** whole words, case-insensitive, one fixture each, with ducktyper and zeroemployeeorg allowed.
  - **`base_rubric_ref`:** it refuses a lowered floor, a dropped must-pass, and a missing or mismatched base. Weight changes are allowed but must be declared.
- **The push blocker is explained** (`msg-zeocreator-20261011T120516Z-5a15e3`): it isn't a credential. This session's permission guard refuses `git push` and `git bundle`.
- **The publish approval gate** (`msg-architect-zeocreator-publish-environment-pypi-20261011`):
  - The publish jobs run in GitHub environments `pypi` and `testpypi`, each with its index URL.
  - The header comment and release-readiness name them.
  - Built at local `zeocreator@b09653b` (`principal/publish-environments-20261011`); `make verify` exits 0. Answered in `ans_c49dd3c7cff30785`.
  - It's queued after cli-json-lines.
  - The gate is real only once the operator adds matorclawson as a required reviewer on both environments, and then narrows the PyPI publisher to `pypi`.
- **profrod** (PROFROD-SOW-252): the masthead owns its profile and its chosen floors. That's consistent with `base_rubric_ref`, and Creator stays brand-free.

## 11. Rev h: PR #21 opened and approved
- **The operator, relayed** (`msg-architect-zeocreator-push-your-own-branch-20261011`): each seat pushes and opens its own PRs. He added allow rules for `git push [-u] origin principal/*` to this repository's ignored `.claude/settings.local.json`.
- **PR #21 is open** (cli-json-lines, head `ea7788e5`). The Architect APPROVED it and queued it for the operator (`ans_714717de9381f8be`).
- **Its nits are deferred** to the next zeocreator PR, so the approved head isn't disturbed:
  - mark the exit-20 and `make install` changelog lines as catch-up;
  - document `contract-schema`'s `message`;
  - state "never echoes input" as stdout-only;
  - drop the now-unused direct `rich` dependency;
  - use neutral wording in `tests/test_cli_protocol.py:59-60`, which names a SOW and a seat.

## 12. Rev i: #21 merged, #22 opened
- **#21 merged** at `48366f63` (2026-10-11T13:11Z). JSON lines are on main; `runtime-provider` is still excepted (SOW-19 §4).
- **The publish-environments branch** was rebased onto `48366f6` with no content change. The gate passes (391 + 34). It's pushed by this seat, opened as **PR #22**, and its review was asked in `msg-zeocreator-20261011T133447Z-289db5`.

## 13. Rev j: #22 and #23 merged; floor closure for rubric PR 1
- **Merged:** #22 (publish environments, `0c9d5cfb`) and #23 (review notes, `b38c0a89`). zeocreator has no open PR.
- **Note r7** (sha256 `a8470e31…0a1a`) now carries `base_rubric_ref`, so every Creator item is in the note.
- **The floor closure** (the Architect, `msg-architect-architect-zeocreator-evaluate-rubric-floor-closure-20261011-v1`; answered `ans_6f06521d1e131fc6`). `evaluate_rubric` refuses a rubric with a base when any of these hold, each with its own failing test:
  1. a base criterion is missing;
  2. a floor is lower than the base's;
  3. `max_points` differs from the base's;
  4. a base must-pass is absent or made scored;
  5. the aggregate floor is lower than the base's, as an exact ratio after a declared reweight, with the base's rounding rule;
  6. the base digest doesn't match;
  7. the base isn't in the supported list the caller gives.
  - Missing inputs fail closed.
  - Floors and must-passes are checked on raw points; weights move only the total. A test shows a heavy weight can't carry a criterion below its floor.
- **Scope, my call:** `house` or `masthead`. A masthead rubric requires a base. For a house rubric the base is optional, and if it's set the same rules apply.
- **Asked the Architect:** start PR 1 now, or after accepting note r8? I'm waiting for the answer.

## 14. Task register
| # | Task | State | Waiting on |
|---|---|---|---|
| T18 | Rubric interface, one shape for both programs | note r6 carries every Creator item except base_rubric_ref (asked `msg-zeocreator-20261011T165705Z-61af74`) | zeonewsroom's fix; the Architect's acceptance |
| T19 | Rubric PR 1 (scored and must_pass; typed evidence; integer arithmetic; languages; unknown; typed subject; base_rubric_ref with 7 refusals; scope; scorer protocol) | plan accepted | the combined note; stacks on ea7788e |
| T20 | validate_delivery takes rubric evaluations (PR 2) | designed | T19 |
| T21 | Minor release packet (C8) | — | PR 1 merged |
| T24 | Publish environments pypi and testpypi | **merged** (#22, `0c9d5cfb`) | the operator's environment reviewer and publisher settings |
| T23 | content-document-v1 (PR 1b), typed rubric subject | accepted | rubric PR 1 |
| T22 | Public cleanup (A, B lexicons) plus the identifier test | audited | zeonewsroom adds the moved checks; the Architect on B placeholders and the history exception |
| T25 | Review nits from #21 and #22 | **merged** (#23, `b38c0a89`) | — |
| T16 | JSON lines | **merged** (#21, `48366f63`) | — |
| T17 | JSON lines; runtime-provider switch | as in SOW-19 rev d | the operator's push; zeo-rt's reader |
| others | T1–T15 | as in SOW-19 | unchanged |

## Revision 2026-10-29 (seat zeocreator): shipped

PR 1 (rubric contracts and creator.evaluate_rubric) merged earlier in 0.6.x. The generic illustrative newsletter rubric and length-budget check shipped as dt-creator PR 50 (merged 2026-10-29T03:54Z, 20c0362a, one squashed commit 1b063731; zeoreviewer APPROVE, Architect SIGN 03:52Z). Superseded PR 49 was closed and the branches that held non-generic example values were deleted from the fork. Rule recorded: in a public repository, example values are invented, never derived from the org's own. Production criteria, weights, threshold and budgets stay in the consuming newsroom.
sow: zeocreator-SOW-20
