---
genre: intake
id: 2026-09-05-ducktyper-writers-room-correctness
intake: 2026-09-05-ducktyper-writers-room-correctness
created: '2026-09-05'
updated: '2026-09-05'
status: PROMOTED
promoted_to: projects/ducktyper/sow/writers-room-correctness/writers-room-correctness-SOW-01-writers-room-fail-closed-correctness.md
project: ducktyper
---

WHAT: Repair the private DuckTyper writers room so identities are deterministic, missing reviews fail closed, placeholder drafts cannot enter production, curated memory is supplied, and convergence is explicit.
WHY: The present writers room uses process-randomized identity, omits timed-out participants, admits placeholder content, and advertises memory while sending an empty payload; none is safe as unattended production input.
DONE WHEN: Deterministic namespaced identities, durable HELD or MISSING_REVIEW outcomes, explicit quorum policy, enforced candidate lifecycle, publication-scoped curated memory, and convergence negative controls pass in one independent Python packet.
NOT THIS: PR 132 producer-boundary code, public ZEO Creator contracts, named creative types in ZEO Runtime, provider effects, or blink animation.
