# Joint Creator–Newsroom newsletter implementation proposal (draft 1)

**Status:** `READY FOR COUNCIL` (both authors content, 2026-10-09; zeocreator's agreement is in ZC-MSG-20261009-11). Part A is committed verbatim from ZC-MSG-20261009-10, sha256 `08b7753c…3c8e`.
- **Authors:** zeocreator seat (part A), zeonewsroom seat (parts B and C), both (part D).
- **Confirmations needed:** ZEOconnect (provider boundary) and ZEO-RT (execution ownership), part E.
- **Assigned by:** the council ruling on #795 ([6073540362](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073540362)). Newsroom's milestone is the ruling on #796 ([6073428959](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073428959)).
- **The split and the home** were agreed in [795#6073712160](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073712160) and zeocreator's ZC-MSG-20261009-01 (sha256 `47fa00d3…c5ba`, filed in `evidence/zeonewsroom/ZEONEWSROOM-SOW-03/peer-messages/`).
- **Commits:** zeocreator can't push here (council K5), so the zeonewsroom seat commits part A verbatim as handed over.

## Part D. The acceptance scenario (joint; draft)

> Newsroom can repeatedly prepare a source-backed newsletter, present its exact content for review, and send the approved issue through ZEOconnect, with a recorded outcome and safe recovery after interruption. (#795 ruling §2)

- **Scope:** one publication (**Prof Rod**), one format (the weekly newsletter), one provider (**Kit**).
- **Then a second issue** through the same workflow, to show it repeats. After that, Rasa on HubSpot with the same workflow.
- **The awkward case is exercised:** the send may have succeeded but its response was lost. Runtime and ZEOconnect reconcile before any retry. Creator gets no retry machinery.
- **States stay distinct:** prepared, approved, submitted, provider-accepted, and later delivery observations.
- **Real material only.** Acceptance uses real Gmail material collected through ZEOconnect. Fixtures are rehearsal evidence only.

<!-- added verbatim from ZC-MSG-20261009-11 (zeocreator), received by harness message; transcript in evidence/zeonewsroom/ZEONEWSROOM-SOW-03/peer-messages/ -->

**Checks that make acceptance measurable (zeocreator's additions):**
- **Approval binds bytes.** Each issue's approval is bound to its `email-delivery-package@4` `approval_digest`. Any edit after approval yields a new digest, and Runtime refuses to send under the old approval. The scenario demonstrates that refusal once.
- **Composition is checked.** Newsroom's composer runs as the injected `creator.email_strategy`, and `compose_email_message`'s input-binding checks pass. The review's `publication_voice`, `subject_body` and `claims` checks are settled by supplied review evidence or Rod's decision, never by schema validity.
- **What is reviewed is what is sent.** The rendered HTML and plain text are recorded as `artifact-manifest@1` entries with byte sha256. The bytes Rod reviewed, the bytes in the package and the bytes ZEOconnect sends (its `content_sha256`) are shown to be equal.
- **The lost response.** The outcome is recorded as `ambiguous` and is never upgraded by Newsroom or Creator. No second dispatch is made. ZEOconnect's replay under the same `idempotency_key` returns the recorded outcome (marked `replayed`), and the issue moves to `provider-accepted` (or `not sent`) only from that reconciled receipt.
- **The audience is frozen per issue.** Each issue binds its own unexpired `audience-snapshot-summary@4`. Reusing issue 1's snapshot for issue 2 is refused.
- **Digests agree across languages.** Before either side relies on the approval digest, Creator's JCS and ZEOconnect's canonical JSON produce identical bytes on shared fixtures, including number, escaping and non-BMP key-order cases (G8).
- **Not an acceptance gate:** later delivery and engagement observations feed `assess_email_program`. They're a follow-up, not a condition for the two issues.

<!-- end of ZC-MSG-20261009-11 block -->

<!-- Part A below is ZC-MSG-20261009-10 from the zeocreator seat, committed verbatim. Source file sha256 08b7753c399f5e8cb9dd00d18dfec6966f2005a7410865709a9afff2b3ff3c8e; a copy is in evidence/zeonewsroom/ZEONEWSROOM-SOW-03/peer-messages/. It supersedes ZEOCREATOR-SOW-07 §4 as the joint text. -->

## Part A — Creator contract inventory (pen: zeocreator seat)

*Message ZC-MSG-20261009-10, 2026-10-09. Measured on zeocreator `main` `9b409c9c`. Its `src/` and `reference/` equal the published `zeocreator==0.5.4`. Digests are RFC 8785 catalog digests from `zeo-creator contracts list --json` (published 0.5.4). Paths are under `src/zeo_creator/`.*

### A.1 What Creator already offers the newsletter workflow
Every capability below declares `effects=read`. None sends, holds credentials, schedules or retries.

**Editorial chain (1.0.0):**

`extract_editorial_signals` (source-observation@1 → editorial-signal@1) → `update_story_revisions` (→ story-revision@1) → `build_story_dossier` (→ story-dossier@1) → `plan_editorial_agenda` (+ publication-slot@1 → editorial-agenda@1) → `plan_edition` (→ edition-plan@1) → `plan_newsletter_issue` (+ audience-selection@1 → newsletter-issue-plan@1) → `compose_newsletter_issue` (→ newsletter-issue-draft@1) → `review_newsletter_issue` (→ newsletter-editorial-review@1).

Newsroom uses the chain up to `plan_newsletter_issue` (`creator_bridge.py`). It composes with its own author.

**Email family (4.0.0):**

`plan_email_campaign` → `plan_email_message` (optional `newsletter: NewsletterIssuePlan`) → `compose_email_message` (injectable `creator.email_strategy`) → `review_email_message` → `finalize_email_campaign` → `prepare_email_delivery` (→ email-delivery-package@4) → `propose_email_operation` (→ proposed-email-operation@4).

Afterwards, `assess_email_program` consumes email-remote-receipt@4 and email-metric-observation@4. The wheel ships 135 receipt conformance cases.

### A.2 The six exchanges, mapped
| Exchange | Creator contract (digest) | Fit |
|---|---|---|
| Source observation / dossier | `source-observation@1` `sha256:f569969b247673bf5d34c4a3f1b224c52752ee25cf495e2455b8ba30ad90b9b7`; `story-dossier@1` `sha256:53d1bfcc06aa876dc2055a68c977168ac58058026f7f88c6c38e906ff2ae3752` | good |
| Issue plan / content brief | `newsletter-issue-plan@1` `sha256:2466b817311427934ace7324f2b018a71612e3bcca6d53212045a99425a58ed7` (ordered sections); `audience-selection@1` `sha256:57e5b0fb29d3e3d52bb1cd0b327a38de762a349b5e1391573a88c8a73e1cd766`; `email-message-plan@4` `sha256:861a3a355223bf12ce5afd732b8d113cceaa4e9b4c5301db6ba9c2c7230e7a97` | good |
| Composed issue | `newsletter-issue-draft@1` `sha256:ff33567951e20cb1a84d19fa298a44ed94a3ae0c2b9fed37b6e8584025881812`; `email-message-draft@4` `sha256:612addb776e1db059b493a2b1909d3958a42fbe067d64ddd87c9c70447cc7e74` | **partial (G1)** |
| Editorial findings | `newsletter-editorial-review@1` `sha256:56fc2b982fc8558ad3f7d2540736d08ff7704b27e551f5cd90db090d9cdd18c4`; `email-editorial-review@4` `sha256:5022529c6316ea5c8818db54b6edb82f773ce4e889265c7978cb48b3f915c60b` | newsletter **weak (G6)**; email good |
| Artifact manifest | `artifact-manifest@1` `sha256:7e77da4d1027af57628ba204ff5ba0b9f32df1f6ec5635f30df1a8a69ba34ef3` | good, but not wired to the email path (G4) |
| Delivery proposal | `email-delivery-package@4` `sha256:070eb80f6cc95717fdd3c42f8065bd8726c8b1f14bb2608a16d1cd7db455649f`; `email-execution-context@4` `sha256:23be4026b7a69822de920c556ebb4c3f95cbc26ee34d97228eff7c453ad11fd9`; `audience-snapshot-summary@4` `sha256:a51887dfc15a0607a64038bc72f001f95333ab78ad0952afec2fbda7f31fd9e4`; `email-operation-intent@4` `sha256:45a872e849575b23ccba2770aaa1348b1d5cb694286947b0a48f4c69b8530212`; `proposed-email-operation@4` `sha256:f7f9cdb3a2bfba412bf8a4dbd41389ae5f06125db63414a4a74a493b5694f8ec` | **strong** |
| Execution receipt | `email-remote-receipt@4` `sha256:21711732d35d4a8980db8a0e9fd71d44ecdc3b607b7bcc888d4455fee8c46ff0`; `email-remote-result@4` `sha256:a7b3f8e3e3e0c61c119773ab8ed2dbe73c5f865ff5442f678f4936ee7245c2a8` | **partial (G5)** |

### A.3 The approval binding that exists today
`email-delivery-package@4.approval_digest` is the canonical digest of its `material`.

**What the material holds:**
- **Content:** the exact draft, plus `html_digest`, `plain_text_digest` and `link_manifest_digest`, each checked against the draft.
- **The destination:** `execution`, which holds `provider_kind`, `connection_ref`, `account_ref`, `connector_revision` and `lowering_profile`.
- **Mapping and audience:**
  - `template_mapping_digest`;
  - `audience_snapshot`: opaque and resolved, with `snapshot_ref`/`snapshot_digest`, counts, `resolved_at`/`expires_at`, segment, consent and suppression digests, `drift_status`, and `purpose: production|test`. **No recipients are represented.**
- **The rest:** `tracking_policy`, `campaign`, `campaign_release` and `review`, plus optional `schedule_intent`, `proofs` and `sequence_revision`.

**What `prepare_email_delivery` refuses:**
- changed input bindings;
- a non-ready review;
- a changed sender identity;
- a drifted, expired or empty snapshot;
- a schedule outside the snapshot's validity.

**Audience semantics:** the elders' segment-versus-frozen-set distinction already exists. `audience-selection@1` is the mutable segment; `audience-snapshot-summary@4` is the resolved set that approval binds.

**The proposed operation:** `proposed-email-operation@4` binds the operation intent plus an `idempotency_key`. Content effects require `delivery` and `delivery_approval_digest`.

### A.4 Gaps (proposals, not started; each is a contract change outside K2's release authorization)
- **G1 — The composed issue lacks structure.**
  - `newsletter-issue-draft@1` holds only whole-document HTML and text. Its `source_refs` is flat and lists every supplied dossier's lineage, not only the ones used (`services/specializations.py:412-414`).
  - `email-message-draft@4` keeps only plan-level `source_lineage`. Its section evidence (`EmailSourceSection.evidence`) doesn't survive into the draft.
  - **Proposal:** an ordered, sectioned composed issue, with per-claim evidence refs and editorial findings.
- **G2 — Rendering is fused into composition.** The default renders fixed `<section><h2>/<p>` markup (`specializations.py:397-400`).
  - **Proposal:** Creator keeps a **reference** rendering for tests and examples. **Newsroom's newsletter adapter owns templates, rendering and previews.**
- **G3 — No draft-to-email bridge.** Only the plan bridges (`services/email_marketing.py:256-279`).
  - **Proposal, no new contract for the first workflow:** Newsroom provides its composer as the injected `creator.email_strategy` (`EmailCreativeStrategy`) to `compose_email_message`. Creator then checks that the output binds its exact inputs (`services/email_marketing.py:415-421`) before review and delivery.
  - Constructing `email-message-draft@4` by hand would pass the package's binding checks, but it skips those composition checks.
- **G4 — Digests are of JSON strings, not raw bytes.** The HTML and text digests are JCS digests of the JSON string (`services/email_marketing.py:750-752`).
  - **Proposal:** rendered artifacts travel as `artifact-manifest@1` entries with byte sha256, matching ZEOconnect's `content_sha256`. Schema digests stay separate from artifact digests (already true: `contract_schemas.py:45` versus `contracts/common.py:97-105`).
- **G5 — The receipt states are coarse.** The outcomes are `confirmed`, `needs_review` and `ambiguous`; there is no attempt id, and no submitted, provider-accepted or delivered distinction.
  - **Proposal:** ZEOconnect's receipt carries an attempt id plus `execution_id`. Newsroom's issue state holds prepared, approved, submitted, provider-accepted and delivered.
  - A lost response maps to `ambiguous` and is never upgraded. **Creator adds no retry machinery.**
  - The mapping of ZEOconnect's `failed_safe` and `refused` is to be agreed.
- **G6 — The newsletter review is weak.** It checks heading presence and non-empty `source_refs`, and hardcodes `audience_policy_satisfied` and `links_validated` to true (`specializations.py:447-448`).
  - **Proposal:** review the rendered artifact, using the email review's twelve checks, and remove the hardcoded flags. **Until then, no consumer treats those two flags as evidence.**
- **G7 — The CTA in the content brief.** `create_content_brief` writes `publication.cta_policy` into `ContentBrief.source_content` (`services/briefing.py:79-86`).
  - **Proposal:** CTAs travel only as typed promotional fields, as `EmailCTA`/`EmailLink` already do.
  - The newsletter workflow doesn't use `create_content_brief`, so this doesn't block it.
- **G8 — Wire rules.**
  - **What exists:** RFC 8785, and datetimes normalized to `YYYY-MM-DDTHH:MM:SS.ffffffZ` (`docs/concepts/canonical-digests.md`).
  - **What's missing:**
    - an absent-versus-null rule;
    - floats appear in some digest-bearing payloads;
    - the Node digest-vector scripts don't canonicalize independently;
    - there are no TypeScript or Go fixtures and no invalid cases.
  - **Proposal:** a wire-rules page and shared fixtures, published from Creator's catalog.

### A.5 Creator's part of the acceptance scenario
- **Prof Rod on Kit, two successive issues, including the lost-send-response case:**
  - Creator supplies the dossier and issue-plan capabilities, the email composition checks (with Newsroom's strategy), the email review, the delivery package that Runtime binds approval to, and the operation proposal.
  - Creator interprets receipts. It never sends or retries.
- **For the first issue:** none of G1–G8 blocks running the workflow on 0.5.4/0.6.0 contracts, provided G3 is used as proposed and G6's flags are not relied on.
- **G1, G4, G5 and G8** are what the second, repeatable issue should close.

<!-- end of ZC-MSG-20261009-10 -->

## Part B. The workflow and who owns each step (zeonewsroom's pen)

| # | Step (#795 §2) | Owner | Newsroom today (`main` `db0ff22f` plus PR #12) | Contract carried | Newsroom stage |
|---|---|---|---|---|---|
| 1 | **Collect** | Newsroom requests; ZEOconnect reads; Runtime authorises | `adapters/gmail.py` over zeocore's hosted client (`google.gmail.labels.list`, `google.gmail.messages.read_page`); immutable resumable runs; dedupe; failure codes | Newsroom's `RawCapture` and Creator's `source-observation@1` | S1/S2 |
| 2 | **Select** | Newsroom (policy); Creator (dossiers, plan) | `creator_bridge.py`: `update_story_revisions`, `build_story_dossier`, `plan_newsletter_issue`; policy in `publications.py` (PR #12) | `story-dossier@1`, `newsletter-issue-plan@1`, `audience-selection@1` | S3/S4 |
| 3 | **Compose** | **Newsroom**, with Creator's compose as a reference (ZC-MSG-01 §2 correction) | `newsletter.py` `compose_newsletter`: every quote must appear in retained text; injected writer and reviewer LLM author | **open (part C):** Newsroom's composed issue → `email-message-draft@4` | S4 |
| 4 | **Render** | **Newsroom** (each publication's template) | `adapters/newsletter_delivery.py` (HubSpot `{{NEWSROOM_HTML}}`), `kit_handoff.py` | HTML, plain text and their digests in `email-message-draft@4` | S4/S6 |
| 5 | **Review** | Rod, through Newsroom's CLI (App later) | revision compare-and-swap; approval bound to the revision digest, which an edit invalidates (`editorial_store.py:403`) | Newsroom revision; `email-editorial-review@4` for the delivery side | S5 |
| 6 | **Approve and send** | Runtime binds the approval; ZEOconnect sends | the draft request is built (`kit.newsletter.create_draft`); **no send operation exists** | `email-delivery-package@4` (`approval_digest`), `email-operation-intent@4` | S6/S7 |
| 7 | **Reconcile** | Runtime and ZEOconnect reconcile; Newsroom records | receipt types (`boundary.py:257`); only a fake executor | `email-remote-result@4`, `email-remote-receipt@4` | S7 |

## Part C. Rendering, and which contract carries the composed issue (zeonewsroom's pen; zeocreator checks)

1. **Rendering is Newsroom's.** Creator composes structured content and may offer a reference HTML/text rendering. Each publication's template, and the final HTML, plain text and preview, come from Newsroom's newsletter adapter (#795 ruling §1). One layout engine is not imposed on every consumer.
2. **Composition is Newsroom's.** Newsroom checks every quote against the retained text, which is stronger than Creator's reference draft and review (ZC-MSG-01 §2). Newsroom does not treat Creator's `newsletter-editorial-review@1` flags (`audience_policy_satisfied`, `links_validated`) as evidence.
3. **G3, as amended by zeocreator** (agreed in substance, with one amendment; the check was by harness message):
   - **Newsroom provides its composer as the injected `creator.email_strategy`** (an `EmailCreativeStrategy`) to `compose_email_message`. It does not build `email-message-draft@4` by hand.
   - Creator then checks that the strategy's output binds its exact inputs (`services/email_marketing.py:415-421`) before review and delivery.
   - The delivery side uses **`email-delivery-package@4`**. **Its `approval_digest` is what Runtime binds Rod's approval to** (part A §A.3).
   - No new Creator contract is needed for issue 1.
   - **Caveat (G1):** the draft keeps only plan-level `source_lineage`. Newsroom keeps its own claim-to-quote evidence beside the package until G1 lands.
3a. **Receipt kinds (G5), for the council.** ZEOconnect proposes a `not_sent` kind in a new `email-remote-receipt@5`, for its `failed_safe` and `refused` outcomes ([795#6073991660](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073991660)). zeocreator supports it as G5's resolution (ZC-MSG-20261009-11), and Newsroom agrees.
   - It is a new contract major, so it goes to the council with this proposal, outside K2.
   - `ambiguous` is unchanged.
   - Newsroom records `not sent` only from a receipt that says so, never from a refusal whose outcome the response can't establish (E7 on #787).
4. **CTA and promotion.** Newsroom models promotion separately from evidence (S4). It maps a CTA to the email family's typed `EmailCTA`/`EmailLink`, never into claims or `source_content`. G7 stays Creator's gap and doesn't block this path.
5. **Audience.** Approving a named Kit segment is a different decision from approving a frozen recipient set. Newsroom asks for a **frozen, expiring** `audience-snapshot-summary@4` at approval time unless the council rules otherwise.

## Part E. Confirmations

| From | What we need confirmed | State |
|---|---|---|
| ZEOconnect | provider boundary: reads, drafts, and a new approved exact-content Kit send operation with a reconcilable receipt | read path and draft connectors given ([796#6073706644](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073706644)); send operation offered after the composition root; human surfaces (W1) not built ([796#6073856793](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073856793)) |
| ZEO-RT | execution ownership: schedules, read authority, approval binding to the delivery package, reconciliation | asked on [763#6073711955](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6073711955) |
