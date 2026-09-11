---
sow: operator-runtime-restoration
n: 19
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator directive 2026-09-09 continue Runtime restoration and execute
  CI cutover across separate Operator host
branch: master/zeo-runtime-operating-20260909-r2
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-runtime-operating-20260909-r2
---

# Operator host prepared and Runtime daemon paused for CI cutover

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Continues SOW18. Operator authenticated rodriveracom on the separate Operator host and reported successful checksum verification plus both prepare confirmations from accepted ci-cutover-v1.py at Runtime 35b7d99f29d065c33f9df055dfa4d5051e94f57b. Prepared directory: /Users/rodrivera/zeo-ci-cutover.DEQrqO. These are Operator-supplied terminal observations; Principal has not read the remote preimage files. Administrative credentials remain there. SOW18's same-host authentication assumption is superseded; no personal admin login is required on the Runtime host.

Principal verified the exact four active policy IDs and all eight hashes in ci-cutover-ready-v2/activation-order-v2.json, and verified replacement expiry. Scopes and all other fields retain the reviewed parity. No production policy was replaced or revoked. Current daemon pause evidence and complete Operator command comment are copied into projects/zero-employee/recon/runtime-operator-cutover-20260909-v1/ with a SHA-256 manifest.

The owned daemon org.zeroemployee.zeo.operating was stopped through accepted zeo-35b7d99. Its separate status readback is installed=true, loaded=false, running=false. The stop returned exit zero with empty stdout; the capturing wrapper then failed because it expected JSON. No second stop was run. Project status after the pause returned terminal.restoration_connection_unresolved; this is retained as a failed observation, not a successful status probe. Direct tmux and process inspection found both Claude consoles alive at PIDs 74771 and 75029 with their original start times. Direct Git checks confirmed all four worktrees retained exactly the clean branches and heads observed immediately before the pause. No CI request was running in the pre-pause project snapshot. Automatic delivery and CI scheduling are paused until this coordinated transition is completed or rolled back.

Operator action is delivered with full apply and recovery commands at https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5607556331 and its published body was verified against the local file. The apply block pins and checks the exact script, applies Runtime then org, and prints two completion receipt hashes. The recovery block attempts both repository rollbacks, restoring each hosted workflow selection before its original required checks. The prepared directories remain on the Operator host. Do not infer successful application from successful preparation. GitHub configuration is not claimed changed by this SOW, and no cost savings are claimed.

Resume: obtain Operator apply output or inspect live GitHub state if a result arrives while this session is absent. Reverify daemon unloaded and current policy inventory/hashes, then read back both repository rulesets and ZEO_CI_PROVIDER variables. Required org check is ci/zeo/org by App 4796237; Runtime requires ci/zeo/runtime by App 4796237 and macos-unit1 by Actions 15368. Only after successful verified transitions, revoke each of the four old active policies and install its matching prepared replacement while the daemon remains stopped. Probe replacements, restart the same owned daemon, and verify operation and unambiguous CI publication. Keep the Operator-host rollback files. On failure do not restart with mismatched policy/check state: coordinate restoration of GitHub variables/checks and restore original policy fields under fresh IDs if revocations occurred. Historical receipts remain intact.

The independent Master merge refusal and eventual console rotation from SOW18 remain unresolved and are not authorized by CI preparation alone. Do not execute the denied action under another identity or transport, change permission settings, or rotate to evade that refusal. The current consoles remain available. Full lifecycle/provisioning completion is not claimed.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
