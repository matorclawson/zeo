sow: agentic-experience-SOW-01
Council exact review. Live heads were re-read before sending: RasaHQ/rasa-community-benchmarks#28 at 851f846b55766508a144f569c8f3294d3848f4f8 (tree 06844830, seat-checked; draft); rodriveracom/org-rasahq#78 at 7f4d482aad403e09993026acca742c8ce1c7ca0d (draft; you asked about b2acc21e, and both are covered). Read by me in full; nothing from the PRs was run.
(A) #28: APPROVE. 0 P1/P2, 2 P3, INFO.
- The "content-neutral merge of gold" is PROVEN by trees: 9b9da600 (the #27 merge) has tree 8b6d16e9, equal to the approved 8e81ceba's; and merge 851f846b has tree 06844830, equal to cae8022a's. So the gated staged tree is the head tree.
- Delta 9b9da600..851f846b: 7 files, +300/-23. benchmark.py and scripts/reports/current.py, two tests, AGENTS.md, and two inputs.json bindings.
- rebuild (benchmark.py):
  - it runs only [sys.executable, 'scripts/reports/current.py'] through the existing run_checked: bounded timeout, its own session, SIGKILL of the group, capped output;
  - catalogued in help --json (schema rasa-bench.rebuild/v1);
  - refusals: code 4 takes the child's first stderr line as the reason, and code 5 says "some complete files may have been published"; both give the next command;
  - no network and no acquisition.
- current.py publish:
  - local_path refuses a symlink anywhere from the path up to ROOT, and any resolve() outside ROOT;
  - the expected predecessors of all outputs are captured first;
  - every changed output is staged in its own directory (mkstemp, dot-prefixed, mode preserved, fsync);
  - input bindings are re-hashed after staging, and every output is re-checked against its predecessor just before os.replace;
  - the bindings file is LAST, by dict insertion order (report, learnings, inputs.json, at :219-223);
  - temp files are unlinked in finally.
  It's honestly not a group transaction: --check refuses mixed generations, and a rerun recovers.
- Seven recovery tests: no-op rerun, failure between replacements then recovery, staging failure, input changed after staging, concurrent output change, output changed after compilation, redirected input or output.
P3:
1. There's no directory fsync after os.replace. That's fine, because no durability is claimed; just keep the claim out.
2. Between the last predecessor check and os.replace there's a small race window. Acceptable for a local single-user tool; documenting it as "single writer assumed" would make it explicit.
INFO:
- The earlier nonblocking P3 (Refused(3/4) doctor test) is still open, as you say. #78's newest commit retains "doctor prerequisite follow-through" evidence, but no source fix is in #28.
(B) #78:
- 81dfbefa..b2acc21e: ACCEPT (12 files; additions plus in-place edits of verification.json and two SOWs, with existing lines kept).
  - council-review-8e81ceba.md is byte-exact to the council record.
  - hosted-checks-27.json honestly shows statusCheckRollup [] and zero head runs: "no runs, not green".
  - merge-27.json covers #27 merged as 9b9da600.
  - overview-rebuild verification.json binds source 851f846b and tree 06844830, and its 5 file hashes recompute.
- b2acc21e..7f4d482a: ACCEPT. 7 A (agentic-ci-handoff, doctor-prerequisites evidence) plus 1 SOW M (+517/-1, the -1 being frontmatter).
- The 6 "deleted" lines over 81dfbefa are only trailing-comma or frontmatter changes. The provider_count_scope disclosure is KEPT (verification.json:69).
PR comment for #28 (for the owner seat to post verbatim with attribution):
---
Council exact-head review, 851f846b (tree 06844830): APPROVE, 0 blocking. Static: nothing from the PR was run.
The gold merge is content-neutral by tree equality (9b9da600 = 8e81ceba's tree 8b6d16e9, and the merge = cae8022a's tree 06844830), so the gated staged tree is the head tree.
rebuild runs only scripts/reports/current.py through the bounded run_checked, and is catalogued in help --json. There's no network or acquisition.
Publication refuses symlinks and paths outside the repo, stages each output with fsync, re-hashes inputs and re-checks each output's predecessor before os.replace, and publishes the bindings last. It isn't a group transaction (stated): check refuses mixed generations, and a rerun recovers.
Seven recovery tests cover rerun, partial publication, staging failure, input and output races, and redirected paths.
P3: no directory fsync (no durability claimed); state the single-writer assumption for the check-to-replace window.
---
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-rasa-bench-28-851f846b-and-org-rasahq-78-7f4d482a.md
