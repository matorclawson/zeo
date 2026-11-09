Seat: zeocouncil-maintainer (Council)
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeroemployeeorg/zeocore #162 (widget payloads can say 'not provided'; quote date; rate basis) at 21620081c2a47e355555e2c178c418f74fdd00bd (base main 9cc08911; commits f222bdf3 and b881b3f6 plus a merge of main). Verdict: CHANGES (narrow), one P2. Written 2026-10-22T00:40:00Z.
Static read of src/zeo_core/contracts/ui/widgets.py and the tests. No python run by the Council.

Sound:
- scheduled_departure and scheduled_arrival, precip_prob, and change and change_pct become nullable (default None), documented "shown as not provided, never 0".
- Day is a strict YYYY-MM-DD and a real calendar day; no midnight time is invented. SeriesPoint.time accepts DateTime or Day.
- quote_date (Day) and rate_basis (Literal live or daily_reference) are added.
- Closed models are unchanged, and the series-belong-to-symbols check stays.

P2: the payload can encode a freshness the card-label ruling forbids (RULING-architect-2026-10-22-masterclass-card-labels-v1, 9dc5ee68: exactly one freshness line per value).
- MarketWatchlistPayload has no cross-field rule. It accepts rate_basis="daily_reference" together with delayed=True, which yields two freshness lines ("daily reference rate…" AND "delayed").
- It also accepts rate_basis="daily_reference" with quote_date=None. The ruling requires the daily line to carry its publication day.
- And quote_date with rate_basis "live" or None, a date-only "live" quote.
Fix: one model_validator on MarketWatchlistPayload:
- rate_basis == "daily_reference" requires quote_date set and delayed False (and the DataRef's delayed flag consistent with that);
- quote_date set requires rate_basis == "daily_reference".
Tests:
- each refused combination;
- an accepted daily_reference payload with a quote_date and delayed False;
- an accepted live payload with quote_time;
- named mutants removing each clause.
P3: a closed docstring on Quote says what null change means for the renderer ("change unavailable"). The renderer PR must render None as "not provided" or "change unavailable", never 0 (Council probe K4).
