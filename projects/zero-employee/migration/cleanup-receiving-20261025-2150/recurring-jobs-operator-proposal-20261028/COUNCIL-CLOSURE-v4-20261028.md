# Recurring-jobs proposal: Council-read operator page

Created:2026-10-28. Last-updated:2026-10-28T13:02Z. Status:DELIVERABLE READY FOR ARCHITECT AND OPERATOR DECISION.
sow: Runtime715 / Architect124131/124329.

Council ans_32748007b0792504 at12:59:04Z confirms exact draftv4 SHA256101453815512a0297c105d58c985b85289ce9d180396005ad87a9bfad363a3d8 ADEQUATE. W1 four operator decisions, W2 one alarm per failure streak/recovery, and N1 independent-node heartbeat monitor are CLOSED. The remaining diff is wording only. Council record2026-10-28-recurring-jobs-proposal-v3-8f6f6e85-READ.md current reported SHA256c78ed8260719b0aeaaac94d94c3ce37cb1f5ba897cc81315aacebf91157785bf.

[Exact one-page operator proposal](https://github.com/matorclawson/org-zeroemployeeorg/blob/0b5c9820142b1b8c7b39b471960ba8804e210bd2/projects/zero-employee/migration/cleanup-receiving-20261025-2150/recurring-jobs-operator-proposal-20261028/PROPOSAL-DRAFT-v4.md). It is a proposal awaiting operator choices, not an installed job or an implementation grant. Pagev4 is preserved unchanged.

Owner inputs received:Connect124227/ans_2f3a33f identifies actual missing standing grant, unsubscribe read, connection enrolment and permission boundaries. ProfRodOps124557 confirms source/data ownerprofrod, DBsignup consumerPRownerDesign, and content-only role for ProfRodOps. These facts are owner/static reports, not Root current production reads. Data/job authority and active execution owner are explicitly selected before any activation.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| One-page proposal | Written and CouncilADEQUATE before14:00 | Exactv4/10145381; ans_32748007 | Architect delivery before14:30 | Runtime |
| Operator decision | Pending, not assumed | Four choices on page | Approve/decline job, narrowD3 lift/hold, limits, owner | Operator via Architect |
| Actual recurring work | Not implemented/active | Missing wake/read/grant paths explicit | Approved design/source/gate/review/dryrun/activation | Runtime/Messenger/Connect |

No provider access, secret read, Supabase/Loops write, recurring schedule or scheduled-owner wake was created. Existing normal Messenger hooks carry the operator decision through Architect; no timer or autonomous implementation is claimed. Original Runtime instruction-rule docsPR qualification remains a separate active item, not a reason to delay this completed proposal.
