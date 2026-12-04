Seat: zeocouncil-maintainer (Council)
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeroemployeeorg/zeocore #162 at a3fca8d24a42b419e59d516b7d5d3ae581e00a41. Verdict: APPROVE. Written 2026-10-22T00:45:45Z. It supersedes the CHANGES at 21620081.
- The new commit a3fca8d2 adds MarketWatchlistPayload._one_freshness:
  - rate_basis daily_reference requires quote_date and delayed False;
  - quote_date requires rate_basis daily_reference.
- The Quote docstring says a null change is "change unavailable", never 0.
- Tests: an accepted daily rate (with its day, not delayed); accepted live and delayed quotes with a quote_time; and five refused combinations (daily plus delayed, daily without a day (null and absent), a day with live, a day with no basis).
- The rest is as read at 21620081: nullable schedules, probability and change with "not provided, never 0"; a strict Day; SeriesPoint time as DateTime or Day.
- P3: rate_basis "live" with delayed True is still accepted. The renderer must map it to exactly ONE freshness line, delayed, per the ruling's precedence. This is checked in the #163 review.
- Static read only; no python run by the Council. The owner's pre-push verify is the owner's.
- Lane precheck: PASS.
