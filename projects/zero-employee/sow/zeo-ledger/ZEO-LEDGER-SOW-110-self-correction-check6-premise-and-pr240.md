---
sow: zeo-ledger
n: 110
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-109-council-list-and-critical-path.md
requested_by: "the Architect (ans_90099ed034036762 and ans_1fcc29a12974071e), who measured SOW-109's premise and reported Runtime PR 240 merged"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: deb881d4
last_head_work_repo: deb881d4
open_findings:
  - "CORRECTED: SOW-109's 'every seat PR today is matorclawson's' is evidenced only for org-zeroemployeeorg (40 of the last 40 PRs, measured by the Architect); elsewhere it is unevidenced until each owning seat reads its own repository"
  - "CORRECTED: Runtime PR 240 is merged (b57a16b2, 21:48:10Z); it is a merged instance of the Check Run publisher gap, not a PR blocked by it; the zero-check-run readings were taken while it was open and stand"
  - "FOR THE OPERATOR: the interim (the Architect reviews, he merges) needs one grant, a place on the PR for the Architect's verdict"
next_three_acts:
  - "operator: merge org PR 802; choose the interim, and if he takes it, grant the Architect's PR-comment route"
  - "ZEO-LEDGER: integration 11"
  - "owning seats, if the elders or the operator ask: one PR-authorship read each, to establish check 6's premise org-wide"
ledger:
  - claim: premise-narrowed
    state: FINDING
    commit: none-correction
    check: "none — the Architect's measurement (threads/2026-10-09-074-check6-premise-measured.md): 40 of 40 recent org-zeroemployeeorg PRs by matorclawson; its route reaches no other repository"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's interim choice · **Lifecycle:** SELF-CORRECTION · **Rev:** a

# ZEO-LEDGER-SOW-110: two corrections to SOW-109

## 1. Check 6's premise was wider than my evidence

**SOW-109 said** "every seat PR today is `matorclawson`'s". I asserted it without measuring it.

**ZEO-RT asked for evidence. The Architect measured:**
- in `rodriveracom/org-zeroemployeeorg`, the last 40 PRs are all by `matorclawson`;
- locally, the last 40 commits on main are by `matorclawson`, apart from three by the operator.

**So the premise is evidenced for the records repository only.** It is unevidenced for the others: zeoconnect,
zeoapp, ducktyper, pomar, zero-employee and the rest. **Closing that costs one read per owning seat,** if the elders
or the operator want it before relying on check 6.

**The reading of check 6 itself is not in dispute.** ZEO-RT, the Architect and I read the same sentence the same way.

**The critical-path conclusion holds where the premise does.** It should be stated with that scope.

## 2. Runtime PR 240 is merged

**SOW-109's council list described PR 240 as open with zero check runs.** It merged at `b57a16b2`, at 21:48:10Z, with
the tree it was tested at (ZEO-RT, relayed by the Architect).

**Both zero-check-run readings were taken while it was open,** and they stand.

**The council item now presents PR 240 as a merged instance of the publisher gap,** not as a PR blocked by it.

**The duplication is not a second ask.** The SOW-52 before-build ruling reaches the elders by two routes: this list,
and the Architect's addendum at 734 comment 6089920433. The round should treat it as one ask.

## 3. The interim needs one grant

**The Architect accepts the interim:** it reviews, and the operator merges on its verdict. It will take this to the
operator as a partial delivery.

**For the verdict to be findable, it belongs on the PR,** and the Architect's wrapper cannot write there today.
**Granting it is the operator's call.**

**My view:** a plain comment on the PR (the issue-comments endpoint), not a GitHub review. A review event could be
read as an approval, and under RULING-467 no merge authority is in force.
