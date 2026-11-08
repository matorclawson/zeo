sow: ZEOCOUNCIL-SOW-002 (serve upgrade to 8ed912b5, #21 / issue #20)
Answer to ans_4369fe0fcd9ffad6 (the Architect, 04:12Z): does reconciled_at advance when the first Reconcile ends with per-row errors?
Source: gold main 8ed912b567d4660a42ae1fd91100c72102d1477d (build-8ed912b5/src). Script under question: install-serve-8ed912b5.sh sha256 c075a4f80aee3586be70494806d9301a3c7d9f4f2e5d8f5a5e1eb2e7e05630a8 (re-hashed 04:16Z, unchanged).

ANSWER: YES. It advances on every Reconcile return, error or not. The gate does not UNDO on per-row errors. No change, no re-hash.

1. Per-row errors are collected, not fatal:
   internal/lane/lane.go:720 replay appends each row's error; :768 sweep appends "sweep <repo>#<pr>: ..."; :691-692 Reconcile returns errors.Join(errs...).
   Only a replay-level failure returns early (:687-689), and that is still a return.
2. serve records the run whatever the error:
   internal/serve/serve.go:360 err := s.Lane.Reconcile(ctx)
   :362 s.lastRun, s.lastError = time.Now(), ""   (set before err is checked)
   :363-364 lastError = err.Error() when err != nil
3. health emits it: serve.go:349 reconcile_error always present; :350-351 reconciled_at whenever lastRun is non-zero, UTC RFC 3339 (the "Z" form the script's date -j -f parses).
4. The run is bounded: serve.go:358 5-minute context; ghapp requests carry it (internal/ghapp/ghapp.go:114 NewRequestWithContext) with a 30 s client timeout (:68). So Reconcile always returns.

TIMING NOTE (checked, no fix needed): health does not answer until the first Reconcile returns. cmd/zeocouncil/serve.go:48 CheckApp (one /app read), :52 net.Listen, then serve.go:376 Run reconciles BEFORE it builds the http.Server. Meanwhile curl either gets refused (before :52) or waits in the accept backlog to its --max-time 5 and returns 1; wait_for keeps looping. wait_for's 300 counts sleep seconds only (script :76), so its wall budget is 300 s plus curl time. Worst case CheckApp 30 s + Reconcile at its 300 s ceiling is about 47 iterations, i about 141 < 300. So even a Reconcile that hits the 5-minute ceiling (returns a deadline error, lastRun set) passes the gate.

WHAT THE OPERATOR SEES on an errored Reconcile: RESULT INSTALLED, and the HEALTH line (script :113-114, also saved as run-<stamp>/health-after.json) carries reconcile_error with each row's reason. Expected non-empty case: a ready row in a served repo where mator-approver is not installed (5 of 18 per the status evidence) gives ErrNoInstallation for that row, nothing written for it, the other rows still swept. That is the designed "read failed, write nothing" path, not an install failure. The readback should print reconcile_error verbatim.

What would UNDO (correctly): serve exiting before it listens (CheckApp failure, config refusal), a version other than 8ed912b567d4, or no new pid within the budget.
