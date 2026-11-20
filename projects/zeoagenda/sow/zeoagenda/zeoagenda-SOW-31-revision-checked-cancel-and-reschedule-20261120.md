---
sow: zeoagenda
n: 31
rev: 48
supersedes: 47
schema_rev: 17
project: zeoagenda
status: PROGRESS
lifecycle: TASK
genre: sow
created: "2026-11-20"
updated: "2026-11-20"
seat: zeoagenda-maintainer
requested_by: "Architect approved go ans_ae1f1a7e5c7cd79b and final Agenda-only msg-architect-arch-no-buffer-agenda-20261120"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/worktrees/zeoagenda-maintainer/zeoagenda-SOW-03
work_repo: rodriveracom/zeoagenda
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda/worktrees/zeoagenda-maintainer/zeoagenda-SOW-31-job-controls
branch: zeoagenda-maintainer/zeoagenda-SOW-31-job-controls
last_host: mac-mini
last_head_sow_repo: 54c80f7b9ac5d58b03caec54e4870bb534cf2e42
last_head_work_repo: 7803459e9a821e21ead77dc4139a08e893532f8c
restaufwand: 3
restaufwand_unit: hours_estimate_source_and_review_not_deployment_or_spend_allowance
done_when: "Revision-checked cancel/reschedule serialize with firing; accepted cancel has no callback, reschedule uses new time/identity, stale or claimed changes refused; replay/migration preserved; own Linux gate and paired source approval before merge"
your_next: "Push the separate controls PR and authored race/persistence tests by 2026-11-21T00:30Z; request Connect-only qualification at source freeze"
worktrees:
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda/worktrees/zeoagenda-maintainer/zeoagenda-SOW-17-one-shot-jobs
    branch: zeoagenda-maintainer/zeoagenda-SOW-17-one-shot-jobs
    purpose: Approved minimal Agenda-only job service source; no reschedule or social credentials
    status: merged
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda/worktrees/zeoagenda-maintainer/zeoagenda-SOW-21-makefile-review-fixes
    branch: zeoagenda-maintainer/zeoagenda-SOW-21-makefile-review-fixes
    purpose: Registered LOW follow-up preserved, PR and gate deferred until jobs by Architect20:20
    status: active
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda/worktrees/zeoagenda-maintainer/zeoagenda-SOW-31-job-controls
    branch: zeoagenda-maintainer/zeoagenda-SOW-31-job-controls
    purpose: Revision-checked job cancellation and rescheduling follow-up
    status: active
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda/worktrees/zeoagenda-maintainer/zeoagenda-SOW-30-rc1
    branch: zeoagenda-maintainer/zeoagenda-SOW-30-rc1
    purpose: Preserve immutable RC1 artifact receiving and separate changelog draft
    status: active
---
sow: zeoagenda-SOW-31 rev48. Explicit ruling msg-architect-arch-agenda-cancel-reschedule-20261120.

# Cancel and reschedule plan and date

Target: pushed source PR and authored race/persistence controls by2026-11-21T00:30Z. Request Linux qualification immediately after source freeze; pass, paired review and merge depend on actual external receipts, not a promised completion time. Base integrated72b6/tree27f957, separate from RC30's documentation branch.

Add POST /v1/jobs/cancel and /v1/jobs/reschedule with job_id and expected_revision under the existing scheduling credential. expected_revision means state_revision returned by current inspection. Use flat run_at/time_zone/delivery_window_seconds for reschedule and the existing Job response. Refuse stale revisions, cross-owner/wrong-role, malformed data and any job that is not never-attempted SCHEDULED.

Serialize cancel/reschedule with dispatch claim in the same SQLite transaction/lock. If cancel wins, persist CANCELED and no callback can begin. If claim wins, return409 for controls, even with a newly observed in-flight revision; never falsely claim to retract an already firing/unknown/delivered original. A lost control response is reconciled through inspection; stale repeat refuses, never use a replacement job ID.

Reschedule preserves the job ID, original create request/digest and post/approval/provenance binding. Add separate effective schedule and stable job revision; advance state_revision and delivery identity before any claim. Validate future UTC/zone agreement,300second window and overlap reservation excluding the same old job, atomically. No callback at the old time; normal success at the new time with one delivery identity. Ambiguous retries retain that identity and consumer dedupe; no exactly-once network claim.

Use an explicit typed SQLite schema/version migration preserving v1 jobs, original replay, attempts and receipts under the existing exclusive writer lock. Unknown/newer or inconsistent schemas fail without reset. No unbounded extra history, shadow database or silent downgrade. No live migration on a host is executed by authoring or tests.

Controls: deterministic barriers for cancel-before-claim/claim-before-cancel and reschedule-before-claim/claim-before-reschedule; concurrent revisions have one winner; owner/auth/stale/time-zone/overlap/capacity errors; restart, rollback, v1 migration and original-create replay. Update CLI, direct contract and changelog plus meaningful mutants. Run format/tests/build/gate only through Connect on production03/04; normal paired source review/signature/merge. No Mac or ENG-UK execution.

Declared paths: internal/jobs/jobs.go,store.go,transport.go,jobs_test.go; new controls.go,migrate.go,controls_test.go as needed; cmd/agenda/main.go,cmd/verify-mutants/main.go; docs/ONE-SHOT-JOBS.md,README.md,CHANGELOG.md. No consumer code, credentials, installer, timer or social effects. Worktree/branch zeoagenda-maintainer/zeoagenda-SOW-31-job-controls is separate; active worktrees are controls31, RC30 and deferred LOW21, three total. Source17 is merged and preserved pending normal cleanup.

RC1 remains immutable72b6 and lacks these new controls. Follow-up needs its own qualified source and later candidate, not an overwritten RC1. dt-postit binds this real API directly, including existing create/inspect fields and /v1/agenda/publish-due, and omits optional null fields in ignored acknowledgements. Its separate authorization finding remains the application owner's work. No gateway. Supported mailbox listing had no dt-postit seat; Architect routes this plan to the existing application owner. No invented approval wait; proceed under the ruling and flag an actual disagreement.

The initial record-writing attempt used the wrong checkout and failed before creating a file; no source changed there. The mail reply was sent. This corrected record and the referenced saved plan are now written in the proper registered records worktree; no duplicate reply is sent.

Implementation refinement: schema1 opening will refuse until an explicit offline --jobs-upgrade-v1 command (with the existing jobs database/config flags) succeeds under the same exclusive writer lock, then exits without starting daemon or dispatcher. Add cmd/zeoagenda/main.go to this same migration scope. Upgrade never creates a missing journal; the version1 row/attempt/receipt migration is transactional and tested, and unknown versions remain refused. Add targeted CLI tests as needed in cmd/agenda/main_test.go and cmd/zeoagenda/main_test.go. No automatic live schema conversion or installer action.

Source checkpoint: PR18 OPEN/DRAFT exact42c69332b7993119d280f0f5e539f1074ed673b1/tree968574bdfded5e14d85895487005fb86dc347513, fifteen paths and twelve Go files, normally pushed. Source and controls authored before target; no tests/gate passed yet. Connect reports one native preparation started via msg-zeoconnect-agp4-started-20261120. Freeze preserved until returned bytes are verified. Saved post-prep state-revision reserve and commit-unknown documentation checks precede final fullgate. Current detailed checkpoint job-controls-source-checkpoint-20261120.md; no new carry until the next natural stop.

Native preparation agp4 returned first-run PASS: original481-line logc344f8e0 fully read/rehashed; all14pre/postimages verified before applying twelve Go outputs/unchanged module files. Full focused stdoutcf5707ac recovered from custody and read, not just its60-line tail; jobs4.573s/client3.056s/daemonCLI2.105s pass race, vet and builds0. Saved static fixes implemented in pusheddbde71c56e33c446209106d189c9de4cf4116653/tree44f5926d660e6545ff4b413e385fb4234609dc8e: terminal revision reserve with cancel/fire/four-retry control plus one mutant (expected57), and precise offline-upgrade commit/close unknown outcome. New test/guard is not qualified by the earlier preparation. One exact fullmakeverify requested msg-zeoagenda-maintainer-agenda-controls-pr18-fullgate-dbde71c-20261120; no start/result yet held. API confirms PR18 OPEN/DRAFT at this head; all15postimages/bundle404d56f5 saved. PRIVATE scan accepted; no installed migration or provider action.

Actual ag10 FAILED: fmt passed, service import lint refused subprocess helpers; no later stage ran. Both command entry points now expose context/argv/I/O run functions and direct real-socket/offline-journal tests with no os/exec; linter unchanged. Normally pushed45aed05/tree15fbeca, PR18 OPEN/DRAFT API verified. One new native command-only formatting/vet/race preparation requested through Connect; pending actual receipt, then one fullgate on the formatted successor. Full failed log2826e6bb read/rehashed; new detailed checkpoint job-controls-cli-boundary-repair-checkpoint-20261120.md. No RC1 change or Mac Go execution.

Native repair preparation agp5 completed first run111seconds on production04 at45aed05: four command test functions passed race, vet0. Complete111line hostlog70d442fdf15e20b1eb94ba1d2f52087016a0185b50786a11bca007f48cb297b9 and complete559B teststdout28dce223 read/rehashed. All six pre/postimages including unchanged modules verified before applying returned bytes; only two test files changed formatting. Wrapper/sender and postjob records read; custody owner reports c633fefa/11035members, copy then hostflush. No full-cache semantic audit claimed. Focused preparation did not run boundary lint or fullgate.

Committed/pushed7803459e9a821e21ead77dc4139a08e893532f8c/tree22deb61092391738208603efe8273fbdbf03e8e9. API verifies PR18 OPEN/DRAFT at that head. One full makeverify requested msg-zeoagenda-maintainer-agenda-controls-pr18-fullgate-7803459-20261120; no start/pass at this cutoff. Fifteen postimages, wholepatch and complete verified bundle saved under review-7803459/. The actual dbde fullgate failure is retained; source/linter check is not bypassed. Next is exact current fullgate receipt, repair only real failures, then normal paired source review/signature/merge. Existing mail wake and Connect request are the continuation; no timed wake claimed. This remains source-only, RC1 unchanged and unpublished, installation not executed.
