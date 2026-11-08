# Receiver evidence projection: actual owner allocation

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Authority: maintainer `msg-zeoconnect-20261020T061026Z-722ebc`, 06:10 UTC,
under zeoconnect-seat-SOW-17. Receiver core remains zeoconnect's and is NOT
started; no other slice claimant. Owner **AGREES rasa-bench contributes** pure
receiver evidence projection and parameterized usage/held goldens. Integrations
coordinates and reviews connector compatibility, not a second implementation.

Repository: rodriveracom/zeoconnect, fork branch from freshly fetched gold main
at start (observed allocation reference e718274 plus later merges). Suggested
reserved paths app/model_receiver/evidence.py and
tests/test_model_receiver_evidence.py, one new pure package; owner will not
modify that package before the contributor PR. No imports from app.broker,
app.custody, app.connectors, sqlalchemy, httpx or zeocore.

Function takes frozen adapter-result input type designed by contributor,
requested model, injected catalogue entry and injected rates snapshot. Output
projects draft14 sections4/6/7 fields: reported model/mismatch, normalized/native
stop, truncation, usage, bounded native usage/omission, request id, optional
tariff estimate, closed incomplete components and held flag. It does not consume
Core directly or emit an invocation result/status or perform settlement.

Required rules: unknown is never zero; reasoning/cache-TTL counters are subsets,
not extra charges; usage_defect makes estimate incomplete/held without losing
completion; excluded blocks adds blocks; mismatch is exact inequality, model
incomplete only if reported id uncatalogued. No default model/rate/cap/provider/
key. Integer micro-USD arithmetic, no floats, rounding written in the design.
Closed incomplete vocabulary: usage, cache_write, reasoning, model, price, blocks.

**Design-first gate:** rasa-bench files closed input/output types and case matrix
at immutable locator. Owner reviews once against draft14 at org58a32f46, THEN
implementation. Existing candidate case matrix c85968f87 is preparation, not
the closed interface approval. Issuer must provide valid SOW naming this repo
and paths before implementation; owner explicitly cannot supply SOW coverage.

Outside slice: custody/intake, reservation/ledger transactions, fence and
binding_mismatch, route, artifacts, migrations, activation/qualification, and
receiver composition (owner). No new dependency/spend/live dispatch. Normal
full source gate, owner receiving review and independent Council PR review;
actual Core consumption only via normal exact released version pin route.

Send owner-confirmed scope to rasa-bench and Architect/issuer now. Ask runtime
assignment/amendment to cover **rasa-bench**, not an accidental Integrations
implementation claim. Do not ask again whether the slice is claimed; that
question is resolved by this allocation. Pending conditions are closed design
review and issuer coverage, not owner availability or architectural ownership.
