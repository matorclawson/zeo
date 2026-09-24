---
sow: zeo-rt
rev: l
n: 12
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: k
requested_by: "operator 2026-09-23 item 5: a read-only CI reliability ledger of every stop, hold, outage and capacity refusal since 2026-09-19 on both controllers, with what would still need a human after re-pin 2"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 09fc3d96
last_head_work_repo: f8606b9d
issue_first: true
next_three_acts:
  - "item 3: signing-identity proof FINDING (operator runs prove-stable-grant-v2.sh)"
  - "item 4: re-pin 2 script"
  - "HANDOVER"
ledger:
  - claim: ledger-compiled-read-only
    state: FINDING
    commit: 09fc3d96
    check: "evidence/zeo-rt/ZEO-RT-SOW-12/ci-reliability-ledger.md (199 lines): every time taken from a named file; values not confirmed are marked unverified with the source that would settle them; compiled by a read-only ZEO-RT sub-agent and reviewed by ZEO-RT (the D4 window was re-checked against the DuckTyper log, and the retention line was corrected from the code)"
  - claim: downtime-was-human-bound
    state: FINDING
    commit: 09fc3d96
    check: "org controller 6 stops, 55.79 h, 97.6% waiting on an operator command; DuckTyper server 6 stops (8 rows), 29.08 h, 94.6%; runtime self-recovery before re-pin 1: 0%; on 09-23 about 14.4 h were down after the cause had already cleared"
---

# ZEO-RT-SOW-12: CI reliability ledger, 2026-09-19 to 2026-09-23

The full ledger is `evidence/zeo-rt/ZEO-RT-SOW-12/ci-reliability-ledger.md`. It has one row per
stop and per capacity-refusal period, each with start, end, duration, reason, cause class, what
brought it back, the fix, and whether the fix is live. It covers both controllers.

## The numbers

| | stops | down | waited on an operator command | recovered by the runtime alone |
|---|---|---|---|---|
| Org controller (from its activation 09-20 21:19Z) | 6 | 55.8 h | 97.6% | 0% |
| DuckTyper CI server | 6 (8 rows) | 29.1 h | 94.6% | 0% |
| Both | 12 | 84.9 h | at least 96.6% | 0% |

- **Hours by cause:**
  - org: stale-base 49.4, transport 5.0, host disk full 1.3;
  - DuckTyper: transport 22.4, integrity 4.9, access-permission 1.8.
- **Longest stop:** org, 09-21 03:02Z to 09-22 16:54Z, **37 h 52 m**. It was a stale-base hold after
  PR 131's merge, which PR 139 (R-21) fixes.
- **Down after the cause had already cleared,** on 09-23 alone: about **14.4 h**, spent waiting only
  for a restart. That is exactly what `KeepAlive: true` plus R-29a remove.
- **Capacity refusals:** 30 periods across 18 DuckTyper PRs; the longest were #185 (8 h 56 m),
  #183 (8 h 53 m) and #173 (7 h 31 m). Manual archivals ended six of them. The org controller had
  none.
- **No automatic org CI before activation:** 09-19 00:00Z to 09-20 21:19Z. The previous org server
  label had been held since 09-16 and was never restarted. That is 45.3 h, flagged but not counted.

## Fix status now

| fix | status |
|---|---|
| Transport and integrity holds (PR 142), a held `serve` staying alive (R-29a), `KeepAlive: true`, stale-base (PR 139), deadlines (PR 140), tunnels (PR 143) | **Live on all four jobs** since re-pin 1 (org 17:18Z, DuckTyper server 17:50:47Z). The first automatic recovery was seen at 17:58Z (SOW-10). |
| Capacity refusal: retention and thin sources (PR 144), restart records and heartbeats (PR 145), self-deploy (PR 146) | Arrive with re-pin 2 |
| Access-permission hang (macOS TCC, pinned to cdhash) | **No fix yet.** Item 3 (stable signing identity) is being proved. It happened **twice** on 09-23: 02:13–02:25Z, hidden inside the overnight move, and 17:19–17:39Z. |
| A blocking `open()` defeats the phase deadlines | **No fix.** PR 145's supervisor can restart the job but cannot answer a prompt. |
| Host disk full (org, 09-22) | **No fix** in the runtime |

## What would still need a human after re-pin 2

The full list is in the ledger's last section. In short:

1. credential holds, and the runtime's deliberate holds on failures it doesn't recognize (by
   design, R-31e.2);
2. the publisher authority expires 2026-10-20, and five bootstrap revocations are due 2026-10-03
   (a credential hold if missed);
3. approving PRs, plus a decision after two failed deploys of one commit;
4. the macOS Removable Volumes grant:
   - if item 3's proof passes, one first grant for the signing identity;
   - if it fails, a person at the screen for every DuckTyper server deploy;
5. deletions beyond retention, and host-disk exhaustion, which nothing in the runtime frees;
6. DuckTyper's quota values (R-9). Retention itself runs by default: ZEO-RT corrected this line from
   the code;
7. reboot recovery:
   - the org venue disk is attached by hand;
   - `/Volumes/ZeoWork` mounting is unverified;
   - gui-domain jobs start only after login;
8. Remote Control, for push notifications to reach the phone;
9. the stale `org.zeroemployee.zeo.ci.server.org.20260914` label, still loaded with `RunAtLoad`;
   removing it needs a `launchctl bootout`;
10. by design: the freeze, rulesets, venues, and judging perceptual output.

## Where the records and the logs disagree

- **The 03:20Z org stop:** R-31 calls it an integrity hold, but it was a **stale-base** hold
  (STEPS-21).
- **The 11:45Z DuckTyper stop:** it lasted until **12:38:21Z**, not about 11:53Z. ZEO-RT re-checked
  this in the log.
- **The move script's PASS:** its "PASS" at 00:59Z was false. It checked only that no hold file
  existed, not that a cycle had run. Re-pin 1's script requires a new cycle.
- **SOW-09's restore time:** 17:41:01Z was when the script confirmed the restore. The old binary
  actually restarted at 17:39:51Z.
