#717/#719 checkpoint: authenticated fixed SOW writes over the private runtime socket.

PR https://github.com/rodriveracom/zero-employee/pull/138 now has exact head `871ce016d6d61662ce6c1afeb6e93ebe27832588`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`.

Added six fixed SOW verbs (open, transition, claim, bind, find, close). A kernel-authenticated caller must belong to the runtime-owned managed provider process tree, match current endpoint/run custody, and pass exact canonical work-session binding and lane admission. Runtime-derived attribution and lineage cannot be supplied by the caller. Binding/endpoint/process authority is rechecked after checkout waits and before intent/recovery work; unknown work retains its durable intent.

The actual Unix-socket fixture launches a managed protocol-helper child using the real provider driver, opens/transitions/closes the work item, verifies exact replay, rejects an unrelated same-UID parent and an out-of-lane write, and reads the resulting three-record chain from a fresh offline Git clone. This is deterministic helper qualification, not a paid model/provider or live organization charter.

Under the operator's explicit existing-zeoci qualification and receipt-bound publication delegation, the corrected exact head PASSED the focused socket regression, 13 targeted race packages, six Darwin compilation checks, and full `make verify`. The first combined gate failed in fixture setup because its schema-v1 project omitted a required canonical seat; the corrected fixture retains all production authority checks. Failed and intermediate passing receipts are included separately.

Signed request `9bbc75b1c93b4c30341b5810db7b07c077497fe6ff6452b4fd6c0bd38aac76e6`; required plan digest `51ca19d2a01cd3a9f80462509304b1d06abd55033810d87553ba672750f003b5`. Qualified publisher returned PUBLISHED with receipt digest `sha256:dab5d5143ef1fdd737d9294b1ebffc687d28cd759dc37e90bfe33675149ecffc`; independent GitHub ref and PR-body readbacks matched. Post-run clock/custody checks passed. GitHub's separate Woodpecker pipeline 66 was PENDING at readback, not claimed passed.

Evidence: https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-719-qualification-20260921-v28.md
SHA-256 `05379e7007a6b63bf5a12b613fc23656f2f81cc05accb805870ff3a84b18eca0`, 110,211 bytes; independent release download matched exactly.

Remaining: protected startup store-policy loading, read socket and cross-lane audit, transport-compatible query output, remaining record kinds/verbs, mirrors/projections/distillation and the broader #717/#719 acceptance work. No store is configured by default. Darwin compilation is not native execution or power-loss proof. No live charter, controller/worker activation, owner/credential mutation or act9 was performed. Both issues remain incomplete; PR138 remains draft.
