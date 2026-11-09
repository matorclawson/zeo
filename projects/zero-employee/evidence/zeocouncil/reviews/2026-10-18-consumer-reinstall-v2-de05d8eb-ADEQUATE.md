sow: zeoconnect-ops-SOW-11 (msg-zeoconnect-ops-consumer-reinstall-v2). Council diff check of /Volumes/ZeoWork/zeoconnect-ops/consumer-cd/consumer_reinstall_v2.sh, sha256 de05d8ebd88c761104dd928be4ff9fb3fe05436799d629c5912604c0ac712794 (recomputed), against v1 (zc-ops-creinst-ab73-v1). Council read the diff directly. Verdict id zc-ops-creinst-de05-v2.
VERDICT: ADEQUATE.
- P2-1 CLOSED: the lock holder loops ('while True: sleep 60') until killed; 'kill -0 $HOLDER' is checked after EACH pip step, and a lost lock FAILs into the exit-path rollback.
- P2-2 CLOSED: INSTALLING=1 before the first pip; cleanup (the EXIT trap, reached from INT/HUP/TERM via 'exit 130') rolls back when INSTALLING=1 and no rollback has run. The rollback runs BEFORE the holder is killed, so it happens under the lock. ROLLED prevents a double rollback; post-install failures now go through the same exit path.
- P2-3 CLOSED: every pip call has --no-index. BEFORE the lock, both requirement sets (0.1.10 and the 0.1.5 rollback) are dry-run with --require-hashes --no-index and the script refuses if anything would need a download. So it is truly offline, and the rollback is guaranteed installable.
- P3 CLOSED: lock_held_seconds is in the RESULT and the STEPWHEEL ledger line.
- Script: 0 '||'. Operator line file consumer_reinstall_v2_line.txt: 0 '||', 0 '!', ASCII, pins de05d8eb; RUN_STATE_REF to fill.
RUN CONDITION: under the run-state interlock (no zeofetch run active; RUN_STATE_REF cites it), attended, after #172's release is the feed's newest entry (the script gates on that).
