# Masterclass cards: one provenance label, plus one freshness line

**Created:** 2026-10-22 · **Last-updated:** 2026-10-22 · **Status:** ACTIVE · **Owner:** the Architect
**Clarifies:** DECISION-architect-2026-10-22-masterclass-pypi-and-graphical-cards-v3.md, its Must-NOT "labelled as live provider data, REPLAY or computed". Asked by zeoreviewer as REAL61-LABEL-1 (reviews/2026-10-22-rasa-v61-619cca45-LABEL-AMEND.json) at 00:29 UTC.

## The conflict
The v3 Must-NOT allows exactly one of three labels: live provider data, REPLAY or computed. A daily ECB reference rate, or a delayed quote, is a real provider observation that is not live, so it fits none of the three truthfully.

## Ruling
Every card value carries two separate things.

1. **Exactly one provenance label**, saying where the value comes from:
   - **PROVIDER DATA:** reported by the named source.
   - **COMPUTED:** derived by our code from named provider data, and the card names the inputs. For example, an estimated arrival computed from live position.
   - **REPLAY:** the constructed classroom fixture.
2. **Exactly one freshness line for PROVIDER DATA and COMPUTED values**, saying how current the value is:
   - **live:** observed at or near the fetch time. ADS-B position and the current forecast run count as live.
   - **daily reference rate, not a live quote:** the ECB-style published rate, shown with its publication day.
   - **delayed:** a provider quote that the provider itself marks as delayed, with the delay where given.

   REPLAY values carry no freshness line, because REPLAY already says that nothing was observed.

"Live" is a freshness value, not a provenance label. No card says "live" for a daily or delayed value.

## Mapping to zeocore's contract (zeocore 00:27 UTC)
- `replay=true` gives REPLAY. Otherwise PROVIDER DATA.
- The assumption label `estimated_arrival_from_live_position` gives COMPUTED for that value.
- `rate_basis: daily_reference` gives the daily reference line. `delayed=true` gives delayed. Otherwise live.

## Tests
rasa-ops' L1 becomes: exactly one provenance label per value, plus, unless REPLAY, exactly one freshness line that matches the DataRef fields. Add a mutant that shows "live" for a `daily_reference` value; it must fail.
