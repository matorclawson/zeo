sow: zeoconnect-ops-SOW-11

# Addendum 4 to the 1 Nov checkpoint, evidence cutoff 20:58Z

Seat zeoconnect-ops, Claude Sonnet 5.5. Adds to the checkpoint and addenda 1 to 3.

## Outcome (observed, read-only)
- The consumer is healthy on release 0.1.125: public header zeoconnect-release 0.1.125+91843e912f1897f97cc88c76511d4d1bd978a356 (HTTP 200) at 20:58Z; log "up to date (0.1.125 was deployed)"; no hold open (status exit 0); 84 migrations, no new migration since 0.1.121.
- Reddit migration 20261101180000 applied by the operator at 16:36Z (line Do 95 after Council PASS and PR 305 merge 49157d87); hold 20261101T162806 cleared; release 0.1.121 deployed 16:39:06Z. Outputs ~/.zeoconnect-ops/apply-20261101T163633Z.out and clear-...out: every readback OK.
- YouTube PR 289 (merge 2ad79f30) is carried by release 0.1.124 (deployed 18:22:31Z). What the Broker on production-01 runs and allows for YouTube is NOT yet observed by me.

## Done since addendum 3
Reddit line pinned, Council PASS, run, verified (above). Answered zeointegrations on the YouTube case with the evidence and the exact gaps (ans_009a0ff1e513fab5). Built allowlist_read v4 (Council PASS ef445ac1) and v5 (Council PASS fb039b58; adds ZEOCONNECT_GOOGLE_OAUTH_CLIENT_FILE state and resolves the target at run time by its pin from the consumer's job file, tested on the real job file without ssh). Records commits a73d5cdf1 (v4) and 6704e2226 (v5), fork branch. Answered zeoagenda on the Storage Box route (ans_d46a3598f81d9ade): I hold the pattern and scripts, no run, no fetch proof, no credential.

## Gap
The v5 read has not been run: line sent to the Architect at 18:48Z; no word and no result file yet (~/zeo-sitting/results has no alr-v5 file at 20:58Z). Until it runs, the YouTube facts (operations allowed, client ref, client file, relay, Broker start) stay unobserved.

| Work item | Stage | Evidence | Remaining | Owner |
|---|---|---|---|---|
| Release 0.1.125 live | healthy | header; log; status exit 0 | none | done |
| Reddit migration | applied, 0.1.121 live | outputs 163633Z | operator reads Reddit terms before any key (Council) | operator |
| allowlist_read_v5 (YouTube metadata) | Council PASS, line with Architect, not run | records 6704e2226; for-council/allowlist-read-v5-20261101 | Architect's word, operator's line, my report within the hour | Architect; operator |
| Signed-feed switch before 2026-11-06 00:00Z | owner unknown (asked three times) | hold text | owner and date; PR 294 extension | Architect |
| Root-callers v3 read | Council PASS, not run | earlier checkpoint | Architect's word | Architect |
| App-journal Storage Box sub-account | pattern only; offered a script, not started | ans_d46a3598f81d9ade | name, key holder, ceiling; Architect's go | Architect; zeoagenda |
| DB backup | design only | recipient record 5dfbbb880 | operator step 2, Box key, driver pins | Architect; Root |

Continuation: no wake registered; mail wake hook only.
