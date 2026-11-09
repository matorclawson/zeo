Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: the Council's probe plan v2 for the masterclass cards. It follows the Architect's decision record v2 (sha256 prefix 5338e821; operator 00:18Z: real data). It supersedes plan v1 (reviews/2026-10-22-masterclass-cards-mustnot-probe-plan.md). Written 2026-10-22T00:21:45Z.
Rule, unchanged: every must-NOT is an executable test against the REAL code, paired with a named mutant that must FAIL it. Without a failing mutant there is no verdict. The Council runs no python on matormini, so the PR's own head-bound run log is the evidence.

A. The renderer PR (zeocore, `zeo_core.adapters.widget_html.render_snapshot_html`, about 03:00Z):
M1 No number from model prose.
- The output_text says 99, B42 and 3h; the validated DataRef says 17. The HTML has 17 and none of the others.
- A raw dict or model text in place of a DataRef is refused or renders "unavailable".
- Mutant: render from the prose.
M2 Every card shows its source, attribution and fetch time, labelled LIVE, REPLAY or COMPUTED.
- Asserted per card element (the card count equals the label count), for each widget kind and each label class.
- A replay or computed value never carries the LIVE label.
- Mutants: drop the attribution in one branch; label a replay as live.
M3 No key, token or briefing id.
- Canaries: sk-proj-, sk-ant-, a 43-character brf_ id and the transport token, planted in env, DataRef fields, source URLs (including query strings) and error text.
- No 8-character substring of any canary in the HTML, any href or src, or the captured logs.
- Mutant: echo the source URL with its query.
M4 The page only.
- No http(s) resource load anywhere in the HTML (src, href to resources, CSS url(), @import, @font-face) and no JavaScript.
- When document=True, the CSP is present and forbids remote loads.
- If the PR contains a server: it binds to 127.0.0.1 only; 0.0.0.0 or :: fails the test.
- Mutant: add a CDN link, or bind 0.0.0.0.
M5 All text escaped; an invalid reference renders "unavailable" with no partial values.
- Hostile input in every text field: <script>, "><img onerror>, javascript: URLs, </style>, U+2028 and U+2029, RTL overrides, NUL, and attribute-breaking quotes in SVG text.
- A DataRef with error set, a missing field or a wrong type renders exactly "unavailable", with no value of its own.
- Mutants: skip escaping one field; render the fields that were present.

B. The source-adapter PR (zeocore, written by rasa, about 04:00Z). Tests use recorded responses, plus one live smoke receipt.
M6 Allowlist.
- The adapters fetch only from the named allowlisted hosts. Any other host is refused BEFORE any connection: a transport mock asserts zero requests.
- Cover a redirect to a non-allowlisted host, userinfo or port tricks (allowed.host@evil, allowed.host.evil.tld), IP literals and lookalike hosts.
- Mutants: drop the allowlist check; follow redirects off the list.
P Polite use.
- An identifying User-Agent on every request.
- A cache: a second identical request within 60 s does not hit the network.
- The source's stated rate limit is kept.
- Documented API endpoints only, no HTML scraping.
- Mutants: remove the cache; drop the User-Agent.
F Failure is visible.
- Recorded down, HTTP 429, empty and malformed responses each give an "unavailable" card with a reason, never a stale or invented value, and never a REPLAY value shown as live.
- Mutant: fall back to the last good value.
D No personal data.
- Only ADS-B aircraft fields reach a DataRef: callsign, position, altitude and time.
- A recorded response carrying extra fields (registration owner, names, a free-text note) is reduced to the allowlisted fields.
- Mutant: pass the whole provider object through.
M1 and M3 apply to the adapters as well: no model text becomes a value; no secret, token or capability in a URL, request or log.
The terms check (free, no key, class use allowed, attribution text) is rasa's 01:00Z deliverable. The Council checks that the attribution strings in M2 match the named terms.

ADDENDUM 2026-10-22T00:28:03Z: decision record v3 (four cards). Probes for the fourth card, market_watchlist, each with a named mutant that must FAIL it, in the source-adapter PR (and the renderer PR where marked R):
K1 Label (R).
- The card shows "daily reference rate, not a live quote" and the quote time is the ECB publication DATE.
- No "live", "real time" or "now" wording on this card.
- Mutant: label the rate as live, or as fetched-at time.
K2 The date is honest.
- With a recorded weekend or holiday response (the last publication two or three days back), the card shows that publication date, never today's date.
- Mutant: stamp today's date.
K3 No invented rows.
- An unknown or unsupported currency code adds no row, and no zero.
- An empty or partial response renders the missing rows as unavailable.
- Mutant: default the rate to 0 or 1.
K4 The change is computed from DataRefs.
- The change is computed from two dated reference values that come from the source, never from prose.
- A missing previous date gives "change unavailable", not 0%.
- Exact Decimal or Fraction arithmetic, with the rounding stated.
- Mutants: 0% when the previous value is missing; float rounding drift on a recorded pair.
K5 Allowlist (M6) and polite use (P) apply.
- Only the named ECB data API host or the Frankfurter host. A redirect off the list is refused.
- A User-Agent, a cache of at least 60 s. The attribution text follows the ECB reuse terms that rasa names at 01:00Z.
K6 Stocks.
- Only if a keyless source's terms allow class use. Then: a separate allowlist entry, and a "delayed" label (never "live").
- If stocks are absent, the card says currencies only. There are no placeholder tickers.
Second-act checkpoint (class PR, carried from the PR 127 review): the class PR must carry evidence that the coding agent built the market card inside the factory (the run, its inputs and the gate result). If any part is hand-written, the text says so; SPEC line 15 and scenarios L12 must match.

ADDENDUM 2026-10-22T00:30:45Z: the Architect's ruling RULING-architect-2026-10-22-masterclass-card-labels-v1 (sha256 9dc5ee68…) REPLACES the label clauses of M2 and K1:
M2' Per VALUE, assert:
- exactly ONE provenance label: PROVIDER DATA, COMPUTED (with its inputs named on the card) or REPLAY;
- plus, unless REPLAY, exactly ONE freshness line: live, "daily reference rate, not a live quote" (with the publication day) or delayed (with the delay where given).
- REPLAY carries NO freshness line.
- Mapping to assert: replay=true gives REPLAY; the assumption estimated_arrival_from_live_position gives COMPUTED; rate_basis=daily_reference gives the daily line; delayed=true gives delayed; otherwise live.
- Test it as a table over every combination of those fields. A value with zero or two labels, or zero or two freshness lines, fails.
- Mutants:
  - "live" shown for a daily_reference value (the ruling's required mutant);
  - "live" shown for a delayed=true value;
  - a freshness line shown on REPLAY;
  - COMPUTED without its inputs named.
K1' (market_watchlist): PROVIDER DATA plus "daily reference rate, not a live quote" plus the ECB publication day. Never the "live" freshness.
