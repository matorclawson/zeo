---
authority: the operator's rule in chat (above); ZBS charter rev 3 §4; the zeo-mailbox skill
charter: 'ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498'
created: 2026-10-10T00:00:00Z
done_when: 'done: #120 reviewed by the Architect and merged by the operator'
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-123/
genre: sow
issue_first: false
last_head_sow_repo: a9f9af9a
last_head_work_repo: studio main 5871f28c (#120 merged); no open PRs; serving e05c64b + 70008c2, untouched
last_host: Mac-mini
ledger:
  - check: merge-evidence.txt; ans_162c7315e70fb91c
    claim: 'The Architect''s standing ask: a git bundle per PR (base..head, ref refs/review/<repo>-<PR>, under /Volumes/ZeoWork/tmp/<seat>-review-bundles-<date>/ with SHA256SUMS, base named). Sent for #120; the bundle also carries the #119 merge base, since the Architect''s clone predated it'
    commit: '-'
    gate: '-'
    state: SHIPPED
  - check: merge-evidence.txt
    claim: 'The Architect approved #120 at 1f80c963 from the bundle (SHA256SUMS OK; diff 055d7592..1f80c963). The operator merged it at 04:23:21Z (5871f28c). The Architect confirms the close for all three no-Release holds is zeocore #92''s close_held_job, waiting on E10 (#787)'
    commit: studio 5871f28c
    gate: 'make verify: 302 + 2 pass, 0 type errors'
    state: SHIPPED
lifecycle: HANDOVER
"n": 123
next_three_acts:
  - 'every new PR: the Architect gets repo, number, head, base and a git bundle (zbs-review-bundles-<date>, SHA256SUMS) before the operator merges'
  - 'on E10''s ruling and zeocore #92''s release: the studio Close for the three no-Release holds, as a PR under the same review'
  - 'leave the studio untouched until the 10-15 class; #119 and #120 reach the serving studio only in a later deploy window, with notice'
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-122-architect-reviews-every-pr.md
project: zeobroadcastingstudio
records_branch: records/zbs
requested_by: 'operator 2026-10-10 (chat): ''the architect must review any new pr'''
restaufwand: 0
rev: 1
schema_rev: 17
sow: zbs
sow_repo: rodriveracom/org-zeroemployeeorg
standdown_cause: AWAITING-COUNCIL
standdown_ground: '#120 is done; the held-job close waits for the E10 ruling (#787) and zeocore #92''s release'
status: SHIPPED
title: 'Studio #120 reviewed by the Architect from a git bundle (approve) and merged by the operator (5871f28c): youtube_rejected gets no Release. The first PR under the review rule; a bundle per PR is now standing practice'
updated: "2026-10-18"
work_repo: rodriveracom/zeobroadcastingstudio
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DONE` · **Lifecycle:** HANDOVER

# ZBS-SOW-123: #120 reviewed and merged

**The review rule worked on its first PR.** The PR opened, the bundle went to the Architect, the Architect approved,
and the operator merged, all within 25 minutes.

**The serving studio is unchanged.** Both publish PRs reach it only in a later deploy window, after the 10-15 class.
