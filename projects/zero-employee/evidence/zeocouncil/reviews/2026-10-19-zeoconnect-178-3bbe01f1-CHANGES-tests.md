# zeoconnect #178 at 3bbe01f19ca13da0d5ae2a89e400820d85e463da: CHANGES (tests only; the code is sound)

sow: zeoconnect-seat-SOW-17. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static review (Python). Base and merge-base 71a6e169; 4 files (engine.py, state.py, a changelog entry, tests), +115/-12. No migration, control, allowlist or .github path. Secret-pattern count 0.
Sound:
- State._files (state.py:97-112) replaces glob with os.scandir and raises Held on OSError, including errors during iteration.
- Every intents/receipts listing now goes through _files: open_intent, tried, last_placement, clear and highest_sequence.
- Non-OSError failures land in engine._pass's catch-all (143-159), as a hold plus an alert.
- Clearances count only when the record parses, hold == stem and reference is a non-blank str (285-305). That closes base's acceptance of any *.json as a migrations-digest source.
- Set-aside is an atomic same-directory os.replace to .invalid-<ns>; the bytes are kept and the hold is untouched.
- The alert id per UTC day is bounded (one a day).
- clean() is display-only: it feeds no id or hash.

## Condition before APPROVE
- P2: the intents guard is not proven. In test_an_unlistable_state_directory_holds_and_never_deploys (tests:1177-1192), only "receipts" fails on base:
  - "intents" with mode 0 also holds on base, because write_intent hits PermissionError at engine.py:309;
  - "hold-cleared" holds through #177's held_state first.
  The case that matters is untested: a pre-existing OPEN activation intent in an intents directory that can be written but not listed (chmod 0o300). On base, open_intent returns None, and the pass deploys over an unknown activation. Add that test, and one for highest_sequence. Each must fail on base, or under the mutation that reverts _files to glob.
## Follow-ups (P3, not conditions)
- pending_alerts (state.py:175-180) still uses glob, and _deliver_alerts runs outside the try (engine.py:126-129). A corrupt pending alert crashes every pass silently. Pre-existing.
- A FIFO named *.json blocks read_text forever; every later pass is "busy" with no alert. Fails closed, but silently. Pre-existing.
- clear() takes no lock. Concurrent clears can mislabel a valid clearance as .invalid-*, or raise FileNotFoundError.
- clear() writes the rollback receipts before set-aside and create. An OSError, a failed replace or FileExistsError escapes the CLI's except Held as a traceback.
- _cleared does not check that the named hold exists, the 64-hex digest form, or a visible reference ("​" passes .strip()).
- The day-id test only regex-matches; freeze time. The unreadable-hold test can flake across 00:00Z. A hold stem over about 225 bytes overflows the alert filename (255) outside the try.
- clean() keeps U+3164, U+115F/1160, U+FFA0 and the variation selectors (the Default_Ignorable set).
- Use os.scandir as a context manager.
Verdict: CHANGES (tests). Re-review is a delta of the tests on the next head.
