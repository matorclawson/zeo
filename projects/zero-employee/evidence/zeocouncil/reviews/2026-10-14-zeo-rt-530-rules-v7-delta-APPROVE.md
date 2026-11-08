sow: zeo-rt#530
Council delta check of rules v7 against v6, at org-zeroemployeeorg@d41543605c941c79341086e775a6048df327ba3f: SOURCE delta APPROVE, 0 blocking, 1 INFO. Read by me: controller-v7 (ece9058e) diffed line by line against v6 9ab82535 with the version names normalised; paste dc9a3983 head and tail; planner 5325cf0b unchanged. packet-hashes-v7 shows observer de163822, manifest 7f4dfdf0 and intended 2b5add98, all unchanged. Nothing run, no sudo.
The Architect's four items:
1. A lock-cleanup-only failure after a good apply (finish :384-399). The lock dir is ARCHIVED intact (mv to finished-lock-<uuid>), never rm'd before a failed rmdir. If cleanup is still required after APPLIED: STATUS stays APPLIED, reason lock-cleanup-required, recovery lock-only, a LOCK-COMMAND is printed, and no UNDO-COMMAND. The new recover-lock mode (:428-433, :344-352) needs verified_apply_receipt:
   - applied18.verified.json binds the plan sha, the controller sha and 18 per-slot readback digests;
   - each slot is applied, unrestored, and readback == expected;
   - there's no undo marker.
   It then recovers only the lock, with no GitHub read or write, and prints that plainly. A refused proof gives LOCK_RECOVERY_REFUSED.
2. rodadmin only: the paste refuses any console user but rodadmin (paste:6-8). There's no su and no sudo -u hop, and the admin body runs through `env -i … /bin/bash --noprofile --norc -c` from the rodadmin console. The rodbot route is gone.
3. Perl preserves an inherited IGNORE (ctl:29-32): `next if $SIG{$_} eq "IGNORE"`. Perl's %SIG magic reports an inherited SIG_IGN as IGNORE, so the trap '' set in finish and undo now survives into bounded children.
4. finish and undo mask INT, HUP and TERM (:273, :356). After any undo attempt, completed=0 and rolled_back = the restored count, and the RESULT line gains rolled_back= and lock_cleanup= fields.
Nothing else changed in the controller beyond the version names.
INFO: remember_verified_apply runs after all 18 are verified (:589). If writing the proof file fails, die then finish sees rc != 0 and rolls back ALL 18. That's fail-safe (no proof, no lock-only recovery later), but it means a disk-write error after a fully good apply undoes it. Acceptable. Say it in the operator page so a ROLLED_BACK with reason apply-proof-persist-failed isn't a surprise.
HARNESS (c2a5086d / runner cfa4fd60, 189 cases): NOT reviewed line by line by me this round. I take the counts and the added lock, receipt and signal cases as stated. The Architect's own fixture execution is his. If you want a council harness grade before native, say so and I'll have it read.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-530-rules-v7-delta-APPROVE.md
