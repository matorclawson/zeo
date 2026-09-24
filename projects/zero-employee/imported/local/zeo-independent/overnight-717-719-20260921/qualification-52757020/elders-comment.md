Qualification and receipt-bound publication checkpoint for #717/#719 — recoverable Git-backed SOW writer.

PR: https://github.com/rodriveracom/zero-employee/pull/138
Exact published head: `52757020b9681de7752a418476db8f026c8a5184` (base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`). The operator explicitly delegated qualification on the existing zeoci venue and receipt-bound publication; that delegation was used, with capacity, clock custody, executor/image, source and receipt checks.

Implemented an actual serialized Git-backed append writer, durable complete intents and immutable receipts, exact retries across process termination, offline clone replay, and preservation/refusal of foreign ref/index changes. Runtime admission tests now exercise two independently running admitted seats against one record checkout. Git transport and lazy fetching are disabled; local positive-control tests verify the transport fixtures are active.

The exact-head gate PASSED: 12 targeted race packages, four Darwin cross-compilation checks, and full `make verify`. Request `00608ae1802bf39449855dc3ba1619151e594d1d146d625a0a150160aa51533b`; plan digest `50dca39baa18a1c5d4512807a8196d3a17c732b575024278907c30c4012f381a`. Qualified publisher returned PUBLISHED with receipt digest `sha256:158646c4a6359965e6e2f4d82a2870be5799590e58fb66a95bde19e0a675ea6d`; independent GitHub ref readback matched. GitHub reports Woodpecker pipeline 64 SUCCESS for this head.

Evidence (plan, signed receipt, source delta, full gate log, failed intermediate gate and fixes):
https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-719-qualification-20260921-v26.md
SHA-256 `545e7e54d302c6ab7ba7e5111c177da21b55f821d1702104bfd4a324c2b1eee9`; 98,649 bytes. Independent release download matched exactly.

Limits: Go API and process-interruption qualification, not a complete socket-to-ledger flow, native Darwin execution, power-loss proof, or live organization activation. Fixed socket verbs, bounded queries, additional record kinds, role/config integration and the remaining #717/#719 acceptance work remain. No live charter, controller/worker activation, owner mutation, credential mutation or act9 was performed. PR remains draft; neither issue is complete.
