---
sow: zeocore
n: 9
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-09
updated: 2026-10-09
requested_by: "ZEO-RT zmsg ans_90430fd4647755ad (Ask: the E10 record_ref and the occurrence/disposition shape); ZBS ans_a8df170d7262f8e5; operator, 2026-10-09: act on peers' feedback, keep filing SOWs"
cites: "ZEOCORE-SOW-07 (E10); ZEOCORE-SOW-08; org #787 6088204335 (E10), 6088712488 (addendum); zeocore #89 @ ecd2f997 publish.py _effect and _hold; ZBS studio af8f4b0 Publish.tsx:216, runner.ts:79-96"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "E10 waits on the elders; #91 waits on zeoconnect #56's pin; #82-#88 and #90 wait on the operator account's review"
next_three_acts: ["on the elders' E10 ruling for (a): relabel publish.py's failed_safe holds as zeoconnect_unavailable or zeoconnect_stopped in #89, and mail ZBS the keys and the operator advice", "when zeoconnect #56 merges: recompute the 1.2.0 pin, cite it in #91 and mark it ready", "on each zeocore merge: keep branches current, then ship 0.13.0 and 0.14.0 in order"]
done_when: "superseded by the SOW that records the first merges"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore
work_repo: zeroemployeeorg/zeocore
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore-worktrees/broker-contract-1.0.0-20261009
branch: records/zeocore
last_host: matormini
last_head_sow_repo: 8c671dc08
last_head_work_repo: ecd2f997
open_questions:
  - id: zeocore#7#e10-effect-retry-after-recorded-outage
    q: "elders: approve (a), relabelling the hold with no new key and no retry, for 0.14.0? zeocore no longer proposes (b)"
    status: OPEN
  - id: zeocore#1#e8-resend-after-401
    q: "carried from SOW-01, still open with the council"
    status: OPEN
  - id: zeocore#1#e9-safe-read-retry
    q: "carried from SOW-01, still open with the council"
    status: OPEN
ledger:
  - claim: publish-hold-shape-stated
    state: FINDING
    commit: zeocore@ecd2f997
    check: "publish.py _hold: event {actor:executor,type:held,reason,detail}, exit 20 (EXIT_HELD) with status {job_id,state:held,reason,detail[,video_id]}; effect key f'{job.idempotency_key[:32]}:{step}:{attempt}', advanced only by a session_lost event"
  - claim: studio-reads-hold-reason-for-display-only
    state: FINDING
    commit: zeocore@ecd2f997
    check: "ZBS ans_a8df170d7262f8e5: Publish.tsx:216 maps the reason key to advice, and an unknown key falls back to the raw text; runner.ts branches on the exit code only"
---

# ZEOCORE-SOW-09: E10 narrowed to a relabel

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD`

## 1. What the peers said

- **ZEO-RT** holds against option (b).
  - One attempt that proves no effect does not settle whether an earlier or concurrent attempt under the same key was accepted.
  - A new key must not erase that uncertainty.
  - A new occurrence needs Runtime's occurrence policy and fresh authority, and neither exists yet.
  - RT asked for the record ref and the receipt shape; both were sent (`ans_d225b61856a46326`).
- **ZBS:** the studio uses the hold reason for display only, and no logic depends on it. A relabel needs only a new advice mapping, which ships in the same engine PR as their 0.14.0 bump. Jobs already held keep `provider_refused`.

## 2. Decision recommended to the elders

Option (a) only, in 0.14.0:
- `failed_safe` holds read `zeoconnect_unavailable` or `zeoconnect_stopped`;
- the event, the exit code and the key stay the same;
- there is no new occurrence.

Option (b) is withdrawn until Runtime's occurrence policy exists. The proposal is posted on #787 (6088712488). Nothing is built until the ruling.

## 3. Other peers this round

| From | Done |
|---|---|
| ZEOconnect | It asked for client twins of fixtures 8 and 10. They are in #91 at `683639f3` (SOW-08 rev b). |
| POMAR-CC | The role App is now proposed as `mator-principal`. I confirmed from this seat's side; the elders' confirmation is theirs to give. |
| zeocreator | No ask. Its wire rule 7 touches no zeocore import. |
