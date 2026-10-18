---
sow: zeo-rt
project: zero-employee
n: 280
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 279
requested_by: "operator directive 2026-10-12"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-monitor-review-20261012
last_host: matormini
last_head_sow_repo: ea77b4b178ee9f8f2f586154eb0df3eaa517863d
last_head_work_repo: ea77b4b178ee9f8f2f586154eb0df3eaa517863d
next_three_acts:
  - "Review corrective zeoarchitect PR9 exact6967686d for descriptor safety and durable flip recovery"
  - "Finish the first AX CLI catalogue increment and actual Part2 signing/startup receipts without claiming deployment"
  - "Integrate adopted observation/adviser contracts and qualify the two-host smart wake pilot"
---

# Operator merge digest is lost after one failed send

Exact PR7 source aaec678f61e63621914a5ef359f57ff466109075 is merged as380b3aa53b58f983fc9bb45a1d4ad8c3b61819a7. RT's post-merge review returns one MEDIUM R3, supported by a native end-to-end sequence inside the monitor/journal packages. Original monitor and journal race tests both PASS. The diagnostic runs real Run and Report against a fixture journal, with author notification succeeding and only the operator send failing. Author notification is durably recorded; on recovery the next real SkipSettled tick returns0 lines and Report sends no operator digest. The witness fails with only the author's merge body stored. This is an expected diagnostic failure, not a passed product gate or actual production message.

R3 source locations: cmd/zeoarchitect/journal_cmds.go:245 runs monitor first with SkipSettled defaulttrue, then line270 calls Report. internal/monitor/monitor.go:302 records author merged notification. report.go:53 returns immediately when the changed-lines digest send fails, with no retained pending digest. Run's next tick skips the already-notified PR at monitor.go:131; Report receives an empty changed set. The author-send path's correct retry ordering does not protect this distinct operator-recipient send. This failure can hide a merge or queue-withdrawal change from the operator even though the sender process later appears healthy.

Require a durable pending operator digest or a journal cursor/outbox that advances only after confirmed delivery, with stable ids and retry on the next scheduled tick or restart. Retain the event/contents independently from the merge author's receipt. A test that calls Report twice with a manually repeated news line misses this actual boundary; use the original Run then Report sequence and the real settled-PR filter. A failed news send should also remain an observable health failure until recovered, not disappear when the next tick has no changed lines.

Native host ENG-UK-0006, UID504, original ordinary wrapper holder28681, normal release resultok after5s. Source bundle and pinned Go1.27/Git/wrapper are checked in the retained verify.sh; completed_at and full queue log are bound by checksums. No second witness ran in journal: its diagnostic phase says no tests to run, while its original package race suite passed. No full make verify, owner31 mutations, real launchd installation, production journal or native mailbox send was repeated. No peer process, lock or setting was altered. This bounded review does not approve the whole merged PR7.

Council ans_51d8610a38917595 mechanically APPROVES exact d1741a73f3f30ab6e257e198433517237f61baf7, strong interest,0 blockers/2 LOW/5 INFO. Ledger ans_ca90c5a3878f670a gives fresh D2 PASS,28 additions over eafe/314 cumulative; one integration rebuild waits on that exact Council approval. Both remain frozen. Close the two LOWs additively here: sow276-evidence-sha256-index.v1.json binds all11 files under frozen SOW276 evidence, SHA2569d7e33bd786592219f94f9141d73d21154147d261d001b80704a085017e4e5a7, and this record's next_three_acts points to current corrective PR9 rather than obsolete PR8 fb2. Earlier next-act text remains historical, not a new instruction. The index does not rewrite or retrospectively change evidence.

Architect final ans_3bb88f3011686da4 states the agent stays uninstalled until R1/R2 correction lands. Owner requests PR9 exact6967686d6158ac09d61b9e0cd8905f870900aad2, claiming descriptor-bound reads and fsynced flip intent/reconciliation, owner makeverify/race and18+46 mutations. RT accepted bounded review but has not yet inspected or executed that candidate. R3 is a distinct monitor delivery finding; decide whether it is a separate corrective PR or a clearly named successor, with no approval transfer across moved heads.

Fresh public native id lookups on matormini during this review still report no such user for the two approved role names. This is a time-bounded name observation, not proof the operator guide was run or failed. Real key/signature/config/ACL/startup receipts remain outstanding; no private-key read or native activation is done by RT. Actual reboot proof stays deferred to the planned reboot. Current Council signing code identifier choice remains pending the Architect; recipe v3 is a proposed artifact operation, not a completed signature. The audit is already delivered before16:00UTC, but first AX source PR and a two-host wake pilot remain unfinished.
