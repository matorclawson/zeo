#717/#719 checkpoint: authenticated bounded ledger reads with durable disclosure audit.

PR https://github.com/rodriveracom/zero-employee/pull/138 now has exact head `dc5eda7a7c3da33e94f408b0e102f4ff8912915f`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`.

Added `ledger.chain`, `ledger.since` and `ledger.document`. Metadata pages and exact document chunks fit the service frame budget; each read validates complete lane history at an ancestral snapshot. Canonical current managed-peer/session admission allows and logs cross-lane/project reads within the admitted organization record repository. Foreign custody, organizations and repositories refuse.

Before disclosure, a durable private audit retains canonical reader/target identity, snapshot, method and exact request/result hashes and size. Raw document bodies are not duplicated. Authority is rechecked after query work and around auditing; audit failure refuses the response. Each attempt has a distinct audit ID. This records attempted disclosure, not proof that the peer received bytes.

The actual managed-helper socket fixture verifies summaries, document equality with a fresh offline clone, cross-lane allowed-and-logged behavior, foreign-organization refusal and unsafe-audit-directory refusal. Large Unicode document reconstruction and corrupt unreturned history are covered at the storage API; the socket fixture uses small records. Derived indexes still rebuild linearly per page/chunk.

Under the operator's explicit existing-zeoci qualification and receipt-bound publication delegation, the corrected exact head PASSED focused socket integration, 13 targeted race packages, six Darwin compilation checks and full `make verify`. The initial combined gate failed on a fixture variable redeclaration; its signed failure receipt/log are retained alongside the corrected passing result and the earlier storage-only passing receipt.

Signed request `aa86841f5bab7b049bc94dd6bae452a3643df08c50313ea1782d4ff319c974ab`; required plan digest `bea0e0a45d078e2186d6c482ffeb8267b99e8f76a39b9e54a3ac28dbf2d16307`. Source/log hashes and post-run clock/custody checks verified. Qualified publisher returned PUBLISHED with receipt digest `sha256:14c527dcc30ca298188298b274415a0ef35095655ec7ab15b1b959b5bef87ed9`; independent ref and PR-body readbacks matched. GitHub Woodpecker pipeline68 was PENDING at readback, separate from the passed zeoci gate. Previous checkpoint pipeline67 is independently confirmed SUCCESS.

Evidence: https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-719-qualification-20260921-v30.md
SHA-256 `7cfa14dc4f81184c16de17328f172ff7490c751f86108287a09403cf2c1589ec`, 83,653 bytes; independent download matched exactly.

Remaining: large-record socket qualification, lane/blocked/ruling/project projections, role-specific rulings, other kinds/verbs, mirrors, distillation, reusable indexes and the broader #717/#719 acceptance work. Runtime UID/platform libraries remain trusted. No live store installation/charter, controller/worker activation, owner/credential operation, act9, native execution or power-loss qualification was performed. Both issues remain incomplete; PR138 remains draft.
