---
sow: operator-runtime-restoration
n: 61
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 7
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator renewed continued recovery 2026-09-10
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW 60 at e7e07ef1. Operator renewed continued execution. Root remains Principal under judge-dredd oversight; this checkpoint records ongoing work, not completion.

Go review v2 PASSED at b43b2bfae3990b5424dd7e1255e8bfd1d939d953, request 1869adf0f6bb1b84730c7f0f1bca309b8dd5948a1a4c63aa08bf9f3d2ba97b6c completed 10:57:40.355847Z. Whole 5178-byte log verified SHA256 ffc3af70ac74e6c0a47502dce9452a1e795331a16cd320c8722344ee833fba4e. All 31 Go packages passed format, vet and race checks. This is not the full Python and Go gate.

Independent recovery v1 FAILED at e62ba06b367c0c4deedcca19a627cce84e0e240c, request 01d3f7616ba37a444fb0943805d32082c60d48e1fe8415d79839060862165b81, completed 11:13:33.966598Z. Whole 22212-byte log verified SHA256 9f6d45101d3fdfec5cae1127cda46132a3e22870ae8472655736cf6787172162. Six checks passed: independent multiprocess bootstrap and promotion each had exactly one winner; heartbeat could no longer undo retirement; actual SIGKILL after canonical bootstrap commit left an owner recoverable by default resolve, list and load; retired row loss preserved retirement; registration could not redirect a missing owner's binding. Three failed: existing mismatched projection supplied an unapproved thread with workspace-write; canonical retirement failure was swallowed; failed retirement projection left public load active.

Canonical-first lifecycle repair 8e566795b75ad9d41c6599a834f2a6e19c731dac closed the swallowed canonical failure. Unchanged recovery v2 FAILED with seven passes and two failures, request dfab9f4bd07fa8e7b246c5aa86b026e038b5a5080e2c390706725300535866bd completed 11:21:40.939183Z, whole 22109-byte log verified SHA256 6675666e8c2e3290f00dd99babc3fdfe605d256497c602e78543108b4e0fdccd. Both existing-projection defects remain: mismatched address still receives authority, and public load still reports active after canonical retirement when writing the projection fails. The harness's label 'canonical retirement did not precede its projection' overstates the observation: actual evidence is public load active; the reviewed diff DOES put the canonical commit first. The remaining reader must reconcile stale PRESENT rows, not only reconstruct absent ones. Root relayed this distinction to Master. No test baseline was relaxed.

The real old-reader A/B proof PASSED at e62ba06b, request 4e7ab6d5d8f2e62a98ccdb9c720d74e278d6007889731a3de6d2bccfdb515670 completed 11:15:16.789062Z. Whole 9625-byte log verified SHA256 edb4003a7329258027eddbceb86adb07e4865811904d52d98ef7de0b6a27bc3f. The fixture first built clean accepted35 revision35b7d99 in Linux, checked independently supplied binary digest6573ec517a90887dc83bbae81dccf01bf00a1b1d292174d8d263dea841109259, and checked embedded revision and vcs.modified=false. Scenario A confirmed refusal on surviving original-provider liveness; scenario B confirmed the real old reader advances blindly and candidate detection identifies the live replacement hazard. Root caught the original macOS-only digest precondition before running; fixture commit1170787 binds the Linux artifact explicitly. This closes the isolated Linux source-exact behavior requirement. It neither executes the native artifact nor authorizes live cutover. Master is routing receipt to replacement owner for CLOSEOUT.

Bridge CLI commit5c5c5ed actually wires main dispatch, rereads target data, and rechecks authority immediately before delivery. Root rejected its manual targets file as a substitute for canonical registry wiring. Its ack command remains honestly labeled a read-only local status query, not a receiver-bound acknowledgement. Immutable attempt reconciliation proves local dispatch only. Real durable receipt, retry/restart behavior and production provider mapping remain outstanding.

RULING441 and Amendment1 now require positive provider-supported input readiness tied to the exact incarnation, or a structurally separate message channel. Process identity alone cannot distinguish message input from approval/authentication controls. Root's current Master relays are agent-supervised within this active turn: inspect ordinary input, paste, inspect again, then separate Enter. No human is watching or approving those sends. Master corrected its initial invented human-watcher premise in Amendment1 at7bb24f4a. This is not unattended bridge proof. The earlier SOW60 recommendation to finish bound-terminal delivery is superseded for Claude by bounded native-courier assessment; the current always-held adapter is not a completed bridge.

Master's installed Claude2.1.231 has previously executed native ListAgents. Official cross-session messaging and CLI documentation supports assessing a bounded non-deciding claude -p turn using actual SendMessage with exact recipient/payload guard and normal provider controls. Tool availability inside a turn is not by itself an external watcher API. No courier has been launched yet. Bridge owner attempted claude --version via /opt/homebrew/bin/claude, reported a hang, and is waiting for capability disposition; root is checking the exact executable. Codex native app-server channel may be used only for a controller-owned endpoint; no new server may resume the live root merely because its server-local thread/read says notLoaded. A reviewed endpoint/handover disposition remains needed.

Credential correction to SOW60: all31 console status STALE labels mean the recorded launch-verification windows expired, not that current GitHub credentials failed. Accepted35 re-verifies current credentials on actual protected actions. Root has not tested all31 accounts or refreshed them based on that label.

Evidence lives in recon/runtime-go-review-20260910-v2, runtime-principal-recovery-review-20260910-v1 and v2, runtime-legacy-reader-review-20260910-v1 and runtime-principal-review-20260910-v7. Readable independent harnesses accompany exact plans, receipts, whole logs and manifests. Encoded plan commands preserve harness bytes across worker shell transport; no harness runs on the host.

Full gate v16 is prepared at8e566795 but not run because public-reader defects are confirmed and the owner is correcting them. Next full gate will bind the corrected head. Last publication remains b9dc578 through the receipt-gated publisher. Claude Principal and Sparring are not seated; no authority transfer or daemon replacement occurred. Separate signing approval rejection remains held pending operator approval, and native VM custody is still held. No new provider refusal observed in the replacement bridge context. No candidate tests ran on the host.
