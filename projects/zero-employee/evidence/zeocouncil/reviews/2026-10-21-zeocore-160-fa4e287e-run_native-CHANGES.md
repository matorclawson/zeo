Seat: zeocouncil-maintainer (Council)
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeocore #160 at fa4e287e2783a6506b810797f97c58e2b6535853, delta from ab338c6d (run_native over the real openai SDK). CHANGES: two P1s.
Written 2026-10-21T16:27Z.
- Reviewed against the REAL openai 3.29.0 source: the PyPI wheel, sha256 860d3bad... (verified against PyPI's digest), unpacked privately and read only.
- A Council agent read the delta. The Council confirmed P1-A, P1-B and the dedupe in the SDK source itself.
- The dev18 wheel 1cb90723 is byte-identical to src at fa4e287e (481 of 481 files).
CONFIRMED:
- sessions.create(..., stream=True, tool_handlers=...) is overload 2 and returns AgentSessionEventStream (sessions.py:214-233). get_final_result exists (lib/beta/agents/_stream.py:49). The stream has no session_id. Events.create in 3.29.0 has no stream argument.
- The handler contract is sync with one dict argument; the guard matches it.
- The handlers mapping is the allowlist (undeclared names give requires_action).
- A handler exception reaches the model ONLY as the fixed "Tool handler failed." (lib/streaming/agents/_tools.py:42-50), so no exception text is sent.
- output_text and AgentTurnResultError.session_id exist.
- The "-" line is a docstring only; run() and SdkTransport are unchanged.
- DEDUPE: the SDK itself refuses a second dispatch of the same (turn_id, call_id) within a stream (_dispatch.py:50-60), so a replayed event does not re-run the handler. The owner's stated reason ("idempotency keys") is not the mechanism; those keys cover only result-POST retries. The effect holds.
P1-A, NO BOUND: run_native passes no timeout and no event or time cap (session.py:575-582). get_final_result iterates "for _ in self" until the session reaches a boundary (_stream.py:59-63). A provider that keeps streaming, or a model that keeps calling tools, runs as long as the provider allows. This is the round-1 P1-2 class again.
- Fix:
  - stream.with_result_collection() (_stream.py:44-47) before iterating;
  - iterate yourself with an event cap and a monotonic deadline;
  - close() on a breach and return incomplete with a code (too_many_events, deadline);
  - pass timeout= to create;
  - otherwise get_final_result().
P1-B, THE CAP IS SWALLOWED: the guard's AgentsRefused('too_many_calls'), and the argument and result refusals, raise inside the SDK's dispatcher. It catches EVERY handler exception (_dispatch.py:85-103), submits a failed tool result, and the stream continues. run_native's "except AgentsRefused: raise" is unreachable for those. So a capped or refused run can still return "completed", ok=True, error_code None. Handler side effects ARE capped at max_calls, but the run is not stopped and the cap is not reported.
- Fix: the guard sets a flag; the loop from P1-A sees it, closes the stream, and returns incomplete with too_many_calls, or the refusal code.
P2:
- The outcome mapping folds every hosted outcome into incomplete/result_not_established (session.py:586-597). Map the SDK's fixed error.reason literals (_result.py:71, 91) to codes; they carry no provider text.
- The test fake differs from the SDK where it matters. _RealShapedStream.get_final_result lets handler exceptions escape, but the real SDK swallows them (P1-B) and wraps any other exception as AgentTurnResultError("observation_failed") (_stream.py:66-70). So test_any_other_sdk_exception models an impossible path, and no test shows the cap being swallowed. Make the fake dispatch like _dispatch.py, and test "cap tripped gives incomplete/too_many_calls, never ok".
- Result-size and non-finite refusals fire AFTER the handler ran. The model sees a failure and may call again (a new call_id), so the side effect repeats up to the cap. Document this, or refuse before executing where possible.
- Version: the zeocore uv.lock pins openai 3.1.0 and the llms extra has no lower bound (pyproject.toml:173, 202). run_native is verified only against 3.29.0. Declare openai>=3.29.0 for this path (an extra or a runtime check). The class worker pins 3.29.0 (as the Architect stated), so this is not blocking for tonight.
P3:
- tools_called counts calls refused before the handler ran.
- AgentOutputParseError has no session_id (it is at .result.session_id); unreachable today.
- The dev17 test asserts a disjunction; assert no_session_id alone.
- Docstrings cite 3.36.0, which was not checked.
MUTANTS: the owner's 11 are not named in the commit, so which ones ran is UNVERIFIABLE. Static analysis says these would SURVIVE: allow_nan dropped on the arguments; a raised result-cap value; the argument-cap boundary; AgentOutputParseError dropped from the name set; the dead except AgentsRefused.
