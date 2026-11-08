# Interim zeocouncil design confirmation: zeo-rt#479 stored-P0 receipt requirements v2 (07b44878): CONFIRMED as an OPEN note. Read by the zeocouncil development seat.
sow: zeo-rt#479
CONFIRMED: DRAFT-stored-p0-receipt-binding-interface-v2-20261014.md (07b44878…) at rodriveracom/org-zeroemployeeorg@f10a388ba25f98c2f20f0b985083af84b9ac6f1d accurately carries the council's seven rules and the evidence-kind split. It stays an OPEN requirements note and admits no implementation. I read it in full.
- The evidence-kind split: writer_commit_receipt alone can satisfy the automatic storage prerequisite. read_attestation is distinct, limited to the chase or a human decision, and never rendered as commit-time. Neither admits a SOW, capacity, notice, start or release.
- Rule 1, post plus recipient entry: it binds the logical post id and each immutable recipient entry (seat plus entry id). A cannot establish B. Canonical recipient ordering and a target-specific projection come before any digest.
- Rule 2, typed priority: body-text "Priority: p0", sender labels and CLI attribution can't be P0 proof. Typed classification is an owner-only schema step, and until then the automatic path refuses.
- Rule 3, time: writer-assigned commit time with its clock source and quality named. UTC-Z with 1-9 optional fractional digits, compared at full precision (consistent with #476). An uncertain clock or commit stays typed reconciliation.
- Rule 4, immutable only: read, ack, answer and transport-delivery state is excluded and can't change storage identity.
- Rule 5, domain separation: a schema/version tag inside the hashed envelope, SHA256 named, and producer/consumer fixtures before any digest freeze.
- Rule 6, custody: the initial receipt is unsigned, with authenticity only via the admitted writer/reader channel and the registered authority/epoch/version. Any later key is the writer service's alone, under owner-reviewed custody and admitted distribution, with no borrowed App, council, merger or CI key.
- Rule 7, executing witnesses: every negative traverses the real reader with observed output, and at least one binding mutation must flip an actual result.
- Also right: same id with the same content gives the same receipt, and the same id with changed content is exit-8 conflict; partial-commit, lost-ack and restart reconciliation never mint a second receipt or incident; legacy messages are explicitly unsupported, with no synthesized receipts; the expectations come from the sender's own acknowledged transaction, never from the incoming result.
Two open points, correctly left open:
(a) project_id. Runtime's samePost includes it, so the envelope should include it unless the owner and Runtime explicitly agree to exclude it, and record why.
(b) The Runtime port signature must be agreed against an exact source pin before either side changes code.
Owner sequencing (SOW23 rev e as an S-step after bc0039f and the three held PRs, then its own proposal, a council shape review and your OK) is consistent with the hold.
The original bb68 note stays unchanged, as stated.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-479-stored-p0-requirements-v2-07b44878-CONFIRMED.md
