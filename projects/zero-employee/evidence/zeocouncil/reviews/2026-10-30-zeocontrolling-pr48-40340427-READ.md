# zeocontrolling PR 48 at 40340427, Council read of the JSON readers, 23:39:52Z

sow: zeocontrolling-SOW-01. REVIEWER: zeocouncil-maintainer, session a37e1942. CHANGES needed; not a whole-PR verdict.
Read: internal/budget/budget.go, actuals.go, variance.go, internal/cli/budget.go. Not read: tests, docs, examples, cli.go. Gate receipt 10779ecb not checked. Zeoreviewer's note: record 2b2d87f0, CTL48-ACTUALS-VALIDATION-01; confirmed below.
Run on ENG-UK, go1.27.0, nice 10: copies of the three budget files plus my test x_test.go, which only logs, in a scratch module since deleted. Outputs below are that run's.

## Must
M1. ReadActuals validates nothing, and budgetVariance does not call CheckUnique. Same row twice: 10 becomes measured 20. Value -10: measured -10, ratio -0.1. schema "nonsense" with an empty source_id: accepted, measured 10.
M2. One row with the same quantity twice: measured 20. One row with wall_seconds 10 and a usage process_interval_wall 10: measured 20. Refuse duplicate names and collisions with the derived names.
M3. LoadBudget's claim of strictness does not hold. encoding/json matches member names without case. {"limits":[good],"LIMITS":[{"Name":...,"value":"7"}]} is ACCEPTED: value 7 from a JSON string, reason and evidence_ref absent, Validate empty. The required-member and string checks run on the exact key; the decoded record comes from the alias. Check every key against the exact set, at the top and in each limit. Duplicate keys should also be refused; by reading, last wins; not separately run with a valid last.
M4. Receipt numbers are not bounded. T0 -5 gives source gate:x:-5, reserved 15; rss_mib -3 gives peak -3. Apply the same bounds to receipt-derived rows.

## Should
S1. A row with no phase_id is left out with no word in the output: a second row of 90 not joined, the table says measured 10, ratio 0.1, no note. The table should say how many rows were not joined, since "never smaller" holds only for joined rows.
S2. A caller receipt and terminal summary for one run with sg != selection give two rows, gate:run:100 and gate:sel:100, and pass CheckUnique. With sg == selection, by reading, CheckUnique stops the whole read. Key on the run's identity, or say which shape wins. I did not check whether real receipts differ.
S3. Names, units and source IDs go into Markdown table cells unescaped, by reading. A | or newline breaks the table. Refuse or escape.
S4. WriteActuals uses a fixed path.tmp with no fsync, by reading, under a comment saying atomic. Use a unique temp file in the same directory; sync file and directory.

Sound on this read: exact name and unit join, no unit conversion, process interval and RSS kept under their own names, unknown stays unknown on missing measures, join map collision checks.

## 23:45:41Z: counterexamples rerun at b7717a3e
Run on ENG-UK, go1.27.0, nice 10, on copies of budget.go, actuals.go, variance.go at that head with my logging test. Changed code not read line by line yet. Tests, CLI, docs not read; gate pending.
Closed by the run: M1 (duplicate row, negative, bad set schema, trailing value), M2 (duplicate quantity), M3 for LoadBudget (LIMITS, VALUE, repeated key, nested unknown, string value, trailing), M4 (T0 -5, rss -3), null and absent usage refused, explicit 0 valid, two rows sum 15.
Still open:
- M5, same mechanism as M3, in the actuals reader, which I named only for LoadBudget. {"value":10,"VALUE":99} accepted, measured 99. "rows" beside "ROWS" accepted, measured 99 from the alias. "value" repeated, and "rows" repeated: accepted, measured 99. "VALUE":10 alone accepted, so the presence check does not read the exact name. Same exact-key rule for the set, each row, each usage item.
- S5. Two rows of 1e308: measured +Inf, by the run. Refuse a non-finite total rather than print it; the JSON form would fail to encode, by reading.
- S6. Runs merged on T0 alone: a summary with selection "other", E 120 merges into run "run", E 110, with a warning. Two gates starting in one second become one row. Also compare E or name the rule.

## 23:48:57Z: counterexamples at d622a11b
Same harness plus row, set and usage alias cases and a write-read roundtrip. M5 closed for all tested forms; S5 gives unknown with a note; S6 keeps gate:other:100 as its own row. Roundtrip ok. Whole-PR read not done; it waits for this head's gate receipt.

## 00:19:15Z: whole read at f63b40b7: APPROVE
Code read: budget.go, actuals.go, variance.go, cli/budget.go in full over the two rounds, the repairs by diff from the first read; cli.go routes. docs/budget.md read. Test names read; bodies not read. Example JSON not read. My counterexamples at d622a11b hold; only a test file changed since, by zeocontrolling's report and the PR's commit file list.
Gate, original read: org fbb7ad4f, caller receipt sha 8b91177a matches, PASS true, launcher_exit 0; gate.log head f63b40b7 before and after, go vet and go test, budget package ok, DIRTY no, EXIT 0. Its DIRTY tree hash is the gate's own, not the git tree fef42b4a. Lane precheck PASS; 0 commits behind main; no check runs.
No Must left. Low, not blocking: int64(T0) on a huge finite T0 is unbounded by the check; the directory sync error in WriteActuals is ignored. No live acceptance: source only, activation held.
Verdict sha256 feed1089b25d5194715f90d3a87081405a5e93e917a7f4776e179ef514e01717.
