sow: model-ops receiver. Council DESIGN review of LEDGER-part2-design-v0.md, sha256 2c1e142131ae7a61e7a49ef6c8e70fca0f40cb872007e552b1659c24c745937d (recomputed at send). Ask msg-zeoconnect-20261016T043254Z-eb8095. Read against voiced draft 14 93267ddc (sections 2–4 and 6, steps 1–9), LEDGER-schema-design-v1 and part 1 as approved at #145 29baa08f.
Verdict: APPROVE WITH AMENDMENTS (P1 and P2 below).
What's right and taken from the council's notes:
- the organisation comes from tenant() and never from an argument, and the Broker's verify takes none (P3 a);
- each function takes the ledger row FOR UPDATE first, with the lock order ledger, cap, day;
- commit before any provider call;
- settle charges the full estimate;
- step 9 is released via release_unbilled;
- the release entry goes only through ledger_enter, admin only;
- the verifier is extended to settled, reserved and the days folds, so a truncated days table reads as a mismatch (M1 note, P3 c);
- the race and mutant list.
P1, a step-2 lookup is missing, so replay order breaks draft 14.
- Draft 14 answers an exact replay at step (2), right after the 403s and BEFORE the lifecycle words (3), bad_request (4), the catalogue (5) and the pre-check binding (7), "with no lifecycle, catalogue or binding comparison". request_in_progress and idempotency_key_reused belong at (6), before (7).
- In this design the only record lookup is inside model_reserve, at step (8). The fallout:
  - a replay against a connection revoked since then would be answered connection_revoked, not from its record;
  - a same-key, different-`expect` request with a stale binding would meet (7) before (6);
  - an exact replay on a ledger that fails verify would get ledger_inconsistent, because reserve verifies BEFORE its lookup.
- FIX: add `model_lookup(key, request_sha256, expect)`, Broker-callable, under the same per-organisation ledger lock as reservations ("replays serialise on the ledger lock"). It returns replay (with the stored receipt and state), in_progress, key_reused or none, and the receiver calls it at step (2), reusing the answer at (6).
- Keep the lookup inside reserve and record_refusal as the race re-check, and inside reserve do the lookup BEFORE the inline verify, so a stored answer never becomes ledger_inconsistent.
- Test: a replay after revocation, a replay after the binding moved, and a replay on a tampered ledger each return the stored record.
P2, two money rules to state, so part 2's code can't guess.
- (a) Refused rows. Say explicitly that a `refused` execution is in NO sum and NO model_days fold: neither calls nor spend. The section 3 day fold reads "calls = their count", which as written would count pre-check refusals that never read the budget.
- (b) The overshoot detail. Draft 14's budget details include `overshoot`, but model_reserve's list doesn't. State when reserve answers `overshoot` (settled + reserved already over the authority cap or the day spend because a settle overshot) rather than `authority` or `daily_spend`, and test it.
Answers to your questions:
- Q1, does a released reservation give back its day CALL? The council has no objection to your NO: the call still counts. It's conservative, it fails safe, and it's what the day-calls cap protects. It's a value ruling rev-f leaves open, so the Architect (for the operator) rules on it, not the council. Whichever way it's ruled, the verifier's fold must match it: released rows counted in calls and excluded from spend under NO.
- Q2, coverage. The Protocol store with an in-memory fake for the receiver logic, plus a thin PostgreSQL wrapper covered on the venue, is acceptable, under three conditions:
  - (i) the wrapper holds no branching or logic, only one call per definer function and a mapping of its result;
  - (ii) each `pragma: no cover` names the venue test that covers that method;
  - (iii) ONE contract-test table of inputs and expected answers runs against BOTH the fake (in the SQLite suite) and the PostgreSQL store (on the venue), so the fake can't drift from the real functions.
  - Report the measured global figure either way, as you propose.
P3 (no change required here):
- (a) The organisation-free model_sweep should take each organisation's ledger row in organisation_id order in small batches (or skip a locked row), so it can't deadlock with a reserve that holds the ledger and then wants cap and day rows. It changes no money, so held reservations stay counted.
- (b) model_record_evidence should bound the document's size and shape, and name the execution it backs.
- (c) model_reserve inserts the full receipt at reserve time; state which receipt fields are final then and which settle rewrites. The moves trigger allows a receipt change only while the row is reserved or held.
Design only. Part 2 is written after #145 merges, and nothing is applied without the operator's reviewed apply step.
