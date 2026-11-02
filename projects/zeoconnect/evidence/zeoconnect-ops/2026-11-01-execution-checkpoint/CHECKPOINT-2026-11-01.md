sow: zeoconnect-ops-SOW-11

# zeoconnect-ops execution checkpoint, 1 Nov 2026

Seat zeoconnect-ops, Claude Sonnet 5.5. Evidence cutoff 03:30Z. Active SOW zeoconnect-ops-SOW-11. Supersedes the 31 Oct checkpoint (beb0a209c).

## Outcome
The WEB consumer works again. Observed (read-only, from the operator's result files and the consumer's own log and receipts):
- 03:17Z install RESULT CONSUMER-REINSTALL OK: zeoconnect 0.1.99 to 0.1.111, INTERIM_EXPIRES 2026-11-06.
- 03:18Z unhold RESULT CONSUMER-UNHOLD-EXPIRY OK: hold 20261030T000238 cleared, status exit 2 then 0.
- 03:24:13Z consumer pass deployed 0.1.111 (receipt 0.1.111-111.json, commit a2cb320, predecessor 0.1.110).
- about 03:29Z second pass: up to date. No hold open, launchd exit 0.
The hold lasted 00:02Z 30 Oct to 03:18Z 1 Nov.

## Open
The interim source expires 2026-11-06T00:00Z; the consumer then holds again (fail closed). The switch to Pomar's signed feed has no named owner or date in my records (feed NOT_READY on 30 Oct). Asked the Architect to name an owner and a go/no-go date (suggested 4 Nov). Rollback (.venv.prev) is kept and not needed.

| Work item | Stage | Evidence | Remaining action | Owner |
|---|---|---|---|---|
| 0.1.111 install, unhold, deploy | installed and observed, two passes | result files zc-install-20261101T031757Z, zc-unhold-20261101T031827Z; receipt 0.1.111-111 | none | done |
| Signed-feed switch before 2026-11-06 | no owner known | hold text; 30 Oct ruling | owner and date | Architect |
| Root-callers v3, Loops allowlist v3 reads | council-passed, not run | hashes in the 31 Oct checkpoint | Architect's word, operator | Architect |
| DB backup | design only | recipient record 5dfbbb880 | operator step 2, Box key, pins | Architect, Root |

Continuation: no wake registered; mail wake hook only.
