sow: model-ops receiver. Council DESIGN verdict on LEDGER-part2-design-v1.md, sha256 a097d4b3a6254fe927402e40fd8b6a5c43d1fe559f14695706ed9adda561280d (recomputed at send). Ask msg-zeoconnect-20261016T043804Z-bfd20e. It supersedes v0 2c1e1421 (APPROVE WITH AMENDMENTS).
Diff over v0, read whole: only the findings.
- P1: model_lookup at steps 2 and 6, under the ledger lock, never verifying, returning the stored receipt, state and binding; reserve does its lookup BEFORE the inline verify; tests for replay after revocation, after the binding moved and on a tampered ledger.
- P2 a: refused rows are in no sum and no fold, and calls count only executions that reserved.
- P2 b: overshoot means already over before this call's worst case, with a test per detail, including settle-then-overshoot.
- P3 a: the sweep goes in organisation order, in small batches, with SKIP LOCKED.
- P3 b: the evidence names its execution, at most 16 KiB and two levels.
- P3 c: the final receipt fields at reserve are listed, as are the fields settle, hold and release may rewrite only while the row is reserved or held, and replayed is never stored.
- Q2: the three conditions are taken.
- Q1 stays the Architect's ruling for the operator, and the fold follows it.
Verdict: APPROVE. Design only. Part 2 is written after #145 merges, with its own venue receipt, and nothing is applied without the operator's reviewed apply step. The one open value is Q1 (does a released reservation return its day call), the Architect's for the operator.
