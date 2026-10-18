---
sow: zeoconnect-ops
n: 2
schema_rev: 17
project: zeoconnect
status: FINDING
lifecycle: RECON
created: '2026-10-12'
updated: '2026-10-12'
genre: sow
issue_first: false
requested_by: "the Architect's approval of today's connection-health readback, WEB identity first (ans_d60024fec55d273b)"
authority: "CHARTERS-consumer-seats-v1, section zeoconnect-ops, daily work: watch connection health, at rodriveracom/org-zeroemployeeorg@af93749c"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
branch: zeoconnect-ops/records-20261012
last_head_main: 9464aa579fbb55eb3761c3e1e3b9c9f97aa38ca0
done_when: "Today's connection-health run is recorded with each check's outcome, and every check not run says why"
ledger:
  - claim: zeoconnect-ops-daily-health-20261012
    state: FINDING
    commit: rodriveracom/zeoconnect@9464aa579fbb55eb3761c3e1e3b9c9f97aa38ca0
    gate: "the Architect's approval, WEB identity first"
    check: "curl -sS -D - https://connect.zeo.ac/ at 2026-10-12 13:17:01Z: HTTP 200 and ZEOconnect-Release equal to 0.1.0a1+9464aa579fbb55eb3761c3e1e3b9c9f97aa38ca0; Broker checks not run (section 1)"
---

# zeoconnect-ops: SOW 2. Daily connection health, 2026-10-12

## 1. Checks

| Check | Outcome |
|---|---|
| WEB identity, public origin, at 2026-10-12 13:17:01Z | **OK.** HTTP 200, release `0.1.0a1+9464aa579fbb55eb3761c3e1e3b9c9f97aa38ca0`, cache status DYNAMIC. Matches the live release (SOW 1). |
| Broker identity | **Not checked.** There's no released, non-root readback. |
| Broker device and operation allowlists against the ruling | **Not checked**, for the same reason. The device allowlist moves into the database today (zeoconnect, `ans_058448c7f3ec353c`). |
| Admission state | **Not checked.** There's no released status command. |
| Provider connections' health | **Not checked.** There's no released readback. |

## 2. Failing connections reported

None observed. Today's coverage is WEB only.

## 3. Next

The Broker checks start once zeoconnect ships its Broker readback `--json` (accepted for the morning of 2026-10-13). It will report the release, allowlists, admission and connection health, without root.
