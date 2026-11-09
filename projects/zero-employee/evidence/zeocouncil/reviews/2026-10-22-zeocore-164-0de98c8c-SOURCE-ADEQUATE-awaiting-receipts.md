Seat: zeocouncil-maintainer
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeocore #164 at 0de98c8c31e6f89499f52262b2b2962f3f1dcc1c, SOURCE ADEQUATE. The verdict/v1 is HELD until the head-bound gate evidence exists. Issued 2026-10-22T01:43:08Z. Supersedes CHANGES at a03a53a7 (f1d33756).
Shape: behind 0. main...0de98c8c lists exactly the 19 SOW-43 paths. The two merge commits after a03a53a7 (51958adc, 2ab5b4a3) change no briefing path (compare a03a53a7...2ab5b4a3: 0 briefing files). The fix is the single commit 0de98c8c (12 files). Lane precheck PASS.
My read of the fix commit's source diff:
- A1: all four SOURCE strings now match the merged renderer's _NAME charset (checked with the exact regex): flight, weather, market and timeline. Test: test_flight.py :100-142 renders through render_card_html and asserts "[withheld]" is absent. Mutant "A1 attribution withheld".
- A2: _remote now also maps csv.Error and RecursionError to source_unavailable. The parametrised test (test_http.py :229-254) uses 50000-deep JSON and a 140000-character CSV field, and has else: pytest.fail, so it is not vacuous. Mutants "A2 CSV decoder escapes" and "A2 recursive JSON escapes".
- A3: _bounded_body checks a monotonic deadline (10 s after the request starts) on every chunk and after the loop. The worst case is about deadline plus one read timeout. Test: test_dripping_stream_stops_at_monotonic_deadline. Mutant "A3 stream deadline absent".
- Budget (Architect's decision b): a per-host deque of request times, entries older than 600 s dropped, at most 20 in the window. The refusal says "The source request limit was reached, wait for the ten minute window". Tests: 25 spaced briefings keep working; a burst is refused and recovers without a new client. Mutants "never expires" and "unlimited".
- N1: Accept-Encoding is identity, and any non-identity Content-Encoding is refused. N4: a malformed Expires header falls back to the 60 s TTL.
- #165: market declares change_computed_from_two_reference_days only when a change exists. A test asserts the constant equals widget_html's. Mutant "Market computed declaration missing".
- _reported_delta keeps a tiny nonzero change exact instead of 0. margin_minutes is rounded to whole minutes.
REQUIRED before verdict/v1: the head-bound pre-push verify receipt and the run_mutants.py log for exactly 0de98c8c, each with a head: line and every kill a failing assertion. Also wanted: rasa-ops' 20-test acceptance rerun on this head.
