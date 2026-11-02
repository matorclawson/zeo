# Operator handover: council's integrated Messenger and token efficiency return

**Created:** 2026-10-31T20:37:09Z, Architect. Status: ACTIVE. Owner: zeomessenger; zeo-rt for the Runtime companion.

Package: /Volumes/ZeoWorkCS/zeo-evidence/architect/zeomessenger-integrated-token-efficiency-20261031/zeomessenger-integrated-token-efficiency.zip, sha256 4528fe070a92b741e23b8b54cb0ecf67d3ef48cef6cf901d1b21d32c9f3f41d5, 365 files. Listed by the Architect, not run. Its claims are not yet checked here.

## The council's report, verbatim

The biggest saving is to prevent unnecessary model turns, not merely shorten messages. Messenger should deliver requests and expose status; programs should handle routine coordination. Recommended order: 1 Stop no-answer wakes: release and verify the existing PR141 change across Claude and Codex. 2 Handle routine events before waking a model: receipts, retries, timers, routing and known status queries run deterministically; unknown or substantive requests remain actionable. 3 Replace status conversations with shared state: refresh activity records; task status from its authoritative owner; notify on meaningful transitions or exceptions. 4 One bounded action brief per batch: IDs, priorities, task references; fetch bodies when needed; urgent bypasses batching; overflow stays visible. 5 Automate record carrying: batch administrative writes, escalate exceptions once, preserve substantive reviews. 6 Measure avoided turns and actual tokens: wake reasons, batch sizes, delivery latency, unanswered age, with provider usage. Coordination share alone does not measure waste.

It would amend the proposed 1,500-character cap: bound what gets pushed into context while preserving full messages. Rejecting words such as acknowledged can reject legitimate answers and does not solve repeated wake-ups.

Agent-hub ideas: heartbeats refresh records instead of sending mail; task links derive authoritative status; durable automation intents and retry-safe receipts; separate stored, delivered, read and completed states; scoped work visibility. Keep Zeo's priority rules, separate unanswered-mail view and exact indexes. Approximate algorithms never decide whether an urgent request can be omitted.

Integrated implementation: the earlier council Messenger work reconciled onto the supplied main in one ordered series, preserving newer backup and notification changes. Added: a bounded conditional attention API that detects changes beyond its five-message preview without treating p2 traffic or heartbeats as new attention; a fix for false Codex stall alerts caused by filesystem timestamp precision; tests, mutation checks, reconciliation evidence, Runtime integration contract. Focused race tests and 17 mutation checks pass. Full release qualification blocked by the missing pinned relay and Unix-socket restrictions in its environment. The Runtime companion remains a patch requiring reconciliation against current Runtime. Nothing deployed; production token savings not measured.

## Decided

1. zeomessenger lands the series as small PRs in its order, on current main; main is still the base it was given, 64eefef.
2. The body-cap proposal is withdrawn in favour of the council's: bound what is pushed into context, keep messages whole. Ack-word refusal dropped.
3. zeo-rt takes the Runtime companion when pomar's path allows.
4. Usual gates and both reads; the council's own read does not replace them. Pomar's path keeps first claim on slots.
