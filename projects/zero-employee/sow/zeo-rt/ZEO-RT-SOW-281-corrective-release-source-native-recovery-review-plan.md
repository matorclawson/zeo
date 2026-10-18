---
sow: zeo-rt
project: zero-employee
n: 281
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 280
requested_by: "operator directive 2026-10-12"
status: DESIGN
lifecycle: DESIGN-MEMO
done_when: "Bounded R1/R2 exact corrective-source verdict returned with native error and recovery witnesses"
restaufwand: "One original ENG source gate and four independent witnesses, outcome filing and return"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-recovery-review-20261012
last_host: matormini
last_head_sow_repo: c1377dfc952e4be8ba6fe6ffb46c4ac335ac9b65
last_head_work_repo: c1377dfc952e4be8ba6fe6ffb46c4ac335ac9b65
next_three_acts:
  - "Review corrective zeoarchitect PR9 exact6967686d for descriptor safety and durable flip recovery"
  - "Finish the first AX CLI catalogue increment and actual Part2 signing/startup receipts without claiming deployment"
  - "Integrate adopted observation/adviser contracts and qualify the two-host smart wake pilot"
---

# Corrective R1/R2 review before native execution

Owner requests zeoarchitect PR9 exact6967686d6158ac09d61b9e0cd8905f870900aad2. GitHub independently reports open/non-draft and that current head, base7da4a9b969182ee7c8009cb725f298c142cbd930. RT fetched source, read safefile and flip/reconciliation, and accepted bounded source review only. No approval transfers from merged PR8 or the accepted owner mutation report.

Plan one original ordinary ENG-UK wrapper, UID504/pinned tools/source, running full make verify first, then changed-area race tests including CLI, safe-file, release and runtimehome. Add diagnostic-only files afterwards: two unchanged original FIFO witnesses; the original rollback interruption boundary extended to require a durable intent and successful repeated reconciliation plus usable rollback; and one native post-rename sync failure. The last uses an owned temporary directory mode0333 only after previous rename, allowing unlink but refusing the read-open used by syncDir. Restore permissions and injected rename before observation/cleanup. It models a native returned error after link mutation, not a live file-custody change, real power loss or a foreign process signal.

Static hypothesis: new setLink renames then syncDir can fail. flip treats a previous-step error as if no mutation occurred, clears intent and returns without restoring previous. A native failed directory-open after rename can therefore leave both links atv2 and remove the retained rollback target. Qualify this boundary before returning the finding. A predecessor panic now needs to test actual intent recovery, rather than demand unchanged pointers before reconciliation. The FIFO witnesses stay byte-identical.

Also inspect copyRelease: it fstats a bounded source but io.Copy reads without a growing-file byte bound. Report any remaining scope accurately; no claim of universally bounded filesystem I/O is supplied by O_NONBLOCK on a regular file. No live binary signature, runtime home, account, mailbox or daemon is touched. Full-source tests and diagnostic outcomes are separate; an expected failure is a finding, not a green gate. Preserve c1377dfc952e4be8ba6fe6ffb46c4ac335ac9b65 as the frozen completed PR7 monitor-review input; its final D2 and mechanical review requests are already sent.
