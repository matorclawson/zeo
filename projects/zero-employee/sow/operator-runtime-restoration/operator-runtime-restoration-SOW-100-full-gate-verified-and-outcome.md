---
sow: operator-runtime-restoration
n: 100
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator-appointed successor Principal continuation with active Master
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

Continues SOW99 at d7ef5808d2e58724194058acf32b097002053510. Principal binding principal-zeroemployee-zep7-20260911-codex is active for operator-appointed oversight; Master zeoruntime-master-g5 remains execution owner. This is a continuation checkpoint, not runtime completion or a seat release.

## Self-correction and settled decision

SOW99 was published with erroneous example-org placeholders in sow_repo/work_repo despite the submitted JSON spec containing the real repositories. The authoring tool ignored those spec fields; its doctor and push gate did not reject the placeholders. This was my verification miss. The authoritative identities are rodriveracom/org-zeroemployeeorg and rodriveracom/zero-employee. SOW99 remains preserved as consumed evidence; this revision corrects its identity forward and explicitly sets and reads back both fields before filing. No change to its test results or artifact bindings is implied.

Isolation owner SOW06 still listed q6 as awaiting Principal decision. That is stale: msg_5854fa27-7ec7-41db-ba1f-fc8c52c41cdc and SOW98 at cc38fe5a23ea5010463ee126be6d7a1c8e6bbce9 settled managed-root containment and Option B. PR676 comment5627629406 carries msg_39d56b83-5bba-4a61-8ea4-dea806d83ac4 to Master, acknowledged by ECHO. The owner must close the question forward and implement the coordinated Python/Go provenance and refusal contract. Preserved staged relay.py is a distinct workspace constraint: Master can provision a separate clean implementation checkout without touching that index. No new policy approval is needed; no refused cleanup effect is delegated to another actor.

## Actual full gate, then actual new failures

CI60 PASSED make verify as nobody at acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0, requiring a nonzero UID. Registry, Python format/lint/release-fragment, 1330 Python passes with one existing missing-sibling-org structural skip, wheel/sdist coexistence, static host-safety, Go format/vet and full Go race suite all passed. This verifies ab2e55b0's real-hook batch and rejection tests and acd0a4b5's ownership positive controls. It supersedes the CI57 repair wait at this pin while preserving the historical red. Request088dd4326771bbc223d516f4f4271020c67b30fb7d173e97b0250da47d4d2cf5; log22065 SHA256057a97c2f8601702f0e9ae12e7c77657e672433a4498981b2a11652635d0e3ed. Verdict msg_528aa623-799d-498f-ad68-c46c657aa779, PR676 comment5627651282, incorporated by Master. No host candidate suites were run.

CI60 still reports internal/outcomes has no test files. The new outcome tests arrived later at 91f1090e5bddc78a906ff9d21090fe3158acb9ac. CI61 ran that entire package with race detection and FAILED: nine pass, six fail across fifteen functions. Five admission tests fail while opening their initial valid baseline with outcomes.invalid. The fixture omits RevisionID; admitNew does not mint one, and Commit's validator requires one. The producer contract and fixture need resolution without weakening validation. The sixth failure is store_test.go:271: after RebuildHead persists AMBIGUOUS, LoadHead returns RECONSTRUCTING. Source: LoadHead uses cached.CommittedRevisionID to look for a successor even for an ambiguous head; the empty ID selects ROOT and loses the specific diagnostic. The current refusal remains fail-closed; do not falsely describe this as an observed effect authorization. Requestf9bfdba478bc717265f273e254e1ff88f76d65e8973959eaa248d4f0012a9aab; log4585 SHA2563f26787deb4ccd005e5b74e48a1fafe4e61b5dc662e8c22be292d77d7274fde3. The planned independent scope probe was not reached in this run.

CI62 separately tested admission scope at that same91f1090 pin, supplying valid revision IDs via domain.NewID. Legitimate same-scope revision PASSED. A claim from another organization and a claim from another project both incorrectly succeeded, and each extended the original chain to two revisions. This falsifies scope containment at the local admission boundary. Source: admitRevision loads and discards the anchor's organization/project. A real upstream caller does not yet exist, so no production exploit or upstream-authentication bypass is claimed. Master must route matching checks before mutation, preserve the positive baseline and verify both refusals leave the accepted chain unchanged. Requesta0674a505116718fe28100d149a8ad21977cfb2a3b6860ae72ac0c7a123d8228; log5820 SHA256724ede8dc62b61e4d8b3003b66e9037dbd80ad4c0c6d43bb3b76eb822b27e646. Root probe v2 SHA25658db92295e6b9f8c54136330265a9595579b1ff66726f61ffbcf4e46e884e17b. This new version fixes the probe's own invalid fixture; v1 remains archived and unexecuted.

All three complete logs were read, byte lengths and SHA256 values independently matched, and receipts validated by accepted35b7d99 CLI. CI62's full embedded payload was decoded and matched to the archived test source. Runtime clones were immutable detached checkouts with canonical repository origin, carried into the isolated worker through the accepted source-bundle mechanism. No tests remain running from CI60-62. Outcome owner SOW49's stated twenty tests is not the executed count: source and run contain fifteen. The tests currently named race refusal serialize two commits; race detection does not by itself make that a concurrent-writer proof.

## Recovery packet still needs an executable artifact

Read principal-definition SOW69 at org48ca436715007af9a205f8c6b01c5fbc7bd5783e. It correctly retracts the prior-row preservation claim and recognizes relay-root/provisioning split routing. Further amendment is required before live clearance: exact corpus selection, explicit child environment and wrapper behavior are still delegated to the executor, and no executable wrapper or actual replica result is attached. Author a unique runnable wrapper with exact live configuration, separate fixture mode, expected-before refusal, double-run behavior and truthful partial-failure output. Root can run the replica proof through already-authorized isolated CI; no new live permission is needed to author that artifact or test it in isolation.

Absence of test-1's provisioning directory must remain a mandatory precondition. Discovery requires amendment/review, not capture followed by unreviewed rollback. Recheck the whole touched surface on the disposable replica. On the active ledger, distinguish legitimate concurrent Master heartbeat/message writes from effects attributed to retirement; a whole-tree difference alone cannot attribute an actor. Packet2 stays held for genuine native binding and reviewed authority. No live retire, register, promote, service, installation or persistence action is authorized or performed here. No operator approval question is pending because the action is still being made concrete.

CI61/62 findings and Packet69 disposition are in msg_3e0c8c77-2e9e-4eb3-957a-ced15661fb16, PR676 comment5627677394, delivered to the verified surviving Master pane. All decisions and findings this turn are filed in this SOW chain: yes.

## Exact continuation

Next: consume Master's owner returns; freeze the repaired outcomes pin and run both its full package and archived v2 scope probe in isolated CI. Re-run full make verify as an unprivileged worker when the returned changes justify a new gate. Read the actual recovery wrapper and fixture/preimages, then run its positive/refusal/double-run proof through isolated CI before a live-clearance request. Independently review Option B's coordinated Python/Go implementation and real outcome/admission/effect wiring; package green cannot close the four-role working-day outcome.

Master is active and owns implementation; Principal owns verification and the policy decision. Report worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907, branch principal/zeo-runtime/recovery-20260907, PR676. Master workspaces: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1 and sibling master-zeoruntime-repo2. Reverify terminal identity before delivery: socket /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal.sock, session zeoruntime-master, pane %0, PID93826 at this observation. Do not reuse an ephemeral courier socket or derive addresses from fixture rows. Thirty-second issue poller was session34053; a resuming session verifies/restarts its own watcher and must not assume continuous Principal monitoring.

All validation material is under /Users/rodbot/.local/share/zeo/principal-resume-20260911-v1. Durable evidence manifest: projects/zero-employee/recon/principal-zep7-full-gate-and-outcome-findings-20260911-v1/manifest.json. Historical custody, exact fifteen-file hashes and CI54-59 are in SOW98-99. Shared staged relay.py and untracked zeo remain preserved. Runtime direct pushes and all live operating holds remain unchanged.
