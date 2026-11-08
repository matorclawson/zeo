---
design: stored-p0-receipt-binding-interface-v2
project: zero-employee
genre: design
created: 2026-10-14
status: OPEN
---

QUESTION: Does the owner/Council-preferred writer-commit receipt satisfy the proposed Runtime receiving boundary, with read attestation separately typed and restricted to reconciliation or human decisions?

APPROACHES:
- name: Require the mailbox writer's commit receipt before an automatic revival path
  evidence: Messenger owner ans_2b07610d55750642 and Council ans_4486711c05fb3f52 both prefer this approach. The owner has one SQLite-WAL writer in mail-store-v2/SOW23; receipt creation belongs in the post's transaction and is a later S3+ schema/migration step after S1/S2 and the existing install/PR hold.
  tradeoff: Gives a positive storage binding to one writer transaction and stable idempotent retry evidence. Requires the owner's reviewed typed-priority schema, migration, receipt export and agreed Runtime port before any automatic path; none exists today.
- name: Keep separately typed read attestation limited to reconciliation or a human decision
  evidence: Council accepts this only as a distinct read_attestation, while the owner notes that its current sender fields are claimed. Existing body hashes and mutable message observations do not prove the writer committed a typed P0.
  tradeoff: Can keep the original-message chase and diagnosis progressing without rewriting legacy storage, but cannot claim a writer commit or authorize automatic revival. It still needs an admitted reader channel and reviewed legacy/observation rules.

NOT DECIDING HERE: a final charset/canonical wire/schema freeze, an owner charter, storage migration, custody or signing-key distribution, actual caller grants, CLI/RPC or port installation, provider stop/release/start, or automatic revival activation. This is the successor OPEN requirements comparison; owner preference and a Council design voice are not implementation authority.

## Immutable basis and review scope

Original OPEN note: rodriveracom/org-zeroemployeeorg@bb68d4130348c48fae69044b088859889ec36734:projects/zero-employee/design/DRAFT-stored-p0-receipt-binding-interface-20261014.md. It stays unchanged. Runtime95b relay log/schema/gateway blob citations are retained there. Source-only inventories do not prove an installed-build or actual private-store state.

Council ans_4486711c05fb3f52 approves the note as OPEN requirements and adds7 concrete rules. Owner ans_2b07610d55750642 read the whole note and prefers transaction receipts, with6 receiving/ownership conditions and an explicit future S-step. No private bodies or credentials were read. The owner did not inspect Runtime's source or an installed build; Runtime did not inspect every future module or a private TransactionStore.

## Receipt creation and immutable identity

Produce and persist the receipt inside the same admitted writer transaction as the logical post and the target recipient entry. Return that evidence through the send reply only after the corresponding commit outcome is positively known. The same --id and canonical content returns the same receipt; the same id with changed content remains exit8 conflict. Read, ack, answer and transport-delivery state are mutable and excluded, so those later operations cannot change original storage identity.

Bind the logical post id and each immutable recipient entry, including seat and delivery/message-entry id. A receipt for recipient A cannot establish recipient B's storage. Define canonical ordering of the recipient set and a target-specific projection/lookup before any digest is frozen. Post/recipient partial commit, lost acknowledgement and restart recovery must reconcile the original transaction without minting another receipt or incident.

The canonical envelope includes typed priority/P0 classification, sender and its provenance string, writer-assigned commit time and clock source, conversation/in_reply_to identity, recipient identities and body content. Define every nullable key as mandatory-null or mandatory-value, never silently absent. Retain project context when it changes identity, or obtain an explicit owner/Runtime exclusion decision: Runtime's existing samePost includes project_id. The owner's listed envelope must resolve that detail before a canonical form is fixed.

Body-text Priority: p0, sender labels and CLI-attribution records cannot be P0 proof. Typed classification is an owner-only store-schema/migration change. Until it exists the automatic path refuses. Retain claimed versus verified/imported provenance without promotion; storage evidence authenticates the writer's observation, not the sender's authority.

## Digest, clock and admitted channel

Use a schema/version tag inside the hashed immutable envelope and name SHA256 explicitly. The exact owner-approved canonical bytes, recipient ordering, escaping/UTF-8, nullability, bounds and algorithm context need independent producer/consumer fixtures before a digest freeze. This note names proposed semantics, not a finalized serialization or schema.

Commit time is assigned by the admitted writer clock, not the sender, with its clock source/quality named. Proposed common time grammar is uppercase UTC-Z with optional1–9 fractional digits and full-precision comparison, as confirmed for the status successor. Uncertain clocks or commit outcomes remain typed reconciliation, never positive storage proof.

The owner's initial receipt is unsigned. Authenticity therefore comes only through the admitted writer/reader channel and registered mailbox authority/epoch/version. Caller-supplied digest text or a file with that hash cannot establish custody. If signing is later proposed, the key belongs solely to the admitted writer service under owner-reviewed custody and an admitted public-key distribution contract; no App, Council, merger or CI key is borrowed.

## Expected binding and safe legacy handling

The original sender consumer retains its expected P0 id, receipt identity, request id, target seat, organization and writer authority/epoch from the positively acknowledged send transaction or its admitted target-specific lookup. It never takes expectations from the incoming revival result. It routes one result to that original operation; a digest requires a separately reviewed identity wrapper.

writer_commit_receipt and read_attestation are distinct evidence kinds. Only the former can satisfy automatic revival's proposed storage prerequisite. The latter can retain the P0 chase or inform a human decision and must not be rendered as a commit-time assertion. Neither kind admits an incident SOW, allocates capacity or proves notice/start/release.

Legacy messages have no commit receipt and remain explicitly unsupported. No retrospective writer receipt is synthesized from a body hash, export or read observation. A later owner-reviewed migration or typed read-attestation rule would be a separate decision.

## Owner programme and Runtime port boundary

Messenger owns the storage schema, migration and writer custody. It will propose this as SOW23 rev e, an S-step after S1/S2, only after bc0039f install and the three held PRs land, with its own proposal, Council shape review and Architect OK. No current CLI/RPC/API change is implied.

Runtime owns the message-log port/TransactionStore semantics. The exact immutable source pin, current interface and transaction/failure semantics must be exchanged and agreed before either product changes that port. The inspected95b source inventory is insufficient to invent a newer port signature. Ordinary contributor source follows the charter after receiving shape agreement; actual storage mutation/custody remains owner-only.

## Executing acceptance witnesses

Every negative must traverse the real reader and use the observed output, not an expected refusal substituted by the harness. At least one deliberate binding mutation must flip an actual result. Retain producer, consumer, fixture/blob/count and log heads independently; no old status or revival proof transfers.

Cover same-id replay/conflict, target-recipient substitution, body/sender/provenance/priority/project/context/epoch/version changes, claimed/imported identities, legacy unsupported, unsafe channels, absent/unknown fields, digest domain separation, clock uncertainty, partial transaction and crash/lost-ack recovery. These are proposed receiving witnesses, not completed tests or permission for a live effect.
