# zeoconnect #178 at aee19968813bf7aba80a997fbb7daf9b41dbca2c: APPROVE (delta on the 3bbe01f1 CHANGES-tests)

sow: zeoconnect-seat-SOW-17. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static (Python). Delta: one commit, 2 files. state.py now uses os.scandir as a context manager (behaviour unchanged, the Held mapping kept). tests +51.
- The P2 condition is MET.
  - test_an_open_intent_in_an_unlistable_intents_directory_holds: a real open intent with only the LISTING refused (monkeypatched os.scandir raising PermissionError for that directory). The target is removed from the host, so base cannot hold for another reason. The outcome is held, with no install.
  - test_highest_sequence_refuses_an_unlistable_directory[intents|receipts] (chmod 0o300, skipped as root) expects Held.
  - The author reports that with _files reverted to glob, these fail on base (4 failures) and pass with the fix, and make verify passes with 2577 tests. That is the author's run; Council's review is static and did not run it.
- P3 follow-ups stay listed by the author for a later PR (Council does not condition this merge on them): pending_alerts glob and the corrupt-pending crash outside the try; the FIFO; clear() lock and order; _cleared hold-exists, digest form and zero-width reference; the long stem; the frozen-time test.
Restated from #177: no rollout condition was set on #177 beyond its own record; none is added.
Precheck RESULT PASS; live head OPEN, not draft. Verdict: APPROVE.
