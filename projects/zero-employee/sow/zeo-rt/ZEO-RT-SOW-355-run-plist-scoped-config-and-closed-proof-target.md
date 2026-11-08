---
sow: zeo-rt
project: zero-employee
n: 355
rev: 1
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
supersedes: 354
requested_by: "operator directive 2026-10-13"
status: BLOCKED
lifecycle: HANDOVER
done_when: "Current role-authenticated scoped plan -> exactly one intended open approved proof candidate; operator snapshot before actual proof merge, signed run plist and exact scoped config installed/readback; approved7a source remains unchanged"
restaufwand: 2
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: 090b4c23326697ad62b20232439752fb6d53c2fe
last_head_work_repo: 090b4c23326697ad62b20232439752fb6d53c2fe
next_three_acts:
  - "Return exact run plist/config-v2a hashes and current merged proof-target blocker to Architect and Ledger"
  - "Receive actual current scoped plan and an open intended proof target; do not infer complete candidate counts or install a config"
  - "Keep7a source handoff exact and snapshot-before-proof constraint intact while addressing the separate mount design review"
---

# Source-bound live invocation and exact one-word plist correction

Architect msg-architect-20261013T023109Z-cf5c6f and Ledger ans_e489293fe9d79766 request the one-word run plist confirmation. Installed executable buildinfo independently identifies unmodified zeomerger source b7b50d581b64792516eb87a65831ef2836f76606, module version v0.0.0-20261012221516-b7b50d581b64. Exact-source cmd/zeomerger/main.go:208 sets cfg.Live to fc.Live AND mode run; cli.go:138-141 documents plan never merges and run one full pass. internal/merger/merger.go:401-446 iterates and merges EVERY allowed candidate, no max-one switch. No Merger application, keycheck, plan or run was executed by RT.

Fetched run plist from org-zeroemployeeorg@dadf04ffcf0d8c66ad42c5b105f763d6b2b93a82:projects/zero-employee/handover/part2/org.zeroemployee.zeo.merger.run.plist. Full sha2569122c05c4ed8a2b62b52a0a7e0c08e87f5fcf59e5dd70a6395df4243231da138. Installed plan plist is7ebb5dabff6461db66bc15f58affc46c330b1874e63695e5199f53a279ee7144. Byte assertion proves replacing its sole plan string with run produces the exact fetched file; plist parsing also matches every field except ProgramArguments[1], and installed plutil syntax returnsOK. Label remains org.zeroemployee.zeo.merger; all principal/log/config/interval fields unchanged. Invocation is /usr/local/libexec/zeomerger/zeomerger run -config "/Library/Application Support/zeomerger/config.json", with an actual live config. Root/operator installation and service action remain separate.

# Scoped config prepared; selected proof target is already merged

Architect msg-architect-20261013T023707Z-f66309 narrows proof scope to rodriveracom/zeonewsroom only for39, widens only after actual proof readback. Source loadConfig main.go:143-147 rejects interim.seats mappings outside repos, so narrowing repos alone is invalid. Initial uninstalled local/staging draft config-v2.json retained as obsolete preparation evidence; do not use it. Corrected new file config-v2a.json narrows BOTH repos18 and interim.seats17 to zeonewsroom, sets live=true, and preserves every other value. Repo id1358566111, unchanged-base policy, seat prefix zeonewsroom/ remain exact. No arbitrary base policy or new grant is introduced.

Public stage /Users/Shared/zeomerger-config-v2/config-v2a.json, sha256c9f8b8af7a9468300f5c5e8b688135924ee1cdbf80def6083577d07878644a99. One-line diff against actual installed/stagedv1 sha25607d866a1d9c15aef233ffbaf0aa8800d56edbbe608a489128d751831cffc8a6d: live false to true; repos18 and interim.seats17 to only rodriveracom/zeonewsroom; every other value unchanged. Exact run plist is staged beside it. These are public review artifacts, not installed root configs or an activation go-ahead.

Fresh actual GitHub metadata02:41:45UTC: zeonewsroom39 is CLOSED/MERGED since02:09:13UTC, merged_by rodriveracom, merge commit ca4721e3e891da420be18115f50a4a14dd61ac41, head8b559bf84b2b487e9a8e35c24f91e01aaba7ac80. It cannot be a new live proof merge. Installed source Decide refuses PR state closed if it reaches that check. Existing human merge is not a mator-merger proof and cannot satisfy7a merged_by gate. Complete37-candidate role-plan count remainsUNKNOWN: the protected journal is EACCES to rodbot. Do not substitute public PR readiness or trusted approval for private register/receipt/approval/veto/base/provenance readback. Owner/operator must supply current metadata and an open intended proof before activation; a scoped role-authenticated plan must show exactly one would-merge for intended repo/PR/head, with all other actions unable to issue a new merge. The role's existing plan may append journal receipts but performs no merge, whatever the config's live flag. RT does not impersonate the role or read keys.

# Approved7a source courier, independent of activation

Council ans_88d5118b37892780 APPROVE exact8ddbf49622d443655489bc41cf5bc7ee70f07119, source qualification only, zero findings/fourINFO; mandatory actual-org/updater comparison LOW nowCLOSED. Native23fixture plus2realparity groups and source integrity alreadyPASS. No extra test or source edit is justified by nonblocking INFO. Byte-identical SOW351 packet staged at /Volumes/ZeoWork/zeo-rt/operator-7a-qualified-courier-20261013-v1/packet; its SHA256SUMS fullsha54602b819f91214a3d4bd7baa92ae0c98b1813a2e8e791ecdd471ef2477f9dca, manifest remains9c6322ca51690e9ede9a791319c724e8c726c989c7946a64228a5ed4ab21fba4. Handoff states immutable README's pending wording is historical and the exact reviewed source is approved.

Important sequence from approved helper: apply independently requires actual proof merged_by mator-merger[bot], exact merge SHA and merged_at greater-or-equal to snapshot.created_at. Perform approved read-only7a snapshot BEFORE first live proof; if a merge predates snapshot, obtain a later actual post-snapshot proof, never weaken the gate.6.1 still performs no ruleset mutation;6.2 apply follows actual proof and explicit attended operator invocation. Restore uses preserved snapshot and transaction and is a separate decision.

Ledger ans_e489293fe9d79766 gives D2 PASS exact8ddbf496 against maine4efbfe1/v22:850cumulative additions,197overbc410. Frozen bc410 integration is unchanged. Council source-only verdict does not automatically approve all197 successor documentary additions or mount/live scope. RT has returned that distinction.

Rasa-bench named blocker AX-LIVE-RUNNER-MISSING sent msg-zeo-rt-rt-ax-live-runner-named-blocker-20261013-v1: no adopted local fresh isolated runtime, qualified base and owned teardown with ZeoWork storage. Owner decision/venue prerequisite remains Architect's existing runner request; no invented date, paid call or service change.

Separate Council design review ans_40ed21a483a41f84 REQUEST_CHANGES1MED4LOW has been read: readable pins/live/NOWAIT/deadline/parentdev/re-pin gates are closed, executable/helper root custody and typed contract remain corrections; Council and Merger actually keep state internally and must be removed from external-volume guarded-writer inventory. Correction belongs in next separate mount design, not a change to these approved7a or scoped config artifacts. No detector build, TCC probe, root/config/service/private-key effect here. All decisions/request boundaries in this phase are filed: yes.
