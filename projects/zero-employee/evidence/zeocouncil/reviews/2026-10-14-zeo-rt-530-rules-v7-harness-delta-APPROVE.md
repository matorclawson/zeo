sow: zeo-rt#530
Council HARNESS delta grade, rules v7 against v6, packet tree a29a3c65 (commit d4154360; unchanged at records head cce991c9), qualification-hashes c2a5086d, runner cfa4fd60: APPROVE, 0 blocking, 5 INFO. I read every new or changed harness line myself. Nothing was run: no harness, no syntax check, no sudo.
Integrity: all 143 qualification-hashes entries match, QUALIFICATION_SHA256SUMS (144) verify, and they cover every packet file exactly. 
- api, continuation and undo are byte-identical to v6 (same git blobs). functions and plan differ only in version names. The 122 plan cases differ only in snapshot_id V6 to V7, so the v6 grade carries for those.
- Runner: 13 scripts syntax-checked, then stages plan, functions, continuation, undo, api, recovery, lock, signals in that order, totalling 189. Uid 504 and host ENG-UK-0006 are pinned, the output dir must be empty, and the sums are checked first.
Recovery delta (7 lines):
- The undo cases now also assert trap '' for SIGHUP and SIGTERM, beside SIGINT.
- finish-all asserts completed=0 and rolled_back=3; finish-partial asserts completed=0 and rolled_back=2. This matches source item 4.
Lock (8 cases), against controller :317-399 and :430-432:
- The 2 finish cases:
  - applied-clean: rc 0, cleanup complete, the lock is gone, no UNDO-COMMAND.
  - applied-lock-failure: the owner marker changes, so rc 2, LOCK_CLEANUP=required, the lock dir is kept, STATUS stays APPLIED with 18 completed and 0 rolled back, LOCK-COMMAND is printed, and there's no UNDO-COMMAND. The token-sentinel string never reaches output.
  This discriminates item 1.
- The 6 lock-only cases build a real proof with the exact remember_verified_apply against the real controller-v7 sha, then make ONE mutation each:
  - absent and no-lock recover (LOCK_RECOVERED, lock archived or none);
  - live-pid, missing-proof, changed-readback and undo-history refuse, with rc != 0 and the lock kept.
  With absent as the positive control on identical setup, each refusal is attributable to its single mutation. api and root_observe are shimmed to fail, and the auth dir is asserted absent. Errexit comes from the sourced prefix (set -Eeuo pipefail), so a bare test failure aborts the stage.
Signals (4 cases): these use the exact bounded() Perl wrapper over an owned 2 s child. The wrapper PID is witnessed as the child's PPID and tied to the async job ($! or its parent).
- ignore-INT, ignore-HUP and ignore-TERM: the wrapper survives and the child completes with rc 0. v6's Perl, which re-armed unconditionally, would have exited 130. That discriminates item 3.
- normal-TERM is the positive control: rc 130 and no child output.
- Signals go only to the owned wrapper.
INFO:
1. ignore-INT would also pass on bash's own rule: async commands in a non-job-control shell ignore SIGINT. It still discriminates the Perl line, and the controller's trap '' INT is asserted separately in recovery. There's no normal-INT control (not possible without set -m). TERM is the only positive control.
2. The birth check in signals (:34-35) compares lstart with itself back to back, so it proves liveness only. The parent tie is the real binding.
3. Lock-only doesn't mutate the proof's plan_sha256 or controller_sha256, a slot's restored marker, a missing applied marker or the slot set, and the receipt has guards for each (:331-342). The finish lock cases test the pid-mismatch path, not a failed mv with a matching pid; both take the same LOCK_CLEANUP=required branch.
4. No case runs finish in MODE=recover-lock, so the operator-facing RESULT (LOCK_RECOVERY_REFUSED or LOCK_RECOVERED, and never UNDO-COMMAND) is qualified by my reading only:
   - :430-432 dies, finish skips summarize and undo by mode, and STATUS isn't PARTIAL;
   - :401-403 sets LOCK_RECOVERY_REFUSED.
5. Source residual, not new: finish and undo mask INT, HUP and TERM but reset QUIT to default (:355-356), and bounded re-arms QUIT. A Ctrl-\ during undo ends the controller mid-undo without a RESULT line; the stale lock then routes to recover-undo. The operator page should say: do not press Ctrl-C or Ctrl-\ until the RESULT line.
All 189 RT cases remain NOT_RUN on my side as on yours. The sequence holds: Council source and harness, then the Architect's voice, then your one native ENG run, then the operator page with its council voice.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-530-rules-v7-harness-delta-APPROVE.md
