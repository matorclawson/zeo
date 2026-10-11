---
sow: zeo-rt
rev: a
n: 115
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-114-message-state-and-identity-namespace-review.md
requested_by: "operator directive 2026-10-10: account for all69tags, relevant archived ideas, what was recovered and whether everything was reimplemented."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "All current remote tags are mapped to the preserved inventory and landed salvage is separated from already-present successors, retired policies and unfinished integration."
restaufwand: "Archive dispositions and two Runtime salvage ports complete; four Runtime/Messenger integration units from SOW112 remain, with Linux-only verification separate."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: a5f1ed7d7bb87fe71e2497b76cfcaef25dd28fda
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Current69remote tags add no outside-main commit history beyond the preserved444commit archive set
    state: FINDING
    commit: zero-employee@b57a16b25e442f822d2f42d2da49dbb5dc707c17
    check: "Fresh ls-remote --tags; all advertised OIDs equal local tag objects; peel each tag and compare rev-list sets against fresh main. 14branch archives,8outage tags,47release/playtest tags; recovery/release outside-main sets are subsets of the archive set. Evidence tag-and-salvage-readback-v1.json SHA256b68c9c50a3b65567205d4f583ee28f692f0e85cf515b8ccb01283cd802937bd0."
  - claim: The two identified native CI salvage fixes are now in Runtime main
    state: FINDING
    commit: zero-employee@f5038a42f33e54a1ed516d5b99d5cd79962908f6
    check: "Fresh main b57a16b2 contains f5038a42; source confirms shared cibounds.MaxSourceBytes and conservative shared ValidBaseRef with four retained regression tests. SOW76's red/green and exact-head publication receipts remain historical; no new execution claimed."
---

# ZEO-RT-SOW-115: Tag coverage and landed salvage

The precise answer to Rod is: all previously unmatched candidates have an explicit idea-level disposition, and both identified missing Runtime implementations are adapted and merged. It would be incorrect to say every historical feature was rewritten or every historical hunk has a fresh equivalence proof. Many useful implementations were already present, some belong to App, some old policies were intentionally superseded, and full Runtime/Messenger integration remains unfinished.

## Fresh coverage

Current Runtime main is b57a16b25e442f822d2f42d2da49dbb5dc707c17. A fresh census excludes annotated-tag peeled lines from the tag count:69real refs, comprising14branch archives,8outage-recovery tags and47release/playtest tags. Every remote tag object equals its local object. The archive set retains444unique outside-main commits. The recovery tags have3outside-main commits and release/playtest tags1; all are already inside that444set, so there is no additional unaccounted history from these other55tags. This is a ref/history coverage proof, not a claim that every change once present on main was independently re-audited for later removal.

The idea-decisions-v2 inventory still has301unique previously unmatched commits,251patch families and50duplicate instances. Every row has an idea, owner, decision and preserving ref, and every row's commit remains in the archive set. The9disposition counts are unchanged from SOW76. Fresh evidence: ../../evidence/zeo-rt/rt-tag-salvage-status-20261010/tag-and-salvage-readback-v1.json, with SHA256SUMS. Original records, tags, backups and receipts remain preserved.

## What actually needed recovery

| Archived work | Missing behaviour found | Current result |
| --- | --- | --- |
| 4b9e0f84e4dc: shared native source ceiling | Host accepted complete sources up to1GiB, but protected controller still rejected above256MiB. | Adapted into today's request shape: controller consumes the same bound as host; regression boundaries and framing retained. f5038a42 is in main through PR239. |
| 21d4087d237c: safe stacked base refs | Legitimate slash-containing branch names were refused by host/controller CI preparation. | Shared conservative validator now accepts safe names and refuses revision expressions/traversal/unsafe destinations; exact base/request identity preserved. Same merged commit, with regressions. |
| App helper safety intentions | Corrupt-model-before-loader already survived; direct-child runner lacked finite shutdown and bounded output. | App reports replacement with bounded pipe capture, deadline and finite TERM-to-KILL handling, with actual child fixtures and full gate at5b4060e509f8642139587e49bed9ddb3704bdeee. Fresh provider comparison confirms that head is an ancestor of App main. Execution qualification remains App's report, not an RT-run App gate. |

SOW76 records controlled failure against the pre-port implementation and passing native suites, followed by a fresh signed exact-head release gate for fde3836f. Those receipts are not relabelled tests of today's merge head. The later interrupted-answer repair is also in Runtime main, but is a newly reproduced correctness repair, not one of the two recovered archive patches.

## What looked forgotten but already survived

Current successors retain the private Operator draft/queue/conversation/send/reconcile workflow, Architect observation and fenced restart, durable command/incarnation and predecessor fences, independent supervision and custody-preserving shutdown, heartbeat fairness and independent-project progress, resource/budget accounting, canonical checkpoints, shared physical-path resolution, team configuration/API successor routing, and Go envelope/poll/batch governance checks. Their per-area source anchors, keep/adapt decisions and selected regression accounting are in rt-archive-ideas-20261009/report-v2.md and idea-decisions-v2.json, rather than anonymous promises to review later.

These are identified current successors, not newly rewritten features in this turn. In particular, the existing Operator conversation and dispatch queue must not be rebuilt in the new Architect application; SOW113 establishes its advisory application boundary. Historical function identity and selected passing regressions do not establish complete equivalence of every old type/global/deletion or non-Go change.

Pomar explicitly retired the old candidate executor route while retaining its signed protocol and uncertainty requirements. Restoring transport-induced hold or the old four-worker configuration would conflict with current policy. Documentary grants/receipts/host scripts remain preserved history, never renewed authority. App installation/staging stays in App, not Runtime.

## Remaining work is explicit

Messenger PR13's accepted transaction head ed83b322177be792198a425bf9df7164070a536f is now a verified ancestor of fresh Messenger main565d635157a54d78b4b2c3bbcd5f7176a5556100. Source merge does not install an index, switch a writer or bind a Runtime caller. RT still owes secure IO/current-authority/index adapter work, authorised restart/carry projection, exact published dependency adoption and fresh integrated qualification. Linux-only containment/xattr controls were not qualified by Darwin runs. The Architect application's existence does not resolve provisioner or controller deployment/ownership gaps.

No tags are deleted, no historic code is bulk merged, and no fresh tests, installed-client change, production restart, credential read or runtime admission occurs in this accounting turn. Normal publication preserves this updated finding; relevant progress is sent through Architect using zmsg. All decisions and findings this round are filed in the SOW chain: yes.
