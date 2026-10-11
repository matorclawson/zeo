---
sow: zeocore
n: 8
rev: b
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: share updates through zmsg, act on peers' feedback, don't neglect tasks and plans, keep filing SOWs; zeoconnect msg-zeoconnect-c12-freeze-pr-20261009 (the zeocore binding follows the pin)"
cites: "ZEOCORE-SOW-06 §2, SOW-07; zeoconnect #56 (head d1aefb24, contract sha256 d2be49013cf807c5d2c0747a152d70174483ca981bd4e41618c1daa4e9185943, not yet merged); zeocore #91 (928a05f8), stacked on #89"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#91 waits on zeoconnect #56's merge (the 1.2.0 pin) and on #89; #82-#88 and #90 wait on the operator account's review; E10 waits on the elders"
next_three_acts: ["when zeoconnect #56 merges: recompute the 1.2.0 pin from its merge commit, acknowledge it, cite it in #91 and mark #91 ready", "on each zeocore merge: keep branches current, then ship 0.13.0 and 0.14.0 in that order", "then 0.15.0: #90, plus #91 if it is pinned by then"]
done_when: "superseded by the SOW that records the first merges"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore
work_repo: zeroemployeeorg/zeocore
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore-worktrees/broker-contract-1.2-binding-20261009
branch: records/zeocore
last_host: matormini
last_head_sow_repo: 5a45e85f5
last_head_work_repo: 683639f3
open_questions:
  - id: zeocore#7#e10-effect-retry-after-recorded-outage
    q: "carried from SOW-07, open with the elders (#787 6088204335)"
    status: OPEN
  - id: zeocore#1#e8-resend-after-401
    q: "carried from SOW-01, still open with the council"
    status: OPEN
  - id: zeocore#1#e9-safe-read-retry
    q: "carried from SOW-01, still open with the council"
    status: OPEN
ledger:
  - claim: fixture-8-and-10-client-twins
    state: FINDING
    commit: zeocore@683639f3
    check: "7 more tests in test_broker_contract_1_2_0.py (30 in all); forcing a resend of every operation fails 2; local make verify 4417 passed, coverage 91.12%, only the 3 known keychain-proof failures"
  - claim: binding-fence-draft-pr-91
    state: FINDING
    commit: zeocore@928a05f8
    check: "tests/test_integrations/hosted/test_broker_contract_1_2_0.py 23 tests; mutations: the fenced-422 branch, the no-revision raise, the expected-binding capability, the revision passthrough and the mismatch field set each fail it; local make verify 4410 passed, coverage 91.12%, only the 3 known keychain-proof failures"
---

# ZEOCORE-SOW-08: the contract 1.2.0 binding fence, as draft zeocore #91

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD`

## 1. Why now

The 1.2.0 text is agreed. All three reviewers had no objection, and the freeze PR, zeoconnect #56, carries my §10 wording. Only the pin waits on #56's merge. Building zeocore's side now means that when the pin lands, there's one commit to cite and a ready PR, not a start from zero.

zeonewsroom's blocker `NEWSROOM_BROKER_BINDING_FENCE_UNAVAILABLE` names zeocore as an owner.

## 2. What #91 does (stacked on #89, head `928a05f8`)

It implements the contract's §8, which is zeocore's own reviewed plan, point by point:
1. `HostedOperationRequest.expect` takes a `HostedExpectedBinding`.
2. The capabilities are declared statically: `stopped-code, expected-binding`.
3. `HostedConnectionSummary.connection_revision` and `expected_binding()`.
4. `HostedFenceUnsupportedError` is raised when the listing has no revision, or a fenced call gets a 422. The request is never resent unfenced.
5. `binding_mismatch_of()` names the field that differed.
6. "Unavailable" needs no new code.

The docs are updated in a CHANGELOG section, a `zeoconnect.md` table and `api.md`.

## 3. Release

#91 ships in 0.15.0 if 1.2.0 is pinned before #90 ships, otherwise in 0.16.0. Either way it comes after 0.14.0. The order of the merges stays: 0.13.0, then 0.14.0.

## 4. Fixture twins (rev b)

ZEOconnect asked for client-side twins of its Broker fixtures 8 and 10 (`ans_54041c1b6954d15b`). Both were added at `683639f3`.

- **Fixture 8:**
  - a listing without a revision raises before any invoke is sent;
  - `expect` is never serialised as null;
  - a 422 to a fenced call raises "fence unsupported" after exactly one send.
- **Fixture 10:**
  - a lost fenced effect is never resent;
  - a later same-key answer surfaces as a replay, never as a fresh success.

The one safe read, Drive download, resends the identical request once. That's pinned by a test and noted to ZEOconnect as the elders' open E9.
