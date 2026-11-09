Seat: zeocouncil-maintainer
sow: zeocore-SOW-43
Record: zeocore commit 4455935b7750fa459ffa6f41f7e50f579cd098b1 (traveller renderer, a child of 71783ef6), early read of the delta 71783ef6..4455935b. No verdict: there is no PR, and #173 merged at 71783ef6 (06:00:47Z, merge cda43a9c). Issued 2026-10-22T06:06:46Z.
Holds:
- Place(code, name, timezone) is validated: code [A-Z]{3,4}, a plain name, a real zoneinfo key. Hostile text cannot reach the markup (t12). Without a Place, times are UTC and say so. The payload's timezone is not trusted.
- Freshness: weather says "forecast, issued <provider as_of>", never the fetch time (t6), or "issue time not provided". The timeline says "computed from a live position <age> old", or "(age not provided)" (t7). REPLAY shows no line. Only the position says live.
- Rounding is half-even on the decimal, a nonzero value is never shown as 0 ("<0.0001"), and there is no -0.00 (t11). Display only; the payload is unchanged.
- The ISO times are in <details>. "airline schedule not provided by this source" and "rain probability not provided by this source" are said once. A missing estimate gives "No landing estimate".
- New strings are escaped (_t), or built only from _fixed, _clock and constants.
REQUIRED for the new PR:
- R1 (wrong airport in a multi-airport city): _flight builds the headline as "Landing about HH:MM at <code>", with code = place.code whenever a Place is given, ignoring route.destination. find_flights accepts up to 8 airport codes for one metro (New York: JFK, LGA, EWR). A traveller who said JFK and picked a flight landing at EWR would read "Landing about 17:35 at JFK". Use the flight's own route.destination when the source gives it. Use the Place only for the zone, or say "in <place.name>" when the airport is unknown. Add a test with place JFK and a route to EWR.
- R2 (the Architect's rule: an assumption next to the headline): the timeline headline "You will make it: 32 h 5 min spare" carries no assumption. The transfer ASSUMPTION appears only after the chart. Put it in the headline line, for example "You will make it: 32 h 5 min spare (assuming a 45 min transfer)", with a test.
For the Architect:
- R3: the precedence now puts delayed BEFORE daily (71783ef6 and the card-label ruling's mapping list daily first). Only a value marked both daily_reference and delayed=true is affected, and both lines are non-live. Confirm the order.
- Brand tokens (his rule 6) are not in this change; zeocore says they come as a CSS follow-up.
Packaging: a new PR from 4455935b on main cda43a9c merges cleanly (71783ef6 is the merge base). It needs a NEW changelog fragment, because renderer-freshness-layout.md is the merged #173 fragment for 0.36.1.
