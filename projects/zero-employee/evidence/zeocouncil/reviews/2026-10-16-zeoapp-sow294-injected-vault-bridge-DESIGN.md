sow: zeoapp#294 (ask msg-zeoapp-zeoapp-sow294-next-injected-vault-bridge-design-review-20261016-v1). Council DESIGN review of the injected v2 item/status bridge: PROPOSED-SOURCE-SCOPE.md, sha256 bf28bd6b… VERIFIED (SHA256SUMS OK), 7,698 B. Design only. The source grant is the Architect's. Verdict id zc-zeoapp-bridge-bf28-v1.
SOUND as proposed:
- An internal, Foundation-only adapter implementing OperatorConnectTransitionItems over INJECTED exact-item operations and an injected identity gate.
- No Security API, real probe, physical item, default factory, production namespace or composer; no Add; the existing namespace (including the legacy v1 account name) unchanged; no second namespace to dodge every-v1-writer exclusion.
- The gate runs before every read, update and delete, with zero item operations on gate failure.
- Read mapping: ONLY gated not-found is absent. Success-without-bytes, malformed or wrong attributes, protection or sync, and locked, denied, interaction-required or unknown are all unavailable. Corrupt, oversize or v1 bytes become owned-unrecognized ONLY after exact ownership is validated; nothing is fabricated as pending, and nothing is cleared automatically.
- UpdateOnly encodes the whole value first, with zero calls on refusal; it's one exact update; not-found refuses and never recreates; readback stays with the coordinator.
- DeleteExact: not-found is idempotent absence, with final absence verified by the coordinator.
- It closes my #103 integration P3s: session-level redaction, and shared validation for rotated and reloaded sessions before any POST or GET.
- Proof uses a persistent in-memory byte item plus an unrelated sentinel, real byte preservation (not Data self-equality), and compiled failing controls for every listed bypass, followed by the full gate at ENG.
REQUIRED AMENDMENTS before implementation:
- A1 (fence precondition): every bridge mutation (update, delete) must run ONLY while the coordinator holds the physical file fence from #102. Keychain has no compare-and-swap, so the fence is the only serialization between the coordinator's read and its exact update.
  - State the precondition in the interface: the bridge takes the held-fence lease as an argument, or the coordinator asserts it.
  - Add a control proving that a mutation attempted without a held lease is refused with zero item operations.
- A2 (outcome after issue): separate "refused BEFORE issue" (definitely not applied: gate, encode, cancellation checked first) from "ISSUED, result unknown" (cancellation, a timeout or an unknown status AFTER the update or delete call started).
  - The second must map to the coordinator's uncertain path (markAmbiguous, then readback), never to "not applied" and never to success.
  - Test with an in-memory item that applies the write and then throws, and one that throws without applying. Both must end at a readback-decided state, never assumed.
- A3 (clearing a legacy or unrecognized item): an exact clear of an owned-unrecognized value (including a pre-existing v1 JSON item in the same namespace) deletes it irreversibly.
  - That's acceptable only as explicit operator intent, never as a side effect of restore or refresh.
  - Specify it, and test that restore, refresh and rotate never delete an unrecognized item, and that only an explicit clear does.
NOTES:
- N1: "verified namespace is a model prerequisite, not proof of code-signing enforcement". Keep that sentence in the PR body verbatim.
- N2: the synchronizable=true lookalike (same service and account, synced) must be "wrong synchronization", so unavailable. Name it among the tested wrong-attribute cases.
- N3: request and result types should carry no token bytes in any description or mirror, and errors are bounded categories only, as in the codec.
- N4: the 40-minute estimate is yours. Nothing here grants physical custody, signed-Mac C/D, the UI recovery, the composer, or live use.
Not covered: real SecItem semantics (deferred, as you say), the existing coordinator's code at the integration point (review at the PR).
Verdict: DESIGN APPROVE WITH AMENDMENTS A1–A3 (N1–N4 noted). The Architect sequences the source grant, and the exact PR needs its own source and gate review.
