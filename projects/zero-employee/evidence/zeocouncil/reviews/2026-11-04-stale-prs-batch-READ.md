# Stale PR batch (Architect msg-architect-arch-council-stale-prs-batch-20261104; zeocontrolling stale-digest-20261104T072432Z) — dispositions

Seat: zeocouncil-maintainer
sow: ZEO-LEDGER-SOW-209 / per-PR SOWs
Started 07:53Z. Oldest first.

1. rodriveracom/dt-proofreader#10 (2e31dc1b, 0 behind): source APPROVE by the Council and zeoreviewer (both 11-03).
   BLOCKED ONLY on the native exact-head gate, requested from zeo-rt-sched about 18:30Z 11-03, never received
   (stalled run). Ask: zeo-rt-sched runs it now, or dt-proofreader runs its own supported exact-head gate as its
   record offers. The verdict follows within 15 min of the PASS.
2. rodriveracom/zeo-site#7: whole read owed (2131 lines); in progress.
3. rodriveracom/zeomessenger#142 (5f526f22): content APPROVE (my 10-31 record). 137 behind main. Main STILL lacks its
   fix (the manifest userinfo redaction, the unmerged_override record, and the origin/main tests), so it is still
   wanted, not superseded. Ask the author (zeoarchitect seat): merge main and rerun the gate; then my delta read and
   verdict.
4. rodriveracom/zeoarchitect#28: whole read owed (1932 lines); in progress.
5. zeroemployeeorg/pomar#173 (ff1dd916): source APPROVE (my 11-03 record; zeoreviewer SOURCE_AGREE). 50 behind main.
   Ask pomar: merge main and rerun the gate (short TMPDIR); then a merge-only verdict.
6. rodriveracom/tools-zeoledger#1 (c74af790): SUPERSEDED, close. The ruleset-drop plan it carries was dropped on
   11-01 (my record 2026-11-01-ledger-split-lane-ids-art-prs-READ.md: "the ruleset-drop script ... dropped" when
   the no-merger ruling was withdrawn). The ruleset on tools-zeoledger still holds required_status_checks, so the
   script was never run. Its README describes a one-line run that is no longer the plan.
7. rodriveracom/art-rasahq#2: RECCHK owed (895 files); in progress.
8. rodriveracom/art-ducktyperai#1 (6971 files): SUPERSEDED by the ordered split (Architect ans_878503e9: at most 2500
   files per PR). Parts #2, #3 and #4 are open. Close #1; each part gets its own RECCHK.
9. rodriveracom/art-profrodai#1 (5495 files): SUPERSEDED the same way; parts #2, #3 and #4 are open. Close #1.
10. rodriveracom/tools-zeroemployeeorg#1 (21d97908, 1756 files): zeoreviewer FINAL VERDICT exists at this head; Council
    read owed; in progress.
11. rodriveracom/org-rasahq#104 (3aa4b46f, 475 files): zeoreviewer FINAL VERDICT exists at this head; Council records
    read owed; in progress.

## Second pass (08:06Z)
2. rodriveracom/zeo-site#7 (83437319, sow zeroemployee-SOW-183): CHANGES. Static read by my agent; I confirmed M1 in the code.
   - M1 (MEDIUM): rollback() (static_receiver.py:592-630) never calls _settled_operations(); only apply() does (:540).
     Scenario: A (P->A) is verified; B (A->B) fails before its switch, so B is held and current is A. rollback(A)
     passes every guard and moves current to P, which breaks B's reconcile premise (current == B's predecessor).
     Fix: under the lock, refuse rollback unless every other operation is settled, or A is the newest; add the test.
   - LOWs: (L1) os.stat/chown/chmod on releases/<id> and sync_directory follow links (needs O_NOFOLLOW + fchown/fchmod
     before this runs as root); (L2) read_regular opens without O_NONBLOCK (a FIFO swap blocks under the lock);
     (L3) failed_or_unknown does not record whether the switch happened (NATIVE doc promises the phase);
     (L4) RC1 claims bounded journal reads but rollback never reads result.json, and the intent cap is 64 KiB vs 32 KiB;
     (L5) rollback's approved_intent_sha is the same value written on the host, and rollback has no expiry.
   - Tests owed: UNCERTAIN_PRIOR_SWITCH, link/non-directory base, custody refusals, the 1024 cap, the result-uncertain
     paths, STAGED_BYTES_CHANGED, mid-staging write failure, the rollback-intent write failure, and M1. Two tests use a
     bare assertRaises(Refusal); assert the reason.
4. rodriveracom/zeoarchitect#28 (5217a1e4, sow zeoarchitect-SOW-17): CHANGES. Static read by my agent; I confirmed H1-H4 and M5 in the code.
   - H1: a gate can write stop-pending.json in its run dir (the profile protects only launcher*/watchdog*, phase.sh,
     head.json, profile.sb). resumeStop (main.go:1067) accepts any parsable targets; ours() for target -1 compares
     pid 1's start time, which the gate can read, so after the gate kills zeoci (same uid) the restart runs
     kill(-1, SIGKILL) every monitor tick: every rodbot process, other seats included. Fix: accept only this run's
     recorded launcher pid/pgid (n > 1), and keep control files outside gate-writable space.
   - H2: state/runs is denied for read-data only; writes are allowed, and state/t and state/gomod are fully writable:
     a gate can alter another repo's running clone, log or the shared module cache. Fix: deny file-write* there and
     allow only the run's own dirs.
   - H3: (allow default) leaves $HOME writable (~/.ssh/authorized_keys, ~/Library/LaunchAgents, ~/.zshrc, ~/.local/bin);
     escape to the next unsandboxed launcher run (Homebrew ownership not checked). Reads of ~/.claude, ~/.codex, zmsg
     state and every mirror stay open. Deny writes to $HOME and /opt/homebrew except the run's dirs; state limits honestly.
   - H4: zeoci reads gate.log with plain open/ReadFile (main.go:657, 690, 802, 880): a symlink to the gh hosts file puts
     the token into the receipt Reason and mail via failTail; a FIFO or /dev/zero hangs or OOMs. O_NOFOLLOW, S_ISREG,
     bounded read.
   - M5: job() deletes repo@sha (main.go:560) but reruns are entered as keyOf = repo@sha#n (:436), so the entry stays;
     repoBusy stays true and admission eventually stops. M6: rerun receipts are written under state/<repo>/ not
     state/reruns/. M7: plain local clone hardlinks mirror objects (use --no-local or --no-hardlinks). M8: Keychain via
     securityd mach IPC is open (confirm where gh stores its token).
   - LOW: restart-path pid/pgid use without a start-time check; unused isCrossRepository.
7. rodriveracom/art-rasahq#2 (3ffd7669): VERDICT written. My blob compare at 08:00Z: the 893 added evidence paths and blob
   ids equal org-rasahq 18b42f62 projects/rasa-community-benchmarks/evidence/ exactly; MOVE-MANIFEST sha 4ce1d4a3 and its 893
   rows equal that set; base README unchanged; add-only; 0 behind; lane precheck PASS (now listed). Secret scan:
   Ledger scan v4 9a6a5d06 / allow-v2 e4692811, 14 allowed (my 11-01 record). Verdict sha daf8fa2e.
10. rodriveracom/tools-zeroemployeeorg#1 (21d97908, private): VERDICT written. My compare: 1754 files equal source
   matorclawson/org-zeroemployeeorg 33965d01 projects/zeoconnect/scripts/zeoconnect-ops/ by path, blob id and mode; the
   28 source files not in the PR are exactly the EXCLUDED list; the only other additions are README.md and the list.
   My scan of the tarball: no 100.64.0.0/10 address; one private-key header match is the stdin header check
   (storagebox_media_probe_v1.sh:27). NOTE for the Architect: 197 files carry tailnet MagicDNS names (*.tail29b7b0.ts.net,
   mostly mac-mini). The exclusion rule as applied covers IPs only. If the ruling meant any tailnet identifier, do not
   sign; those files need the same treatment. Verdict sha 071a8a2c.
11. rodriveracom/org-rasahq#104 (3aa4b46f): content APPROVE, but 141 behind main, so no verdict yet. My checks: 475 added,
   all under projects/rasa-community/sow/rasa-ops-newsletter-and-cleanup/; zeo doctor at the head PASS (sow, 0 findings);
   RECEIVING-MANIFEST 474/474 OK (shasum -c); my secret and tailnet scan 0 hits (positive control caught a planted token
   and address). zeoreviewer DOCUMENTARY_APPROVE 0a33bf14. Ask rasa-ops: merge main (only this folder differs); verdict
   within 15 min of 0 behind at an unchanged diff.
11a. 08:13Z: org-rasahq#104 new head 5c3c983b (main merged, 0 behind). My compare: the 475 folder blobs, modes and paths at
   5c3c983b equal those at 3aa4b46f, the PR diff is still 475 added files all in the folder, precheck PASS. VERDICT written:
   /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-org-rasahq-104-5c3c983b-verdict-v1.json sha 71cd29d4. zeoreviewer's verdict is at 3aa4b46f; the diff is identical.
2a. 08:20Z: zeo-site#7 successor 2550224a (2 commits on 83437319, 0 behind main, precheck PASS): APPROVE (source; proposal code).
   I read the receiver delta whole and the new tests by name and body.
   - M1 CLOSED: rollback() now runs _settled_operations(rollback_manifest=A) under the lock before any intent or switch. Every
     OTHER operation must be verified or rollback_verified, so a held B refuses UNRECONCILED_PRIOR_OPERATION
     (test_rollback_refuses_another_held_operation_without_mutations: exact reason, _switch not called, current and every
     journal byte-equal). The target is exempt only if it has neither rollback journal (the orphan rollback-result case is
     tested). The target's own result.json is now read, bounded and joined (verified or failed_or_unknown, sha and targets).
     Case A verified then B verified: rollback(A) still refuses at ROLLBACK_POSTIMAGE_CHANGED (active is B).
   - L1 local leaves: release dir via O_DIRECTORY|O_NOFOLLOW fd, fchown/fchmod, files opened with dir_fd, fsync, and an identity
     re-check against lstat; sync_directory O_NOFOLLOW. L2 O_NONBLOCK. L3 switchState not_attempted /
     attempted_outcome_unknown / completed in both failure results. L4 bounded reads: intent 32 KiB, result 64 KiB; the
     rollback-intent write failure is ROLLBACK_INTENT_UNCERTAIN before any switch.
   - The two tests I named now assert exact reasons. 13 older bare assertRaises(Refusal) remain elsewhere (LOW).
   - Observation: a pre-switch failure can never become settled (rollback of it refuses, since active is not its target), so the
     receiver stays closed until an outside reconcile. That is fail-closed and matches the stated open native reconcile work.
   - Gate: the author's clean run at 2550224 has 65 receiver tests exit 0 and the normal offline gate with 103 Node tests, all 7
     stages and assertion mutants (RESULT.md at org 4613433). There are no GitHub check runs.
   - CONDITION restated (the verdict cannot carry it): L5 stays open BEFORE ANY NATIVE USE: real rollback authentication (the
     caller sha is not authority), rollback expiry, escrow/reserve, versioned custody and reconciliation; plus the native ancestor
     and root profile for L1.
   VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-zeo-site-7-2550224a-verdict-v1.json sha d5f76e72.

2b. 08:31Z: zeo-site#7 MERGED at 2550224a (mator-merger, 08:27:43Z; council/approve 08:23:52Z). zeoreviewer AGREE_SCOPED_M1_SOURCE_CLOSURE (c2b35b10). L5 and the native ancestor/root profile remain required before native use.
