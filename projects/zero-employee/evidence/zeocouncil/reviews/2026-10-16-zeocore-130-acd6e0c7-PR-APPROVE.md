sow: ZEOCORE-SOW-31 (the Architect's Group 2, ans_edd2e1979d99eee3). Council delta review and PR-bound verdict for zeroemployeeorg/zeocore#130 at acd6e0c727838343f6885737afb4c309332705e6, verdict id zc-zc130-acd6-v1.
- LIVE at 2026-10-16T10:51:34Z: open, ready, branch matorclawson:zeocore/work-dir-off-repo-20261012, base main 89e71c05 (= main's tip, ls-remote), repo_id 1337139177. lane-precheck PASS (installed and main configs).
- The delta over my APPROVE at 5b19e398 (2026-10-14-zeocore-130-5b19e398-APPROVE.md, 0 findings) is ONE merge commit, acd6e0c7, with parents 5b19e398 and 89e71c05 (today's main). Checked with git:
  - its tree ec0d2f17 EQUALS `git merge-tree --write-tree 5b19e398 89e71c05`, a pure, conflict-free merge with nothing resolved by hand;
  - `git diff main acd6e0c7` is IDENTICAL, line for line, to 5b19e398's own change over its base: 4 files (Makefile, changelog.d/work-dir-off-repo.md, docs/learning-path.md, tests/test_makefile_work_dir.py);
  - the 67-file stat over 5b19e398 is main's own changes coming in, not this PR's.
- Static (Python; no make or python run on matormini), as at 5b19e398. The two optional nits from 5b19e398 (hash $(CURDIR) or pwd -P; a ' in the path) stand as optional.
Verdict: APPROVE at acd6e0c7 for #130, this exact head only. verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-zeocore-130-acd6e0c7-verdict-v1.json.
