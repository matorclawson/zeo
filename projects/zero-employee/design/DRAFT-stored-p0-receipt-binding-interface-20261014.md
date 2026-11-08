---
design: stored-p0-receipt-binding-interface
project: zero-employee
genre: design
created: 2026-10-14
status: OPEN
---

QUESTION: Should the original stored-P0 binding come from the mailbox writer's transaction receipt, or from an authenticated read attestation over the immutable stored message?

APPROACHES:
- name: Issue and persist the receipt with the mailbox writer's storage transaction
  evidence: Messenger's owner reports that main bc0039f send/show/read/export interfaces have no per-message receipt; body-only digests and asserted per-call cli_receipt cannot provide this binding (msg-zeomessenger-rt475-stored-p0-receipt-contract-from-source). Runtime95b relay stores a logical post and recipient entries and exposes a body hash, while its gateway authenticates a recipient/session but has no stored-P0 receipt method.
  tradeoff: Binds a positive storage outcome to one writer commit and makes retries return the same evidence. Requires an owner-reviewed mail-store-v2 schema/transaction/export change and precise commit-point and migration semantics; Runtime cannot add it quietly.
- name: Issue an authenticated attestation when the admitted reader verifies the stored message
  evidence: Runtime95b's relay LogStatus and authenticated message gateways already read retained posts or inbox entries. They do not expose a canonical whole-envelope storage receipt, priority/P0 proof or the original writer commit binding, and the current send reply is insufficient.
  tradeoff: Can preserve the current send surface while extending a tightly scoped reader, but proves the read observation unless a verified immutable commit identity is also available. It needs an admitted reader principal and stable content/epoch/revision checks; a body hash or mutable status read alone cannot make a commit-time claim.

NOT DECIDING HERE: wire-schema freeze, canonical SOW revision, owner-only mailbox storage mutation, private-message access, signing-key custody, sender-principal grants, incident admission, provider effects, installation or automatic revival. This comparison binds nobody and adds no CLI/RPC.

## Measured source basis

The owner answer is source inspection of Messenger bc0039f, not an installed-build claim. Its correction msg-zeomessenger-rt473-narrow-receipt-claim narrows the earlier assertion to the send reply; the later owner inspection separately examines the documented message/export surfaces. No private body was read.

Runtime source95b094fb5ba2704ea03d5c03493d594bdb0d5e61 is an internal qualified review reference, based on published6bb. At that head:
- internal/relay/log.go blob682e351c351ad41ad4556503d35ce0a77dbfd8af defines bodySHA256, creates post sha256 from Body, persists posts before per-recipient delivery, and compares retry identity via samePost. Import's returned sha256 and LogStatus's sha256 are the same body-only digest.
- internal/relay/schema.go blobf36fec352a38f99819af7313b1a4bd68ac3c918e defines postFields without a stored-P0 receipt, writer epoch/commit witness or typed priority field. Consumption and business-result receipt fields belong to later delivery/result phases and do not substitute for storage proof.
- internal/service/message_gateway.go blob308e5ed3e950aef44f284844f59d4be561be4896 admits session start/end, inbox, ack and answer through a forced-command/session fence. This authenticates the admitted gateway caller; it does not make an arbitrary caller-supplied receipt digest authentic.
- internal/service/architect_message_methods.go resolves the Architect peer/current generation and sets SenderIdentity=verified for that admitted path. This differs from Messenger's claimed CLI sender metadata; neither path is silently upgraded into a fleet-wide sender grant.

No TransactionStore implementation or stored-P0 receipt surface was found in the inspected Runtime internal/cmd source at95b. That is a bounded source inventory, not proof about every module, future branch, actual store or installed service. The owner-supported current missing contract remains explicit.

## Common requirements for either receiving contract

The admitted mailbox owner defines the exact canonical envelope and serialization before a digest is frozen. It must bind immutable logical message id, mailbox authority/epoch and committed version or immutable storage witness, sender identity and its provenance, exact recipient set/target mapping, created time, typed priority/P0 classification, and body content integrity. Include all other fields that change original-message identity, such as reply/conversation/project context, or define their exclusion explicitly. Length bounds, recipient ordering, absent versus null, UTF-8 and escaping, duplicate/unknown fields and line termination need producer/consumer fixtures. This note does not invent an encoding from a body hash or mutable export.

A receipt or attestation can prove that the admitted writer/read authority observed the content. It cannot promote a claimed sender to an authenticated principal or grant incident/SOW/capacity authority. The receiving transport principal, organization/seat registration, mailbox authority and epoch come from the admitted connection/root descriptor. A digest supplied by the requesting model is only an assertion until compared with independently obtained writer evidence under that binding. A signature would need an admitted verification/key-distribution contract; no available App or CI key is borrowed.

The original sender's reply consumer retains its expected P0 id, receipt identity and request id from its own acknowledged storage operation or a narrowly authorized read lookup. It also retains the admitted target and authority/epoch. It never uses fields from the incoming revival result as its own expectations. The result is routed to that original sender operation, with a machine identity wrapper if several results are later shown together. Only stored_pending_sow's human line asserts notice delivery; other lines are effect projections and retain notice_status separately.

One logical message/storage decision has one stable receipt across retries and crash recovery. Reusing the id with different canonical content refuses. Ambiguous commit/storage acknowledgements reconcile the original operation; they do not mint another receipt, incident or start. Historical messages without an admitted receipt remain explicitly unsupported or require a reviewed migration/read-attestation rule; a reader must not synthesize a commit-time receipt silently.

Storage proof precedes the Runtime writer's idempotent P0/notice chase. An admitted own-project incident SOW, lifecycle/generation, placement/capacity and actual start/release joins remain distinct. Unknown notice delivery does not claim Architect notified. Missing or unverifiable stored evidence refuses the automatic path and preserves the original P0/chase; the current prototype cannot repair the live Profrod process.

## Concrete acceptance work after an owner decision

Mailbox owner: define the canonical envelope, transaction/observation commit point, replay identity and typed stored-receipt lookup/export. Runtime: validate that owner response and original-message/target binding under the admitted principal, then persist its own idempotent P0/chase decision. Messenger consumer: retain the expected binding independently and render only the joined result. Source contributors follow the existing charter; actual writer custody and storage installation remain owner-only.

Required witnesses include forged digest, body/sender/recipient/priority/epoch/revision changes, same-id replay/conflict, wrong target/organization/principal, imported/claimed identity, legacy-without-receipt, crash before/after commit, lost acknowledgement and restart reconciliation. Binding mutations must fail the executing replay; a test oracle cannot substitute expected refusal for observed output. These are proposed acceptance conditions for the missing contract, not executed tests or a grant to change the installed store.
