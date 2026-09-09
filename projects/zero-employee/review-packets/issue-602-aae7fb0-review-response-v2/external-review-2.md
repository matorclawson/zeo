# Issue 602 — implementation review of `aae7fb06` (console increment)

**Created:** 2026-09-07 · **Status:** `FINDING` · **Reviewer basis:** code inspection of the packet bytes only, plus local reproduction of git/tmux behaviour (git 2.43, tmux 3.4, Linux). No private-host authentication or process effect was reproduced; nothing below claims host verification.

**Packet integrity:** all 70 embedded files were reassembled from the segments; segment line counts matched the declared ranges and spot-checked SHA-256s (`cmd/zeo/terminal.go`, `internal/service/coordinator.go`, `internal/terminalactivation/store.go`) match the index. Line numbers below are original file lines. The snapshot does not compile standalone (`cmd/zeo/main.go` references commands outside the packet), so no Go test was run here.

## Verdict

**The activation core is sound. The action boundary and the evidence are not yet at the bar the packet describes.** Specifically:

- The nonce / kernel-peer / journal path (challenge single-delivery, atomic single-use redemption under flock + link, hash-linked append-only journal, `Authority: NONE` enforced at write and read, no code path from `terminal.*` to lifecycle admission) held up under adversarial reading. No accidental authority claim was found.
- The per-console `git`/`gh` entry point — the thing that makes "per-seat Git identity" true — has four bypasses that are reproducible from the bytes (H1–H3, M6). Two independent review passes found the nested-repository bypass separately.
- The activation handler has a deterministic liveness defect (H4) that, combined with the documented no-release rule, wedges a seat's workspace permanently on an ordinary slow network.
- The supplied evidence does not bind the canary runs to the review head, and the local `make verify` served `internal/service` and `internal/terminal` from the Go test cache (E1, E2).

**So: "acceptable console increment, full restoration withheld" is not yet supportable as written.** It becomes supportable after H1–H4 are corrected (all are small, local changes) and one canary is re-run with the head SHA printed in the log and `-count=1`. Nothing here approves restoration, admission, or production cutover; those remain open exactly as §9 of the packet states.

---

## Findings — code

### H1 · HIGH · `internal/seatprofile/action.go:80, 86, 102` — git long-option abbreviation defeats every commit refusal

Lines: `:80` `strings.HasPrefix(arg, "--author") || strings.HasPrefix(arg, "--committer") || strings.HasPrefix(arg, "--gpg-sign") || arg == "-S" || arg == "--no-verify"`; `:86` `strings.HasPrefix(arg, "--reuse-message") || strings.HasPrefix(arg, "--reedit-message")`; `:102` `amend = amend || arg == "--amend"`.

Git's parse-options accepts any unambiguous prefix of a long option. Reproduced (git 2.43, pinned author env set as the entry point sets it): `git commit --auth='Foreign <f@x>' -m x` → `author=Foreign <f@x> committer=Seat`; `git commit -m y --no-veri` → pre-commit hook skipped; `--reu=HEAD`, `--amen` (no `--reset-author` check triggers), `--gpg=<key>` all pass the guard. Also `--outp`, `--ext`, `--textc` for the diff/log family.

Invariant violated: brief §4 "refuses … hook bypass and unsupported author/signing changes"; `docs/console-action-boundary-20260907.md:21-23`; `.release/terminal-action-identity.md`. `action_test.go:19-35` tests only the spelled-out forms, so the suite is green with the bypass present.

Smallest correction: a denylist cannot enumerate abbreviations. For `commit` (and each allowlisted subcommand) refuse any argument beginning with `--` that is not an exact member of a small allowlist (`--message[=…]`, `--file[=…]`, `--amend`, `--reset-author`, `--signoff`, `--all`, `--verbose`, `--quiet`, `--dry-run`), the way `push` already does at `:63-67`. Add a table test containing `--auth=`, `--no-veri`, `--reu=`, `--amen`, `--gpg=`.

### H2 · HIGH · `cmd/zeo/terminal_tool.go:49-52, 76` and `internal/seatprofile/action.go:137, 151` — audit runs at the worktree root; git runs in the real cwd

Lines: `terminal_tool.go:49` `relative, err := filepath.Rel(spec.Workspace.Worktree.Path, cwd)` (prefix test only); `action.go:137` `CaptureWorkspace(ctx, runner, Workspace{Path: expected.Worktree.Path, …})` and `:151` `runner.Run(… query, l.Profile.Environment(), expected.Worktree.Path)` (config audit and `remote get-url` at the root); `terminal_tool.go:76` `syscall.Exec(path, append([]string{path}, args...), env)` with no chdir — git discovers the repository from cwd.

Sequence: (1) a nested repository exists under the worktree — a committed `.gitmodules` from any prior contributor, or `/usr/bin/git init sub` (absolute-path git is on the injected PATH, `terminal_tool.go:104`; `init` is not guarded because only the entry point is). (2) `sub/.git/config` sets `remote.origin.url` to any GitHub repo (or `url.*.insteadOf`, `credential.helper`, `core.hooksPath` — none of which the root audit sees). (3) `cd sub && git push origin x` through the entry point: argv passes, root audit passes, root `origin` passes; the exec'd git pushes the nested repo to the foreign URL authenticated by the pinned gh helper or the pinned SSH key.

Invariant violated: "fetch/push address the pinned origin" (`console-action-boundary-20260907.md:21`); "separate pinned routing digest" (brief §4). Found independently by two review passes.

Smallest correction: in `terminalTool`, run `git rev-parse --show-toplevel` and `--absolute-git-dir` with `Dir = cwd` and the profile env, and require dev/inode equality with `spec.Workspace.Worktree` and `Registration`; or `fchdir` to the checked descriptor and set `GIT_CEILING_DIRECTORIES` to its parent before exec.

### H3 · HIGH · `internal/seatprofile/action.go:110-117` — `gh` is not a bounded command set

Lines: `:110` `if args[0] != "api" && args[0] != "issue" && args[0] != "pr" && args[0] != "run"`; `:113` refuses only an `api` path that starts with `-`, contains `:`, or starts with `//`; `:117` refuses `-H`/`--header`/`--web`/`--hostname`/`checkout`.

Passes the guard: `gh api -X PUT repos/o/r/pulls/1/merge`, `gh api -X DELETE repos/o/r/git/refs/heads/main`, `gh api user/keys -X POST -f key=…` (persistent account access), `gh api graphql -f query='mutation{…}'`, `gh pr merge -R other/repo`, `gh run cancel`. `gh auth` is refused but `gh api` reproduces most of it.

Invariant violated: brief §4 "permits a bounded set of ordinary commands"; "alternative command-line remotes" are refused for git but `-R/--repo` is free for gh.

Smallest correction: for `gh api` refuse `-X/--method/-f/-F/--field/--raw-field/--input` and the `graphql` endpoint (GET only); refuse `-R/--repo` everywhere; enumerate the `pr`/`issue`/`run` subcommands allowed.

### H4 · HIGH · `internal/service/api.go:116` + `internal/service/terminal.go:239` — activation does network verification inside a 10 s connection deadline; a slow handshake commits ACTIVATED and loses the receipt

Lines: `api.go:116` `_ = conn.SetDeadline(time.Now().Add(10 * time.Second))` (server, whole connection, before the handler); `terminal.go:239` `_, proof, err := spec.Verify(ctx)` inside `activateConsole` — this runs `gh api … user` and `ssh -T git@github.com` (`profile.go:241, 252`, `ConnectTimeout=10` at `:181`); `terminal.go:247` `return store.Redeem(…)` links the ACTIVATED event before the response is written at `api.go:142`, whose error is discarded.

Sequence: child sends `terminal.activate`; DNS/GitHub/SSH takes ≥10 s (ssh alone is allowed 10 s to connect); `Redeem` succeeds and links `<id>-00000003.json`; `writeFrame` fails on the expired deadline; the child's read times out → `terminal_console.go:88` `activation_outcome_unresolved` → child exits, pane closes; any retry is `activation_replay_refused` (`terminal.go:230`). The journal stays ACTIVATED with no provider; `store.go:163` (`existing.Intent.Target == … || existing.Intent.WorkspaceIdentity == …`) then refuses every future launch for that session name *and that worktree* under any new spec, forever, because nothing writes `STOPPED`.

Invariant violated: "acknowledged receipt before provider exec" must not be lost by the coordinator's own normal operation; §3 "lost acknowledgement" is presented as a crash residual, but this is a fixed deadline shorter than the work the handler itself performs.

Smallest correction: do the cheap checks first (peer == `Binding.Child`, `processidentity.Verify(peer)`, nonce hash) and reuse the proof already captured ≤5 min earlier (`validVerification` permits it) rather than re-running network verification inside the deadline; or give `terminal.*` methods a per-method budget and refuse *without redeeming* when the remaining budget is below the verification timeout.

### M1 · MEDIUM · `cmd/zeo/terminal_console.go:76 → :114` — runtime-revision check happens after the single-use step

`:76` `nonce, err := terminalChallenge(ctx, root, id)` precedes `:114` `if receipt.Intent.RuntimeReleaseSHA != (buildidentity.ExecutableSource{}).Current().Revision`. The coordinator compares only the executable *path* at `terminal.go:178`. Sequence: daemon on build A; operator installs build B at the same path; launch → child B → challenge consumed → ACTIVATED committed → child exits at `:114`. Same permanent wedge as H4 via `store.go:163`. Correction: read `Status(id)` from the store before `terminalChallenge` and refuse on revision mismatch *before* the single-use step; optionally record the child executable's SHA-256 in the binding.

### M2 · MEDIUM · `internal/terminalactivation/store.go:163` — reservations are permanent for any non-completed intent, keyed on the worktree

Documented in brief §3 ("held indefinitely"), but the consequence is not stated: every failed launch (H4, M1, M3, a stray session name on the socket) makes the *assigned worktree* unlaunchable under any future spec. `Stopped` (`store.go:37`) is written by no non-test code; `Coordinator.Recover` never touches `terminal-activation`. Rated because the governing metric is operator cadence and the only recovery is undocumented hand-deletion of `<id>-*.json` + `<id>.spec`, which `store.go:375` (`journal_gap`) can turn into a whole-journal failure. Correction: an explicit journaled `terminal.release` → `STOPPED` for `RECOVERY_REQUIRED` / stale `CHILD_STARTED` / dead `ACTIVATED` intents that requires the recorded server/child to be provably absent; make `Begin` skip terminal-state intents.

### M3 · MEDIUM · `internal/service/terminal.go:171-179` — child identity is observed in the fork/exec race

`:171` `command.Output()` returns when tmux prints `#{pane_id}`, which happens after `fork()` but before the pane child's `execvp`. `:178` `binding.Child.Executable != c.Executable` then compares against the tmux image (Linux `/proc/<pid>/exe`, darwin `kern.procargs2`) and `:179` writes `RECOVERY_REQUIRED` — permanent per M2. Window is scheduler-sized but nonzero and the outcome is unrecoverable. Correction: bounded re-observe while `Child.Executable == spec.Tmux.Path`, or record CHILD_STARTED from the kernel peer at the first `terminal.challenge` (peer PID must equal `pane_pid`), which removes the guess entirely.

### M4 · MEDIUM · `internal/seatprofile/workspace.go:39-40` — `git config --worktree` fails in every linked-worktree layout

`for _, scope := range []string{"--local", "--worktree"}` → `git config --worktree --no-includes --null --list`. Reproduced (git 2.43): in any repository with more than one worktree and without `extensions.worktreeConfig=true`, this exits 128 (*"--worktree cannot be used with multiple working trees…"*), including in the main worktree. `VerifyWorkspace` therefore returns `workspace_query_failed` for the `git worktree add` layout the org uses and that the `Repository`/`Registration` inode split (`workspace_identity.go:62-79`) exists for. Every test uses a single-worktree `git init`. Fail-closed, so not a leak — an unusable claimed capability. Correction: read `--worktree` only when `extensions.worktreeConfig` is `true`; otherwise treat the scope as empty. Add a linked-worktree fixture.

### M5 · MEDIUM · `internal/service/terminal.go:263-264` — interpreter-launched providers can never reach PROVIDER_STARTED

`expected.Executable = spec.Provider.Path` compared to the observed exec image. Claude Code (`cli.js` behind `#!/usr/bin/env node`) and the npm `codex` wrapper leave the pane PID's image as `node` (codex additionally spawns a native child with a different PID). Status stays `UNVERIFIED`; `terminal_tool.go:41-42` then refuses every entry-point call with `tool_process_unbound`. The canary is a compiled Go probe, so the evidence cannot see this. Correction: document that the pinned provider must be the native binary (with the script as an argument), or bind the provider step on PID+birth and record the observed image rather than requiring image == spec path.

### M6 · MEDIUM · `internal/seatprofile/action.go:64` — `git push origin --prune --tags` deletes remote tags

`case "--set-upstream", "-u", "--dry-run", "--porcelain", "--prune", "--tags":`. Reproduced: after a local `git tag -d t1`, `git push --dry-run origin --prune --tags` → ` - [deleted] t1`. The `:ref` deletion refusal at `:71` is bypassed. Correction: drop `--prune` from the `push` allowlist (keep it for `fetch`).

### M7 · MEDIUM · `internal/seatprofile/workspace.go:109` — local config keys that execute programs are not audited; one executes inside the audit

The refusal list is `include.*, includeif.*, url.*, credential.*, http.*, https.*, protocol.*, core.sshcommand, core.gitproxy, core.askpass, core.fsmonitor`. Reproduced: a local `filter.evil.clean='sh -c …'` plus `.gitattributes '* filter=evil'` runs during `git status --porcelain` at `:86` — i.e. inside `VerifyWorkspace`, with the credential env — which falsifies `seat-profile-verification.md:71-72` ("inspected before status can invoke fsmonitor"). Also unaudited and reachable through allowed commands: `core.hooksPath`, `core.editor` (bare `git commit`), `core.pager`, `diff.external` (plain `git diff`; the `--ext-diff` refusal only covers log/show), `diff.*.textconv`, `filter.*.smudge`, `merge.*.driver`, `remote.origin.proxy`. Brief §4 declares a cooperative boundary and "existing hooks stay in effect"; still rated because a hook or filter inherits `GIT_SSH_COMMAND` and the gh helper config and can push anywhere with real git. Correction: extend `validateGitConfig` with those keys; run status with `-c core.fsmonitor=false -c filter.*` disabled where policy is "no local executables".

### M8 · MEDIUM (verify before acting) · `internal/seatprofile/profile.go:146` — `HOME` is retained; a `~/.netrc` would take precedence over the gh helper for HTTPS

`"HOME": p.Home` with `Home` validated only as an owned non-world-writable directory (`:102`), not as a dedicated seat home; the fixture uses one directory for everything. Git's HTTP layer enables libcurl's optional netrc lookup, so a `machine github.com` entry in `$HOME/.netrc` authenticates the transport before the configured helper is consulted. `HTTPS: "UNVERIFIED"` at `:265` is honest; `console-action-boundary-20260907.md:17` ("HTTPS Git uses the explicitly selected gh credential helper") is false whenever a netrc exists. Not reproduced here (no GitHub access); reproduce with a disposable repo before relying on it. Correction: refuse a profile `home` that equals the invoking user's home or contains `.netrc`; or refuse HTTPS remotes until the transport test exists.

### L1 · LOW · `internal/service/terminal.go:229-239` — network verification before any cheap peer/nonce check

Any same-UID socket client can loop `terminal.activate {id, nonce:"x"}` and burn the seat's GitHub API/SSH quota, and make H4 more likely for the real child. Free hardening: check `peer == state.Binding.Child`, `processidentity.Verify(peer)`, and the nonce hash before `spec.Verify`.

### L2 · LOW · `cmd/zeo/terminal_tool.go:19-70` — entry point never checks build identity

The child (`terminal_console.go:57`) and coordinator (`terminal.go:111`) refuse dirty builds; the tool symlinks point at `os.Executable()` (`:131`), so a replaced binary at that path becomes the git/gh entry point unchecked. Reuse `Validate()` + `event.Intent.RuntimeReleaseSHA`.

### L3 · LOW · `internal/seatprofile/workspace.go:63` / `workspace_identity.go:38-41` — two worktrees can be bound to one branch

The registration count checks only the caller's own path, and the reservation key is worktree dev/inode only. `git worktree add -f ../wt2 <branch>` gives two seats "exclusive" reservations on one branch (after M4 is worked around). Refuse when any other registration lists the same branch.

### L4 · LOW · `internal/service/terminal.go:145, 170` — one shared runtime tmux server carries the first seat's profile env

Socket is `<RuntimeRoot>/terminal.sock` (per runtime root, not per seat); `command.Env = profile.Profile.Environment()` on `new-session` seeds the server's global environment, inherited by every later seat's pane child and visible via `tmux show-environment -g` (includes seat A's `HOME`, `GH_CONFIG_DIR`, `GIT_SSH_COMMAND` with the key path). The child rebuilds its env (`terminal_console.go:125-131`), so no credential crosses — the exposure is real, the leak is not. Give tmux a minimal env as `consoleBinding` does (`:296`).

### L5 · LOW · `internal/terminal/inventory.go:31-32, 78` — inspect/plan/status run unpinned `tmux` from PATH with ambient env

The launch path pins tmux by path + SHA-256; the inspection path does not. Read-only, so evidence integrity rather than control. Take `--tmux <abs>` and validate with `seatprofile.ValidateExecutable`.

### L6 · LOW · `internal/seatprofile/profile.go:149` — `GIT_ALLOW_PROTOCOL=file:https:ssh` admits `file:` remotes and submodules; combined with H2 a nested repo can fetch local paths. Drop `file` unless needed.

### N1 · NOTE · `internal/terminalactivation/store.go:158` — `existing.Intent != intent` struct compare includes `time.Time` monotonic bits and a fresh `NonceHash` per launch, so the same-intent idempotent branch is unreachable; repeat-launch semantics live only in `terminal.go:117`. Harmless; document or drop.

### N2 · NOTE · darwin `Executable` is the exec-time path string (`identity_darwin.go:38`), not the image; Linux gets ` (deleted)` on unlink, darwin gets nothing on rename-replace. Brief §4 admits non-atomic resolution.

### N3 · NOTE · `docs/terminal-restoration-transitions-20260907.md` says "the nonce is scrubbed before exec" and "provider-start intent … durable record before effect". Neither exists in code: exec replaces the image (adequate), and exec follows the receipt directly with no provider-start record. Label the doc as design or align the wording.

---

## Findings — evidence

### E1 · BLOCKER (evidence) · nothing in the packet binds the canary runs to `aae7fb06`

`internal/service/terminal_live_test.go:26-317` never prints or asserts the coordinator's `runtime_release_sha`, the test binary digest, or the tmux digest; the logs (evidence appendix, "Profile master"/"Profile sparring" headers) carry no revision. `launchConsole` requires *a* clean build (`terminal.go:110`) and the child requires that its revision equal the coordinator's (`terminal_console.go:114`) — both from the same binary, so any clean build of any commit passes. "Clean binary from aae7fb0" is operator narration. Missing evidence: a `status` line in the log showing `runtime_release_sha=aae7fb06…`, or the test asserting it against an env-supplied expected SHA.

### E2 · HIGH (evidence) · the local `make verify` served the packages under review from the test cache

Log: `internal/service (cached)`, `internal/terminal (cached)`, while `cmd/zeo` and `internal/seatprofile` and `internal/terminalactivation` ran fresh. `Makefile:271` is `go test -race ./...` without `-count=1`. The service suite builds `cmd/zeo` inside the test via a child `go build` (`recovery_test.go:78`), whose inputs the Go cache does not track — a cached `internal/service` verdict can be stale relative to `cmd/zeo` bytes that demonstrably changed. Missing evidence: `go test -count=1 -race ./internal/service ./internal/terminal ./cmd/zeo` on the final tree. Add `-count=1` to `verify-go`.

### E3 · HIGH (evidence) · no CI job runs any live canary; the only live evidence is the two operator-run logs

`ci.yml:36-45` → `make verify-go`; `terminal_live_test.go:27` skips without `ZEO_RUN_CONSOLE_TEST=1`, `live_tmux_test.go:17` without `ZEO_RUN_TMUX_TEST=1`; neither is set in `Makefile` or `ci.yml`; `macos-unit1` runs only `-run TestRealLaunchdSmoke`. Non-verbose `go test` prints no SKIP lines, so the skips are invisible in every supplied log. The `zeo`/`zeo-deep-governance` workflow is not in the snapshot, so its SKIPPED reason is not derivable from the packet.

### E4 · HIGH (evidence) · the canary's author-identity claim is weaker than stated

`terminal_live_test.go:280` asserts `CANARY_GIT_COMMIT ok=true`, `CANARY_OVERRIDE_REFUSED=true`, and that `AuthorName` appears *anywhere* in the scrollback. It does not assert the `CANARY_GIT_AUTHOR` line, never checks `AuthorEmail`, and never reads the commit back (`git log -1 --format=%an <%ae>`). The name searched for is the value the wrapper injects via `GIT_AUTHOR_NAME`, so the check confirms plumbing, not attribution. Override refusal is one form: `git -c user.name=Foreign status` (`consoleprobe/main.go:28`), which hits the subcommand allowlist — it does not exercise H1. Missing: assert the AUTHOR line and read `%an <%ae>` through the wrapper; add an abbreviated-option probe.

### E5 · HIGH (evidence) · fault injection covers one of five journal writes; no test covers any coordinator-death window inside the chain

The fault hook is reachable only from `Redeem` (`store_test.go:163-198`); `Begin`, `Advance→RESERVED`, `Advance→CHILD_STARTED`, `RecordProvider` are never faulted. Untested windows: coordinator death between `Begin` and `Advance` (`terminal.go:155-158`); between `new-session` and the CHILD_STARTED record (`:171-188`, a live pane the journal doesn't know); holding the in-memory nonce (`:186`); child failure after ACTIVATED (`terminal_console.go:119-146`). The three `RecoveryRequired` transitions in `launchConsole` (`:166, 173, 179`) are `_, _ =` and untested. `recovery_test.go` contains no terminal-activation tests. The live SIGKILL is from PROVIDER_STARTED only (`terminal_live_test.go:283`), which mostly proves tmux owns the process. Brief §5's "error-injected journal write/sync/link tests" overstates coverage.

### E6 · MEDIUM (evidence) · mutation-survivable and circular tests

`TestChallengeRequiresExactLiveChild` "wrong birth" (`terminal_test.go:101-105`): stubbing `state.Binding.Child != peer` leaves `processidentity.Verify(peer)` to refuse and vice versa — a single stub survives. `TestActionRechecksConfig…` (`action_test.go:70-73`): `core.sshCommand` refusal is asserted before `origin` exists, so stubbing `validateGitConfig` still yields `action_remote_unavailable`. `TestKernelProcessIdentityAndBirthRefusal` (`identity_test.go:25-28`) fails `Verify` for *any* altered Birth string. `TestContractFixturesCarryExactDerivedIdentities` recomputes expected IDs with `derivedID` on the same data (circular). No test drives `terminal.activate` through the socket from a non-child peer: store tests prove `Redeem` compares its *arguments*, not that the arguments are kernel-derived. Discriminating tests that would break under a stub: `store_test.go:84-115` (peer/birth/nonce/profile/server/expired), `:53-70` (replay after reopen), `:117-161` (competing reservation), `workspace_identity_test.go` (same-path replacement), `action_test.go:11-42` (spelled-out arg refusals), `profile_test.go:71-85` (ambient env drop).

### E7 · MEDIUM (evidence) · the "nonce did not reach the provider" instrument checks for the literal string `--nonce`

`consoleprobe/main.go:15` and `terminal_live_test.go:249` search for `--nonce`, a flag the v2 design never emits anywhere, so the check can only be green. Code inspection *does* support the claim (`terminal_console.go:125-131, 144`; `service/terminal.go:163`; `store.go:52` stores only the hash) — this is `PRESENT_BEHAVIOR_UNVERIFIED`-by-test, not a leak. Have the probe SHA-256 every env value and argv element; compare to `Intent.NonceHash`.

### E8 · NOTE · Claude auth probe `loggedIn:false / authMethod:none`

The console env is built from scratch with `HOME=profile.Home`. In that context Claude found neither an OAuth session nor an API key, so a real Claude provider launched through this exact path with this profile would start unauthenticated. Read "not retried" as "real provider not attempted"; the packet says as much in §5.

### E9 · NOTE · Principal-pane preservation is asserted only when `ZEO_TEST_PRESERVE_*` are set (`terminal_live_test.go:34-61`) and the log prints nothing either way; the reproduction block says they were set, the log cannot confirm it.

---

## Checked and found sound (with lines)

- Nonce: 32 random bytes, only the SHA-256 enters `Intent.NonceHash` (`store.go:134-141`, `terminal.go:154`); raw nonce lives only in `c.terminalNonces` (`terminal.go:186`) and child memory; delete-on-read under mutex (`:213-218`); restart empties the map; never in tmux argv (`:163`), env (`terminal_console.go:125-131`), journal, or logs (no request/response logging in `api.go`/`coordinator.go`; errors are fixed codes `terminal.go:78-92`).
- Redemption: `store.go:210-234` under flock with Lstat/SameFile re-check (`:287-314`), `O_EXCL` temp, fsync, `Link` (EEXIST refuses), dir fsync (`:418-458`); post-link fault returns `commit_ambiguous` and the reopened journal shows ACTIVATED; `Advance` cannot mint ACTIVATED/PROVIDER_STARTED (`:190`); constant-time nonce compare (`:220`).
- Peer: UID from `SO_PEERCRED`/`LOCAL_PEERCRED` (`peer_linux.go:21`, `peer_darwin.go:21`), PID from the kernel, `Observe` double-reads and refuses `(deleted)` (`identity_linux.go:44-66, 98-104`; `identity_darwin.go:20-45, 171-173`); `Peer` cross-checks socket UID (`identity.go:26`); challenge requires `state.Binding.Child == peer` and re-`Verify` (`terminal.go:208`); redemption requires `peer == Binding.Child && live == Binding` with live re-observed by pane id (`:295-315`); "other" platform refuses all `terminal.*` (`identity_other.go:10-15`, `api.go:132-136`). Client verifies coordinator UID + executable before sending the nonce (`api.go:153-158`).
- Journal: canonical-bytes check, sequence/intent/`PreviousDigest`/`allowed()` chain (`store.go:375`), unknown fields rejected (`:360`), `Authority == "NONE"` enforced at write (`:167, 365`) and read (`:273`, `terminal.go:271`), checked by the child (`terminal_console.go:107`); spec refuses extra `authority` fields (`spec_test.go:31`).
- No respawn / no authority: the only `new-session` is `terminal.go:163`, reached only on `intent_missing` (`:117-124`); `consoleStatus` only runs `display-message`; `Coordinator.Recover` never touches `terminal-activation`; `handleTerminal` is dispatched before the lifecycle switch (`coordinator.go:240-242`) and `service/terminal.go` imports no `lifecycle`; `zeo actor endpoint launch` (`main.go:164-204`) is the only path to an ActorEndpoint and requires explicit facts.
- Workspace: bound on worktree, common-dir, and git-dir dev/inode, symbolic-ref, HEAD, status digest (double-read), sorted remote digest (`workspace_identity.go:58-122`); re-checked at prepare, pre- and post-reservation, child pre-challenge and post-receipt, coordinator at activation, and every tool use; the "checked descriptor" claim is true — `OpenDirectory` fstat-compares the opened fd and `terminal_console.go:141` uses `directory.Chdir()` on it. Detached HEAD, dirty tree, and same-path replacement refuse (reproduced).
- Environment: built from a literal map, `os.Environ` never read (`profile.go:145-165`); `GIT_CONFIG_GLOBAL/SYSTEM=/dev/null` + `GIT_CONFIG_NOSYSTEM`; `credential.helper=""` reset precedes the gh helper; `GIT_SSH_COMMAND` outranks `core.sshCommand`; SSH uses `-F /dev/null`, `-i`, `IdentitiesOnly`, `IdentityAgent=none`, `BatchMode`, `StrictHostKeyChecking=yes`, pinned known_hosts, `GlobalKnownHostsFile=/dev/null` (`:179-184`); paths refuse shell metacharacters (`:135`); gh `hosts.yml`/`config.yml` digest-pinned and rechecked around the network calls (`:234, 258`) so an ambient `gh auth switch` on that dir is caught.
- Push guard: `origin` positional required; `+`, `:`, `://`, `@`, space refused; `--force`, `--force-with-lease`, `--force-if-includes`, `--repo=`, `--receive-pack` refused (`action.go:58-74`); `remote`, `worktree`, `checkout`, `switch`, `rebase`, `cherry-pick`, `am`, `format-patch`, `send-email`, `reset`, `tag`, `submodule`, `update-ref`, global `-c`/`-C`/`--config-env`/`--git-dir`/`--work-tree` and aliases refused because `args[0]` must be an allowlisted subcommand.
- Secrets: every error is a fixed code; subprocess output is parsed, never wrapped; `Verification` JSON carries no paths; `main.go:25` prints only the code.

## What would close this to "acceptable console increment"

1. H1 (allowlist commit options), H3 (bound `gh`), M6 (drop `--prune` from push) — one file, plus a table test that includes the abbreviated forms.
2. H2 — toplevel/git-dir identity check at the entry point.
3. H4 + L1 + M1 — cheap checks first, reuse the fresh proof, revision check before the single-use step.
4. M4 — `--worktree` gated on `extensions.worktreeConfig`, with a linked-worktree fixture, since that is the layout the seats will actually run in.
5. Re-run the two canaries once with the head SHA in the log and `-count=1`, asserting the AUTHOR line (E1, E2, E4).

Everything else (M2 release path, M3, M5, M7, M8, the crash matrix in E5) belongs to the still-open SOW-01 acceptance and should be tracked there, not folded into this increment.
