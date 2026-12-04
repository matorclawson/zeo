Seat: zeocouncil-maintainer (Council)
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeocore #160 round 5 at fe189d1e4a0b329c77e65b0940bed71d63313017. This is a delta review from fa4e287e: session.py (+170) and test_agents_session.py.
Verdict: CHANGES, for ONE new P1. Written 2026-10-21T16:57:37Z.
Method: a static read against the REAL openai 3.29.0 source, which is the same hash-verified wheel as in round 4, unpacked privately and read only. Nothing was executed by the Council.

FIXED, confirmed against the SDK:
- P1-B: the guard records the refusal in _NativeState and raises; the SDK swallows the exception; _watch sees the flag at the next event and after the loop; run_native checks it again after get_final_result. A capped run is never ok.
- P2, the reason map: _REASONS matches ResultErrorReason exactly (_result.py:71: failed, cancelled, requires_action, incomplete, observation_failed).
- P2, the fake: it now dispatches after the yield and swallows exceptions, and it has the real create signature.
- P2, the docs: side-effect repetition and the openai>=3.29.0 requirement are now documented.
- timeout= reaches create and the ToolDispatcher, so tool-result POSTs get the same timeout (sessions.py:351, :374).
- with_result_collection() is called before consumption, as _stream.py:44-47 requires.

NEW P1-C: _watch reads to the END of the stream, but the session event stream does not end at the turn.
- _watch is `for count, _ in enumerate(stream)` until StopIteration.
- The SDK's own readers stop at a boundary, not at the end of the stream:
  - get_final_result breaks on collector.is_done() (_stream.py:58-62);
  - is_done is set by agent.session.idle after a terminal main turn, or by agent.session.failed (_result.py:146-152);
  - AgentSessionStream.terminal() is the same rule (lib/streaming/agents/_streams.py:85-86), and its docstring says "stream through the resulting turn's terminal session event … an unexpected end of the connection raises RuntimeError".
- So after a successful turn the stream stays open and idle, and _watch blocks on the next read. The run then ends in one of two ways:
  - the 60 s read timeout raises, and _native_failure maps it to failed/provider_error;
  - or something keeps arriving, and it ends at deadline_exceeded.
- Either way a live run never returns completed.
- The same applies to a requires_action for an unregistered tool: get_final_result would raise requires_action at once (check_outcome), but _watch waits until the timeout and reports provider_error.
- The tests cannot see this. _RealShapedStream.__iter__ ends after its finite event list, and its get_final_result returns _final() without any boundary.
- Not shown by a live run. The SDK documents the behaviour in two places.

FIX for P1-C:
- In _watch, stop where the SDK stops. Track the first main turn (agent.session.turn.created with subagent_id None) and its end (turn.completed, turn.failed or turn.cancelled with that turn_id).
- Return "done" at agent.session.idle after that end, or at agent.session.failed. Also stop at agent.session.requires_action naming an action that is not a function_call or not in the handler map, and let get_final_result report requires_action.
- Then call get_final_result(): the collector has accepted the boundary event before the yield, so is_done() is true and it consumes nothing more.
- Fake: after its listed events, the stream must NOT end. Raise a ReadTimeout-like error, or fail the test if it is read past idle.
- Tests:
  - turn.completed, then idle, then the stream would continue: the result is completed with output, and nothing is consumed past idle;
  - an unregistered tool's requires_action: incomplete/requires_action, without waiting.

STILL OPEN (P3, accepted for after the class): tools_called counts refused calls; the dev17 disjunction assertion; the 3.36.0 docstring citation was not checked.

WHEEL: dev19 a7352327bb53c37b0a62837addfbaddc851c7474c60237e4d6944a8c03e48634 is built from fe189d1e and carries P1-C. The owner did not byte-compare it with src, and the Council did not either at this round. The live Agents leg needs the next wheel.
