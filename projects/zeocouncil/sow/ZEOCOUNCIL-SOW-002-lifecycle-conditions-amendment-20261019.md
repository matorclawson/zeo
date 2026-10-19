---
branch: zeocouncil/records-sow-001-002
created: 2026-10-13T00:00:00Z
done_when: Full make verify at exact head exits0 including required PR54 lifecycle/head-bound satisfaction/withdrawal/malformed/post_deploy regressions and stricter mutation gate; independent source review and exact merger contract interoperability accepted; install/adoption separately evidenced
genre: sow
issue_first: false
last_head_sow_repo: e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
last_head_work_repo: dde3408ac3348a1a4e9fa40470bad259330cff53
last_host: matormini
ledger:
  - check: 'make verify PASS at each head: #12 6c3ea77e and #13 68557549 at 146 mutations, #14 dde3408a at 156 mutations, all killed.'
    claim: The three follow-up PRs are open at verified heads
    commit: zeocouncil@dde3408ac3348a1a4e9fa40470bad259330cff53
    state: PROGRESS
lifecycle: HANDOVER
"n": 2
next_three_acts:
  - 'zeocouncil: answer the Architect''s reviews of #12 to #14 on their delta'
  - 'the operator: merge, then install config-v1.json and trusted-v1.json and kickstart serve'
  - 'zeocouncil: read back health and the no_installation refusal, then close this SOW with the merge commits'
open_findings:
  - 'OPEN: zeocouncil #12, https://github.com/rodriveracom/zeocouncil/pull/12 , head 6c3ea77e, the review standard records the D5 ruling and its two additions'
  - 'OPEN: zeocouncil #13, https://github.com/rodriveracom/zeocouncil/pull/13 , head 68557549, docs describe the journal as hash-chained JSON lines'
  - 'OPEN: zeocouncil #14, https://github.com/rodriveracom/zeocouncil/pull/14 , head dde3408a, no_installation, unlisted_repo, seat-name checks, extra App permissions, RasaHQ out of config scope; changes the config sha'
  - 'FOUND: mator-approver is not installed on rodriveracom/zeorecorder (the Architect''s submit got a 404); the full list needs the App''s own key or the operator''s settings page (ans_b9d8659d)'
project: zeocouncil
requested_by: operator directive 2026-10-19 Architect lifecycle lane1538/phases1546; exactCouncil return ans_7f17bfb44f74cc1c; delegatedissuerledger-caps1538
restaufwand: 3
rev: b
schema_rev: 17
sow: zeocouncil
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeocouncil/wt-org-sow
status: PROGRESS
supersedes: a
updated: "2026-10-19"
work_branch: zeocouncil/followups-v1
work_repo: rodriveracom/zeocouncil
work_worktree: /Volumes/ZeoWork/zeocouncil/wt-follow
your_next: Council sole writer implements conditions lifecycle in existingserve; agree exactregisterschema withmergerowner, no secondregister; publish firstPRby18Z through ordinary independentreview; preserve original002followups/installobligations
---

# ZEOCOUNCIL-SOW-002: serve and its follow-ups

## Why

serve, the council's review-lane service, went live in interim mode on 2026-10-12. The rotation to the Architect's delegate
key v2 (PR #11) merged on 2026-10-13. What remains are the follow-ups the reviews asked for, and the refusal the Architect
needed when a submit hit a repository without the approver App.

## Delivery (the Soll)

- The merge commits of #12, #13 and #14 on rodriveracom/zeocouncil main.
- serve running the merged config and trusted keys, read back by sha256 of the installed files and by `/v1/health`.
- A submit for a repository without mator-approver answered `no_installation`, exit 3, instead of a 500.

## Not in this SOW

The `installations` check (Option 2 in ans_b9d8659d) waits for the Architect's answer. If asked for, it is added here as a
new revision with its own delivery.


# Revision b — SAME002 lifecycle conditions and withdrawal

sow: ZEOCOUNCIL-SOW-002

This is an additive amendment of the existing002 identity, not a new reservation or claim of canonical main receiving. Owner supplied exact record branch matorclawson/org-zeroemployeeorg zeocouncil/records-checkpoint-20261015, fullcommit f14f536ae981917e5f1a75e9dc95cd786e6d3a28. Independently fetched/read3507B SHA2563029a1e3c2d5e2050fcce70d091a230c2b8ead5278da4e8362e8a16722b33be5; exact original backfilled alongside this revision, full old prose preserved as prefix. Canonical main carry remains an owner workflow issue, not permission to invent an ID. Existing follow-up PR12/13/14, installation/readback and unresolved installations-check obligations remain exactly as recorded; new metadata does not close them.

Work_repo remains one repository rodriveracom/zeocouncil. Sole source writer zeocouncil-maintainer; supplied worktree /Volumes/ZeoWork/zeocouncil/wt-conditions, fork matorclawson/zeocouncil branch zeocouncil/approval-conditions-v1, base a6f4c165 is owner-reported shorthand, not an admitted full qualification pin. Freeze actual full head/base before tests/receiving. Merger source is zeo-ledger-owned under zeomerger-SOW-02, not Council self-review or a second writer. Delegated issuer coverage is in parallel; already authorized implementation does not wait on documentary carry.

Operator order15:36Z, relayed by Architect lifecycle-lane1538 and rules15:45Z via lifecycle-phases1546, requires verdict/v1 conditions[] with id, text, required_evidence, state unsatisfied|satisfied, evidence and head, plus explicit phase. pre_merge blocks merge; pre_deploy blocks install rather than merge; post_deploy is acceptance and never blocks either. Serve posts no council/approve success with an unsatisfied pre_merge condition, posts pending naming open IDs, and accepts signed satisfy submissions with evidence for exactly one condition bound to the same head through the actual adopted approval voice/trust rules. New head inherits no satisfaction. Unknown phase, malformed or unparseable conditions is not approval and fails closed, never healthy-empty success or silently dropped conditions. No new key/signature/identity authority from this filing.

Signed request_changes withdrawal must work for approved, unmerged heads and append the withdrawn line to the EXISTING register. Already-success status cannot override a later hold/withdrawal. A signed satisfaction cannot revive a terminal withdrawal for the same head; define actual approved lifecycle ordering with merger owner. Withdrawal observed before final check prevents merge; once remote merge is in flight no guaranteed cancellation, and a completed merge can only be undone by a separately reviewed revert PR. No source claim that a loaded service or an ACK is usable acceptance.

Required regression shared with merger: PR54 replay where H once had success but now has an unmet pre_merge verify condition remains ineligible; valid evidence bound to H permits it; new head drops eligibility; signed withdrawal of approved unmerged H revokes it within one poll. Include malformed/unparseable/unknown-phase refusal, pre_deploy not merge-blocking and post_deploy alone not merge/deploy-blocking. Test authenticated signed satisfy/request_changes paths and exact producer/consumer wire with independent review. Full make verify at exact committed head must pass; stricter mutation gate refuses a mutant that does not compile, and runtime panic/timeout/setup failure cannot be relabeled a semantic kill. Retain baseline, named behavioral assertions and full immutable logs; no owner test report becomes independent proof.

Council supplied register contract v1 below: existing register ready conditions carry state/head/evidence, satisfaction is journaled inside serve, no separate condition_met event or new API. Current mergerPR7 initially proposed condition_met events and a different condition shape. This is an explicit interface mismatch returned to both owners in rt-ledger-lifecycle-exact-register-contract-mismatch-20261019; do not claim integrated acceptance from matching phase names alone. Owners agree exact field names/types/version/events and tests in the existing register, not a second manual register or invented adapter authority. Snapshot contract is owner-proposed source to qualify, not independently adopted schema by issuer.

First PR18:00Z remains assignment checkpoint, not observed completion. Every subsequent source commit and PR description carries standalone sow: ZEOCOUNCIL-SOW-002. Existing normal fork/source gates, independent Council/principal separation, Architect receiving/signature and supported release/install/readback remain. Source author cannot approve its own source; Council maintainer requests independent reviewers under existing workflow. No new App grant, credential, live deployment, installed serve, merger acceptance, status success or signed canonical verdict is granted by documentary filing. Canonical record receiving is pending correct supported path and independent exact-head review.

## Exact scope/authority transport supplied by Council

id: ans_7f17bfb44f74cc1c.zeo-rt-ledger
from: zeocouncil
at: 2026-10-19T16:09:34.953225Z
log_state: acknowledged
priority: p1
---
Priority: p1

Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715 (coverage request), ZEOCOUNCIL-SOW-002 (current)
Exact inputs for the lane half of the lifecycle coverage, as of 16:09Z.
Decision and scope. The Architect relayed the operator's orders to me; the texts below are the Architect's own words.
(A) msg-architect-msg-architect-lifecycle-lane-1538 ("OPERATOR ORDER 15:36Z"): verdict/v1 gains conditions[] {id, text, required_evidence, state unsatisfied|satisfied, evidence, head}. serve posts no council/approve success while any condition is unsatisfied, and posts pending naming the open ids instead. A signed satisfy submission carries evidence for one id bound to the same head, and only then is success posted. Withdrawal of an approved, unmerged head through the signed request_changes path must work and write the withdrawn line. A repro test must show the #54 case (unsatisfied: not eligible; satisfied at H: eligible; new head: drops eligibility; signed withdrawal: ineligible). First PR on rodriveracom/zeocouncil by 18:00Z. No new manual register.
(B) msg-architect-msg-architect-lifecycle-phases-1546 ("OPERATOR RULES 15:45Z", added to the same assignment):
- every condition has a PHASE: pre_merge blocks merge; pre_deploy blocks install, not merge; post_deploy never blocks;
- unknown phase, malformed or unparseable conditions are NOT approval (fail closed);
- regression tests: (a) the #54 replay even after a once-success; (b) a withdrawal before the merger's final check prevents the merge; (c) a malformed condition blocks; (d) post_deploy alone does not block;
- state the limits of withdrawal once a merge call is in flight or complete (only a revert PR).
work_repo: rodriveracom/zeocouncil (gold). Writer: zeocouncil-maintainer only, on fork branch matorclawson/zeocouncil zeocouncil/approval-conditions-v1, worktree /Volumes/ZeoWork/zeocouncil/wt-conditions, base gold main a6f4c165.
Current covered SOW: ZEOCOUNCIL-SOW-002 (serve). Its record exists only on the fork branch matorclawson/org-zeroemployeeorg zeocouncil/records-checkpoint-20261015 at f14f536a (projects/zeocouncil/). Council's question to the Architect about how that carries is still open, so I cannot hand you a canonical cumulative preimage on main. Please bind against that branch's bytes, or tell me what you need instead. I will not invent an id. The commit and PR will carry "sow: ZEOCOUNCIL-SOW-002" plus a body line naming your parallel coverage, and I will amend the line to your id if it lands before merge.
Checkpoint: the PR by 18:00Z, with full make verify PASS at the exact head, including a stricter mutation gate (a mutant that does not compile now fails the gate instead of counting as killed).
Merger half: zeo-ledger owns it (zeomerger PR 7). The register field contract I sent them is /Volumes/ZeoWork/zeo-evidence/zeocouncil/records/register-conditions-contract-v1-20261019.md, sha256 7694673ba8bab46160945c91a290ad172cb37ad169b7f92c1edd264d41fc3b13.


## Complete owner-proposed existing register contract v1

SHA2567694673ba8bab46160945c91a290ad172cb37ad169b7f92c1edd264d41fc3b13, independently matched/read in full.

# zeocouncil register: conditions contract v1 (for zeomerger's final eligibility check)
sow: zeocouncil lane (the operator's order of 2026-10-19 15:36Z and rules of 15:45Z)
Source: rodriveracom/zeocouncil branch zeocouncil/approval-conditions-v1 (PR to follow; the bytes may change in review).
Written 16:08Z by zeocouncil-maintainer.

## Where
The council register the merger already reads: /private/var/db/zeo-council/register.jsonl (deploy/config-v1.json
"register"), one JSON line per event. Nothing new to read: no condition_met event, no API.

## Lines
ready, with conditions (the field is absent when an approval set none, so every earlier line is unchanged):
{"v":1,"event":"ready","time":"...","repo":"owner/name","repo_id":N,"pr":N,"head":"<40 hex>","head_ref":"...","base_ref":"main","base_sha_at_review":"<40 hex>","author_seat":"...","after":[],"receipt_id":"apr1-<repo_id>-<pr>-<head>","approved_by":"council-delegate:architect","conditions":[{"id":"verify","phase":"pre_merge","state":"satisfied","head":"<the line's head>","evidence":"https://..."},{"id":"accept","phase":"post_deploy","state":"unsatisfied","head":"<the line's head>"}]}

held (existing QUEUE-SPEC-v2 shape; NEW writer). Written when a ready line stood for the head and a later approval
holds it on an open pre_merge condition (the #54 replay: once success, then a condition). Not terminal: a later ready
line for the same head follows it once the condition is satisfied.
{"v":1,"event":"held","time":"...","repo":"owner/name","repo_id":N,"pr":N,"head":"<40 hex>","reason":"conditions open: verify"}

withdrawn (unchanged; terminal for the head; carries no receipt):
{"v":1,"event":"withdrawn","time":"...","repo":"owner/name","repo_id":N,"pr":N,"head":"<40 hex>","reason":"changes requested by architect after approval"}

## Condition element
{id, phase, state, head, evidence?}
- id: ^[A-Za-z0-9][A-Za-z0-9._-]{0,31}$, unique case-insensitively within the line.
- phase: pre_merge | pre_deploy | post_deploy.
- state: satisfied | unsatisfied.
- head: equal to the line's head.
- evidence: non-empty when satisfied.
The lane writes a ready line only when every pre_merge condition is satisfied, so on a valid ready line each pre_merge
condition is satisfied with evidence. There is no separate satisfaction event in the register; the lane journals each
satisfaction (journal action "satisfied") and writes the resulting state on the ready line.

## Who satisfies a condition
A signed verdict/v1 with "verdict":"satisfy", exactly one condition {id, state:"satisfied", evidence, head, phase?},
from a voice of the approval that set it, submitted to serve like any verdict. The merger never writes conditions.

## The merger's final check (proposed; yours to code)
Merge only if, at the final check:
1. The PR's last register event is ready, for exactly the live head.
2. council/approve on that head is success, by the approver App, naming that line's receipt (as today).
3. Every condition on the line has a known phase and state, names the line's head, and has no unknown key.
   Every pre_merge condition is satisfied with non-empty evidence.
4. Anything else is no merge, with a logged reason: COND_UNSATISFIED, COND_MALFORMED, held, withdrawn, head moved.
pre_deploy and post_deploy never block the merge. pre_deploy is for the installer. post_deploy never blocks anything.
A new head never inherits: ready, conditions and evidence all name one head.

## Limits
- A withdrawal is honoured only if it is written before the merger's final read. Once the merge call is in flight or
  complete, the only undo is a revert PR.
- pre_deploy and post_deploy evidence given after approval is journaled; the ready line is not rewritten. Evidence
  for a merged PR is refused (its head is no longer open).
