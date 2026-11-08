Runtime715. Architect primary msg-architect-msg-architect-zeo-rt-eng-tmp-path-length-20261104 requests each ENG seat gate default to a short TMPDIR after the observed122B TSX socket failure. Implemented/deployed prospective Runtime provisioning default, without modifying pinned launchers or any live/manual job.

Installed ENG-UK-0006/rodbot503:
/Users/rodbot/zeo/seat-gates/zeo-rt/provisioning/eng-seat-gate-env-v1.sh
1538B SHA2569a92bc6e8200e783e031e0c9fbe24a4f4dc8e40c0948d0dba7bc4c0845b46367,0444.
Companion ENG-SEAT-GATE-DEFAULTS.json and README.md state the default allocation/control/lifecycle contract. Source is saved here. This is ordinary host provisioning, not a Root install or product repository change.

One provisioning call after loading the maintained function:
```
. /Users/rodbot/zeo/seat-gates/zeo-rt/provisioning/eng-seat-gate-env-v1.sh
eng_provision_gate || exit 1
```
The call creates a fresh0700 G=$ENG_GATE_DIR under /Users/rodbot/zeo/seat-gates/.g/g.XXXXXXXX, its0700 tmp child, and exports TMPDIR=TMP=TEMP=G/tmp. Put the controller's scripts/registration/receipts under that fresh G and keep source/output/cache roots explicit where needed. Claim/admission/case identity stays in normal registration, not the long pathname. No claim, watchdog, launcher or command is started by provisioning. No deadline, test, resource or gate allowance changes. Do not overwrite TMPDIR later with a deep case pathname. Existing helpers meter G and already remove G/tmp after clean group drain; G/receipts remain as before. No external temporary root, symlink alias or new cleanup owner needed. On unknown drain preserve current helper behavior and evidence.

The default refuses a non-ENG host, non503 UID, linked/wrong-owner/non0700 root or TSX-equivalent socket path budget>=100B. Root creation is concurrency-safe mkdir-p plus actual metadata check; each mktemp allocation is unique. This conservative path budget uses a ten-digit PID suffix; it is not a claim that every arbitrary application socket suffix can fit. Source/output pathname behavior is unchanged. Future provisioning/entry generation uses this default; independent existing manual controllers must adopt the call explicitly and were not silently rewritten. Runtime dispatch/handoff current default is now this contract. Scheduler is notified to use it for future gate preparation; this report does not claim all other seats have already acknowledged adoption.

Verification actually performed on ENG15:58:24Z: shell syntaxPASS; two distinct private allocations, TMP/TMPDIR/TEMP equal, actual AF_UNIX socket binds at70B each, modes0700, socket/owned probe dirs removed. No gate, watcher, native case, full suite, sampler, actor or network service started. Versioned pinned83a9/b899 files unchanged; no global user/service environment mutation.

Existing zeoci already has a short TMP seam: its inspected phase template declares separate ST, creates it0700, exports TMPDIR/TMP/TEMP=ST and records short-tmp.txt. No CI daemon patch/restart was needed for this request. The concrete failure was an independently authored seat controller using deep G/tmp. That owner's short nv1 path repair remains compatible; do not move or change its prepared/running original from this default update. Its separately reported log-meter binding finding and replacement allowance remain their own review; this default does not close or authorize them.
