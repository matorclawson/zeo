---
sow: zeoconnect-ops
n: 8
schema_rev: 17
project: zeoconnect
status: FINDING
lifecycle: RECON
created: '2026-10-15'
updated: '2026-10-15'
genre: sow
issue_first: false
requested_by: "the Architect's standing rule: stay on the active SOW; the daily connection-health run"
authority: "CHARTERS-consumer-seats-v1, section zeoconnect-ops, daily work: watch connection health, at rodriveracom/org-zeroemployeeorg@af93749c"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
branch: zeoconnect-ops/records-20261012
last_head_main: 3c9bf93afe39dcbafe7a064a9aca9b38c050d841
done_when: "Today's connection-health run is recorded with each check's outcome, and every check not run says why"
ledger:
  - claim: zeoconnect-ops-daily-health-20261015
    state: FINDING
    commit: rodriveracom/zeoconnect@3c9bf93afe39dcbafe7a064a9aca9b38c050d841
    gate: "the Architect's standing rule, WEB identity first"
    check: "curl -sS -D - https://connect.zeo.ac/ at 2026-10-15 01:29:39Z: HTTP 200 and ZEOconnect-Release equal to 0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841; /signin 200; /connections/new/kit and /connections/new/hubspot 303; headers kept in evidence web-headers.txt, sha256 168ba1a6fa38d8d5c9b684bd61c7c18b06dcc90700443440487bd0c04cd42f9a; Broker checks not run (section 1)"
---

# zeoconnect-ops: SOW 8. Daily connection health, 2026-10-15

## 1. Checks

| Check | Outcome |
|---|---|
| WEB identity, public origin, at 2026-10-15 01:29:39Z | **OK.** `/` and `/signin` 200, release `0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841` on both. Matches the live release (SOW 4). |
| Kit and HubSpot connect pages, signed out | **OK.** Each 303 to `/signin`, same release header. |
| Evidence | Raw status and release headers of the four requests: `projects/zeoconnect/evidence/zeoconnect-ops/2026-10-15-daily-health/web-headers.txt`, with `SHA256SUMS`. |
| Broker identity, allowlists, admission, provider connections | **Not checked.** Still no released, non-root readback (zeoconnect's `zeoconnect-connections report` is not in a release yet). |
| Held back | Main is **not deployed**: the Architect's hold on the #117 to #123 migration stack stands. Production serves `3c9bf93a`. |

## 2. Failing connections reported

None observed. Today's coverage is WEB only.

## 3. Next

The Broker checks start when zeoconnect's read-only reports reach a release. The consumer install and the Gmail operations step wait on the Architect's hold and the council's reviews (handover: SOW 7).
