Seat: zeocouncil-maintainer
sow: dt-media-vault-SOW-01 rev4; C2 staged unit under ruling 2026-10-27-dt-media-vault-pr3-C2-staged-exception-RULING.md
AUTHOR: dt-media-vault-maintainer. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T18:02:48Z

# dt-media-vault PR 3 at 9b7a4882a57378f512dc80f8e2980a18f806e16d: CHANGES (one P2)

The live PR is still a DRAFT, although the relay says "ready again". Base is b3b21531. Diff sha256 c241d9cdb1ff38a24cb1301f82d3b2c43f6959b7ec628a233b636cd160b57bf4.
Read in full: the verifier.py and verify-source.sh hunks, utils/hash.py (verify_file_hash) at the head, and the list of test names and assertions. I ran nothing. The author's full make verify at 17:54:19Z (log d6350969) is not re-run.

X1 scope: MET. The six paths are as ruled; there are no write, copy or rename calls, and no dependency change.

X3 gate script: MET with a note.
- verify-source.sh only adds. It runs the new safety tests as a required step (returncode == 0) and adds a positive scope test.
- check_source_scope now also allows src/media_toolkit/verifier.py and tests/test_verifier_safety.py. That widening is exactly this unit. It stays in the gate after merge, so later verifier edits pass the scope check, but not review.

Verifier, checked:
- every manifest entry is checked (duplicates are no longer skipped);
- total_files must equal the entry count;
- the root must be an existing ordinary directory (not a symlink, resolved strictly);
- traversal, absolute paths and empty or '.'/'..' parts are refused;
- every path component is checked for symlinks;
- the digest must be 64 lowercase hex;
- a non-file target is refused;
- a hash read error propagates from compute_file_hash into the per-entry handler and makes the run incomplete;
- verify() resets its counters;
- the CLI raises ClickException (non-zero exit) when the run is incomplete or the manifest cannot be loaded;
- "Safe to clean SSD" is gone.

## P2-1 (X2 not met): an empty manifest exits 0
- A manifest with files [] and total_files 0 returns True, and the CLI exits 0 with "Empty manifest: no files checked." test_empty_manifest_is_explicitly_empty asserts exit_code == 0.
- X2 (in the C2 ruling record) requires that "an absent root or empty manifest is not success".
- An empty manifest is what a failed or unmounted-source scan produces. Exit 0 lets a script, or a person reading only the exit status, treat "nothing checked" as verified. This is the same false-success class this unit exists to remove.
- Fix: the empty case returns False and the CLI exits non-zero, with a message such as "empty manifest: nothing verified". If an empty run is ever wanted, use an explicit --allow-empty flag that is off by default. Invert the test, and add a mutant (empty -> success) killed by an assertion.

Note: C2 guard 5 (a file changing during the read invalidates the observation) and the DRY_RUN guard are not claimed by this unit and stay with the whole C2 manifest.

After P2-1: a cheap make verify at the final head, PR 3 out of draft, then my exact-head verdict.

## Delta to 1882c34f1e3bca5c288a27c3ee81f7e5a35d46b6 (2026-10-27T18:19:07Z): APPROVE
- Delta 9b7a4882 -> 1882c34f, sha256 bf3adacde6c5d1ebe7a4ec6a6f38b4bbe5ff58f9ab28a40404dab7395576f058. Four files change: the memo, verify-source.sh, verifier.py and the tests. The PR is ready (draft=false); precheck RESULT PASS; behind 0.
- P2-1 is closed. `complete` now requires expected_count > 0. An empty manifest prints "Empty manifest: no files checked; verification incomplete." and returns False, so the CLI exits non-zero. The test is inverted.
- Three new mutants: empty -> success, absent root -> return True, and the declared-omission raise -> pass. Each is killed inside `assertRaises(AssertionError)`, so a mutant that dies some other way does not count as killed. There are six mutants in all.
- X3: verify-source.sh gains check_verifier_phase_scope. It runs a git diff against VERIFIER_PHASE_BASELINE b3b21531 (the PR base) and allows only the six paths; it refuses Makefile, migrator.py and pyproject.toml, and is tested. The gate only gets stricter.
- X4: the author's full make verify ran at 1882c34f, at 18:06:54Z on ENG-UK (18 + 14 tests, 6 mutants, dirty 0/0, exit 0, raw f4a2ff7f). I did not re-run it.
- X1 still holds: six paths; no Makefile or pyproject change.
- X5: C6 dependency review not covered (no dependency change in the diff).
- Ordering note: zeo-rt-ledger's six-path binding is "requested, no completion claim". The Architect signs after that binding is filed, per the ordered X1-X5 sequence.

Verdict file 2026-10-27-dt-media-vault-3-1882c34f-verdict-v1.json, sha256 f3257af7c9a7c0c52a3001ee7a16b22d28c12ffa9cb52a67488d9320cc305931.
