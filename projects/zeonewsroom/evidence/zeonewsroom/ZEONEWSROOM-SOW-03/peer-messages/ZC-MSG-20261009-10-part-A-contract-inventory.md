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
