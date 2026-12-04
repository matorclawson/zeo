---
sow: zeoconnect-integrations
project: zeoconnect
rev: u
n: 21
schema_rev: 17
created: 2026-10-18
updated: 2026-10-18
supersedes: t
requested_by: operator directive 2026-10-18
status: HELD
lifecycle: HANDOVER
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-typed-failures-20261018
last_host: Mac-mini.local
last_head_sow_repo: 7407848af09ed460e35d3e034dee94e04e101237
last_head_work_repo: ae23d2926ceb56d72f908fcacca80edf85c8acc7
issue_first: true
restaufwand: 5
standdown_cause: GATE-CLOSED
standdown_ground: PR167 qualified for council C1 source review; merge after first download and owner contract/B3 all-caller rollout gates remain.
next_three_acts:
  - Consume council C1 and owner PR167 findings at ae23d29, commit requested fixes and refresh exact-head evidence only when needed.
  - Let Architect sequence owner contract1.4.2 and post-first-download merge; ops alone releases, no merge/deploy by this seat.
  - Obtain all calling-grant B3 status and code/marker adoption evidence before rollout; owner persisted repair/reconnect remains separate.
ledger:
  - claim: gmail-typed-pr167-qualified
    state: HELD
    commit: ae23d2926ceb56d72f908fcacca80edf85c8acc7
    check: make verify exit0 at exact head2474passed546venue-skips91.36percent;13 assertion-killed mutants rerun;0behind main5038c8a; actual167 fragment and five standalone sow lines verified.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: PR167 qualified for C1 source review

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** HELD on council/owner source review and rollout gates; parent programme ACTIVE.

## New decisions, response obligations and execution

Repeated recovery was not restarted. Both worktrees clean at entry, no unrelated
uncommitted work. Five new inbox items read. Architect ans734d09e8/ansd5f01411
accept B3 and branch progress, merge after first download. Ledger ans2bf7df4a
routed the slot request once. Council ans_763f488801421044 CONFIRMS source PR
slot and its C1 review on arrival; no answer to p2 acknowledgment. This explicit
new slot permits the PR despite other owners161/162ready and158draft.

Owner msg-zeoconnect-20261018T174502Z-742d0a says contract1.4.2 branch
zeoconnect/contract-gmail-markers-20261018 at5058696 is locally verified,
not opened/merged. It adopts four markers, fixed backoff/restart, connection
stop and B3/all-grant inventory. Owner accepts authoritative freshness check,
not absent replayed flag, for separate repair-state design. Owner reports no
live production Gmail-invoking grants yet and will inventory them at rollout;
this is reported, not independently production-verified by this seat. Reply at
source-ready milestone with exact PR/head/evidence, retaining those gates.

Sent structured material-change status to Architect in
integrations-typed-pr-slot-confirmed-executing before execution. Fetched main,
opened [PR167](https://github.com/rodriveracom/zeoconnect/pull/167) DRAFT at
previously qualified0fb371b to obtain actual fragment number; explicit no review
of unfinished draft requested. Merged upstream/main5038c8a without conflict,
then committed changelog.d/167-gmail-typed-failures.md. No rebase or gold push.

## Exact review source and verification

Final candidate **ae23d2926ceb56d72f908fcacca80edf85c8acc7**, base
**5038c8a9d472f8167beeacafeca1733e594cf5d4**, 0 behind/5 ahead both when
qualified and after fetching main again. Five commits all carry exactly one
standalone sow: ZEOCONNECT-INTEGRATIONS-SOW-1, including merge6eae7ed and
fragmentae23d29. Fork pushed/readback required before ready handoff. PR body
line1 remains exact sow; final body/evidence pointers replace draft description.

PR diff exactly FIVE files: app/connectors/gmail.py, gmail_errors.py,
gmail_transport.py, tests/test_gmail_failures.py and actual167 fragment.
Gateway/helper/test bytes identical to qualified0fb371b; changes since then are
current-main reconciliation and fragment. Source semantics and v3 B1-B8 in
SOW20 remain current: typed fixed-code errors, no401retry, one bounded refresh,
local expiry guard, distinct stale/invalid/oversize/response markers, closed
transient exceptions, fail-closed long/malformed Retry-After, fresh reason with
no diagnostic references crossing custody. No owner state/contract/custody,
new dependency, credential shape, operation, grant, migration or live call.

**Final exact-head make verify PASS exit0: 2474 passed,546 existing venue skips,
91.36% coverage**; format/lint, mypy291files, Go vet/race and deploy-release
self-test pass. Four new upstream readback tests explain pass-count increase
from0fb371b. All13 mutants rerun at THIS head, each assertion-killed; isolated
archive copies only. Older0fb371b proof is not substituted for this gate.
No venue/production/expired-real-token proof; all fixtures synthetic.

Hash-verified35 files plus SHA256SUMS, exact source/base/tree/clean status,
verified five-commit bundle, gate log, mutation runner/diffs/logs/results and
scope/sow enumeration under
projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/gmail-typed-pr167-ae23d29-v1/.
Python remote TCP/DNS denied,loopback/Unix allowed,UV_OFFLINE1,no .env or
.env.deploy; not OS-wide network isolation. Raw tool log whitespace preserved
for integrity; source and authored prose pass diff checks. Source tree clean.

## Ready handoff and remaining conditions

After records push/readback, update PR167 final description, mark READY and
FREEZE ae23d29 for C1 review. Send council/owner one exact-head review request
with proof; route pointer through ledger once, not a duplicate design round.
Check live review comments before handoff; currently none. No source push while
frozen except actual findings or necessary base reconciliation with new proof.

Owner contract1.4.2 must be adopted before/with source and before rollout;
its local verified branch is not a released contract. Architect sequences merge
AFTER first download and any merge freeze, ops owns release. Every calling
grant must adopt typed code/four-marker actions, bounded fresh-key retries,
one restart/window, connection-wide repair stop, and same-run zeoapp status
through Architect for every stop/long wait. No direct operator mail, no fake
B3 readiness. Prior zeofetch request remains outstanding; no new duplicate ask.
Owner separate repair/reconnect state remains pure formatter/no replay side
effect with authoritative freshness and claim-race proof. Anthropic parked.

Next concrete objective: council C1/owner source verdict on PR167 exact head;
respond with fixes and fresh evidence if needed, then Architect/owner/ops
handoff subject to rollout gates. No merge/deploy/provider action by this seat.
Main initiative remains Gmail expiry/auth conformance on Rasa newsletter path.
All decisions/ruling-requests this session are filed in the SOW chain: yes.
