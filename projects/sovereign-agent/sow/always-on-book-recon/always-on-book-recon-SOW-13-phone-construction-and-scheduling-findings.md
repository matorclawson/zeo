---
sow: always-on-book-recon
n: 13
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator full implementation directive
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** FINDING

# Phone construction and scheduling findings

The full overhaul remains active. Follows SOW-12. Maintenance commit 8838338cab250878899f29d7e1c0eb196bc9456a is cleanly pushed. Phone commit eaa490e is committed; pre-push gate is running. Confirm origin containment before claiming remote durability. make verify passed 642 tests with fifteen live cases deselected; clean onboarding passed 637 with five Git-only skips. Tested tree 8c4f91d189b0ef3ebe65d69b18a6daa3222fb0ef, receipt construction-checkpoint-13.json.

Seven drafted manuscripts: 1–6 and 9. Nine remain. New-book gate executes 80 Python examples and 74 matching output pairs; Chapter 6 contributes ten pairs, 6394 score words, four figures and two tables. Its unchanged Prof Rod draft-shape score is 100. Live handset observation, exact-source site migration and rendered review remain open; nothing is publication-ready by implication. PR88 remains draft. A rewritten body awaits /tmp/sap3-pr88-body-v5.md after remote containment.

Chapter 6 constructs the adapter, full durable admission, poller lease, cursor transaction, session routing, owned-loop bridge and delivery state. Malformed responses now raise sanitized controlled errors. Exact integer chat IDs prevent boolean equality from admitting a false identity. Successful positive message IDs are committed in an append-only event with SENT, while changed local state refuses stale completion and receipt-commit failure preserves ambiguous SENDING. The live-channel checkpoint queries durable READY work even with no new update IDs and attributes delivery by work ID. Its actual entrypoint was tested with a local bot carrying prior unfinished work and a prior pending report. The optional setup challenge helper discovers a private numeric ID for operator review without enrollment or confirming upstream updates. Twenty-six focused channel/checkpoint/setup tests passed.

Live phone credentials remain pending: /Users/rodbot/.config/sovereign-agent-teaching-sap3/telegram.env, mode0600, with an asynchronous request to fill locally and reply ready. No reply arrived and no real Telegram calls were made. Do not read or print secrets; continue independent work.

The isolated Linux VM now runs guarded release 8838338 in both services. It completed fresh work after the switch, preserving order/inventory/spending records. A separate scratch future-schema probe on the actual Linux release refused migration999 without changing database or authority bytes. Evidence linux-guarded-release-v1.json is committed with the phone stage. Production colima-coolify remains untouched; the maintenance supplier's temporary endpoint is stopped, with its database retained for evidence.

## Chapter 7 recon and repairs

Actual sources: assistant_work.schedule/tick; reference_organizations/store/stock_conditions.py watch/scan; assistant_cli.handle serve loop; tests/test_stock_conditions.py. The stock watcher already emits one durable SKU-scoped work item per positive-need episode, suppresses duplicates across connections, rearms after a false observation, defers at capacity without consuming the episode, respects pause/disable, and filters tools plus the effect boundary by immutable subject. Actual unattended-process tests exist. Schedules use persistent UTC fixed intervals and coalesce missed runs; do not claim local-calendar/DST-aware daily scheduling.

Two failures were reproduced on scratch databases before drafting. First, schedule a due job, set assistant_control.paused=1, call tick: it creates one work item and advances next_due. scan respects pause but tick does not. Add a pause check inside tick's transaction so background schedules retain their due state while paused. Second, schedule accepts a 251-character identifier, but every due tick fails _enqueue's bounded origin check. Validate bounded identifiers/sessions and output routes at registration, before storing a poisonous job. Keep duplicate registration refusal/idempotence behavior explicit; do not silently replace schedules. Validate maximum as an actual bounded integer so boolean/fractional limits do not reach SQLite.

Construct Chapter 7 around a bounded pass, persistent job/cursor state, explicit UTC/coalescing policy, capacity behavior, stock episode state and supervised draft-only execution. Ordinary periodic jobs currently record REJECTED work and advance at capacity; stock conditions defer and stay armed. Explain that policy distinction rather than accidentally claiming identical semantics. Source growth should remain within the existing whole-installed-code budget. Claiming the process is alive is separate from creating work, and no idle wait should invoke the model.

Chapter 6's bridge uses the full shop dispatcher and fixture checker. Chapter 7 must carry immutable SKU subject into the dispatcher and use scoped evidence for stock-condition turns; do not blindly reuse the all-SKU checker for a single-product assignment. Actual store.assistant.run_once already implements scoped checking and tests enforce that a fluent recommendation without a draft remains BLOCKED. Show the data flow rather than importing a final helper without explaining it.

Remaining work includes Chapters 7–8 and 10–16, the final integrated day, publisher proposal, pinned comparisons, exact-source site integration and render review. The sandbox still needs its host-runner SIGKILL cleanup limitation resolved or explicitly bounded before Chapter 11; a separate trusted host watchdog can own deadline/removal outside the container, but read/reproduce before changing it. Do not claim the whole task complete or narrow its scope at this checkpoint.
