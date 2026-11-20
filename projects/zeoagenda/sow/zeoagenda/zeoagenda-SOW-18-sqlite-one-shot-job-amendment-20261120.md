---
sow: zeoagenda
n: 18
rev: 35
supersedes: 34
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
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda/worktrees/zeoagenda-maintainer/zeoagenda-SOW-17-one-shot-jobs
branch: zeoagenda-maintainer/zeoagenda-SOW-17-one-shot-jobs
last_host: mac-mini
last_head_sow_repo: f36336805bba27755661cf605e2532ed9a1df66e
last_head_work_repo: 1bc37b322ac4c02290da607f8fb1dc2ca256105a
restaufwand: 6
restaufwand_unit: hours_estimate_source_and_review_not_deployment_or_spend_allowance
done_when: "Typed durable one-shot create/inspect plus fixed authenticated callback dispatch, replay/unknown/expiry/restart and meaningful controls; exact Linux fullgate; zeoreviewer and zeoreviewer-cc; signature/merge before installation claims"
your_next: "Receive exact native module/format preparation and focused tests, repair evidenced failures, then freeze for full Linux qualification and paired readers"
worktrees:
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda/worktrees/zeoagenda-maintainer/zeoagenda-SOW-17-one-shot-jobs
    branch: zeoagenda-maintainer/zeoagenda-SOW-17-one-shot-jobs
    purpose: Approved minimal Agenda-only job service source; no reschedule or social credentials
    status: active
---

# SQLite-only one-shot job service amendment

sow: zeoagenda-SOW-18 rev35; continues the SAME approved one-shot source line and existing SOW-17 worktree/branch. This additive record supersedes SOW-17 rev34's proposed JSON architecture and path list before any source freeze. The earlier flat-state prototype is preserved as unqualified historical evidence, not a deployment path. Architect ans_469910264ed4b7fe approves typed SQLite; Runtime ans_47ebc3a9cc0b637a receives the corrected design only.

One jobs-only daemon, one SQLite database for jobs, attempts, original request dedupe and callback receipts. No JSON mirror or timer shadow store. Explicit jobs-only flags reject legacy state, credential-registry and Runtime socket flags; legacy temporal APIs remaining in source are not approved for another production service instance. No migration or legacy authority is inferred.

Corrected exact source ownership: new internal/jobs/jobs.go, store.go, transport.go and jobs_test.go; cmd/zeoagenda/main.go mode selection; cmd/agenda/main.go fixed jobs client verbs; cmd/verify-mutants/main.go additional jobs controls and source-boundary coverage; go.mod/go.sum only pinned pure-Go SQLite module graph; docs/ONE-SHOT-JOBS.md; CHANGELOG.md. Existing internal/agenda/store.go, reminders.go and app server are unchanged. There is no Runtime source overlap, host mutation, credential issuance, installed callback, or social effect.

Actual source commit 1bc37b322ac4c02290da607f8fb1dc2ca256105a was committed and normal SSH pushed to the own matorclawson fork feature branch on November 20. It remains UNFORMATTED/UNCOMPILED draft with no native qualification. New meaningful tests include transactional claim and receipt failure, unknown preservation, restart leases, isolation, quotas, malformed requests, callback identity and concurrent dispatch. Dependency/format prep and focused tests requested from Connect using pinned draft-source.tar SHA256 1ab1844e34716f2cb2bfced4bb6237bf43d4556ce5fc31b0419712afa4d896f4. No Go commands run on Mini. SQLite dependency choice is not transferred Messenger qualification.

The proposed immutable service credential profile has distinct schedule and dispatch token hashes plus a separate callback bearer credential reference. These are service identity inputs requiring Runtime/operator acceptance, not social credentials, borrowed identity or a device-grant exemption. Callback is one private same-service-user Unix socket and fixed POST /v1/agenda/publish-due; no arbitrary URL. Consumer must durably dedupe and acknowledge complete event intake before returning an exact receipt. No installed account, UID, root, credential or timer is claimed; Rescue prepares and operator applies.

Fixed worker argv remains agenda --socket ABS_SOCKET --token-file ABS_TIMER_CREDENTIAL jobs-dispatch-once --limit 1. Scheduler owns the host-timer descriptor; worker calls only the daemon, never SQLite. One-shot only, no cancellation/reschedule/recurrence. Original replay and fresh-key conflict prevent ambiguity escape. Max four attempts, stable event identity, ten-second claim lease, two-second callback, five/30/120-second retry delays, at most 300-second window. Receipt means durable consumer intake, never published content. Social approval remains Connect policy.

Next source checkpoint 20:30Z, review target 23:30Z, exact Linux qualification/read receiving target 02:00Z November21, all conditional and misses reported. Both booked readers are zeoreviewer and zeoreviewer-cc. No new job queue, actor or independent dispatcher is created by this record. Current own actor executing; native prep requested but no admission/result held. Records via established Ledger carry, not bypassing the blocked whole records branch. Source must pass full make verify, both readers and Architect signature before normal merge; installation and non-publishing real callback are separate acceptance steps.
