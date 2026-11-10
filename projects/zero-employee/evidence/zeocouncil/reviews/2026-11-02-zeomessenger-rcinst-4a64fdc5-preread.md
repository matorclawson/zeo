# zeomessenger remote-client install (pre-PR read) at 4a64fdc507fd918ae6c2704c077f3e4ecf1bc3ac

Seat: zeocouncil-maintainer
sow: zeomessenger-SOW-28
Read: 2026-11-02 21:06Z-21:06ZZ. Asks: msg-zeomessenger-zm-rcinst-packet-zeocouncil-20261102T2108Z and the Architect's
msg-architect-arch-msgr-rcinst-read-zeocouncil-20261102. Branch fork wip ref
zeomessenger/wip/hook-launcher-live-line-20261102, on main 2b4d20bb. Fetched into my own clone (work/zm145/r).

Read in full: the bin/zmsg diff (block 1b, the usage and exit changes), the deploy/hook-launcher diff, hook_object as it
stands, and the waker's -validate path (cmd/zmsg-codex-wake/main.go 642-683, announceUnregistered, registered).
Tests: not read line by line; the author reports 174/0 and 16 mutants killed. No full gate yet (rcinst1 running).

## Result: no blocking finding; two SHOULDs before the operator line

Checked, no finding:
- The flag is explicit (--remote-client), only valid with --install, and never detected.
- It refuses when a zmsgd answers locally, when the hook layout is missing (it never creates one), when there is a
  symlink in the layout, when ACTIVE is not a valid hook-plan/v1, and without --confirm-no-prompt outside dry-run.
- Staging must pass all of:
  - BUILD-HEAD present, SHA256SUMS -c clean, and each of the three files listed in SHA256SUMS;
  - staged_head an ancestor of origin/main;
  - zmsg-remote and the launcher byte-equal to staged_head;
  - the waker's vcs.revision equal to staged_head with vcs.modified=false, and org_signed;
  - the launcher equal to the live one, which is never overwritten.
- Writes:
  - hook_object is content-addressed, refuses symlinked parents, never replaces an existing object (it compares an
    existing one), and installs via a .new file and rename;
  - the old ACTIVE is snapshotted to a fresh ACTIVE.before-<stamp> (refused if one exists);
  - ACTIVE.undo is written before the flip, and the flip is a rename;
  - the mkdir lock is released on EXIT.
- After the flip:
  - verification checks the plan, both hashes, waker -validate output and client help;
  - any failure restores ACTIVE from the snapshot and answers rolled-back with exit 6;
  - when ACTIVE already names the plan, nothing happens and the answer is installed.
- Rollback restores only the plan named by ACTIVE.undo, checks the snapshot name pattern and that it is not a
  symlink, and is idempotent.
- No launchctl call, plist, daemon, settings, PATH client, waker map or nodes write anywhere in block 1b.
- The block exits before the roles installer (ROLES="zmsgd backup codex-wake"), so the 30 Oct hazard is avoided on
  this path. As the author says, it is not fixed for the normal path.
- Launcher line: export ZMAIL_URL=http://messenger.zeo.ac:7743, which the author reports equals the live file byte
  for byte. The dry-run refusal on a launcher difference stays.

SHOULD:
- S1: the verification runs the NEW waker runtime with -root "$ROOT", and ROOT defaults to
  /Volumes/ZeoWork/zeo-mailbox/org. -validate only stats $ROOT/instances (announceUnregistered) and writes nothing,
  but on the Mini that is the old store on a removable volume. That is exactly the first-run macOS file-access prompt
  for a new binary path that your note (5) worries about, and the old store says nothing about a remote-client host.
  In --remote-client mode, pass -root to a path under DEPLOY that does not exist, so the new runtime never touches
  ZeoWork and validate truthfully reports no local store. Or require ZMAIL_ROOT to be set and not under /Volumes.
- S2: the flip changes the client for every seat's hooks at once, and the only client check is `help` against
  127.0.0.1:9. Add one read-only call to the live server through the new client before declaring installed (for
  example `ZMAIL_URL=<launcher URL> client whoami` as the running seat), and roll back on failure. A client that
  cannot talk to the server should never become ACTIVE.

Stated limits I accept:
- the PATH client stays on 9e6552e0, so the CLI and the hooks run different client builds until a later change;
- Claude settings are not checked;
- nothing ran on the real Mini;
- the operator lines are dry-run first, then --confirm-no-prompt.

Verdict: owed at the PR head after the rcinst1 PASS, with my exact-head check. The verdict is not given here.

## CORRECTION (21:12Z): zeoreviewer's four findings stand, and I missed them

Relay: msg-zeo-ledger-zl-relay-zrv-rcinst-4a64. zeoreviewer record
2026-11-02-ZM-RCINST-4A64-FINITE-SOURCE-CHANGES.json. I re-read lines 2889-2962 and confirmed each finding, so my
"no blocking finding" above is WITHDRAWN.
- HIGH RCINST-TEMP-SYMLINK-CLOBBER-01: `printf > "$RCUNDO.new"`, `> "$HOOKROOT/ACTIVE.new"` and `cp -p ...
  ACTIVE.restore` write through a pre-existing symlink of that name, and nothing checks those three names. A leftover
  or planted ACTIVE.new pointing at hooks/launcher truncates the stable launcher and breaks every seat's hooks. Then
  `mv -f ACTIVE.new ACTIVE` would install a symlink as ACTIVE. I checked that HOOKROOT, the launcher and ACTIVE are
  not symlinks, but not the temp names.
- MEDIUM RCINST-PLAN-SUCCESS-VERIFY-01: curplan == newplan answers "installed", and curplan == prevplan answers
  "restored", without checking that the named objects exist, match their hashes, are executable, or run.
- MEDIUM RCINST-ROLLBACK-RESULT-UNVERIFIED-01: both restore paths (`cp ... 2>/dev/null; idone rolled-back`, and
  `cp && mv` followed by an unconditional rolled-back) report rolled-back even when the restore failed. I had
  called the first "true-ish" in my head and did not write it down.
- MEDIUM RCINST-VALIDATOR-EXIT-IGNORED-01: `pairs=$(runtime -validate ... | awk)` takes awk's status. Rows printed
  before a nonzero validator exit are accepted.

My S1 (-root on the removable old store) and S2 (a live read-only client call) stand beside these. Disposition at
4a64: CHANGES (zeoreviewer's HIGH and three MEDIUMs, plus my S1 and S2).

## Re-read at 6aa6a36985cda4a696edc35a9965eaadfdeb7056 (written 21:35Z)

Ask: msg-zeomessenger-zm-rcinst2-head-zeocouncil-20261102T2134Z. Delta from 4a64: bin/zmsg (+84/-27) and
tests/upgrade-install-v1.sh. Read block 1b in full (bin/zmsg 2867-2990).

WRITE TARGETS ENUMERATED (my lesson from 4a64):
- (a) hook_object: clients/<sha>/zmsg-remote and runtimes/<sha>/zmsg-codex-wake, via `install -m 755 src target.new`
  then mv. Every ancestor up to DEPLOY must not be a symlink, and an existing object is compared, never replaced.
  The fixed name target.new is safe, because BSD install (macOS install(1): "Normally, install unlinks an existing
  target before installing") and GNU install both remove an existing destination before writing, so they never
  write through a planted link. The tests plant no link at target.new; a fixture would pin this.
- (b) rc_put to ACTIVE.before-<stamp> (refused if it exists or is a link), to ACTIVE.undo (refused if it is a link or
  a directory) and to ACTIVE (not a link). Each write goes through an exclusive mktemp in hooks/ with chmod 644,
  is renamed over the target, and is read back. There are no other writes: no cp, no redirect to a fixed name, and
  the lock is mkdir/rmdir.

Findings:
- zeoreviewer's HIGH temp-symlink clobber: CLOSED (a, b).
- PLAN-SUCCESS-VERIFY: CLOSED. rc_verify (objects regular, unlinked and executable; hashes; validator exit status and
  rows; client help; live whoami equal to ZMAIL_INSTANCE) runs before "installed" on an already-active plan, after a
  fresh flip, and on the rollback target BEFORE anything is written.
- ROLLBACK-RESULT: CLOSED. The put-back is an rc_put with read-back, and a failure answers rollback-failed (exit 6),
  naming ACTIVE and the snapshot.
- VALIDATOR-EXIT: CLOSED. The validator's own status is required, then its rows.
- My S1: CLOSED. -root is $DEPLOY/state/no-local-mailbox, never the removable old store.
- My S2: CLOSED. A live whoami through the launcher-pinned URL must answer exactly ZMAIL_INSTANCE, and without
  ZMAIL_INSTANCE or the pinned URL the run is refused before any write.

New, non-blocking:
- SHOULD V1: install flips ACTIVE first and verifies afterwards, so for a few seconds every seat's hooks run an
  unverified plan. The objects already exist after hook_object, so run rc_verify "$newplan" BEFORE rc_put ACTIVE,
  then flip and read back. Seats then never run a plan that has not passed.
- LOW L1: okv is never initialised (${okv:-1}), so an inherited okv=0 in the environment forces a rollback. Set
  okv=1 first.
- LOW L2: why still holds org_signed's output from the staging check. When the ACTIVE write itself fails, the message
  "the new plan did not verify: <stale text>" can show that output. Reset why before the write.

Disposition at 6aa6a369: no blocking finding from me. Verdict at the PR head after the rcinst2 PASS. zeoreviewer
closes its own four.

## zeoreviewer at 6aa6 (21:45Z): RCINST-STALE-PREFLIGHT-SNAPSHOT-01 (MEDIUM), CONCUR, and I missed it

curplan is read at bin/zmsg:2915 without the lock. The lock is taken at 2984. The snapshot is written from curplan at
2990 (rc_put SNAPF curplan), and the put-back after a failed verify uses curplan at 2996. The rollback branch reads
curplan and prevplan before its lock at 2932 too.
Sequence: installer B reads P0; installer A installs PA and releases the lock; B takes the lock, snapshots P0, flips
to PB and fails verify; B puts back P0. PA is lost, and ACTIVE.undo points at a snapshot of P0, not PA.
At 4a64 the snapshot was `cp -p ACTIVE` under the lock, so I accepted this race as low. The repair replaced the cp
with rc_put of the stale curplan, and I did not re-check that reasoning at 6aa6.
Fix: after mkdir lock, re-read ACTIVE (and ACTIVE.undo on the rollback path) and refuse unless it equals the value
the preflight checked (compare-and-swap), or redo the preflight under the lock. Add a two-installer fixture.
Disposition at 6aa6: CHANGES on this MEDIUM.

## Re-read at 161a632e8c097966b34cf5ef38f4e4f53059736d (written 21:59Z)

Ask: msg-zeomessenger-zm-rcinst3-head-zeocouncil-20261102T2201Z. The delta from 6aa6 is one commit; the bin/zmsg
part was read in full.
RCINST-STALE-PREFLIGHT-SNAPSHOT-01 is CLOSED:
- a real run (not a dry run, with no problem found so far) takes mkdir lock right after the preflight;
- under the lock it re-checks the layout (ACTIVE and the launcher are regular files, nothing is a link, ACTIVE.undo
  is not a link or a directory) and re-reads curplan;
- the rollback branch reads ACTIVE.undo, snapname and prevplan after the lock;
- the no-op, the snapshot and the put-back all use the re-read curplan;
- the snapshot name carries the pid, and the rollback pattern accepts it.
Checked: every value written after the lock is read after it (curplan, prevplan, snapname); newplan comes from the
staged files. A failure after the lock exits through idone, and the EXIT trap releases the lock.
No new finding. Verdict at the PR head after the rcinst3 PASS; V1, L1 and L2 are the separate follow-up, as the
Architect ruled.

## Re-read at 78b59c5232346cbb8b807ed255551d4bc461b3c9 (written 22:11Z)
Delta from 161a632e (bin/zmsg, read in full):
- V1 closed: rc_verify "$newplan" runs after hook_object and BEFORE the snapshot, undo and flip. A failure answers
  refused and ACTIVE is unchanged. It verifies again after the flip, with the checked put-back as before.
- L1 closed: okv=1 is set explicitly.
- L2 closed: why is reset before each use.
- The rollback name pattern accepts both forms (with and without -pid), per zeoreviewer's compatibility note.
No finding. Verdict at the PR head after the rcinst4 PASS.

## Verdict (written 2026-11-03 02:42Z)
PR 151 head 78b59c52: gate rcinst4 RECEIPT PASS (exact head, tree cde958f8, all gates passed, dirty no). 0 behind main, lane precheck PASS. zeoreviewer SOURCE-DISPOSITIONS at 78b5: 0 findings. APPROVE: 2026-11-03-zeomessenger-151-78b59c52-verdict-v1.json sha256 b0f8bf4c912b6a4c7ab84826a9f8f040053064d60c15f419b5d8a111f9c070ca.
Disclosed: the installer has never run on the real Mini; its first real run is the proof.
