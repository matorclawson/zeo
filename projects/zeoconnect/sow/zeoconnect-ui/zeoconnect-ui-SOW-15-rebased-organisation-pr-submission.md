---
sow: zeoconnect-ui
project: zeoconnect
n: 15
rev: o
schema_rev: 17
genre: sow
created: '2026-10-17'
updated: '2026-10-17'
status: DESIGN
lifecycle: RECON
execution_id: ZEOCONNECT-UI-SOW-5
requested_by: 'latest operator inbox/PR/execution instruction; standing Architect ans_4df3ba0d120737c3 after #154 merges'
supersedes: n
issue_first: true
done_when: 'One organisation-only fork-to-gold PR is open with exact sow first line, numbered fragment and full gate at final committed head; evidence published; council and Architect informed; non-final inbox messages answered'
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/organization-pages-20261017
records_branch: records/zeoconnect-ui
last_head_work_repo: 7b002e1bb9242b6989387c765aea20bbd6a232c0
last_head_sow_repo: a4ae434cea0490756aac0afe097a60856e80cd1d
last_host: Mac-mini.local
restaufwand: 3
next_three_acts:
  - 'Complete inbox-history replies and full gate/browser refresh at the clean rebased organisation head'
  - 'Recheck sole slot, push gated rebase with lease, open one draft PR to obtain number, number fragment and fully gate final head before push'
  - 'Publish exact final-head evidence and ready PR; notify council through Ledger with one consolidated delta and update Architect for guidance'
---

# SOW 15: #154 merged; execute the organisation PR order

Latest housekeeping found both checkouts clean. The complete inbox history is audited, including acknowledged historical non-final messages, for the operator's reply-all request. Reply to those remaining non-final messages; final Ledger receipts explicitly requesting no answer are read without generating receipt loops. New Ledger receipt ans_89f89698e90ad5e5 confirms the scope question was routed once as msg-zeo-ledger-20261017T173006Z-6acffa. It gives no scope advice or source approval and says the council answer comes directly. No duplicate scope question.

Product #154 merged at 2026-10-17 17:27:20 UTC, merge commit b2e0b2b2846e9389b45a5b3a127ac271c98d0b5d, signed source head 4e70d15012d031e44a149048975f7e528122bf86. There are now no open product PRs. This satisfies the Architect's explicit standing condition to open one organisation PR: do not wait for another permission or treat a pending scope discussion as a new source-approval requirement before opening. The eventual PR remains the council source-review request; approval is still required before merge.

Fetch/rebase completed without conflict. Source 7b002e1bb9242b6989387c765aea20bbd6a232c0 is the organisation-only patch on new main b2e0b2b. git range-diff marks it equal to owner-reviewed 26da14c7: no product/test/CSS change beyond the base. Keep A/B excluded. Repeat the two source-bound mutations, full gate and local synthetic browser walk on this rebased source, preserving the original evidence. No migration added by UI; upstream #154 migrations remain maintainer work.

Open ONE fork-to-gold draft PR only after that committed head passes the full gate and is pushed/read back. This obtains the actual PR number without guessing or reserving another slot. Rename the temporary fragment, commit with sow: ZEOCONNECT-UI-SOW-5, fully gate the new final head before pushing, then publish final evidence/update body and mark ready. Both PR body line1 and every commit use the minted SOW5 line. Send one consolidated council delta if the final change beyond the base is only the fragment rename; do not request multiple source reviews. If the sole slot is occupied again, coordinate with Architect rather than open a competitor.

Continue current minted SOW5; no new runtime mint is needed. Parent UI charter remains ACTIVE. Next objective is the reviewable, fully gated organisation PR, then address review and seek Architect guidance for the separate later A/B slots. No source approval by silence, gold push, merge, deployment, provider/production/credential, control/pin/allowlist or applied-migration action. All decisions/ruling requests this session are filed in the SOW chain: yes.
