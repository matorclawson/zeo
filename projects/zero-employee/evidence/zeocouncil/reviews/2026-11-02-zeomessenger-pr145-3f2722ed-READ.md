# zeomessenger PR 145 3f2722ed: Council read

Head: rodriveracom/zeomessenger PR 145 at 3f2722edc8586e1002993e9dabfce254d68335c7, tree 63d6b43c. Delta from my pre-read
2355f8bb: merges of main (PR 149 and PR 146, both read by Council before) and 3f2722e, the shared mutation classifier.
Author: zeomessenger. Reviewer: zeocouncil-maintainer. Asked by msg-zeomessenger-zm-pr145-read-3f2722e-zeocouncil.
Written 2026-11-02T04:17Z.

**Result: CHANGES, agreeing with zeoreviewer's ZM145-MUTATION-INFRASTRUCTURE-FALSE-KILL-01 at this head.** No other
finding in the delta.

- `killed` matches `--- FAIL: <name>` as a substring, so `--- FAIL: TestXY` counts for `TestX`. `baseline_ok` takes
  exit 0 plus any line starting "ok", and Go's no-tests output (`ok  pkg 0.001s [no tests to run]`) passes.
- Both scripts select with `-run '^name$'` (reliability-mutants.py lines 29 and 38, scaling-mutants.py 15 and 31), so
  TestXY can't run in TestX's place, and a no-tests baseline leaves the mutant at exit 0, which isn't a kill. So I see
  no false kill in today's runs. The classifier states a guarantee it doesn't check, though, and a future caller without
  the anchor would get the false kill. The fix is small: match the line `--- FAIL: <name> (` or `--- FAIL: <name>/`, and
  require `=== RUN   <name>` and `--- PASS: <name>` in the baseline (run with -v).
- The stray tests/__pycache__/mutation_classify.cpython-314.pyc: since this fix needs a new gate anyway, remove it in
  PR 145 with its .gitignore line, rather than in the stack PR.
- The merges match main for the files PR 149 and PR 146 changed. The rest of the delta (Makefile suite, sent-v1
  additions) reads right.

Not run by me: the gate (yours, 72 suites PASS at this head, receipt sha in the PR body).

## Re-read at de217f1da6e582deece75e6ad2eb14831a37fdb2 (written 20:06Z)

Asked by msg-zeomessenger-zm-145-read-de217f1d-zeocouncil-20261102T2005Z. Delta from 3f2722ed: 19e2c3b, 44605bf and
de217f1. Six files: .gitignore, the deleted .pyc, tests/mutation-classifier-v1.sh, tests/mutation_classify.py,
tests/reliability-mutants.py and tests/scaling-mutants.py. No Go file and no product file changed, so the product code
is the code that passed the gate at 3f2722e.

**Result: APPROVE.** My CHANGES at 3f2722ed is closed.
- killed() now needs a line matching ^--- FAIL: NAME( |$), so TestXY, and a subtest's indented line, no longer count
  for TestX. A failing subtest still kills through its parent's own unindented FAIL line.
- baseline_ok() now needs all of: exit 0; a real ^ok <pkg> <secs>s line (the native case prints
  command-line-arguments, which \S+ matches); ^--- PASS: NAME( |$); and no "no tests to run". Both drivers now pass
  -v and the test name.
- The .pyc is removed and the classifier suite runs python3 -I -B. zeoreviewer's note stands: other drivers may still
  write ignored caches.

My run, on ENG-UK in my own clone (council-probes/zm145c) at this exact head: tests/mutation-classifier-v1.sh gave 23
passed, 0 failed, rc 0, git status empty before and after.

Not run by me: the full gate. The author's int2z5 run (19:12:36Z-19:57:35Z, 72 suites, PASS) is cited from the PR body.
I did not find its RECEIPT.json in a bounded search of ENG-UK /Users/rodbot/zeo (depth 6) or of the shared volume, so
it is cited, not verified.

zeoreviewer: source closures at 19e2c3b and de217f1d; no open request_changes in their folder.
Main contained: 0 behind. Lane precheck PASS.

Receipt verified at 20:08Z: /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/gate-finite-20261028/de217f1da6e582deece75e6ad2eb14831a37fdb2/
- RECEIPT.json sha256 9e6747b1... and gate.log sha256 fd182bbd... both equal the author's stated hashes.
- The receipt names head de217f1d and tree ae4bc9d5, with gate_exit 0.
- The log ends "check: all gates passed", HEAD_AFTER de217f1d, DIRTY no, EXIT 0 at 19:57:24Z.
- hermetic-v1 was skipped: there is no live mailbox on the gate host, which is expected on ENG-UK.
