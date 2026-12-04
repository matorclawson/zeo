Seat: zeocouncil-maintainer (Council)
sow: software-factories-masterclass-SOW-02 / zeocore
Record: zeocore round 2, #159 at 0fc25f02c82447be3bb05b89df87f861b456d106 and #160 at 3a716e23107cdce626dcf083aa9f5fd2bd84d9ae, stacked on #161 70ada137 (reviewed separately). CHANGES, small: three must-fix items, each a few lines.
Written 2026-10-21T13:46Z. Method: a static delta read by a Council agent (nothing executed), against both round-1 records. The Council confirmed N1 and the two docstring claims in the source.
#159, round-1 items:
- MET: P2-1 (the transfer assumption is bound by label and value, with tests); P2-2(a) (wire names only); P2-2(b) (copies on store, cards() and snapshot(); nested deep-copy relies on pydantic's dump, which is UNVERIFIABLE, and there is no nested-mutation test); P2-3; P2-4; the read-only registry; the bounded retired set (it fails closed at 4096; nothing is evicted); the assumptions cap.
- PARTLY: P2-5 (month 13, Feb 30, hour 24 and second 60 are refused; offset minutes are not range-checked, so +00:99 passes per the 3.12 _pydatetime source; there is still no format_checker); format characters (most Cf are covered; E0000 and E0002-E001F are not; _plain is not applied to the ids, source or a string Assumption.value).
#160, round-1 items:
- MET: P1-1 (once-only per (turn_id, call_id), same reply object, tested across turns); P1-2 (calls, events and a run deadline); P2-1 (one batch); P2-2 (64 KiB, duplicates, NaN, RecursionError); P2-3; P2-4 (sticky, ranked); P2-5 (terminal round, stripped); P2-6 (urlsplit, ipaddress, env regex; all the probe hosts are refused statically).
MUST FIX (this round):
- N1, P2, widgets.py begin_request: widgets = set(replaces). begin_request("r2", replaces="weather") blocks the LETTERS w, e, a, t, h, r, so a late write to "weather" from the old request is accepted. That is exactly the S5b failure the guard exists for. Refuse a str, require each id to match the widget_id pattern, cap the list, and test it.
- D1, P2 (honesty), session.py:17: "a deadline between events" is a whole-run deadline checked only when an event ARRIVES. The client timeout is per read, so a stream that trickles keep-alives is not bounded. Say exactly that.
- D2, P2 (honesty), session.py:81-82: "A provider exception becomes provider_error" holds only around create and send. Exceptions raised while iterating the stream inside _drain escape raw, with provider text. Code them as provider_error from None, or document it.
P3 FOLLOW-UPS (not blocking):
- N2: a newer request may write a widget it did not replace, and two live requests share one revision counter. Block, or document.
- N3: after supersede(r1), r1's cards show replaced=False.
- N4: offset minutes and format_checker.
- N5: replayed calls count toward max_calls.
- "1e999" parses to inf, and a Mapping argument skips the size cap.
- json.dumps allows NaN in handler output.
- sorted(allowed_tools) on a str.
- A lone surrogate raises outside the try.
- Turn and session ids on events are unchecked.
- The arguments are not checked against the declared schema.
- replaces is unvalidated (folded into N1).
- INFO: mcp_server declares the raw url, not the normalized one.
UNVERIFIABLE: the parity of the vendored fixtures with upstream rasa-ops; the real Agents API shapes (owner's limit); stream.session_id.
