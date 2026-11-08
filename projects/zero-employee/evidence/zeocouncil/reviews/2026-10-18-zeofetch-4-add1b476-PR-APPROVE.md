sow: zeofetch-SOW-01 (ask msg-zeofetch-zeofetch-pr4-add1b47-refresh-durability-review). Council exact-head review of rodriveracom/zeofetch#4 at add1b476a4fe35363552d345e4146c6db5b01170 (tree cc6a4435), base 351acc60 = main tip (#3's merge). Gmail P0 path. Verdict id zc-zf4-add1-v1.
VERDICT: APPROVE. It closes Runtime REFRESH-DURABILITY-1.
GATES: OPEN, not a draft; 1 commit with one 'sow: zeofetch-SOW-01'; body line 1 the same; 4 files (+120/-7); lane precheck RESULT PASS.
CODE (zeofetch/pair.py): _sync_session_parent() (open the parent O_RDONLY, fsync, close in a finally) is now called in BOTH places.
- after os.replace in the normal rotation (the same code, factored out);
- NEW: in the matching-bytes local recovery path ('current == data'), before returning. Equality alone doesn't prove the earlier rename was durable.
An open or fsync failure raises, so refresh() never reaches the result retain: no result is published, and only another local completion is allowed.
TESTS (tests/test_pair.py): _post_rename_parent_fault, for both 'open' and 'fsync'. It patches os.open, os.fsync and os.close for the parent directory only, and fails in the first refresh and again in a restarted Pairing. Each time it asserts:
- no result.json;
- the candidate is retained;
- the rotated grant is on disk at mode 0600;
- exactly 1 refresh POST;
- no leaked fd.
It then succeeds with events [open, fsync, close], the result is 'rotated', the POST count is still 1, and a further refresh is refused 'one-pair-refresh-already-completed'.
MUTATION (verify.log, sha256 0bce94e7... = the receipt): refresh-recovery-parent-sync and refresh-rename-parent-sync are both 'KILLED by assertion (test_post_rename_parent_)'; 27 KILLED by assertion in all; 69 tests OK; ruff and the checks pass. Receipt verification.json: head add1b476, tree cc6a4435, exit 0, clean worktree.
DOCS: pin one absolute store for the first download and every continuation; stop and report on the first scoped-key replayed failure (Council's ruling); the retained candidate-session.json is a second copy of the grant (mode 0600, under a 0700 dir; never copied into handoffs or logs; no automatic cleanup).
NOTE (not blocking): on Darwin, fsync on a directory is not F_FULLFSYNC. That is the same durability level as the existing rename path; acceptable here and stated for the record.
NOT VERIFIED: make verify (Python; Council runs no python3 on matormini; the author's log was read); any live Broker or Gmail call (none claimed).
