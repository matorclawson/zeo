---
sow: runtime-pr-consolidation
n: 2
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator explicit request to reconcile all six open PRs in both repositories
  into the fewest final approvals
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

Continues runtime-pr-consolidation SOW01 from September9, whose aggregate PR107 actually merged on September9 at17:57:44Z. The Operator now asks to reconcile all open PRs in BOTH org-zeroemployeeorg and zero-employee into super PRs requiring as few final approvals as possible. This is a new batch, not a claim the old consolidation covers new commits. Principal has commissioned the existing Master zeoruntime-master-g5; Master acknowledged msg_81e6e7c9-d7d8-4895-8f3c-2479deaead3c and began freezing his active owner's work.

Target: TWO complete final PRs, one per repository, preserving all six current PRs' unique content plus explicitly inventoried unpublished committed work. Reuse existing PRs where practical. Master owns integration, conflict resolution, cross-owner coordination, final check execution/publication and supersession. Principal independently checks coverage and final gate state. The Operator's explicit request authorizes aggregate PR branch publication, metadata updates and closing proven superseded PRs. It does not authorize protected main merge, guard bypass, loss of co-owner edits, operator visual acceptance, or live daemon/service/install/authority mutation. Earlier runtime PR publishing holds are superseded only for this concrete task. Protected main and live holds remain.

## Initial live inventory, complete pagination

Org main0684d3a361f76fb873f5d0691968681ca8c56979: PR675 draft at7ae38bdc41a36bb4e63c2bc2bccc0e7e76cf85d2,578 files/66 commits; PR676 draft atabc0a681d3d54ec242b4c4fe74173d7c6b7aee12,1295 files/104 commits; PR683 ready ate6ac5d29d5765039c234dc201996515d1dd763b7,22 files/6 commits. All require review. The initial changed-file sets are pairwise disjoint. The org most recently merged PR680 on September10 at20:26:10Z, so the claim nothing merges at all is false; the current review backlog is real.

Runtime main35b7d99f29d065c33f9df055dfa4d5051e94f57b: PR108 ready at702098f3377a0f130cc168c21dc3a05aad019abb,48 files/9 commits; PR109 draft at12d48b311f8cb4b9746b02349f39f1015864e201,109 files/95 commits; PR110 draft atc31ffa87f94a3dc719c54e9f38b9d0e51ba24c9d,89 files/28 commits relative to its STACKED base master/zeo-local-components-20260909. All three report APPROVED, but108 and109 remain BLOCKED;110 CLEAN applies to the stacked branch and is not main-delivery proof. Runtime most recently merged PR107 on September9 at17:57:44Z. Native/UI perception and real operating/accountant qualification boundaries in108/110 remain explicit; consolidating evidence does not grant those acceptances.

PR108/109 overlap at Makefile;109/110 also overlap at Makefile. PR108/110 overlap at nine paths including Makefile and eight App files, expected for a stacked continuation but still requiring preservation of both base and later work. The paginated REST inventory is essential: gh pr view files/commits returned only100 for large lists and understated676 by1195 files. All original bodies, full file and commit lists and initial head SHAs are archived. PR676's body still describes SOW30-36 despite the chain reaching105; PR109's title is only an early fleet-CI slice while Master has substantial later unpublished code. Final title/body must describe actual aggregate content, not preserve stale summaries.

The observed Master runtime local tip0ee4c9cf1593018ef08710579f0658a4efd6eaed is beyond remote109 and has an owned meetings/store.go edit, alongside the protected staged src/zero_employee/relay.py and untracked zeo. Master was instructed to freeze a bounded batch and inventory unpublished org commits as well. Do not discard or commit the foreign staged hunk. This Principal will publish THIS audit/commission as the final additional source commit on676, then freeze the branch and give Master that exact SHA. Final coverage must include this commit, not stop at initialabc0a681.

## Effective main requirements, not inferred from old green checks

Org ruleset21196718 requires zeo from integration15368, strict current base, one approving review, dismissal of stale approvals and approval of the last push. Runtime ruleset21196807 requires ci/zeo/runtime from integration4796237 AND macos-unit1 from integration15368, strict current base and one approving review with stale review dismissal. No open runtime PR currently exposes the required ci/zeo/runtime check in its rollup. The skipped hosted python/go/zeo checks are not substitutes for that publisher-bound requirement. Local isolated receipts are also not published required checks. Master must arrange actual combined-head execution and authorized publication; if that requires a genuinely missing prerequisite, prepare the exact remedy and report it early while completing independent integration. Do not weaken rules or request approval for empty draft containers.

Master directive: msg_81e6e7c9-d7d8-4895-8f3c-2479deaead3c, PR676 comment5628586532. Gate/pagination addendum: msg_3543c7cf-6ae7-4b6b-8598-d9224b1401b2, comment5628602482. Both were linted, posted durably and delivered through the existing verified tmux endpoint, not a newly spawned Master. Endpoint socket /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal.sock, sessionzeoruntime-master, pane%0, PID93826, claude. Master explicitly acknowledged ownership and queued freeze to the active bridge owner. User authorized cross-owner coordination for this reconciliation.

## Acceptance criteria and immediate continuation

Every source PR has a final coverage disposition backed by exact head containment or explicit reviewed content reconciliation; no unique source content disappears. Later source movement is either included as a new named batch SHA or held explicitly for the next batch. Master resolves shared contracts on bytes, never wholesale ours/theirs. Full combined code gates run in isolated CI, native/App checks with their owner, and the exact required trusted-publisher statuses appear on final GitHub heads. Original separate approvals and individual test results do not bless the aggregate. Redundant PRs close only after retained-content proof; their review and evidence history remains linked. Operator receives the fewest coherent final approvals, ideally two, with URLs, exact heads, merge order and concise final descriptions.

Next Principal acts: hand Master this final source SHA, keep the reporting branch frozen, inspect Master's scope/owner freeze manifest, independently compare final aggregate coverage against the complete initial inventory and later declared additions, verify actual required check publishers/conclusions and draft state, and report only concrete remaining operator decisions. This filing is commission and audit evidence, not final reconciliation acceptance. No protected merge or live action occurred. No new agent was spawned by Principal. All six-PR decisions and findings this turn are filed here.

Evidence manifest projects/zero-employee/recon/runtime-pr-consolidation-20260911-v1/manifest.json. Full originals and independent overlap audit live additionally at /Users/rodbot/.local/share/zeo/principal-pr-reconciliation-20260911-v1. Report branch principal/zeo-runtime/recovery-20260907 in /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907. Prior runtime recovery acceptance/limitations remain in operator-runtime-restoration SOW105; ongoing repairs are to be included only as a deliberately frozen and graded part of this batch.
