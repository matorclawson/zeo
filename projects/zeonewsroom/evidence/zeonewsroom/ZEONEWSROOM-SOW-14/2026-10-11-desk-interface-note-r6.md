# The desk interface: the comic program (rev 2) and the editorial-standards program

**Draft r6, 2026-10-11, compiled by zeonewsroom** at the Architect's request (ans_b95a9b36a737282c). It's built from:
- zeocreator: ans_47e518238e6326ce and ans_3628fd5ed062466c;
- DuckTyper: ans_9ffa7dfdeb17da4b and ans_e6c98a4baa212c31;
- zeo-rt: ans_894eac6364295920;
- profrod: ans_9b656b9687ff74ae.

r6 applies the operator's topology ruling D1 (msg-architect-zeonewsroom-topology-d1-profiles-move-to-mastheads-20261011; profrod PROFROD-SOW-252 at 2bb7270b): each masthead owns its profile, and Newsroom validates it. Nothing else changes.

r5 added:
- the alignment profrod (ans_f426aea07c0ab025) and DuckTyper (ans_d9b2a7100c7c5db6) asked for: one authorization-vs-publication distinction throughout §1, §6 and §9;
- zeocreator's §4 additions (msg-zeocreator-20261011T113524Z-647f4b);
- the Architect's second authorization source (ans_c35fc562fee05032).

r3 folded in every seat's check of r1:
- zeocreator: ans_891074d9918d2862;
- DuckTyper: ans_fdf51e0e67c39726;
- zeo-rt: ans_f76dd61f65f306db.
It also adds the operator's public/private ruling (msg-architect-zeonewsroom-public-private-split-operator-ruling-20261011, §0).

r2 added:
- their corrections;
- the two tiers from the central publication-gate brief (zeonewsroom-central-publication-gates-operator-20261011);
- the publication and deployment reconciliation (§11).

Nothing here is built or released. Every interface below is PROPOSED until its PR is approved and merged.

**Released baselines:**
- zeonewsroom main `4be0802da8a2896099604ac2c71d78015097f47d`;
- zeocreator 0.5.4 on PyPI, the only version Newsroom pins today;
- DuckTyper source `b75e5463`;
- zeo-rt frozen head `0cf4de57e1da4eac0f68e143bec186e659454b78`.

## 0. Public and private (operator ruling, 2026-10-11)

- **zeocreator is public** (and on PyPI), and holds fundamentals only:
  - the contract shapes: ContentBrief, ArtifactManifest and attestations, DeliveryReviewBundle, EditorialReview, and the generic ReviewRubric and RubricScorecard;
  - the pure `evaluate_rubric` engine, which applies any rubric and holds none;
  - a scorer plugin protocol;
  - neutral synthetic examples.
- **zeonewsroom is private**, and holds everything opinionated:
  - every rubric instance, with its weights, thresholds and floors. That includes the comic rubric, which is withdrawn from zeocreator's reference/;
  - the concrete scorers and rankings;
  - the lexicons and benchmark categories;
  - the `publication-profile-v1` schema, the house standards book and the house floors;
  - the calibration labels and the desk.
- **Each masthead owns its identity (D1):** its profile, personas, voice, editorial line, palette, cast, series and chosen floors, kept in its own repo (for example profrod-site's `publication-profile.json`). Newsroom validates the profile against its schema. A masthead may raise a house floor, never lower it. Newsroom's packages hold fixtures only, never a real masthead's profile, so there's no duplicate authority.
- **The boundary is tested.** zeocreator adds a test that refuses org-specific identifiers in its src. Any move from public to private is forward-only, in coordinated paired PRs, so nothing is lost.

## 1. Roles

| Seat | Owns | Never does |
|---|---|---|
| **DuckTyper** (contributor) | Producing the comic: frozen IR, render, contact sheet, its producer attestations, fingerprints, and emitting the manifest. Amending on desk feedback. | Keeping a desk ledger, a score, approve or amend CLI, or a rubric. |
| **zeocreator** (public fundamentals) | ContentBrief, ArtifactManifest, the generic ReviewRubric and RubricScorecard, `evaluate_rubric`, `validate_delivery`, DeliveryReviewBundle, and the scorer plugin protocol. | Storing desk state, or holding any rubric instance, threshold, persona or publication name. |
| **zeonewsroom** (private, the desk and every opinionated gate) | The desk phases on its append-only EditorialLedger, reviewer identity, the operator's verdict, publication and correction history, latest-revision eligibility, coverage, the rubric instances (comic and standards), the scorers and lexicons, the profile schema with the house standards and floors, and the calibration labels. Each masthead's own profile is read from its repo. | Editing content. The gate returns findings to the author. |
| **profrod** (the site) | The collection manifest, the slider, and rendering only pieces the desk export lists as authorized or published, by exact revision. ACCEPTED alone is never enough, and a render never proves a piece is live. | Deciding acceptance, or claiming publication without a deployment receipt. |

The editorial-standards program uses this same desk and rubric shape. Its rules attach as rubric criteria and attestations at REVIEWED, so there's no second path.

**Two tiers (central gates):**
- **Tier 1, CI:** `zeo-newsroom gate --profile <id> --class <c> <files>` runs Newsroom's deterministic, versioned scorers over a site's normalized ContentDocuments. There are no model calls and no secrets. Its verdict artifact is quoted findings plus per-scorer scores.
- **Tier 2, the desk:** the reviewer-agent read and the operator's verdict.
- **The link:** at REVIEWED, the desk binds the tier-1 verdict by digest, as an attestation beside the rubric scorecards. A piece publishes only with both tiers passing.

## 2. The commission

- **The brief:** Newsroom calls `creator.create_content_brief`, one brief per profrod note, with content_kind `comic.slides` (later `comic.episode` and `hud`). The brief's source_refs are the note's URL from profrod's manifest.
- **Required checks:** `delivery_requirements` lists `ducktyper.uniqueness@1.0.0`, `ducktyper.words-per-slide@1.0.0` and `ducktyper.phone-legibility@1.0.0` as REQUIRED.
- **The envelope:** DuckTyper's existing commission envelope is kept: namespace `com.profrod.production`, schema_id `internal-creative-brief` (targets, brand, source_slug; DuckTyper adapter.ts:38-50). zeocreator withdrew its "namespace ducktyper" line. The IR is bound as a manifest artifact (role `ir`) with its digest proof, not as extension fields.
- **The COMMISSIONED event** targets `brief_id`. Its patch binds:
  - the brief content_digest and content_revision;
  - the profrod manifest item id and its revision or digest;
  - the profrod manifest snapshot digest it was read from.
- **Reading it:** `zeo-newsroom desk brief <brief_id>`.

## 3. The submission

- **What DuckTyper submits:** a Creator `ArtifactManifest` for the commissioned brief. It holds:
  - one ArtifactDescriptor per slide (role `slide`, image/png or webp), plus `ir` and `contact-sheet`;
  - digest proofs, and the three REQUIRED producer attestations.
- **The bindings (correction from zeocreator and DuckTyper):** `manifest.content_revision == brief.content_revision`, and `manifest.brief_content_digest == brief.content_digest`, as Creator's identity check requires (`ZEO_CREATOR_ARTIFACT_IDENTITY_MISMATCH`). DuckTyper never increments them itself.
- **An amendment** is a NEW `manifest_id` at the same content_revision. That includes evidence-only changes. Earlier artifacts are kept, and an old approval is never reused.
- **The desk never demands a rising content_revision.** It tracks an immutable attempt sequence per brief (attempt n, manifest_id, content_digest). If feedback changes the brief itself, the desk reissues it as a new COMMISSIONED with the new brief digest and revision, then enforces that exact identity.
- **Producer attestations are mechanical, not editorial approval.** `phone-legibility` covers only text fit and overlap. Spelling, acting and composition are rubric judgments. DuckTyper's receipt builder refuses negative checks, so a failed attempt is held evidence and never a submission.
- **`manifest.extracted_text`** contains the actual audience-visible slide text, including the cover, outro and diagram labels, not just the source note or the brief, so quotes can be validated. DuckTyper's builder (adapter.ts:592) changes to emit it.
- **Slide metadata** (secret-safe): `background_id`, character-keyed `pose_ids`, `layout_id`, `palette_id`, `beat`.
- **The SUBMITTED event** targets `brief_id`. Its patch binds the manifest_id, the manifest content_digest, the content_revision and the brief content_digest. It's refused unless all of these hold:
  - the commission exists, and the bindings above match;
  - every artifact has exactly one proof;
  - the REQUIRED attestations are present and pass.
  A submission is not `MODEL_CANDIDATE`, which stays for model output inside Newsroom.
- **The command:** `zeo-newsroom desk submit --manifest <file.json>`. A future `ducktyper submit` only emits the manifest for this transport.

## 4. The review (Creator: proposed rubric PR 1 and 2)

- **`ReviewRubric`:** rubric_id, version, medium, and criteria. A criterion is either *scored* (max_points, floor, weight; every floor binds, and floor 0 means none) or *must_pass* (such as no fabrication or AI-slop), with a `rule_ref`. The standards book's rule ids go in that rule_ref.
- **`RubricScorecard`:** it pins the rubric (id, version, digest) and the subject (brief_id, manifest_id, manifest content_digest). It names the reviewer: reviewer_ref, reviewer_role (agent or human), and human_participation_ref for a human. Each criterion carries a score, a required reason, and `quoted_evidence`.
- **`creator.evaluate_rubric@1.0.0`:** a pure capability that takes the rubric, scorecards and manifest and returns a `RubricEvaluation`. Every floor and every must-pass must hold; no average excuses a floor. - **Evidence:** every failing criterion must carry evidence, typed and versioned in the rubric contract (locator kinds v1):
  - `text_quote`: an exact quote, which must occur in the manifest's extracted_text;
  - `artifact_region`: an artifact_ref and a region, for an image, slide or audio;
  - `missing_element`: the rule's required element by id (for example worked_example), for a failure of absence;
  - `corpus_match`: the matched published manifest_id and digest, plus the corpus snapshot digest.
  evaluate_rubric refuses a failure with no evidence, and refuses a text_quote not found in extracted_text. No quote is ever fabricated for a non-text failure.
- **Unknown scores:** a criterion score is either *scored* (integer points) or *unknown* (a reason plus typed evidence). An unknown fails closed: it never meets a floor or a must-pass. This is profrod's 0/50/100/UNKNOWN.
- **A typed subject:** the scorecard subject is either a *manifest* (brief_id, manifest_id, content_digest) or a *document* (document_id, source_revision, source_digest). So the tier-1 gate can score a normalized document with no manifest. A text_quote must occur in that subject's text, and a locator may name a block id.
- **The normalized document:** `content-document-v1` is zeocreator's public contract (the Architect, msg-architect-zeocreator-content-document-v1-owner-20261011). The class is named `NormalizedDocument`, because ContentDocument already exists. It ships as zeocreator PR 1b, after rubric PR 1, and Newsroom's gate consumes it.
- **Arithmetic:** points and weights are integers. The weighted score is the exact ratio sum(points × weight) / sum(max_points × weight). A rubric may declare an aggregate floor with an explicit rounding rule: exact, or round-half-up to a whole percent for legacy parity. profrod's weights .20/.15/.25/.15/.15/.10 become 20/15/25/15/15/10. Parity is asserted on the raw values, never on displayed rounded scores.
- **Language:** a rubric declares its languages (BCP 47), and the scorecard subject declares its own. evaluate_rubric refuses a mismatch, so no English rubric scores cosmovitral.mx or portaldiario.mx.
- **Human re-scoring:** a human scorecard (reviewer_role human, human_participation_ref required) that re-scores a criterion an agent failed references that agent scorecard by id and digest (`overrides_ref`), and gives its own reason. The agent scorecard is never changed or rescored. A human failure always stands. The evaluation lists the re-scored criteria, so calibration can count agreement.
- **`validate_delivery` (PR 2)** takes the evaluations. Each failed criterion becomes a BLOCKING finding, so `ready_for_approval` is false. The bundle binds each evaluation by id and digest. `DeliveryFinding` has no quote field, so the desk reads the quotes from the evaluation, and delivery-review-bundle v1 is unchanged.
- **The REVIEWED event** targets `brief_id`, keyed by manifest_id and its content_digest. The scorecard and the bundle are stored as immutable artifacts. The patch binds:
  - the scorecard and evaluation ids and digests;
  - the rubric id, version and digest;
  - the reviewer_role;
  - the bundle id, approval_digest and ready_for_approval;
  - the contact sheet's ref and digest, from `ducktyper review <id>`.
  A REVIEWED is stale once a newer SUBMITTED exists.
- **The command:** `zeo-newsroom desk review <brief_id> --scorecard <file> [--bundle <file>]`. The desk calls the real `evaluate_rubric` and `validate_delivery`. DuckTyper's installed validation is schema-only.
- **The desk's first PR reads only** the bundle's `ready_for_approval`, `findings` and `approval_digest`, which are already in 0.5.4. Scorecard intake follows the zeocreator rubric merge.
- **Pinning (Architect ruling ans_7f51b1e947cb9d3f):** for tests and the offline pilot only, Newsroom pins the FULL sha of a zeocreator commit merged on main. Production stays on a PyPI release, cut through the release authority (SOW-18, C8). That's likely 0.7.0, since 0.6.0 is reserved for zeocore compatibility; it gets named in the C8 packet after rubric PR 1 merges.

## 5. The decision, publication and correction

| Event | Refused unless |
|---|---|
| `AMEND_REQUESTED`, `HELD`, `REJECTED` | The patch carries the BLOCKING findings and the reasons, with the evaluation refs for the quotes, as DuckTyper's feedback. |
| `ACCEPTED` | The latest REVIEWED is for the exact latest manifest (id and digest), with `ready_for_approval`, and the event binds its `approval_digest`. It needs a typed authorization: the operator's resolved verdict (`HumanVerdict`), or his valid, unrevoked delegation receipt (`DelegationReceipt`) scoped to the publication, the content class and the decision. Until he delegates a class, only his verdict works. Both checkers are injected (zeo-rt), and each is refused until one exists. An agent's own review never stands in for either. |
| `PUBLICATION_AUTHORIZED` | The exact ACCEPTED manifest is the latest, nothing holds it, the corpus isn't stale, and a typed authorization (verdict or scoped delegation, as for ACCEPTED) releases it. |
| `PUBLISHED` | That exact authorized manifest digest, plus the site owner's deployment receipt for a stored export that contains it (§11). |
| `CORRECTED` | The event already exists: visible, dated and append-only. |

- **Holds** last until an editor's `RELEASED` event (already in main, from #35).
- **No waiver.** A human re-scoring (with `overrides_ref`) must still pass the versioned per-criterion floors and every REQUIRED producer check. Human participation is an additional condition, never a waiver: duplicate and word-limit failures can't be passed by a person. Any change of rubric policy is explicit, versioned and re-evaluated. There's no override flag.
- **Stale corpus (the uniqueness invariant).** At ACCEPTED and again at PUBLISHED, the desk compares the submission's uniqueness evidence (`corpus_snapshot_digest`, `as_of_event_id`) with the current published corpus. If anything was PUBLISHED after that snapshot, the step is refused as HELD (stale corpus). The piece needs a new manifest with fresh uniqueness evidence and a new review; an approval is never reused. So two same-background, same-pose candidates checked against one earlier snapshot can't both publish.

## 6. Read views (DuckTyper and profrod)

- **`desk feedback <brief_id>`:** the latest AMEND_REQUESTED, HELD or REJECTED, with its findings, reasons, quotes, and the manifest_id they apply to.
- **`desk corpus --publication <id>`:** every PUBLISHED piece, giving:
  - brief_id, manifest_id, the manifest digest and the artifact refs;
  - per slide, `background_id`, character-keyed `pose_ids`, `layout_id`, `palette_id` and `beat`;
  - `corpus_snapshot_digest` and `as_of_event_id`.
  DuckTyper binds its uniqueness attestation to both `corpus_snapshot_digest` and `as_of_event_id` in its evidence, with the nearest neighbour and a summary in observed_value.
- **An empty corpus** is an authoritative, hashed empty list, never missing or unavailable metadata. A missing snapshot or missing descriptors fails producer uniqueness.
- **Descriptor types:** Creator doesn't interpret per-slide metadata. The desk validates the corpus descriptor types on SUBMITTED, which is a Newsroom and DuckTyper contract (`desk-corpus-descriptors-v1`).
- **`desk coverage --collection <name>`:** a ledger projection over profrod's manifest, never stored state. Each item gets one state: none, draft, in-review, amend, approved or published. It gives counts and the percentage. `plan_content_portfolio` picks the next notes to commission.
- **`desk export --publication <id>`** (this replaces r3's `desk published`): what the site may show: pieces that are PUBLICATION_AUTHORIZED or PUBLISHED, by exact manifest digest, each with its state. The export is stored as an immutable artifact, with its digest and watermark.

## 7. The CLI protocol

The desk verbs follow zeocore's `cli_protocol` 1 (zeocore main `9ae0473a`, docs/reference/cli.md):
- **Output:** stdout is JSON lines, and the last line is the result, with `ok`.
- **Input:** strict JSON input, and errors never echo input.
- **Exit codes:** 0 done, 2 invalid input, 20 held or refused, 1 internal, and 10–13 where they apply.

zeocreator's own CLI adopted cli_protocol 1 on principal/cli-json-lines-20261011 (ea7788e, awaiting push). runtime-provider is the named exception until Runtime reads the JSON-lines form (ZEOCREATOR-SOW-19). Newsroom's older verbs still use 0, 2, 3, 4 and 5. They align in the same release (ZEONEWSROOM-SOW-10 §5).

## 8. The operator's verdict: the production resolver (zeo-rt)

- **Not available.** At Runtime's frozen source head `0cf4de57e1da4eac0f68e143bec186e659454b78`, the searched internal, contracts and docs definitions contain no VerifiedDecision, human_participation_ref or EditorIdentity, and no date is set. This doesn't disprove a consumer type or an external record producer. zeo-rt's concurrence is documentary only, not identity authority or publication admission. Runtime's authenticated operator receipts are not Newsroom editorial identity.
- **Newsroom keeps its injected resolver** (`editorial.py:43`) and refuses when it's unavailable. No free-text ref, mail acknowledgement, fixture identity or actor self-report can mint a verdict.
- **The desired contract, for the owner decision:** an immutable, authenticated participation receipt from an admitted identity authority. It binds the subject, the editorial role, the organization and publication, issued_at, expires_at and a revocation ref. Newsroom's adapter verifies its authenticity, scope, validity and non-revocation, and rejects unknown, expired or out-of-scope refs.
- **The owner is open:** Runtime, or a separate admitted identity authority. That's an elders and Architect decision.
- **Consequence:** the 3-note pilot can run as an offline preview for the operator's eyes. ACCEPTED and PUBLISHED wait for the resolver.

## 9. profrod (ans_9b656b9687ff74ae; record PROFROD-SOW-248 at org-profrodai 910aeaf5)

1. **The canonical id is `profrod.ai`** for the profile and the publication. `prof-rod` becomes an explicit legacy alias of the same ledger, never a second publication, and the Creator fixture alias maps explicitly. The desk PR adds a test that resolves the alias to one ledger and refuses any other id. Nothing maps silently.
2. **The collection manifest** (PROPOSED): `/content-manifest.json`, schema `profrod-content-collections-v1`. It carries stable collection and item ids, the title, the canonical URL, the actual publishedAt, the source revision and the authored-body SHA256. It has no held or future items and no invented dates, and covers notes and articles first. There's no scraping. Today's sources (src/data/notes.ts:54, src/lib/notePublication.mjs:3-18) aren't yet that manifest.
3. **What the site reads:** a deterministic exported JSON from `desk export` (authorized or published pieces, §11), included in reviewed site source and the signed build. There's no live desk call during reader requests. The export binds:
   - the publication, brief, item, source body and revision;
   - the manifest, artifact, rubric, review and approval digests;
   - the ACCEPTED and PUBLICATION_AUTHORIZED event refs, plus the PUBLISHED ref once the deployment receipt exists;
   - slide alt text, dimensions and WebP;
   - a fresh-state watermark: `as_of_event_id` and the ledger head digest.
4. **Correction and revocation invalidate the export.** A later CORRECTED, REVOKED, HELD, REJECTED, AMEND_REQUESTED or newer SUBMITTED on a piece drops it from the next export. The site's CI runs `zeo-newsroom desk export --verify <export>`, which refuses an export with any invalidating event after its watermark. So stale accepted data can't resurrect withdrawn work.
5. **Display:** the site renders only exact note revisions the export lists as authorized or published. It never renders an accepted-only revision, and shows no placeholder otherwise. The operator's first visual verdict is still required.
6. **M1:** profrod's inventory of existing gates is underway, reading only.

## 10. Order

This is superseded by the one sequenced plan beside this note: `2026-10-11-zeonewsroom-sequenced-plan-r5.md` (the latest revision). It covers the desk, the standards, the profiles, the scorers and parity, with one source PR at a time.

## 11. Publication and deployment reconciliation (r4, correcting profrod PROFROD-SOW-250 at 114b52ea)

r3 was circular: the export held only PUBLISHED pieces, yet PUBLISHED required a deployment of an export containing them. r4 makes it two-phase, with an explicit release authorization before activation. An editorial event is never proof that the site deployed, and a render or contact sheet never claims live publication.
1. **ACCEPTED** of the exact manifest digest, with the operator's verdict for the first pieces.
2. **PUBLICATION_AUTHORIZED:** a resolved human authorizes that exact accepted manifest for release, after the stale-corpus check.
3. **The export:** `desk export` includes authorized and published pieces, with the digest chain and a watermark (`as_of_event_id` plus the ledger head digest). It's stored by digest.
4. **The site PR** includes the export. Its CI runs `desk export --verify`, which refuses an export with any invalidating event after its watermark (CORRECTED, REVOKED, HELD, REJECTED, or a newer SUBMITTED), plus the tier-1 gate. The site renders only authorized or published pieces of the exact revision, and never an accepted-only one.
5. **The site deploys,** and its owner returns a deployment receipt: URL, deploy id, the export digest, and deployed_at.
6. **PUBLISHED:** the desk records it only now, binding the receipt. The receipt's export must be a stored export containing that exact manifest. Until then the piece is authorized, not published.
7. **Corrections:** a CORRECTED or REVOKED afterwards starts the same loop.

**Freshness in site CI without secrets:** in PR-1, `--verify` reads the ledger it's pointed at, which is read-only. For a site's CI, the desk publishes a signed ledger snapshot that the CI verifies with the public key and a maximum age. That signing comes with PR-8, the signed release and signing. Until then, verification runs where the ledger is.

**The uniqueness evidence format (DuckTyper):** the `ducktyper.uniqueness` attestation's evidence_ref is `corpus-snapshot:sha256:<64 hex>;as-of:<event_id or genesis>`, exactly. The desk parses it, refuses any other form, and compares it with the current corpus at ACCEPTED, PUBLICATION_AUTHORIZED and PUBLISHED.
