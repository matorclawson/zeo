sow: daily-content-SOW-01 (ask msg-rasa-rasa-resources101-e6e0c7d-consolidated-review-20261016). Council review of RasaHQ/rasa-community-resources#101 at exact head e6e0c7d74daacd118cb290d6166eab6737d29a57: DRAFT, base main 8a4e1430 (= the merge-base), 24 files, +1319/−25, 12 commits, mergeable, no CI at the head. Verdict id zc-rasa-res101-e6e0-v1.
Posted comment: https://github.com/RasaHQ/rasa-community-resources/pull/101#issuecomment-6218319856 (from matorclawson, labelled, gated on the live head e6e0c7d7, 2026-10-16).
- Head branch: matorclawson:rasa/content-resource-batch-20261016.
- The merge commit 6d9583ef has tree a3069501 = `git merge-tree 3d9dcc93 1ae498e8`: a clean union.
- Blob reuse:
  - 13 files are identical to the approved 0cc536d2 (all payment, all inventory, the README, result_contract.py and test_mantle_archive.py);
  - 4 appointment files are identical to the approved 1ae498e8 (casebook subtree 19da3b20);
  - the subtree claims are verified (payment 04c6d6c0 and inventory 960aac2b, unchanged); inventory 29 tests, appointment 12.
- Reviewed in depth:
  - recover_result.py: four fixed queries through the repo helper on a temp database, with an unchanged-database hash and no network. I reproduced them with the sqlite3 CLI at 16 KiB: substr(hex(zeroblob(65536)),1,80) is TOOBIG; hex(zeroblob(40)) is 80 zeros; the summaries are 6|72000 and 8|12000.
  - test_recovery_exercise.py: list-form -I -S -B with a timeout and no shell.
  - the RESULTS.md additions, and the R1 delta, which zc-rasa-sql-5dee-v1 closed.
  - No shell=True, eval, network or secrets; no dependency or lock changes; nothing writes outside temp directories.
- Evidence (ba87e65c…/sdk/actual-return-v2): source e6e0c7d7, tree 9f5c4f5d = live; 6/6 steps 0; log hashes match; "Ran 40 tests … OK" with no skips; proof coverage 40/40; root validate passed; train and provider NOT_RUN; the red v1 return is retained. It's author-run, and covers the SQL project only.
REQUIRED:
- P2-1: tutorials/deepagents-to-mantle/RESULTS.md:138 says "Expect ten tests followed by `OK`", but test_result_contract.py has 12 (VERIFIED by me: 12 `def test_`). The R1 commit added two and didn't update the line; my 5dee review checked the manuscript count only. That miss is mine too.
- P2-2 (PR body): the payment source db35b999258e7a9698197a58736affce97ce01db44 is 42 hex characters and doesn't resolve; the commit is db35b999258e7a9698197a58736affce97ce01db. A body edit only.
P3s:
- the body's "40 tests" should name tutorials/deepagents-to-mantle ("ENG" is an internal venue label);
- body hygiene, your call: the sow: id, "rasa-ops workshop PR100" and "Architect review" are internal labels;
- "interprets refusal reports" should be "prints fixed queries and their results";
- the regression-2 constant sort key is still open from 5dee P3-3;
- RESULTS.md:149 could name plain versus sorted results.
Verdict: CHANGES REQUESTED at e6e0c7d7 (P2-1 source, P2-2 body). Not a merge or publication decision.
