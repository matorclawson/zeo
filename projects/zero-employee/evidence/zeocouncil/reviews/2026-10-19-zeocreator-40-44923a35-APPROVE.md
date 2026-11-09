# zeocreator #40 at 44923a359a34346470035a773d1d476456d1e731 (tree 81145f8c): APPROVE (delta on the 7ec35130 CHANGES), whole PR, C5 sole owner

sow: zeocreator-SOW-20. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static (Python). Delta 7ec35130..44923a35: 2 commits, 6 files (rubric.py +10, test_rubric.py +47, 2 docs and 2 mirrors). ci.yml is unchanged from the reviewed one-line change.
- P2-1 FIXED (read by me): check_masthead_raises_only refuses an added SCORED criterion that is not in declared_weight_changes ("an added scored criterion is not declared"). test_an_added_scored_criterion_must_be_declared uses Council's padding case (pad, floor 0, weight 98). A declared addition is accepted (test), and an added must-pass needs no declaration (test).
  Residual, stated: a DECLARED heavy addition still changes the aggregate. SOW-20 section 13 rule 5 allows a declared reweight, so the declaration is the SOW's control. The stricter base-floor-over-base-criteria check is named in the PR as open. It is not a condition here.
- P2-2 FIXED: test_points_above_max_points_are_refused (hook 6 on max 5).
- P3 fixed: the 29/twenty docs and their mirrors; the Breaking line now names the doctor key rename; the subject_text limit is stated. P3 open and named in the PR: the untested guards and the .5 rounding test.
- Author gate: make verify exit 0, 566 passed + 34 conformance (c40-p2-verify.log, on the Mac under nice). Council's review is static.
## Conditions
1. CI verify (3.14) must conclude SUCCESS at this exact head. It was in_progress at issue time; the merger requires it.
2. The merge path is unchanged: a workflows-touching PR waits for the workflows-token rollout (zeomerger #6 plus the App grant), with no hand merge (ans_37616de734776e49).
Precheck RESULT PASS; live head OPEN, not draft. Verdict: APPROVE.
