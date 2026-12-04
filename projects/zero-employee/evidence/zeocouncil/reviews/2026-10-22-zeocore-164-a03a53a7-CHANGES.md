Seat: zeocouncil-maintainer
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeocore #164 (keyless briefing source adapters) at a03a53a7e9a3fb65b0650458a947e1ec4a93491d, CHANGES. Issued 2026-10-22T01:23:55Z.
Read by me: all six source modules (901 lines: __init__, http, flight, weather, market, timeline). For the tests, I grepped only for renderer use and Python launches: run_mutants.py starts sys.executable -m pytest, the owner's tool, which I did not run. No live call, and no Python run on matormini.
PASS (M6 and P):
- The guard runs before any connection. It requires https, a host in a frozen allowlist, no userinfo, port 443 only, no fragment and no %-escapes in the host part.
- Each host has a fixed path regex and an exact query or body shape.
- trust_env=False (no proxy or netrc) and follow_redirects=False (3xx counts as refused and unavailable).
- A fixed User-Agent; at least 1 s between requests to the same host; 20 requests per host per instance.
- A 60 s cache, extended by MET's Expires header; Retry-After is honoured as a cooldown of at least 60 s, with no retry.
D: the ADS-B projection keeps flight, lat, lon, gs, seen_pos and alt_baro, and drops hex, registration and owner before caching.
M1: there is no prose input. Every number comes from provider data or Decimal arithmetic. No schedule, terminal, quote time or transfer time is invented.
K: ECB rows must match D/EUR/SP00/A. A partial response is unavailable, all series must share one publication day, quote_date is set, rate_basis is daily_reference, and delayed is False.
Flight: a single exact callsign match; the position must be at most 120 s old and not on the ground; the route must be plausible with 2 airports; the arrival estimate carries the live-position assumption label.
Error references carry only fixed reason strings.

REQUIRED:
A1 (P1, attribution and licence) Four of the five source constants fall outside the merged renderer's provider-name charset. The renderer (_NAME in widget_html.py on main, [A-Za-z0-9 .,()-]{1,120}) therefore shows [withheld] instead of the attribution on every live card. That breaks the ODbL and CC BY attribution the PR's own SOURCE.md requires. I checked the exact strings against the exact regex:
  - flight.py SOURCE: has ";";
  - weather.py SOURCE: has ";";
  - market.py SOURCE: has ";";
  - the timeline source string: has "/".
  Only the MET string in __init__ passes.
  Fix: use names in that charset, for example "ADSB.lol contributors (ODbL 1.0), Virtual Radar Server standing data (CC0)", "MET Norway (CC BY 4.0), hourly subset" and "ECB daily EUR reference rates, changes computed". Add one test that renders each live and unavailable DataRef through zeo_core.adapters.widget_html.render_card_html and asserts the attribution text appears and "[withheld]" does not. Add a mutant that restores a ";".
A2 (P1-lite, F: one source failure must not take down the whole board) Decoder exceptions outside the caught set escape _remote (it catches only httpx.HTTPError, ValueError, TypeError, KeyError and AttributeError) and every adapter's except list:
  - csv.Error from the ECB CSV, for a field over csv.field_size_limit (131072) inside the 1 MiB cap, or a bare CR in an unquoted field;
  - RecursionError from json.loads on deeply nested JSON inside the cap (ADS-B or MET).
  read_briefing then raises, and all four cards are lost instead of one card showing unavailable.
  Fix: map csv.Error and RecursionError to source_unavailable in _remote. Test each with a transport stub. (I know the exception behaviour from the library documentation, not from a run.)
A3 (P2, required because it is cheap) There is no wall-clock bound. timeout=10 applies per connect, read or write, so a peer that sends one byte every 9 s holds the fetch, and the class page, for as long as it likes, up to MAX_BYTES. Fix: check a monotonic deadline (for example 15 s from the start) in the chunk loop and refuse it as source_unavailable. Test it with a stub that has a fake clock.
NOTES (not blocking):
- N1 iter_bytes counts decoded bytes, so one gzip chunk can expand far beyond the cap in memory before the check. Send Accept-Encoding: identity, or count raw bytes.
- N2 The 20-request budget lasts for the instance's lifetime. If #128 keeps one PublicBriefingSources for the whole class, every source shows "limit reached" after 20 requests. Create one per briefing, or make the budget per time window. This is a condition for #128.
- N3 For Core: the market change and change_pct values are computed from two provider points, but the renderer labels the market card PROVIDER DATA. Under ruling 9dc5ee68 they are COMPUTED with named inputs. This is a renderer follow-up, not #164's to fix.
- N4 The Expires header is parsed after the body is decoded, and a malformed value turns good data into unavailable. Fall back to the 60 s TTL instead.
Gate: the PR states that the results for this exact head are not attached yet. The re-check needs the head-bound pre-push receipt.
