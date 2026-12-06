# Master and Sparring restoration

> Superseded 2026-09-08 by `operator-seat-restoration-v3.md`. Use revision 3 for executable operator commands and current workflow boundaries.

Created 2026-09-08. Revision 2 preserves the Python doctrine CLI under zeo and names the pinned native console entry zeo-runtime. Implements the Operator's complete-restoration commission and
CLAUDE.md Rev 17 doctrine. This runbook describes operator consoles. Existing actor
admission, organizational binding and cutover remain in `docs/actor-lifecycle.md`.

The runtime now owns workspace allocation intent, console launch identity, guarded
Git/gh entry points, stop intent and recovery. An immutable restoration plan joins
the Master and Sparring consoles. It never replaces Principal or enables Steward.
Closing an attached view leaves the provider running; stopping is a separate command.
Tmux persistence does not imply survival of a machine reboot.

## Prepare explicit workspaces

Use the clean, reviewed runtime binary and private directories owned by the operator.
Profiles pin the intended GitHub account, credential stores and executable bytes.
Do not use ambient `gh auth switch` or global Git configuration for a seat.

The source is a clean session checkout, not shared main. Allocation uses a specific
base SHA and names the resulting branch `SEAT/ID` and directory `PARENT/SEAT-ID`.
The intended launch ID is an allocation label; it does not establish a live actor.

```sh
zeo-runtime terminal workspace prepare --file /private/config/master-org-allocation.json \
  --profile /private/config/master.json --id restore-org-01 \
  --source /absolute/org-principal-worktree --source-branch principal/current \
  --parent /private/workspaces --base-sha FULL_COMMIT_SHA
zeo-runtime terminal workspace allocate --file /private/config/master-org-allocation.json \
  --journal /private/allocation-journal
```

Create separate org and project checkouts for each seat. Allocation persists its
intent before creating a branch or worktree, then records the observed registration
and directory identity. Repeating the same plan reconciles an interrupted operation.
Existing unplanned branches or paths, changed plans and changed source routing refuse.
Nothing automatically deletes a branch, checkout, successful seat or unknown process.
If reconciliation refuses, preserve the journal and inspect the named path; do not
force checkout or delete evidence to make a retry pass.

Use the org checkout as the primary launch directory when selecting the repository's
`.claude/agents/zeo-master.md` or `.claude/agents/zeo-sparring.md`. Adding another
checkout as a workspace does not install its named agent into the launch directory.
Provider models and permission modes remain explicit launch choices. A local agent
definition check is not proof that a model invocation succeeds.

An optional private additional-workspace file is a JSON array:

```json
[{"path":"/absolute/allocated-runtime-worktree","branch":"master/restore-runtime-01"}]
```

The primary plus at most eight additional workspaces are all checked and reserved.
They may share repository storage but must have distinct worktree identities. Master
and Sparring cannot share a worktree. Every guarded action resolves the kernel cwd
and exact Git registration to an assigned workspace; nested repositories do not
inherit their parent's assignment.

## Prepare and inspect the two consoles

```sh
zeo-runtime terminal prepare-console --profile /private/config/master.json \
  --workspace /absolute/master-org-worktree --branch master/restore-org-01 \
  --provider /absolute/pinned/claude --tmux /absolute/pinned/tmux \
  --id master-restore-01 --session master-restore-01 \
  --workflow-grants propose,integrate \
  --additional-workspaces /private/config/master-workspaces.json \
  --output /private/config/master-console.json -- --agent zeo-master
```

Prepare Sparring independently with its profile, workspaces, `zeo-sparring` agent,
distinct ID/session, and the `review` grant. Add `propose` explicitly if that seat
should also post issue/PR comments. `prepare-console` performs GitHub profile checks;
it does not infer Claude authentication from those results. Version 2 console specs
retain their original command restrictions. New grants/additional workspaces use
version 3; changing an existing spec requires a new launch ID after retirement.

```sh
zeo-runtime terminal restoration prepare --runtime-root /private/runtime \
  --file /private/config/restoration.json \
  --master-spec /private/config/master-console.json \
  --sparring-spec /private/config/sparring-console.json
zeo-runtime terminal restoration check --runtime-root /private/runtime \
  --file /private/config/restoration.json
```

Plan preparation is local-only. Check also verifies that CLI, plan and serving daemon
have the same exact clean source revision. `LOCAL_READY` is not a provider login,
successful agent turn, repository write permission, organizational admission or
accepted outcome. The check performs no automatic authentication retries.

Use this explicit provider check after completing the intended Claude login:

```sh
zeo-runtime terminal provider-check --spec /private/config/master-console.json
zeo-runtime terminal provider-check --spec /private/config/sparring-console.json
```

It checks the named agent's committed bytes in the launch checkout and invokes the
pinned provider's `auth status --json` in the intended profile environment. It emits
only typed authentication/launch/authority states, never raw provider diagnostics or
tokens. `OBSERVED_LOGGED_IN` still leaves model invocation `UNVERIFIED`. An auth
failure needs credential repair, not an automatic retry loop. Actual launchd/desktop
credential access must be tested in that execution context; a foreground CLI check
does not establish it.

## Launch, reconnect and recover

```sh
zeo-runtime terminal restoration launch --runtime-root /private/runtime \
  --file /private/config/restoration.json
zeo-runtime terminal restoration status --runtime-root /private/runtime \
  --file /private/config/restoration.json
```

Each seat uses the existing authenticated launch transaction. Repeating launch uses
the same spec and ID. A lost reply or a failed second seat yields
`PARTIAL_OR_RECOVERY_REQUIRED`; inspect both rows and repeat only after resolving the
reported condition. A successful first seat is preserved. `CONSOLES_RUNNING` reports
observed provider processes, not completed organizational work. Authentication in the
aggregate status remains unverified because it is not a fresh provider check.

Attach through the existing console surface. Close/detach does not stop the actor.
For an explicit stop or recovery:

```sh
zeo-runtime terminal stop --runtime-root /private/runtime --id master-restore-01
zeo-runtime terminal recover --runtime-root /private/runtime --id master-restore-01
```

Stop first commits `STOP_REQUESTED`, revoking future guarded tool entries and pending
activation. Cleanup targets only the recorded server/pane/process incarnation with
matching runtime launch tags. It never signals an arbitrary PID or kills a whole
shared session. A cleanup error retains the stop intent. Recovery never signals or
deletes anything. Both release logical reservations only after the kernel establishes
that the original root process is gone, replaced or from a previous boot. Observation
errors are not evidence of death. `RETIRED` keeps the original ID, nonce and evidence
permanently fenced; a new launch requires a new ID and freshly captured workspaces.
Retirement does not prove background descendants or external effects have ended.

Use `cancel-pending` for an unbound pending launch. It cannot cancel an active child.
Occupied targets continue to refuse even after a logical reservation is released.

## Bounded GitHub workflow

Grants bound a cooperative same-UID tool surface. They do not create organization
authority, revoke external credentials, sandbox shell access or bypass GitHub rules.
The selected profile and each command's repository/branch are rechecked at execution.

* `propose`: explicit PR/issue creation and numeric PR/issue comments. PR creation
  requires `--head` equal to the assigned branch, an explicit `--base`, `--title`, and
  `--body-file`. Body files must be canonical regular files inside that assigned
  repository and byte-equal to their committed HEAD blobs. `/tmp`, symlink escapes,
  untracked or modified text refuse, including changes hidden by Git index flags.
* `review`: `gh pr review NUMBER --approve|--request-changes|--comment --commit SHA
  --body-file /absolute/committed-review.md`. The wrapper compiles its `--commit`
  selector into GitHub's REST `commit_id`; the upstream gh review command has no
  equivalent flag. A concurrent PR head change cannot retarget the review to a
  different revision. A stale review is not acceptance of a later revision.
* `integrate`: `git rebase SHA`, `git rebase --continue|--abort`,
  `git merge --no-ff --no-edit SHA`, `git merge --abort`, and
  `git cherry-pick --no-edit SHA` with continue/abort. A rebase conflict is recognized
  only when Git metadata and the assigned branch ref agree. While rebasing, ordinary
  inspection/staging and continue/abort work; push and other integration refuse.
  `gh pr merge NUMBER --merge|--squash|--rebase --match-head-commit SHA` retains server
  checks and never uses `--admin`, force or local branch deletion.

SHA means a full 40-character commit ID. Unknown or abbreviated options, repository
overrides, implicit pushes, raw worktree creation and arbitrary branch switching
remain refused. An already executing external operation is not undone by later stop.
Before retrying a write after a lost reply, inspect GitHub for its effect; these are
interactive operator tools, not an exactly-once external-effects engine.

GitHub review endpoint reference:
https://docs.github.com/en/rest/pulls/reviews#create-a-review-for-a-pull-request

## Deployment and evidence boundary

Build only after the full gate and commit, then record the binary hash and embedded
source revision. Run both isolated live profile canaries with Principal preservation.
Keep a matching binary and the complete private runtime journal for rollback. Older
binaries fail closed on new spec/state fields; do not downgrade a live journal or
delete new records to make an old reader accept it. Use explicit retirement and a
fresh runtime root for an older release if rollback is required.

Provider login, a real model turn, SSH and HTTPS push/fetch, repository review
permissions, provider-side attribution, and actual desktop/launchd credential access
are separate execution proofs. Run writes only in an explicitly authorized canary
repository. Existing production admission/cutover additionally requires reservation,
capsule, provider allocation, organizational binding and predecessor reconciliation.
Preserve the existing Principal and bridge until that controlled cutover is accepted.

The console installs its native binary as `zeo-runtime`. The existing Python `zeo` CLI remains available for `zeo orient` and other doctrine commands. The live provider canary executes `zeo orient --help` as well as checking the native entry target; a symlink-presence check alone does not establish boot compatibility.
