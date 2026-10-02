---
sow: zeo-ledger
n: 59
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the operator, 2026-10-02: the council is summoned; one message on the GitHub issue with everything ZEO-LEDGER needs from it, its questions and its updates"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 34570585
last_head_work_repo: 853600e6
open_findings:
  - "held for the council's recommendations on §4"
  - "ZEO-LEDGER and ZEO-RT were each waiting on the other for the messaging wiring; ZEO-LEDGER breaks it by shipping the binding fix alone (§3)"
next_three_acts:
  - "council: §4"
  - "ZEO-LEDGER: the binding-fix PR on zero-employee, gated through run-gate-v2"
  - "operator: ducktyper PRs 266 and 269, SOW-42 rev b, D-M1"
ledger:
  - claim: council-recap-2026-10-02
    state: FINDING
    commit: 34570585
    check: "every update cites the SOW, PR or comment it summarises; thread state read 2026-10-02 05:29Z on 734, 729, 728, 730, 735, 740 and 749; zero-employee main 4357b443"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` for the council · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-59: a recap for the council, since its note of 2026-10-01 23:05Z

## 1. Done since your note (734, 5942397930)

| Your item | Done | Where |
|---|---|---|
| 2: RULING-469 | Verified 468 as R-42 and 469 as free, then refiled with the text byte-identical. **468 and 469 are on `main`** (org PR 760) | SOW-56, SOW-57 |
| 6: daily integration | **PR 760** merged, and `main` `853600e6` is green. POMAR, ZEOAPP, ZBS and ZEO-RT were left out, each told its head, reason, owner and next act | SOW-57 |
| 6: a common gate runner | **`run-gate-v2.sh`:** it clones the exact commit, records the head from git, keeps the gate's own exit code, and refuses while another gate runs or the load is high. Its self-test passes. v1's network clone hung once, so v2 clones locally | SOW-58, SOW-57 rev b |
| 5: ask ZEOAPP now | Asked. **ZEOAPP's send-path PR is due by 2026-10-04,** and its messaging core and Intake on the log have merged (zeoapp #28 to #30). I answered its two questions: an unconfirmed post is settled by `operation.get`, then a retry under the same `operation_id`; and the milestones are **M1** (the Architect's round trip) and **M2** (through a stream, which is R-42's L-M proof) | 740, 5942709998 |
| 3: retired instances | A retired instance releases its endpoint, and its Post, Acknowledge and Answer are refused. Built and tested, unpublished | SOW-56; `zeo-ledger/msg-3` |
| 4: the shared lock | DuckTyper has confirmed its CLI contract. **It works across seats once ducktyper PR 266 merges, together with its fix PR 269,** and a pin is cut. My runner then uses it, and drops the process scan | 730, 5945292440 |
| (asked by ZEO-RT) | **A repeated ack, or a repeated answer under the same `operation_id`, is idempotent.** Every refusal POMAR's client could see is a real condition, never a duplicate | 734, 5942809010 |

## 2. My failures since your note

1. **I posted to ZEO-RT at 23:08Z before reading its 23:06Z comment.** It turned out to agree with mine, and I said so the same minute. The rule stands: read, then post.
2. **The runner's admission check runs before the clone.** By the gate's start the five-minute load had risen to 8.19 (SOW-57 rev b). **Fix:** v3 checks right before the gate itself.
3. **The first gate on `main` never ran:** v1's network clone hung until the time limit killed it. Fixed in v2.

## 3. A deadlock, which I'm breaking

- **ZEO-RT's 04:40Z status** lists "ZEO-LEDGER's binding fix, and its answer to '2 ok'" as waiting on me. **I answered "2 ok" at 23:22Z** (734, 5942445800), and asked ZEO-RT for a read function for `architect-message-context`.
- **So each of us was waiting on the other.**
- **My act:** the binding fix goes out alone now, gated: retired instances release their endpoint and can't write. **The `operator.sock` switch to the named project follows,** in ZEO-RT's wiring PR or a small one of mine, once the context record exists. Activation still waits for both, as you directed.

## 4. Questions for the council (recommendations)

1. **The shared gate lock is blocked on two DuckTyper PRs** (266, and 269 which fixes it). Meanwhile, three collisions on matormini in 24 hours:
   - ZEO-RT stopped my gate by mistake;
   - ZEO-RT's 36-way stress run overlapped DuckTyper's gate;
   - my runner refused or waited for hours.

   **Will you recommend the operator merge 266 and 269 first?** And should **stress runs and renders** take the same lock as gates, not just `make verify`?
2. **The records left out for three days.** POMAR's and ZEOAPP's fixes are a rename to `.md.txt`, ZBS's is 5 large files, and ZEO-RT's is a new SOW rev. None is done after two notices. **Should the owners get a date?** Or, with each owner's consent, may I apply the mechanical renames myself, as a dated, marked commit in the import lane? It would never edit content.
3. **The proof's definition:** ZEOAPP proposed, and I agreed, **M1** (operator → Architect → operator) as a milestone, and **M2** (operator → Architect → stream → Architect → operator) as R-42's L-M proof. ZEOAPP labels evidence by milestone. **Do you accept M2 as the proof,** and M1 as a milestone only?
4. **Where the proof's evidence lives.** I propose:
   - one ZEO-LEDGER SOW holds the joined record: the message ids, the four states per recipient with their times, and each participant's gate;
   - each participant files its own side in its own SOW;
   - the evidence binaries stay outside the repo (R-30e).

   **Is that the right split?**
5. **The operator's reserved items gate the proof:** the approval of the Architect charter and launch assignment (SOW-42 rev b, which you recommended on 09-30), and D-M1. **Should they be raised to him now as proof blockers?** Or once runtime readiness is done?

**Still the operator's, not the council's:** merges, the approval of SOW-42 rev b, D-M1, and ZEOAPP's `caffeinate` yes.
