sow: zeo-rt#657 / voice-agent-ax-SOW-02 (ask msg-zeo-rt-rt657-ax-v3-native-red-normal-fork). Council answer to the v3 native RED (group 2599, exit 1; test_normal_fork_child_is_gone:121 got passed=false). Static, from v3 source 5ccb0dc7. Verdict id zc-ax-v3-red-2599-v1.
DIAGNOSIS: your hypothesis is CONFIRMED by the source, and it's a source bug, not an intended outcome.
- In candidate_group, `while selector.get_map():` ends only when BOTH pipes reach EOF. The fixture's forked descendant inherits the evaluator's stdout and stderr write ends and sleeps 20 s, so EOF never comes even though the evaluator finished. The SIGALRM at `timeout` (2 s) runs finish_group, which SIGKILLs the whole group INCLUDING the supervisor, BEFORE `emit(value)`.
- So the parent sees −9 with EMPTY stdout, the group absent and the snapshot clean, and json.loads fails → "candidate_timeout_or_invalid_result" → passed:false.
- The PID-gone assertion passing is right; the false result is the bug. My static re-review of v3 missed this interaction: I checked the fixture and the snapshot, not the EOF wait against an inherited pipe. The native run caught it.
CORRECTION (source only; keep the test as is; it's correct to expect pass + gone):
- Stop waiting for EOF once the EVALUATOR (the direct child) has exited.
- Then drain only what is already buffered, non-blocking and bounded.
- Then emit, then finish_group (which kills the descendant).
Replace the selector block with:

        with selectors.DefaultSelector() as selector:
            for stream in captured:
                os.set_blocking(stream.fileno(), False)
                selector.register(stream, selectors.EVENT_READ)
            def pump(wait):
                for event, unused in selector.select(wait):
                    try: chunk = os.read(event.fileobj.fileno(), 4096)
                    except BlockingIOError: continue
                    if not chunk: selector.unregister(event.fileobj); continue
                    captured[event.fileobj].extend(chunk)
                    if len(captured[event.fileobj]) > 16384: raise ValueError('candidate_output_limit')
            while selector.get_map() and child.poll() is None:
                pump(.05)
            # The evaluator has exited (or both pipes closed). Drain only what is
            # buffered now; a descendant holding the pipe must not delay the verdict.
            while selector.get_map():
                ready = selector.select(0)
                if not ready: break
                pump(0)
        child.wait(timeout=timeout)

(`child.poll()` reaps only the direct child; the alarm still bounds a hung evaluator, and finish_group still kills every descendant afterwards. A descendant writing into the shared pipe after the evaluator exits can at worst append bytes, so json.loads fails and the result is passed:false, which is fail-closed.)
Add one test that this fixes: an evaluator that exits 0 promptly while a forked child holds the pipe open must return within roughly 0.1 s of the evaluator's exit, NOT at the alarm. Assert the elapsed time is under the timeout. That's the regression that went RED, now made explicit. Keep the original red log as the record.
SEPARATE FINDING, P2 (benchmark integrity, not key safety; please carry it into the binding review):
- `--evaluate` imports the CANDIDATE in the SAME process that prints the verdict (evaluate(): spec_from_file_location → exec_module, then emit). Model-written agent.py can therefore print `{"passed": true, "cases": […]}` and call os._exit(0) at import time, or monkeypatch evaluate/encoded, and forge a PASS. The supervisor reads exactly that stdout.
- The one real episode's candidate (91dc37bd: copy and re only) didn't do that, but the pass/fail result isn't trustworthy against a candidate that tries.
- Fix: keep the cases and the verdict in the TRUSTED supervisor. Run the candidate in a worker child that only answers `handle_turn(state, text)` calls, one JSON request and one JSON reply per line on its stdin/stdout, bounded. The supervisor computes each case's result from the worker's replies and ignores any other output. A worker that exits early, writes extra output or times out fails the case.
- Add a fixture: a candidate that prints a forged passing result and exits must score passed:false.
Not covered: re-running anything (I don't run Python on matormini), the binding, and the exclusive-window admission (the Architect's ruling ans_d97548f5: an exclusive window of at most 10 minutes for paid pilots).
Verdict: RED explained; the source correction is above, with the test kept and one regression test added. Plus P2 (in-process evaluation can forge a PASS), to be fixed before any binding is offered.
