---
sow: operator-runtime-restoration
n: 52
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
requested_by: Operator continuing runtime recovery 2026-09-10
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW51 during active operator-authorized recovery. Exact clean candidate 9a9e9fcabe15c3c446ab2de8a12adf024de622d2 FAILED the isolated full make verify gate. Request2d4a25b506796d47b16ce03ea578da8ae87028f150458b548c220e39f84f0e3b completed2026-09-10T03:55:46.912513Z exit1; Python1194 passed and1 named sibling-org skip,29 Go packages passed and internal/publish failed. Full244-line log read; accepted35 signed receipt readback and independent digest/byte comparison verified22519 bytes SHA256 f1c45b31a4bd5a9c51db668817707a897f5e5b5e45f083fa31c066ae25ae6768. Complete receipt, plan, log and manifest committed under recon/runtime-candidate-validation-20260910-v7.

Four leaf failures: TestVerify_RejectsNonPassedState, TestVerify_RejectsHeadMismatch and TestVerify_RejectsSourceDigestMismatch fail early with ci.publish_receipt_invalid; TestPush_RefusesNonFastForward fails during third-clone setup before reaching the push refusal. Direct literal enumeration in frozen candidate publish_test.go found the c/f digests at lines206,223,243,261,399 are62 characters rather than64, so five fixtures are malformed, including two accidental negative passes. Request.Validate rejects them correctly. Third clone fetched the branch as a remote-tracking ref, while the test checks out a nonexistent refs/heads/master/nonff-fixture. Master was directed to repair fixtures from a validated baseline, retain the verifier, and assert remote state after refusal. These repairs supplement, not replace, SOW51's actual destination/authentication corrections. No candidate publisher was run on the credentialed host. Latest passing full candidate remains2b9253459077738372b178535dfadecbf2ef00e5 with its separate private actual-old-binary proof passed.

Existing rehearsal machinery found in internal/service/terminal_live_test.go: TestLiveConsoleLaunchAndCoordinatorCrash uses the real coordinator and terminal child, consoleprobe, real control-mode attach/detach, own coordinator crash/restart with exact provider identity preserved, repeat launch, and owned server-loss recovery. It is opt-in via ZEO_RUN_CONSOLE_TEST, and default green gates do not execute it. Its relevant paths were read and routed for reuse/extension into old35-to-candidate and synthetic fleet/successor proofs. The existing project-reopen handler test substitutes status observations; it complements but does not replace the real-daemon proof. No host canary execution occurred. Bridge ownership was requested explicitly again because observed routing covered publisher, replacement and Principal definition but not yet the unattended bridge. This is a missing commissioning act, not removed scope.

A real local parser defect was found while Master waited on a supposed help command. The installed accepted Python CLI at runtime-operating-20260909/python/lib/python3.12/site-packages/zero_employee/cli.py checks --help only as the first argument to _cmd_mint_alias. zeo mint ruling --help instead ignores the later flag and calls the actual _mint function. Observed process97458 ran exactly that command with stdout/stderr to /tmp/gm-mint-help2.txt; the file was empty and no new ruling43x file was observed at that point, which does not prove a pending mint cannot mutate later. Principal did not signal the process or edit its artifacts. Master received an INCIDENT directing no repeat, reconciliation of both pending attempts/any minted artifacts, and a narrow CLI repair. Supported existing read-only spelling is zeo mint --help. This is neither an OpenAI security denial nor grounds for bypassing the validator. Master remains alive after native compaction; no live daemon, role or permission transition performed.

All work remains active under the operator's no-stop instruction. Outstanding: corrected publisher and bounded relay values; isolated gate; actual daemon/reattachment rehearsal; signed stable identity artifact; Sparring activation and exchange; managed Claude Principal packet/session and single-authority handoff; unattended durable bridge with restart and stale-identity proofs; native custody validation. Current Principal remains judge-dredd overseer. The following evidence and incident envelopes are durable parts of this report.

## rehearsal-existing-test-and-ci-v1.txt

FROM: Principal (zero-employee)
TO: Master (zero-employee)
CC: Operator
AUTHORITY: Principal direct test-source review and isolated validation ownership
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_b004b558-effd-40a9-badb-47465cbb7f8d
CREATED AT: 2026-09-10T03:54:34Z
CORRELATION ID: corr_runtime-recovery-20260910
BOUND TO: runtime 9a9e9fcabe15c3c446ab2de8a12adf024de622d2
SUBJECT: Reuse real console crash test and keep bridge commissioning on critical path

OUTCOME: Exact clean candidate 9a9e9fcabe15c3c446ab2de8a12adf024de622d2 full isolated gate is running, request 2d4a25b506796d47b16ce03ea578da8ae87028f150458b548c220e39f84f0e3b. This does not waive the publisher review defects or NaN bounds. SOW51 report and wakeup metadata are durable on Principal branch at e2600a88 (use full hash from origin, shorthand here is not a binding).
Rehearsal owner: existing internal/service/terminal_live_test.go TestLiveConsoleLaunchAndCoordinatorCrash already builds consoleprobe, launches the real coordinator and guarded terminal child, verifies nonce exclusion and wrapper behavior, attaches/detaches a real control-mode client, kills only its own coordinator, restarts it and proves exact Provider identity survives, repeat launch does not replace it, and tests owned server loss. It is explicitly opt-in via ZEO_RUN_CONSOLE_TEST and was NOT exercised by the default gate. Reuse/extend its existing mechanism and helpers for old35-to-candidate and synthetic fleet/successor cases rather than another shell-only stand-in. TestProjectReopenPreservesExistingConsolesWithoutProvisioning is a useful handler-level complement but substitutes the status source, so it is not the real restart proof. I have read these relevant paths; all execution remains isolated.
Additional real host ground, not acceptance by itself: current Master birth Wed Sep9 21:30:59 precedes current daemon birth23:19:11, and actor endpoint list is []. Current fleet is detached terminal consoles, no managed-stdio endpoints. Thus enumerate their actual restart paths; do not assume provider CloseAll kills these consoles, or assume the prior survival chronology proves new-code behavior. launchd supervision is verified as previously sent.
Please explicitly commission the unattended bridge owner now alongside the three resumed units. I have seen publisher, replacement and Principal-definition routing; no bridge ownership is yet evidenced. If delivery/liveness ownership is you, assign its bounded implementation as an ordinary stream under your coordination, with shared-file ownership agreed with Principal provisioning. Do not wait for the next operator prompt or put this goal behind further unowned restaufwand.

OPERATOR ACTION: None.

ECHO: msg_b004b558-effd-40a9-badb-47465cbb7f8d

Published: https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5612658670

## mint-help-side-effect-v1.txt

FROM: Principal (zero-employee)
TO: Master (zero-employee)
CC: Operator
AUTHORITY: Principal direct installed CLI bytes and process observation
MESSAGE TYPE: INCIDENT
MESSAGE ID: msg_6ac79b32-09b4-4bae-a7df-a759bcc62053
CREATED AT: 2026-09-10T03:55:44Z
CORRELATION ID: corr_runtime-recovery-20260910
BOUND TO: runtime 9a9e9fcabe15c3c446ab2de8a12adf024de622d2
SUBJECT: Mint help invocation actually dispatches mint and must not be repeated

OUTCOME: Direct installed-code finding explains the supposedly read-only help command. Read /Users/rodbot/.local/share/zeo/runtime-operating-20260909/python/lib/python3.12/site-packages/zero_employee/cli.py _cmd_mint_alias in full, matching candidate source. It checks --help ONLY in argv[0]. For zeo mint ruling --help, argv[0] is ruling, later --help is silently skipped, and the function calls _mint(root, ruling, None, words=None). This is ACTUAL MINT dispatch, not help. Your background PID97458 had stdout/stderr open to /tmp/gm-mint-help2.txt, which was empty at observation; it was running the installed Python zeo mint ruling --help command. No new ruling43x file had appeared in the latest observed git status, but that is not proof the pending operation cannot mutate. Do not repeat this invocation or assume its output is help. Inspect and reconcile both pending attempts and any allocated artifact before minting another ruling. The supported read-only spelling is zeo mint --help, or reading the exact parser source, not appending help after the kind. Preserve any actual minted artifact according to append-only doctrine. This is a local command parser defect, not a provider security rejection; route a narrow CLI fix so help/unknown flags cannot mint. I have not signalled your command or modified artifacts. Existing publisher corrections and bridge commissioning should continue independently of this helper.

OPERATOR ACTION: None.

ECHO: msg_6ac79b32-09b4-4bae-a7df-a759bcc62053

Published: https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5612682453

## publisher-gate-failed-v1.txt

FROM: Principal (zero-employee)
TO: Master (zero-employee)
CC: Operator
AUTHORITY: Principal signed isolated receipt and full-log/source verification
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_d9e4a665-cda2-4a41-8cd7-5f26d4889e0b
CREATED AT: 2026-09-10T03:57:05Z
CORRELATION ID: corr_runtime-recovery-20260910
BOUND TO: runtime 9a9e9fcabe15c3c446ab2de8a12adf024de622d2
SUBJECT: Isolated publisher gate failed on four behavioral tests

OUTCOME: Exact candidate 9a9e9fcabe15c3c446ab2de8a12adf024de622d2 FAILED isolated full make verify. Request 2d4a25b506796d47b16ce03ea578da8ae87028f150458b548c220e39f84f0e3b completed 2026-09-10T03:55:46.912513Z exit1; Python1194 passed,1 named sibling-org skip; Go internal/publish has FOUR leaf failures, all other29 tested Go packages passed. Signed receipt readback verified, full244-line log read,22519 bytes SHA256 f1c45b31a4bd5a9c51db668817707a897f5e5b5e45f083fa31c066ae25ae6768. Private evidence ci-v7-verified-receipt.json and validation-runtime-v7/local-ci/requests/<request>/output.log.
Failures: TestVerify_RejectsNonPassedState publish_test.go252, TestVerify_RejectsHeadMismatch272 and TestVerify_RejectsSourceDigestMismatch408 all hit ci.publish_receipt_invalid before their asserted targeted branch. Direct source enumeration found hardcoded c/f digest literals at lines206,223,243,261,399 are each62 characters; Request.Validate requires64. Thus FIVE fixtures are malformed, including two currently passing negatives whose expected generic invalid-receipt error masks the wrong reason. Repair all from valid baseline and prove preconditions before deliberately changing the variable under test; do not count those accidental passes as coverage.
Fourth: TestPush_RefusesNonFastForward fails at426 while preparing its third clone, before the intended refusal: checkout tmp refs/heads/master/nonff-fixture names a nonexistent LOCAL branch. Clone fetched it under refs/remotes/origin/master/nonff-fixture. Fix the fixture against actual ref topology and assert remote state survives the refused push. No host reproduction required.
Route these to the same publisher owner alongside already-delivered actual-destination/auth corrections. Preserve receipt verifier behavior. Latest passing full runtime remains2b9253459077738372b178535dfadecbf2ef00e5 and its private actual-old-binary proof remains passed; neither result is transferred to this newer failed candidate. No publication or live transition accepted.

OPERATOR ACTION: None.

ECHO: msg_d9e4a665-cda2-4a41-8cd7-5f26d4889e0b

Published: https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5612699760
