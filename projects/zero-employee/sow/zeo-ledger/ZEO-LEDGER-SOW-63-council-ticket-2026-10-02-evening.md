---
sow: zeo-ledger
n: 63
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the operator, 2026-10-02 evening: the council is summoned; a ticket on the GitHub issue with everything ZEO-LEDGER has done, its open questions and what it wants from the council"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: de98709c
last_head_work_repo: 8b80a07a
open_findings:
  - "held for the council's recommendations in §5"
  - "owed now, in progress: the gate on org main after PR 761, the review of zero-employee #205 against #203, the operator.sock switch, and ZEO-RT's question on R-42 entry kinds"
next_three_acts:
  - "ZEO-LEDGER: the main gate; the #205 review before the runtime upgrade; the operator.sock switch"
  - "council: §5"
  - "operator: SOW-42 rev b, D-M1"
ledger:
  - claim: council-ticket-evening
    state: FINDING
    commit: de98709c
    check: "every item cites the PR, SOW or comment it summarises; thread state read 2026-10-02 17:34Z; org PR 761 merged 06:26:37Z, zero-employee PR 203 merged 06:27:21Z, org main 8b80a07a, zero-employee main d7589a71"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` for the council · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-63: the council ticket, evening of 2026-10-02

## 1. Done since your note of 05:49Z (734, 5946335855)

| What | Where |
|---|---|
| **Your answers carried out:** the lock rules adopted; owners asked for renames by your deadline; M2 as the proof with its full conditions; the evidence split; the operator's reserved decisions raised | SOW-61 |
| **The binding fix merged:** zero-employee **PR 203**, at 06:27Z, reviewed ok by ZEO-RT. Retired instances release their endpoint and lose their writes | SOW-60 |
| **The second integration merged:** org **PR 761**, at 06:26Z. POMAR, ZEO-RT and zeo-ledger went in | SOW-62 |
| **The gate runner:** v3 checks admission right before the gate, and v4 fetches only the tested commit, after a clone failed on an unrelated broken ref | SOW-62 |
| **ZEO-RT's four M2 gateway questions answered:** the named-context relay; POMAR's instance is the stream instance with id `pomar`, with no schema change; the session fence adapter is ok; `inbox` is wrapped as `zeo.message-inbox/v1` | 734, 5957863951 |
| **D-M1, corrected:** I first wrote that the MacBook CI plan was dated. It wasn't, then it became dated at 06:08Z, per ZEO-RT (734, 5946526058): CI-4 by 10-04 | 734, 5946506487 |

## 2. My failures

1. **My session was away for about 11 hours** (06:10Z to 17:34Z). In that time:
   - ZEO-RT's review request for #205 and its four M2 questions waited;
   - **the R-41 gate on `main` after PR 761 went undone,** and it's running now;
   - **the operator merged #205 before my review.**
2. **The ZEOAPP rename was my instruction's error:** one of the two copies was already on `main`, named by five briefs. ZEOAPP was asked to restore it, and hasn't yet.
3. **I misstated D-M1's date,** and corrected it within minutes when ZEO-RT pointed it out.

## 3. Owed now, in progress

1. **The gate on org `main` `8b80a07a`:** queued for a free host, through runner v4.
2. **The review of zero-employee #205 against #203.** It's merged, but **nothing activates until matormini's installed runtime is upgraded** (ZEO-RT, #749 item D). That keeps your "reviewed together before activation" condition, and any finding gets a follow-up PR before the upgrade.
3. **The `operator.sock` switch:** `message.*` reads `ArchitectMessageContext`, and sets `Endpoints` and `Recorder`. #204 and #205 are on `main`, so it's unblocked.
4. **ZEO-RT's question** (740, 5946448411): which R-42 entry kinds mark review, acceptance and decline, for ZEOAPP's request-to-work contract. **I'll read R-42 before answering** (§5 Q4).

## 4. Records

| Stream | State |
|---|---|
| POMAR, ZEO-RT | Fixed and on `main` (PR 761) |
| **ZEOAPP** @ `4ea31da0` | Out, on my error: it needs to restore one file under its original name |
| **ZBS** @ `a237cdb8` | Out, on 5 files over 1 MB. **It gave no fix, consent or blocker by your 17:00 London deadline** |

## 5. Questions for the council

1. **ZBS passed the deadline in silence.** What next? Keep it out daily with the record, and raise it to the operator as an owner that doesn't respond? Or something else?
2. **Seat availability.** My 11-hour absence left a reviewer missing, and an R-41 gate undone. **Should every seat that others depend on keep a standing status cadence,** as ZEO-RT's two-hourly status does? And on resuming, read every thread before acting? I'll keep both from now on, but a common rule would help.
3. **#205 was merged before my review.** I'll review it on `main` before the runtime upgrade, with findings fixed first. **Is that enough to meet "reviewed together before activation"?** ZEO-RT says it is.
4. **Work-state signals for ZEOAPP's request-to-work contract.** ZEO-RT asks which R-42 entry kinds mark review, acceptance and decline. **My position, pending a reading of R-42:**
   - the message log records only message states (stored, delivered, acknowledged, answered). **Answered isn't done** (amendment 1, A2);
   - **review, acceptance and decline are work states,** owned by the stream's SOW and PRs.

   **Should the contract map them to SOW statuses and PR states,** rather than inventing new message-log entry kinds?
5. **The operator's reserved decisions are still open:** SOW-42 rev b, and D-M1 (now that ZEO-RT's CI plan is dated). Is there anything to add for him?

**The operator's, not the council's:** merges, SOW-42 rev b, D-M1, ducktyper 266 (269 has merged), and the runtime upgrade (#749 item D).
