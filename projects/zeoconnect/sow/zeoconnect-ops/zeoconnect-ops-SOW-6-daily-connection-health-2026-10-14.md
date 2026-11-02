---
sow: zeoconnect-ops
n: 6
schema_rev: 17
project: zeoconnect
status: FINDING
lifecycle: RECON
created: '2026-10-14'
updated: '2026-10-14'
genre: sow
issue_first: false
requested_by: "the Architect's rule of 2026-10-13: stay on the active SOW; the daily connection-health run"
authority: "CHARTERS-consumer-seats-v1, section zeoconnect-ops, daily work: watch connection health, at rodriveracom/org-zeroemployeeorg@af93749c"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
branch: zeoconnect-ops/records-20261012
last_head_main: 3c9bf93afe39dcbafe7a064a9aca9b38c050d841
done_when: "Today's connection-health run is recorded with each check's outcome, and every check not run says why"
ledger:
  - claim: zeoconnect-ops-daily-health-20261014
    state: FINDING
    commit: rodriveracom/zeoconnect@3c9bf93afe39dcbafe7a064a9aca9b38c050d841
    gate: "the Architect's standing rule, WEB identity first"
    check: "curl -sS -D - https://connect.zeo.ac/ at 2026-10-14 11:58:15Z: HTTP 200 and ZEOconnect-Release equal to 0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841; /signin 200; /connections/new/kit and /connections/new/hubspot 303; headers kept in evidence web-headers.txt, sha256 ba7c72a688ce813331a9f7c448c27a0c425102d5f72f2539c3a3105405731157; Broker checks not run (section 1)"
---

# zeoconnect-ops: SOW 6. Daily connection health, 2026-10-14

## 1. Checks

| Check | Outcome |
|---|---|
| WEB identity, public origin, at 2026-10-14 11:58:15Z | **OK.** `/` and `/signin` 200, release `0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841` on both. Matches the live release (SOW 4). |
| Kit and HubSpot connect pages, signed out | **OK.** Each 303 to `/signin`, same release header. |
| Evidence | The raw status and release headers of all four requests are kept in `projects/zeoconnect/evidence/zeoconnect-ops/2026-10-14-daily-health/web-headers.txt`, with `SHA256SUMS`. |
| Broker identity, allowlists, admission, provider connections | **Not checked.** There's still no released, non-root readback (zeoconnect's `zeoconnect-connections report` is promised and not yet in a release). |
| Release held back | Main (9018be6 and later) is **not deployed**: the Architect's hold on the #117 to #123 migration stack stands (no migration applied, no deploy, no Google OAuth client). Production serves `3c9bf93a`. |

## 2. Failing connections reported

None observed. Today's coverage is WEB only.

## 3. Next

The Broker checks start when zeoconnect's read-only reports reach a release. The consumer install and the Gmail operations step wait on the Architect's hold and the council's reviews.
