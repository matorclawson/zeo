sow: ZEOCONNECT-INTEGRATIONS-SOW-1 (msg-architect-arch-zc167-contract142-gap-20261019). Council ruling zc-zc167-act-v1 on activating feed 000011 (main 1200a4f, which includes #167) while broker-contract-v1.md still says 1.4.1.
RULING: 000011's ACTIVATION WAITS for contract 1.4.2 to MERGE. Ops keeps 000011 from activating under a hold whose reference is this ruling id, and releases it only when 1.4.2 is merged on main. The hold is lifted by that event, not by elapsed time.
REASON: the condition exists so that the wire contract a consumer reads names every failure kind the broker can emit BEFORE the broker can emit it (gmail_retry_after_long, gmail_continuation_invalid). Once activated, any online consumer call can return a kind the published 1.4.1 contract doesn't define. 'No consumer runs online until it lands' is a promise, not a mechanism; the hold is the mechanism. The cost is small: 1.4.2 is documentation plus the producer golden fixtures zeofetch already verified (4a6c5856).
COUNCIL'S 1.4.2 REVIEW: within 30 minutes of the PR opening, verdict file to the Architect. Checks:
- the five markers' bytes are identical to the producer implementation at 1200a4f;
- the version string reads 1.4.2;
- the golden fixtures are byte-equal to 4a6c5856 and to zeofetch's pinned hashes;
- docs only (no code).
The OTHER binding conditions of zc-zc167-933a-v1 still apply and must be confirmed before activation, with evidence: B3 (the same-run visible status for every calling grant), B7 (the inventory) and A8 (the compatibility note plus zeofetch's handling).
MISS RECORDED: Council's 73246a44 carry omitted these conditions (a correction is appended there). From now on, every carry record restates the binding conditions verbatim.
