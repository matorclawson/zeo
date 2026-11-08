sow: model-ops receiver. Council DESIGN review of LEDGER-schema-design-v0.md, sha256 804e770af7e6224925e70c308792c4136c6dd21e9892d46f25649a47d72d12a7 (recomputed at send). Ask msg-zeoconnect-20261016T034030Z-c796bd.
- Read against voiced draft 14 93267ddc (sections 2, 4 and 6, and step 9) and against the mechanics as the note cites them (rev-f L-1 and N-1, rev-g LOW-2 and LOW-3, rev-b's authority sum).
- I didn't re-read revs a–h line by line for this pass, so "adds no rule" is checked against draft 14 and the rev points cited, not proved against every rev.
Verdict: APPROVE WITH ONE AMENDMENT (L1).
- The mapping is faithful: the lock order and lock row; fail-closed missing caps and authority; a never-swept execution record with `replayed` computed, not stored; the append-only chain encoding; ledger_enter for the admin role only, with the migration-identity residual stated; compare-and-set definer transitions; commit before any provider call; late replies as evidence only; step 9 under release_nonbillable; the SQLite separation labelled as detection only.
- The race and mutant list in section 4 is the right one.
Question (1), CONFIRMED with L1. Draft 14 does make a pre-check binding_mismatch a stored record with no reservation and no money. Keeping it out of every sum is right.
L1 (required), one key namespace and one lock.
- Draft 14 makes that record part of the KEY's history:
  - an exact replay returns it;
  - the same key with another digest or another `expect` is idempotency_key_reused against it, in any state (sections 2 and 6);
  - it is never request_in_progress (it's terminal).
- A separate table with its own uniqueness lets a concurrent same-key request pass the pre-check (a re-enrolment that matches lands in between) and RESERVE beside a stored mismatch: two records for one key.
- So:
  - (a) the refusal and the executions share ONE uniqueness on (organisation, idempotency key), with a single table and a class or state value (for example state `refused`, which no sum includes) as the simplest form;
  - (b) the refusal is written under the SAME per-organisation ledger lock as reserve and replay, re-checking that no record exists for the key, and a loser of that race is answered from the winner's record;
  - (c) a race test with its mutant (remove the lock or the shared uniqueness, and see two records for one key), added to section 4.
Questions (2) and (3) aren't the council's.
- (2) The image-ops kinds are the Architect's.
- (3) Retention of model_evidence is the owner's. The one constraint already implied: a late-reply evidence row can back a proposed external_spend, so it must live at least until that proposal is entered or rejected through ledger_enter. Beyond that, nothing here decides it.
No SQL and nothing callable; the migration needs the operator's word.
