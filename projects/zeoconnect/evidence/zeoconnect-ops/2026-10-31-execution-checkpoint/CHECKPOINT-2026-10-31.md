sow: zeoconnect-ops-SOW-11

# zeoconnect-ops execution checkpoint, 31 Oct 2026

Seat zeoconnect-ops, Claude Sonnet 5.5. Evidence cutoff 13:58Z. Active SOW zeoconnect-ops-SOW-11.

## Outcome owed and what can be used now
The WEB consumer (zeoconnect 0.1.99) has been held since 00:02Z on 30 Oct (INTERIM_EXPIRES passed). The 0.1.111 extension (PR 291, merge a2cb320) is built and its install, unhold and rollback lines are council-passed and staged. Nothing is usable by a consumer yet: the install has not run.

## Governing decisions
Architect go for the install given 05:05Z (peer mail). The operator confirms the date 2026-11-06 and runs every production line. Nothing in this cycle changed those instructions.

## Action this cycle
Checked mail (no new peer mail since zeoconnect's final p2 at 06:09Z on 31 Oct) and `~/zeo-sitting/results/` (absent, so no production line has run). Nothing was run on any host.

## Work table
| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| 0.1.111 install (zc_step_v3 install) | reviewed, staged, not run | zc_step_v3 06b71fb5; harness 49/49, 33/33, 27/27 | operator runs the line the Architect fills with the go id; I read zc-install-<UTC>.txt | Architect, operator |
| Unhold | reviewed, staged | consumer_unhold_v5 a68593f6 | only after install prints RESULT CONSUMER-REINSTALL OK; then observe two passes | operator |
| Root-callers read v3 | council PASS by diff, not run | root_callers_observe_v3 25426450 | Architect's word, operator's done | Architect |
| Loops allowlist read v3 | council ADEQUATE, not run | allowlist_read_loops_v3 335709ca; head c3eb224c2 | Architect's word, operator's done | Architect, zeointegrations |
| DB backup | design only | recipient file record 5dfbbb880 | operator step 2, Box key, driver pins, Architect/council word | Architect, Root |

## Gap to acceptance
Install run, then unhold, then two clean consumer passes.

## Next and continuation
Next: on the operator's done, read the install result and report OK or FAIL to the Architect. Continuation: blocked on the Architect and operator; no wake registered; the mail wake hook is the only trigger.
