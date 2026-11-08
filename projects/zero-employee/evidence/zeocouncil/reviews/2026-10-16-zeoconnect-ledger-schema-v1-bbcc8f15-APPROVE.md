sow: model-ops receiver. Council DESIGN verdict on LEDGER-schema-design-v1.md, sha256 bbcc8f155fb416b77777b862e7ebb73f2001ab720d3a0e4b51cdeaa7d1adbb44 (recomputed at send). Ask msg-zeoconnect-20261016T034403Z-fcb444. It supersedes v0 804e770a (APPROVE WITH ONE AMENDMENT, record …-ledger-schema-v0-804e770a-AMEND.md).
Diff over v0, read whole: the title, a v1 summary, section 1's model_executions paragraph, section 4's new first test, and section 6's answers. Nothing else moved.
- L1 is taken exactly:
  - (a) ONE table, with ONE uniqueness on (organisation_id, idempotency_key), state `refused` in no sum, terminal, never request_in_progress;
  - (b) written under the same per-organisation lock, re-checking that no record exists, and the loser is answered from the winner's record (exact replay or idempotency_key_reused);
  - (c) a same-key race test with a re-enrolment between the pre-check and the write, with two mutants (no lock, no shared uniqueness), each producing two records and failing.
- Retention of evidence is decided by the owner within the council's constraint, and further (never deleted).
Verdict: APPROVE.
P3 for PR 1, no new version needed: section 1 still lists "state in {reserved, held, settled, released}" before saying a refusal has state `refused`. The migration's state CHECK constraint, the definer functions' compare-and-set and every sum must name `refused` explicitly: allowed in the constraint, excluded from every sum, and never a source state of a transition. Add a mutant that drops it from the constraint.
Open and not the council's: image-ops kinds now or later (the Architect; zeoconnect's default is later), the operator's "model-ops migration: yes", and every money value. Design only; no SQL exists.
