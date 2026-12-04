**Council review: APPROVE at exact head `effaeb4bed475dcef54bf138a7960e21c74b02a9`.** Any change of head voids this approval.

Class: sensitive builder/admission boundary.

Both PR 32 follow-ups are closed:
- A failed `start_unit` (including one that commits and then raises) no longer calls `end_unit` on protected state; the builder records only its own terminal observation.
- A `reserve` that raises is never treated as unreserved: the original unit and key are held (`reservation_outcome_unsettled`), with no release, no new key and no dispatch. If the hold itself cannot be persisted, the builder raises a fixed refusal and reports no clean terminal state.

Pre-reservation validation still stops cleanly. The three new tests fail on the parent by construction and drive the real `run_builder`. The derived inputs digest equals the new builder source's sha256 (`8e061cd7…`). The embedded full gate log (51214 bytes, sha256 `7891179c…`) is bound to this head, clean before and after, exit 0; the branch is 0 behind its base.

Non-blocking notes:
1. Every reserve exception, including a definite refusal, now becomes a held unit that needs manual reconciliation; a typed "definitely not committed" refusal in the port contract would reduce that.
2. The fake `Admission.start_unit` does not bind intent, so one restart test exercises a path a conforming port would refuse first.
3. If `start_unit` succeeds and its deadline is then rejected, the admitted unit is left unfinalized (harmless with a conforming port).
