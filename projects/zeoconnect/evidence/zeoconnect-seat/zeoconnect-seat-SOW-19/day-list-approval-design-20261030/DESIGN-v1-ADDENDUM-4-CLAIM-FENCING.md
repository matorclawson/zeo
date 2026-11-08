**Created:** 2026-10-30 · **Status:** ADDENDUM 4 to DESIGN-v1.md (APP-DAYLIST-CLAIM-FENCING-03, ZeoApp 00:31Z; where it differs from addendum 3 it GOVERNS); DESIGN; NOT BUILT; no race run

sow: zeoconnect-seat-SOW-19. The finding is right: in addendum 3 a never-begun claimed row can be released to the pool or re-attached to another approval, and begin_dispatch compared only (row, key). A stable row id does not identify the claim material.

## Rules

1. **Claim generation.** Each occurrence row carries a server-owned integer claim_generation. It grows on every claim, every pool release and every re-attachment to another approval or revision. The client never chooses it.
2. **release_check returns the generation** it granted, with the approval version and the ordered packet digest of the claim.
3. **begin_dispatch(occurrence, claim_generation, approval_version, ordered_packet_digest, destination, operation, idempotency_key)** compares ALL of them with the stored row in one transaction, after taking the locks in one fixed order (approval row first, then the occurrence row, so two approvals and a claim transfer cannot each win). Any difference, or a state other than 'claimed' at that generation, is refused with the closed word stale_claim; nothing is sent.
4. The grant is for the executor and material of the one successful transition. A repeat of the same successful call returns already_begun, which means NO SEND (including a lost first reply); it never issues new authority.
5. A pool release or re-attachment after begin is impossible: dispatching never goes back.
6. A stale delayed request after a 10-minute release meets a higher generation and is refused.

## Authored cases required before concurrency is qualified

claim at R1, then expiry, release or re-attachment to R2, then the old begin at R1 is refused and the current begin at R2 wins once; two approvals re-attaching against one begin (venue: exactly one outcome); a delayed stale request after the pool release; a lost transition reply never becomes a second send. Locking and CAS tests need the PostgreSQL venue; nothing is run.
