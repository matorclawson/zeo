---
genre: intake
id: 2026-09-05-ducktyper-candidate-revocation
intake: 2026-09-05-ducktyper-candidate-revocation
created: '2026-09-05'
updated: '2026-09-05'
status: PROMOTED
promoted_to: projects/ducktyper/sow/writers-room-correctness/writers-room-correctness-SOW-03-immutable-candidate-acceptance-and.md
project: ducktyper
---

WHAT: Make ACCEPTED terminal and represent later candidate invalidation as a separate immutable CandidateRevocation record.
WHY: Rewriting ACCEPTED to REJECTED destroys the historical fact and identity of the acceptance decision.
DONE WHEN: The writers-room successor permits REVIEWABLE to ACCEPTED or REJECTED, prohibits ACCEPTED state mutation, and binds revocation authority, reason, causation, production holds or cancellation, and attention for begun production.
NOT THIS: Releasing the writers-room merge hold, PR 132 producer work, Runtime implementation, or provider effects.
