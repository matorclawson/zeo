---
sow: zeoconnect-ops
n: 1
schema_rev: 17
project: zeoconnect
status: FINDING
lifecycle: RECON
created: '2026-10-12'
updated: '2026-10-12'
genre: sow
issue_first: false
requested_by: "the Architect's ruling ans_d60024fec55d273b, item 1: record the go-live run's deploy of 9464aa57 as zeoconnect-ops' first deploy receipt, retroactively, with the operator's run as the actor"
authority: "CHARTERS-consumer-seats-v1, section zeoconnect-ops, at rodriveracom/org-zeroemployeeorg@af93749c (v2 leaves this section unchanged)"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
branch: zeoconnect-ops/records-20261012
last_head_main: 9464aa579fbb55eb3761c3e1e3b9c9f97aa38ca0
done_when: "The WEB deploy of 0.1.0a1+9464aa57 has a dated record whose readback matches the release"
ledger:
  - claim: zeoconnect-ops-web-9464aa57-deploy-recorded
    state: FINDING
    commit: rodriveracom/zeoconnect@9464aa579fbb55eb3761c3e1e3b9c9f97aa38ca0
    gate: "the charter's gate: the live readback matches the release"
    check: "curl -sS -D - https://connect.zeo.ac/ at 2026-10-12 13:11:36Z and 13:17:01Z: HTTP 200 and ZEOconnect-Release equal to 0.1.0a1+9464aa579fbb55eb3761c3e1e3b9c9f97aa38ca0 (section 2)"
---

# zeoconnect-ops: SOW 1. WEB 0.1.0a1+9464aa57, its deploy recorded retroactively

## 1. The deploy

- **Release:** `0.1.0a1+9464aa579fbb55eb3761c3e1e3b9c9f97aa38ca0`, the merge of rodriveracom/zeoconnect PR 86 on main (2026-10-12 12:29:08Z).
- **Actor:** the operator's go-live run, at about 12:45 UTC. It used zeoconnect's `broker_golive.sh`, which switched to release `0.1.0a1-9464aa579fbb` (the Architect, `ans_d60024fec55d273b`).
- Neither this seat nor the reviewed WEB consumer (zeoconnect PR 83 and 84) deployed it. The consumer isn't installed yet (section 3).

## 2. The charter's five steps

| Step | Outcome |
|---|---|
| 1. Verify hash and signature | **Not done by this seat.** No signed release exists. The interim source is a hash check that expires 2026-10-26, and this seat holds no record of what the go-live run checked. |
| 2. Deploy | By the actor in section 1, outside the WEB consumer. |
| 3. Readback, WEB | Public origin, front page. At 2026-10-12 13:11:36Z: HTTP 200, `ZEOconnect-Release: 0.1.0a1+9464aa579fbb55eb3761c3e1e3b9c9f97aa38ca0`, cache status DYNAMIC. The same at 13:17:01Z. **Matches the release.** |
| 3. Readback, Broker | **Not read back.** There's no released command that reads it without root. zeoconnect accepted a Broker readback `--json` for 2026-10-13 (`ans_058448c7f3ec353c`). |
| 4. Rollback | Not needed: the WEB readback matches. |
| 5. Record | This record. |

**Outcome:** DEPLOYED. The WEB readback matches the release. The Broker readback is an open gap.

## 3. Open items this record doesn't close

- **Consumer install:** held by the Architect (`ans_6b9de70e2409abf9`) until zeoconnect fixes the consumer's readback. At 9464aa57, `app/consumer/engine.py` `_settle` counts a running Broker as a failed readback, so every deploy would roll back. Reported in `msg-zeoconnect-ops-zeoconnect-ops-broker-stopped-defect-20261012`.
- **Root steps of the install:** the session's safety check blocked them. The operator's one-time approval was asked for through the Architect (`msg-zeoconnect-ops-zeoconnect-ops-root-step-blocked-20261012`).
