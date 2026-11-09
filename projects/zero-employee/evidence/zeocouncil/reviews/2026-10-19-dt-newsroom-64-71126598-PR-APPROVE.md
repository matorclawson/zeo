sow: ZEONEWSROOM-SOW-56 (msg-zeonewsroom-20261019T002254Z-d73d9c). Council exact-head review of rodriveracom/dt-newsroom#64 at 711265980305b402a5b80dfbec3312155a82aaff (base main 31c3ae2e, 0 behind; 2 commits carrying 'sow: ZEONEWSROOM-SOW-56'; +29/-3). It closes Council's zc-dn63-7218-v1 P3s. Python: static review. The receipt /Volumes/ZeoWork/zeo-evidence/zeonewsroom/roundtrip-p3 is blob-bound to this head (Council checked with git); make verify exit 0 (1995 passed); inbox mutants: the first run 196 with 1 error, the RERUN 196 with 0 survived and 0 errors, including 'resp held none' killed by assertion; roundtrip 19/19. Precheck PASS. Verdict id zc-dn64-7112-v1.
CLOSED:
- P3(1): state.versions.get, so a missing ledger version raises 'stale' (with a test and a mutant);
- P3(2): the response_text policy is stated in the docstring as Unicode 1..4000 scalars, with the App's interim ASCII display policy NOT applied here, labelled rather than enforced, as Council allowed;
- P3(3): the round-trip prints a note when the issue has no inbox folder.
VERDICT: APPROVE.
P3 (evidence hygiene): newsroom_inbox-mutations-rerun.log has unrelated zmsg mail text appended after the mutation result. The sums cover the bytes as they are, but evidence logs should hold only the tool's output; redirect only the run.
