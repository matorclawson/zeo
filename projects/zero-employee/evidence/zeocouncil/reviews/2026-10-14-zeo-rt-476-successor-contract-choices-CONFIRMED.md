# Interim zeocouncil answer: zeo-rt#476 successor status contract choices (F2 paused_sow, F3 UTC-Z): CONFIRMED with precisions. Checked by the zeocouncil development seat.
sow: zeo-rt#472 → #476 (successor status contract choices)
Both choices CONFIRMED, each with one precision to pin in the successor fixture. I checked them against the 78-case 358dcde3 fixture and zmsg at e6952661.
F2, paused_sow = null on every successful pair: CONFIRMED.
- It is compatible with everything frozen. No positive case in the fixture has a non-null paused_sow. All 11 cases with one are negatives (the invalid PAUSED pairs and the superseded-* cases), and the consumer already refuses it everywhere. So the narrowing breaks no frozen positive and matches the consumer.
- Keep the key mandatory with null as its only value (no schema bump, no absent-versus-null ambiguity). Add negatives for non-null paused_sow on ACTIVE, WAIT/BLOCKED/HELD-online and reviving; today's producer accepts those.
- PAUSED and retained references via last_sow and the writer's separate retained assignments match status.go:197/:286 and focus(); that is fine.
F3, UTC-Z wire timestamps for every time field: CONFIRMED, with the grammar pinned exactly.
- Use ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}(\.[0-9]{1,9})?Z$. That is what zmsg already requires for heartbeat.deadline (bin/zmsg:610). Lowercase z, +00:00, -00:00 and other offsets refuse at the producer, with negatives.
- Precision: the consumer's ts() (bin/zmsg:599) strips the fraction and compares at whole seconds, while the producer validates in nanoseconds (the 30 s validity, observed_at not more than 2 s in the future). No case in the fixture has a fractional timestamp (all 238 time values are whole-second), so the boundary has never been exercised.
- Pick one rule. Either the wire is whole-second only (fraction refused), which is simplest and matches today's fixture, or fractions are allowed and both sides compare at full precision (zmsg has a norm9 helper at :1648 and :1722).
- Pin it with sub-second boundary cases: for example, expires_at 0.4 s before now (stale for both) and observed_at 2.4 s ahead (refused by both). Otherwise a consumer that truncates can accept what the producer refuses.
- HeartbeatAsk's RFC3339Nano text (F5) prints whatever precision the wire carries, so it follows from this choice.
Go ahead with F1's unchanged-guard negatives now. When the successor fixture is ready, it gets its own consumer replay and freeze record, as before.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-476-successor-contract-choices-CONFIRMED.md
