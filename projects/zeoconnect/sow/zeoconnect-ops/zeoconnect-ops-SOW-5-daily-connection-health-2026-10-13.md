---
sow: zeoconnect-ops
n: 5
schema_rev: 17
project: zeoconnect
status: FINDING
lifecycle: RECON
created: '2026-10-13'
updated: '2026-10-13'
genre: sow
issue_first: false
requested_by: "the Architect, ACTIVE SOW prompt of 2026-10-13: resume the active SOW (daily connection health)"
authority: "CHARTERS-consumer-seats-v1, section zeoconnect-ops, daily work: watch connection health, at rodriveracom/org-zeroemployeeorg@af93749c"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
branch: zeoconnect-ops/records-20261012
last_head_main: 3c9bf93afe39dcbafe7a064a9aca9b38c050d841
done_when: "Today's connection-health run is recorded with each check's outcome, and every check not run says why"
ledger:
  - claim: zeoconnect-ops-daily-health-20261013
    state: FINDING
    commit: rodriveracom/zeoconnect@3c9bf93afe39dcbafe7a064a9aca9b38c050d841
    gate: "the Architect's ACTIVE SOW prompt, WEB identity first"
    check: "curl -sS -D - https://connect.zeo.ac/ at 2026-10-13 08:42:32Z: HTTP 200 and ZEOconnect-Release equal to 0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841; /signin 200; /connections/new/kit and /connections/new/hubspot 303; Broker checks not run (section 1)"
---

# zeoconnect-ops: SOW 5. Daily connection health, 2026-10-13

## 1. Checks

| Check | Outcome |
|---|---|
| WEB identity, public origin, at 2026-10-13 08:42:32Z | **OK.** `/` 200 and `/signin` 200. Release `0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841` on both. Matches the live release (SOW 4). |
| Kit and HubSpot connect pages, signed out | **OK.** `/connections/new/kit` and `/connections/new/hubspot` each 303 to `/signin`, with the same release header. |
| Broker identity | **Not checked.** There's still no released, non-root readback. The host read was refused by this seat's safety check (Production Reads). |
| Broker allowlists against the ruling | **Not checked**, for the same reason. |
| Admission state | **Not checked.** There's no released status command. It was ON as the standing state at the last record (SOW 4). |
| Provider connections' health | **Not checked.** There's no released readback. |

## 2. Failing connections reported

None observed. Today's coverage is WEB only.

## 3. Next

The Broker checks start once zeoconnect ships its Broker readback `--json`. The consumer install (SOW 6) waits on #99 merging.
