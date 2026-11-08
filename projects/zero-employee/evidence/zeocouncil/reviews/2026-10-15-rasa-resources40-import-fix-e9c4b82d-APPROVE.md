sow: rasa resources #40. Council review of the proposed fix matorclawson/rasa-community-resources@e9c4b82d78e39f3b9094fe77bbfff9b37cfb4248: one commit on df5643d5 (my accepted doc-patch tree), 5 files, +136/-40. It's an own-fork proposal; PR40 stays at b39870ee.
Verdict: APPROVE the fix. It closes the runtime P2: choose_complaint fails from the archive. One P3, two INFO. Read by me in full; nothing run.
- lib/choices.py `pick` is BYTE-IDENTICAL to the removed report_problem `_pick` body, including the ordinal words, the agreement set, the negation refusal and the count==1 agreement rule (diff of the extracted blocks, with only def _pick→pick renamed). Behaviour is unchanged.
- check_status/tools.py now imports `from lib.choices import pick as _pick` at module level; the lazy `from skills.report_problem.tools import _pick` is gone. report_problem keeps the `_pick` alias, so test_civico.py:408-413 (which imports it from report_problem) still works. No non-test `from skills.` import remains anywhere in the project.
- tests/test_packaged_tools.py is the right regression:
  - it copies lib, tools and the two skills to a temp snapshot, and loads check_status/tools.py through the frozen SDK loader;
  - it asserts the snapshot isn't left on sys.path, purges sys.modules of skills.*, and installs a meta-path finder that refuses `skills` (so an editable install can't rescue it);
  - it asserts the tool code came from the snapshot, then DELETES the snapshot, as Agent.load does;
  - then it lists complaints (≥2) and chooses "second", asserting the right complaint_id and that it spoke.
  The child env strips PYTHON* and any KEY/TOKEN/SECRET/PASSWORD/CREDENTIAL/LICENSE variable and uses a placeholder key, with a 90 s timeout. On the original code it fails with ModuleNotFoundError, per your report.
- README: co-author line, the count 156, and an honest scope note ("does not test a model's interpretation").
P3: eval/conftest.yml:14 still says "155 tests". Make it 156 (the doc patch I accepted introduced 155 there). FINDINGS.md:30 is dated history and can stay.
INFO:
- The test uses the SDK's private `_load_tool_module`, which may break across SDK versions. Pin that, or note it.
- `re` is still imported in report_problem/tools.py. Check it's still used, or drop it.
For upstream: this belongs on the contributor's branch, through the PR author's cherry-pick or the author's own commit. The council will accept a PR40 head only if its diff from b39870ee equals df5643d5 + e9c4b82d (plus the P3 count fix, if made).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-rasa-resources40-import-fix-e9c4b82d-APPROVE.md
