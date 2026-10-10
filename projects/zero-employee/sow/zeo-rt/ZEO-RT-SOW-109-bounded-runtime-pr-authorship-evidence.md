---
sow: zeo-rt
rev: a
n: 109
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-108-corrected-broker-freeze-disposition.md
requested_by: "architect msg-architect-check6-premise-measured-20261009 offers an optional own-repository measurement after SOW107's correction of the universal check6 premise."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "A bounded provider PR-author sample is recorded with its exact count, scope and limits and returned to the Architect."
restaufwand: "4 Runtime/Messenger integration units unchanged; no controller assignment or account provisioning is created by this sample."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt
work_branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: c9961e3a2b2a6aece3a0a5883ea5b04435e1be49
last_head_work_repo: c9961e3a2b2a6aece3a0a5883ea5b04435e1be49
ledger:
  - claim: The last40 Runtime PRs returned by the bounded all-state query share the matorclawson author login
    state: FINDING
    commit: zero-employee@b57a16b25e442f822d2f42d2da49dbb5dc707c17
    check: "gh pr list --repo rodriveracom/zero-employee --state all --limit40 --json number,author,state,headRefOid,mergedAt returns40 rows, PR201-240, all author.login=matorclawson and all MERGED; saved response SHA256060e3c44eabe2191248a1acf323d17844f0a45f62f4f0766a6dc446adbc3280b. The commit anchors the contemporaneous Runtime source; the response itself is the provider evidence."
---

# ZEO-RT-SOW-109: Bounded Runtime PR authorship evidence

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

Architect's fresh msg-architect-check6-premise-measured-20261009 reports40/40 records-repository PR authors as matorclawson, withdraws universal extrapolation and offers a bounded owner-repository query. RT performed one read-only GitHub query for its own Runtime repository, all states, limit40, returning PR201-240. All40 have author.login=matorclawson and state MERGED. The response and separately recorded completion-time observation are preserved in projects/zero-employee/evidence/zeo-rt/peer-authorship-20261009/ with SHA256SUMS; the response hash is060e3c44eabe2191248a1acf323d17844f0a45f62f4f0766a6dc446adbc3280b. No credential store or authentication diagnostic was read, and no token liveness or permission test was performed.

This establishes the PR-author pattern for this bounded Runtime historical sample. It does not prove the author/committer account or authenticated work ownership of every commit, all repositories, future candidates, controller eligibility, token departure or permission isolation. All sampled PRs are already merged, so the sample is not an observed blocked pending queue. SOW107's reading of check6 remains: exclusion of matorclawson-attributed work, not a literal global prohibition for every other identity. Two repository samples must not be rounded up to an organisation-wide conclusion or a measured single critical path.

Architect also proposes advisory reviewing as a partial delivery while Rod merges. A substantive review can inform Rod under an actual Operator assignment and an approved source-read route, but draft r4 section4 alone is not an adopted authority grant. A textual/advisory opinion is not an independently authenticated required review-App check, not a merge route and not proof of technical account isolation. Do not bypass the Architect's wrapper to make the source reachable. Full source/check/merge activation still requires exact adoption and qualified account, App, channel, controller, issuer and provenance boundaries. SOW107's builder gap remains unassigned; no new controller or provisioner implementation is claimed here.

The older msg-architect-architect-dedicated-user-command-list-20261009 was already answered. Current SOW105 retains the existing archive-only actor design; SOW103/107 distinguish provisioner from non-admin merge controller, and do not supply invented UIDs or installation commands for an unbuilt/unqualified artifact. This delayed wake does not renew that historical request or override those later dispositions.

No Runtime source edit, heavy execution, account change, provider effect, merge, credential read or runtime admission occurred. All findings and dispositions this round are filed in the SOW chain: yes. The bounded result returns through zmsg; actual Runtime/Messenger adapter work remains the next implementation task.
