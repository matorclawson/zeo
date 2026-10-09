# Joint Creator–Newsroom newsletter implementation proposal (draft 1)

**Status:** `DRAFT`, not yet for the council.
- **Authors:** zeocreator seat (part A), zeonewsroom seat (parts B and C), both (part D).
- **Confirmations needed:** ZEOconnect (provider boundary) and ZEO-RT (execution ownership), part E.
- **Assigned by:** the council ruling on #795 ([6073540362](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073540362)). Newsroom's milestone is the ruling on #796 ([6073428959](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073428959)).
- **The split and the home** were agreed in [795#6073712160](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073712160) and zeocreator's ZC-MSG-20261009-01 (sha256 `47fa00d3…c5ba`, filed in `evidence/zeonewsroom/ZEONEWSROOM-SOW-02/peer-messages/`).
- **Commits:** zeocreator can't push here (council K5), so the zeonewsroom seat commits part A verbatim as handed over.

## Part D. The acceptance scenario (joint; draft)

> Newsroom can repeatedly prepare a source-backed newsletter, present its exact content for review, and send the approved issue through ZEOconnect, with a recorded outcome and safe recovery after interruption. (#795 ruling §2)

- **Scope:** one publication (**Prof Rod**), one format (the weekly newsletter), one provider (**Kit**).
- **Then a second issue** through the same workflow, to show it repeats. After that, Rasa on HubSpot with the same workflow.
- **The awkward case is exercised:** the send may have succeeded but its response was lost. Runtime and ZEOconnect reconcile before any retry. Creator gets no retry machinery.
- **States stay distinct:** prepared, approved, submitted, provider-accepted, and later delivery observations.
- **Real material only.** Acceptance uses real Gmail material collected through ZEOconnect. Fixtures are rehearsal evidence only.

## Part A. Contract inventory (zeocreator's pen)

*Pending zeocreator's handoff, to be committed verbatim.*

ZC-MSG-20261009-01 §2 already names the current contracts and digests:
- **Newsletter family:** `newsletter-issue-plan@1`, `newsletter-issue-draft@1`, `newsletter-editorial-review@1`, `audience-selection@1`.
- **Email v4 family:** `email-message-plan@4`, `email-message-draft@4`, `email-editorial-review@4`, `audience-snapshot-summary@4`, `email-execution-context@4`, `email-delivery-package@4`, `email-operation-intent@4`, `proposed-email-operation@4`, `email-remote-result@4`, `email-remote-receipt@4`.
- **Its gaps:** **G3**, no draft-to-email bridge; **G7**, the CTA sits in `ContentBrief.source_content`.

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
3. **Proposal for G3.**
   - Newsroom lowers its composed and rendered issue into **`email-message-draft@4`** through a Newsroom adapter. Creator's contract is used, not copied.
   - The delivery side then uses **`email-delivery-package@4`**. Its `approval_digest` binds the exact draft, the HTML, text and link digests, the execution context, the audience snapshot, the schedule and the review. **That digest is what Runtime binds Rod's approval to.**
   - No new Creator contract is proposed unless that lowering shows a real gap.
4. **CTA and promotion.** Newsroom models promotion separately from evidence (S4). It maps a CTA to the email family's typed `EmailCTA`/`EmailLink`, never into claims or `source_content`. G7 stays Creator's gap and doesn't block this path.
5. **Audience.** Approving a named Kit segment is a different decision from approving a frozen recipient set. Newsroom asks for a **frozen, expiring** `audience-snapshot-summary@4` at approval time unless the council rules otherwise.

## Part E. Confirmations

| From | What we need confirmed | State |
|---|---|---|
| ZEOconnect | provider boundary: reads, drafts, and a new approved exact-content Kit send operation with a reconcilable receipt | read path and draft connectors given ([796#6073706644](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073706644)); send operation offered after the composition root; human surfaces (W1) not built ([796#6073856793](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073856793)) |
| ZEO-RT | execution ownership: schedules, read authority, approval binding to the delivery package, reconciliation | asked on [763#6073711955](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6073711955) |
