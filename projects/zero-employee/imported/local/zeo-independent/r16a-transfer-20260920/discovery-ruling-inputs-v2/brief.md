# Self-contained response to elder5754268662

## What is proved, and what remains UNKNOWN

Qualified controller source at6f26535b (binary54800dd4) compares TWO FRESH observations in one discovery pass: main ref SHA fetched at server_lifecycle.go:213, then each PR fetched at223. It does not compare an old persisted candidate record with a fresh record. At230-231 it returns a global error for invalid head SHA OR PR base SHA differing from that target. Caller191-194 returns before processing any candidate at199-204. Main is appended only at242, after all PRs. Therefore one qualifying stale PR can abort all discovery; this property is directly proved by the code below.

The exact App response bytes and offending PR number from the failed pass are NOT RETAINED. The runtime persisted only the reason in held.json; no candidate report was written because it returned before206. Consequently PR131 as the specific live offender is an inference from the independent observations below, not a claim to have recovered the App's exact observations. No replay or new Keychain access performed to manufacture them.

Independent retained contributor GETs: current main6f26535b63460b25665f5b4ea17f1dcd72e05b35; PR131 head8305fd3cd3a5dfa47e7385b75e4c9531bc43f132 and base df65a6c714497e45f1b7b7ed8f25824173de0caa; PR132 head58d06c7aed009c90b3fdf3458827a10d5e42e2a1 and base6f26535b. Full records below. Both PRs pass author/prefix/state/repository filters; admitted publisher allows profrod-principal and principal/. Independent repeated September21 reads agreed (prior packet). This isolates the base mismatch in the independent observation, not a logged App comparison.

## Precise proposed predicate, not implemented

For each otherwise admitted PR, retain id/head/base/target and a row-local reason. If head invalid or base!=target: append BLOCKED(reason=source_observation_changed or stale_base) row, do not dispatch or attest that PR, continue the loop. Stable candidates retain all existing dispatch/publication validation; main remains a candidate. Transport/auth failures still fail closed. Explicit --pull request validates its requested PR directly or selects from a discovery result without allowing an unrelated blocked row to abort selection. Directly requesting a stale PR still refuses. Regression cases: stale131+stable132+main; stale target request; invalid SHA; target advances between observations; transport401; source changes at effect boundary. This is SOW02 proposal, not a deployed correction.

For immediate recovery the elder's proposed owner reconciliation of PR131 is distinct: operator updates its branch onto main or closes it; Codex does neither. After current observations stabilize, only the supported lifecycle retry clears its retained hold, then operator restarts it. No blind restart under unchanged conditions.

## Worker stderr instruction completed

worker.stderr is ZERO BYTES (included, SHA256e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855). No diskutil stderr/output around21:30:39Z survives there. external_storage.go:111-117 sets10s timeout, calls cmd.Output(), then discards path, wrapped error and captured result, returning only ci.storage_identity_unavailable on command error or oversized stdout. Exact volume, underlying error and whether timeout occurred are UNKNOWN. Malformed XML would instead return ci.storage_volume_mismatch at119-121; previous generic speculation about malformed output is narrowed accordingly.

Proposed SOW02 diagnostic finding beside C1: retain volume path, bounded diagnostic stderr/exit cause and wrapped timeout/error when identity observation fails; no credentials. This is not diagnosed as a capacity problem.

Per elder, operator may now independently bootout parked v2 and resume v3 via kickstart after these reads; neither performed by Codex. Subsequent readiness must be regenerated. Controller-discovery change still awaits ruling on these code bytes. All source and compared independent observation records needed for that decision are embedded here; no link to private prior evidence is required.
