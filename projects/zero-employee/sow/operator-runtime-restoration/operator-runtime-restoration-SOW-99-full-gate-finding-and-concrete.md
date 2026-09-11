---
sow: operator-runtime-restoration
n: 99
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
restaufwand: 5
sow_repo: example-org/org
work_repo: example-org/zero-employee
requested_by: Operator successor Principal continuation and independent review of
  Master recovery packets
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

Continues SOW98 at cc38fe5a23ea5010463ee126be6d7a1c8e6bbce9, independently matched to origin. Principal zep7 is seated and Master has acknowledged and incorporated its identity, design decision, acceptance and returns. This is a durable continuation checkpoint; runtime completion and live activation are not claimed.

## Full-gate result and follow-up

CI57 actual make verify at6cd37e2240566868e31cdefac0b84af6255d61a8 FAILED. Registry, Python format, lint and release-fragment checks passed. Python tests:1325 passed,1 failed,1 existing missing-sibling structural skip. The failure is tests/test_commit_check_batch.py:211, asserting the old literal uv run zeo command while the hook now configures and invokes a command array. The source supports a stale assertion diagnosis, not automatic hook correctness. Python distribution, static host safety and full Go verification were not reached. Full log7219 SHA256961a10f3ff4192c5ece8ee37bc1014acd95222414fb7eba026ff14f6979fbcc1; request13d6ca1bcd540270a001cae91470a1c516309fb434ed46fa05fc0a817d9620eb.

PR676 comment5627490443 returned the exact failure and falsifier: a real changed-document batch failing to reach the validator intact, or rejection failing to block, would be a hook defect. The existing owner must replace the obsolete spelling assertion with behavior checks for valid/invalid governed paths, including spaces, while preserving the host-test prohibition and receipt-required publication contract. Master acknowledged and assigned this separately from the longer Option B migration; the test file is now being edited. No uncommitted candidate is accepted.

CI58 separately ran actual make verify-go at the same6cd37e2 pin and PASSED: formatting check, go vet, all Go race tests. Request97675c54c074fadb0fcb1651d31bfb2ed55f4959657014db79719268b331931b; log5481 SHA256f51478da7c91f3cba02611a57160f1f807f2a700d1bcc71db8c4671d334c54c6. This discharges that stage at this pin, not the failed umbrella gate. internal/outcomes explicitly reports no test files. Source search at the same pin finds no consumer import, matching its documented integration gap. doc.go's claim of fourteen fake tests is unsupported by the package at this pin; returned for a forward correction and actual tests. Real admission, release linkage and effect-boundary wiring remain required.

The ownership owner then strengthened the fixtures atd2f871d50ce4197ace0674b1170534f4a5b83c47: split the holder test from unwritable refusal, require nonzero UID and effective permissions, assert actual traversal targets and a nonempty two-record handover chain. CI59 ran the whole organization package with race detection as nobody and PASSED with no skips. Request99591da67a066a22bcfca77fe82c52954de6fdc77d2b14d54991bb25a7ba6533; log6832 SHA2561917af7ca2eb2b2672cb85c7937f236c4168944bff32b8d40ebce2fc3307d931. Later full-gate plans must satisfy this unprivileged execution precondition; a root runner will now correctly fail instead of hiding the test. CI55/56 and recovered CI54 acceptance remain at their own exact pins. No later moving-head acceptance is inferred.

All three complete logs were read and length/hash verified; CI58 was additionally read through the accepted35b7d99 CLI receipt validator. Plans, receipts, lossless logs and the reviewed ownership source patch are archived in the evidence manifest. No test process remains running from this checkpoint.

## Concrete recovery review

Master filed runtime-principal-definition SOW68 at463b519c with two independent packets. The split is useful; the actual text is not ready for live clearance. PR676 comment5627535923 returns three source-grounded corrections at6cd37e2:

1. relay.py:191-208 still prefers ZEO_RELAY_ROOT over an explicit corpus even when invoked directly as a library. Without the env, the derived ledger is corpus/executions/relay. Both packets still have a root placeholder. Pin the exact source/executable, exact corpus and ledger and explicit child environment, then prove the real wrapper on a disposable replica. A direct-library call does not solve root selection.
2. Packet2 AFTER3 incorrectly requires p-second's instance file to remain byte-identical. promote_principal_authority at relay.py:2010-2015 sets the prior row's authority to none, updates its heartbeat and saves it. The canonical bootstrap history is preserved; the prior projection file is deliberately updated. Archive the preimage and assert the actual intended transition.
3. retire at relay.py:2427 calls provisioning.retire_instance. provisioning.py:166-179 can roll back receipts and artifacts. A no-other-effects claim requires inspecting that actual corpus receipt path and every touched surface; hashing only principal-authority.json cannot establish a whole-tree no-change claim. Serialization may add defaults, so reproduce the old-row shape through the pinned writer before promising only two fields change.

Master echoed the return and assigned correction. Packet1 requires a finite exact wrapper with preimage, expected-before refusal, complete after checks, double-run handling and truthful partial-failure semantics. Packet2 remains incomplete until genuine native identity, binding and reviewed authority level are supplied. Neither promotes external binding principal-zeroemployee-zep7-20260911-codex. No live clearance request is pending because the proposed actions are still being made concrete. All15 live relay file digests were matched independently against the complete custody table; no live authority was changed.

## Current queue and resumption

Master remains execution owner and is actively running the existing owners. New meeting/outcome source at267958b is observed after the verified pins; it is unreviewed here. Staged relay.py and untracked zeo remain preserved. Source edits and isolated verification continue; runtime direct pushes and live authority/service/persistence/launch actions remain held.

Next three acts, in order:

1. Read Master’s latest filed runtime-master-delivery and the hook owner's committed repair; freeze that exact runtime head in a new private clone and execute make verify through the accepted local-CI runner as an unprivileged user. Preserve the whole receipt/log and any failure; never run candidate suites on the Mini.
2. Read the corrected principal-definition recovery packet and exact wrapper, including both routing and provisioning side effects; test the wrapper against disposable preimages before any live approval question. Keep retirement and native promotion separately reviewable.
3. Verify the real outcome/admission/release and authorization-issuer integrations, then the four-role working-day acceptance. Package gates alone cannot close that outcome.

Read roots: report worktree /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907; Master org /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1; runtime source sibling master-zeoruntime-repo2. Coordination: PR676 plus verified operating terminal socket /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal.sock, session zeoruntime-master pane%0 PID93826 at this observation. Reverify before delivery; never manufacture an address from fixture rows or reuse an old courier socket. Latest validation store /Users/rodbot/.local/share/zeo/principal-resume-20260911-v1. Thirty-second issue poller is session34053 in this turn; future turns must verify or restart their own watcher.

Evidence: projects/zero-employee/recon/principal-zep7-gate-and-recovery-review-20260911-v1/manifest.json. All decisions and findings this turn are filed in the SOW chain: yes. No operator intervention is needed for the source work now assigned; live activation remains a separate held milestone.
