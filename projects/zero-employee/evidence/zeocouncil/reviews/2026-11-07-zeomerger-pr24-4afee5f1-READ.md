# rodriveracom/zeomerger PR 24, head 4afee5f12ae4ff0a5e214718665fb8bb1fd14e62 (written 18:35Z, 7 Nov 2026)
Named by msg-architect-arch-council-read-zeomerger-pr24-20261107, under the cleanup order with the operator's 18:04Z direction. Registered by zeo-ledger (msg-zeo-ledger-zl-council-reg-zeomerger-pr24-4afee5f1).
Live PR read: open, not draft, head 4afee5f1 from matorclawson/zeomerger, base main db3faedd, ahead 1 and behind 0, 52 files, +6492/-117. There are no check runs or statuses on the head. Trees fetched by gh api tarball. go.mod is unchanged, so no new dependency.
zeoreviewer folder: no read of this PR.
Not run by me: make verify (ENG-UK is read-only for me during the cleanup). zeo-ledger reports exit 0 under -race with a private TMPDIR.

## Result: APPROVE, with two follow-ups for a later PR (not blocking)
### What the Architect asked
1. The evidence fence can only add a refusal. In merger.go, Pass.Evidence is called at the very end of recheck, after the register, approval, conditions, live head, base ref, repo id and unchanged-base checks. On error it returns RECHECK_WORKER_EVIDENCE as a refusal; on nil it returns "" exactly as before. recheck runs only after Decide gave WouldMerge and Cfg.Live is true. Decide is unchanged, so no approval condition is skipped or replaced. Pass.Select only drops candidates from the loop, before Decide; a selected candidate goes through every ordinary check. A selected pass publishes no observation. Tests: TestWorkflowFenceCannotAuthorizeOrIgnoreMovedBase and TestWorkflowSelectionOnlyNarrows.
2. Drop and restore need an approved plan hash and a separate credential.
   - rescue.Drop refuses unless sha256 of the exact plan bytes equals --approve-sha256 (APPROVAL_HASH_MISMATCH). The plan must equal the plan rebuilt from a fresh refetch: fresh() gives STALE_REPORT on any ref or class change. Only covered, archived fork/ branches are deleted. Duplicate witnesses and fork main are kept, and bundle refs are never deleted.
   - Without a credential helper it refuses ("drop requires a dedicated fork-only credential helper"). The helper is validated by helperOK through openSnapshot. git runs with credential.helper reset, no global or system config, no SSH agent and no prompt. The fork must be https://github.com/matorclawson/<repo>.git.
   - The push is atomic, with a per-head lease, after a durable intent; an existing intent blocks a retry.
   - RestoreBranch refuses on a hash mismatch, an invalid plan, a missing helper (RESTORE_CREDENTIAL_REQUIRED) and an existing target ref (never overwrites, absent-ref lease).
   - That the helper is a separate identity from the merger App is process, not code; the code can only require that one is given.
3. Nothing defaults to live.
   - workflow.Config.Live is a plain bool, false unless set. Live needs write_helper, worker_adapter and worker_public_key, and preparer and merger must be distinct ids. Without Live, every item stops at LIVE_DISABLED.
   - The workflow merge goes through runPassOpts("run") only when the merger config's own Live is true, the item has a passed signed worker result, and the register's last line for that head is ready with no blockers or unmet conditions. It then passes through the ordinary pass, under the merger's journal lock.
   - worker-execute refuses on anything but Linux (WORKER_PLATFORM), and on Linux it runs as nobody with no network.
   - Rescue reconcile, archive, drop-plan and backlog never write to GitHub.

### Follow-ups, LOW to MEDIUM, for a later PR (this one is byte for byte by direction)
F1 rescue.RestoreBranch and rescue.InspectDrop pass --credential-helper to git without helperOK. Drop, Reconcile, Archive and Credential all check it. A value like "!cmd" would run through git's shell. It is the operator's own flag, so this is parity, not a bypass. Call helperOK in both.
F2 rescue prepare --run-gate runs make verify of a prepared branch on whatever host runs it, as that user and with the network. Only HOME and the environment are cleaned. The docs say to use it only inside an isolated worker, but the code does not check that. Refuse --run-gate unless the worker isolation (gateAttributes) succeeds, as worker-execute does. The workflow engine itself calls Prepare without the gate.

## Not shown
make verify run by me, Linux VM qualification, a live drop or restore, and the workflow against real GitHub. The PR's own text lists these as not claimed.
