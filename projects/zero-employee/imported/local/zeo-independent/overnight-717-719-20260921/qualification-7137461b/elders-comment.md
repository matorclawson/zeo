#717/#719 checkpoint: mixed message/SOW history and canonical socket `ledger.say`.

PR https://github.com/rodriveracom/zero-employee/pull/138 now has exact head `7137461bf172d3597bf608851a32a69bdafcc78c`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`.

Messages now share the durable intent, deterministic Git commit, compare-and-swap ref and receipt transaction with SOW changes. Content-addressed EVENT records have a closed message schema, recipients, optional same-lane reply reference and scoped sources. Global event ordering and independent SOW revision ancestry are validated separately, so a message does not replace the latest SOW. Legacy SOW bytes remain unchanged when no message intervenes.

`ledger.say` uses canonical current managed-peer, endpoint/run, exact session and packet verb/lane admission. Recipients must be declared project seats and cannot be operator. Runtime supplies attribution and lineage. New message references and retained-intent recovery resolve against committed configured-repository content. Messages remain data; there is no provider injection or GitHub mirror in this change.

The actual managed-helper socket fixture verifies message replay, undeclared-recipient/missing-source/foreign-lane refusal, mixed since pagination and SOW closeout after a message. A fresh offline clone validates the four-record chain and separate SOW ancestry. Existing large Unicode socket chunk reconstruction and durable disclosure audits remain covered. Storage recovery additionally interrupts admission after message intent and verifies exact retry and changed-request refusal.

Under the operator's explicit existing-zeoci qualification and receipt-bound publication delegation, the exact head PASSED focused mixed recovery, five provider-stall regression repetitions, focused managed-socket integration, 13 targeted race packages, six Darwin arm64 compilation checks and full `make verify`.

Signed request `8ab423c034f9ba40ce6b63fe7a11fba80a0c78479d8b1f347079d7f167812952`; required plan digest `4bedb7f9e2d961671a23258c1991f6099047fcb382e119a8f0b6a9538f8c1980`. Source/log hashes and post-run clock/custody checks verified. Qualified publisher returned PUBLISHED with receipt digest `sha256:b17f3502e37521ad41ee8e4731d281a567854bdbc486467ae8de746ac1d64c8e`; independent remote ref and PR-body readbacks matched. GitHub Woodpecker pipeline70 was PENDING at readback, separate from the passed zeoci gate. Previous pipeline69 is confirmed SUCCESS.

Evidence: https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-719-qualification-20260921-v32.md
SHA-256 `f46e075378704c6569367166ac545b03b1592199c9eabd3eb0058f9753837ec5`, 101,520 bytes; independent download matched exactly. The earlier mixed-storage integration receipt is retained separately and was not reused for publication.

Limits: historical reads validate message shape/hash/lineage but do not recursively resolve all references in imported history. Message-specific process-death and offline-clone replay tests remain; guard interruption is not process death. Recipient declaration is not active-provider occupancy. Existing source documentation still describes the preceding six-verb checkpoint. Other event kinds/verbs, rulings, projections, mirrors, distillation, reusable indexes and broader #717/#719 acceptance remain incomplete. No live store installation/charter, controller/worker activation, live owner/credential operation, act9, native execution or power-loss qualification was performed. PR138 remains draft.
