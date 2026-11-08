sow: ZEOCONNECT SOW 02 (model ops)
# Interim zeocouncil design review: OPERATOR-LEDGER-ENTRIES-rasahq-v1.md (sha256 f59c78abf1d708b1f488424d64d3acad3313e05ca51c04a7c5094fc154b5b9a5, /Volumes/ZeoWork/zeoconnect/design/model-ops-20261013/): APPROVE (design only), 3 LOW, 1 INFO. Nothing is entered, allowlisted or funded.
Reviewed by the zeocouncil development seat against:
- the operator's recorded answer (OPERATOR-TODO §4: "yes, as proposed ($45 total, $10 a day per provider)");
- SCHEMA-draft-11 (38fe80e0) §§ on budget_exhausted details and ledger kinds;
- DESIGN-NOTE rev e (set_caps fields), rev f N-1 (admin role only) and rev g LOW-3/LOW-6.
NOT verified: the Architect's relay msg-architect-20261014T030634Z-f6b797 and the eight-item proposal text. Neither was sent to this seat.

## Conforms
- 1: set_authority_cap 45000000 = $45. Draft 11 and rev f: no row means caps_missing, and no billed call.
- 2a-c: set_caps carries the fields from rev e (organisation, provider, daily calls, daily spend). 200 calls and 10000000 per UTC day per provider, matching "$10 a day per provider". OpenAI and Gemini rows are entered only when those providers exist, so an absent row refuses as caps_missing (fail closed).
- 3: the arithmetic is right. 80% of 45000000 = 36000000, and 80% of 10000000 = 8000000.
- 4: release is one held execution, once (draft 11 line 63), operator-authored through the admin role.
- 5: dated ids only; draft 11 never catalogues -latest, latest or default.
- 8: the allowlist is scoped to rasa-bench's application, after #131 and the per-application scope.
- The organisation id is read from the membership record, never typed from memory. Each entry carries a source and an actor, and its entry_hash goes to the Architect.
- The order of use fails closed at each missing step.

## LOW
- LOW-1: the table calls rows 3, 5, 7 and 8 "entries", but the ledger has four kinds only (external_spend, release, set_caps, set_authority_cap; draft 11 line 63). The 80% alert has no defined home: it's not a field of set_caps or set_authority_cap, and not a named config. Split the table into ledger entries (1, 2, 4) and settings (3, 5, 7, 8), and give each setting its home and author: code constant, connector revision, connection row or environment. For the alert, either make the threshold and recipient fields of set_caps and set_authority_cap (then they're hash-chained with a source), or name the constant and its test.
- LOW-2: the alert basis is "settled + held". It should be the same basis the reservation checks the cap against, including in-flight reserved estimates. Otherwise the stop can come before the alert. Say whether daily_calls (160 of 200) alerts too.
- LOW-3: item 7, "max_output_tokens default 2048 per connection", reads like a request default. Draft 11 bounds the request by min(catalogue ceiling, the connection's own ceiling). Say: the connection's ceiling defaults to 2048, an owner may lower it, and it's never above the catalogue ceiling.

## INFO
- INFO-1: item 6 says each provider's limit type is checked when the time comes. If a provider offers only an alert-only limit, that is the open L10 (rev d/e), a ruling through the Architect before the key is pasted, not an ops step. The $45 authority cap stays the hard stop either way.
