---
sow: runtime-bridge-supervisor
rev: a
n: 1
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
created: '2026-09-10'
updated: '2026-09-10'
supersedes:
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826) at Principal's direction, msg_98b3dd1a, corr_runtime-recovery-20260910; corrected mid-session by Master relaying Principal incident findings msg_e904620f and msg_759483ca"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: bff68387963a26db715709ea0f851d5e8983ff54
last_head_work_repo: 4098e4849deb2ee31e6d876a6da35884bbff35d2
open_questions:
  - id: q1-instance-id
    status: OPEN
    text: "Is ZEO_INSTANCE_ID=zeoruntime-bridgewatch-supervisor an acceptable identity for this new, non-interactive, non-console service, and does it need a formal registration act in relay.py's SeatInstance store before first real use?"
  - id: q2-relay-root-flag
    status: OPEN
    text: "Now that ZEO_RELAY_ROOT (env) is confirmed to win unconditionally over --relay-root (CLI flag) inside relay_root(corpus), what should --relay-root actually be set to? Its own help text says the governance/SOW corpus root; this SOW proposes sow_worktree but has not confirmed no other `zeo relay` code path reads corpus for something else."
  - id: q3-launchd-surface-reuse
    status: OPEN
    text: "Should the bridgewatch service eventually be hosted through internal/service/launchd's existing Manager/Config (the org's one proven, launchd-tested service surface), generalized to accept an arbitrary ProgramArguments tail instead of its current hardcoded [\"daemon\",\"run\",\"--runtime-root\",...], or remain a standalone hand-authored plist? The former needs a small, additive change routed through whichever stream owns that package; the latter needs its own launchd-proof path eventually. This SOW does not choose; it names the fork."
  - id: q4-pin-target-commit
    status: OPEN
    text: "runtime-unattended-bridge's own tree is under active edit this session (cmd/zeo/bridge_watcher.go modified, cmd/zeo/bridge_relay_authority.go new and uncommitted, as of this SOW's filing). pin-zeo-executables-v1.sh is ready and proven to refuse correctly on a dirty tree; it has no valid --expect-sha target yet. Which landed commit should this stream pin once that work settles?"
ledger:
  - claim: candidate-launchagent-plist-authored-and-syntax-valid
    state: DESIGN
    commit: "work_repo cd9eada (v1), work_repo 4098e48 (v2, corrected -- see relay-root-precedence-hazard-corrected-per-master below)"
    check: "plutil -lint ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v2.plist → OK, run live this session; label org.zeroemployee.zeo.bridgewatch confirmed disjoint from the four live labels (org.zeroemployee.zeo, .canary, .canary2, .operating) via `launchctl list | grep -i zeo` run live this session"
    gate: "none — a static syntax/collision check, not the project's make verify; no installation performed"
  - claim: pin-script-refuses-on-dirty-tree-and-on-sha-mismatch
    state: FINDING
    commit: "work_repo cd9eada"
    check: "bash -n ops/bridge-watch-supervisor/pin-zeo-executables-v1.sh → clean; run live --check against work_repo's real HEAD (50d28c5...) → FAILS at precondition 3 (dirty tree) with the exact modified-file list printed; run live --check against a zero SHA → FAILS at precondition 2 before touching anything else. Both transcripts captured this session. --apply mode was never invoked."
    gate: "none — a static, on-host behavioral check of this stream's own new script in --check mode; not the project's make verify, no candidate fixture run"
  - claim: path-resolution-hazard-reproduced-live-not-assumed
    state: FINDING
    commit: "none — an observation about live host state, not a code change"
    check: "`which -a zeo` in this session's own shell → /Users/rodbot/.local/share/zeo/runtime-operating-20260909/python/bin/zeo (the OLD RUNTIME's python/bin, ranked first) then /Users/rodbot/.local/bin/zeo (a uv-tool install) then work_repo's own .venv/bin/zeo, three distinct installed copies, all self-reporting version 0.12.0; PATH order in this session ranks the old-runtime copy first, exactly the hazard the charter named"
    gate: "none — a live read-only observation of host PATH state, no fixture run"
  - claim: gui-501-launchagent-domain-verified-not-assumed
    state: FINDING
    commit: "none — a read-only observation"
    check: "`launchctl print gui/501/org.zeroemployee.zeo.operating` → domain = gui/501, PID 89190; internal/service/launchd/launchd.go:63 confirmed hardcoded to gui/<uid>, no LaunchDaemon path exists; `defaults read /Library/Preferences/com.apple.loginwindow autoLoginUser` → key absent (no auto-login configured); `who` → console session active since Sep 7, this session's own tty is a separate remote login into the same account, not the console session itself"
    gate: "none — live read-only launchctl/defaults reads, no fixture run"
  - claim: ordinary-service-surface-identified-generalization-gap-named
    state: FINDING
    commit: "none — read-only recon of another stream's owned package, not edited"
    check: "internal/service/launchd/launchd.go:375-401 (Render) hardcodes ProgramArguments to [Executable, \"daemon\", \"run\", \"--runtime-root\", RuntimeRoot, ...] with no field for an arbitrary subcommand tail; cannot host `bridge watch --store-root ...` without an additive change. Filed as open_questions#q3, not edited, not worked around."
    gate: "none — a read-only grep-grounded recon claim, not an edit, no fixture run"
  - claim: relay-root-precedence-hazard-corrected-per-master
    state: FINDING
    commit: "work_repo 4098e48"
    check: "v1's plist (cd9eada) left ZEO_RELAY_ROOT/ZEO_INSTANCE_ID unset; corrected in v2 (4098e48) to bind both explicitly. Ground-truthed, not taken on Master's word alone: src/zero_employee/relay.py:141 reads os.environ.get(\"ZEO_RELAY_ROOT\") before any corpus fallback; internal/terminalactivation/project_relay.go:65 RelayRoot(\"zeoruntime\") = filepath.Join(Root,\"projects\",\"zeoruntime\",\"relay\") = /Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay, confirmed live on disk (projects/zeoruntime/relay/instances/ has real, recent activity) and matching Master's stated canonical path exactly"
    gate: "none — a corrected design bound in v2's own committed bytes; verified by direct source read, not a project gate"
  - claim: near-miss-disclosed-own-shell-carried-live-relay-root-during-first-lock-proof
    state: SELF-CORRECTION
    commit: "none — a disclosed near-miss, not a code change"
    check: "none — see prose §4a; this session's own shell had ZEO_RELAY_ROOT set to the live ledger path the entire time the first lock-contention proof ran; the vulnerable code path (a real `zeo relay resolve` subprocess call) was never reached because DispatchManaged never ticked in the test window, not because of engineered isolation. Superseded in practice, then OVERRIDDEN ENTIRELY by the venue correction below -- neither host run is accepted evidence regardless."
  - claim: host-fixture-venue-violation-self-corrected
    state: SELF-CORRECTION
    commit: "none — a corrected understanding of a doctrine boundary, not a code change"
    check: "none — Master's own ruling (msg_759483ca) is the authority; not independently re-derivable by this stream. This stream ran six real `bridge watch` OS processes on host this session (labelled A-F in transcript) under the belief that a scratch store-root, a scrubbed environment, and a 3600s tick interval that was never allowed to fire constituted the charter's 'isolated proof processes.' Master corrected: the isolated-CI/native venue is the ONLY place a candidate fixture may run; a different host process is not that venue regardless of technique. NONE of the A-F results are cited as evidence for any of the six truths in §5 below. Writing/building (plist authoring, `go build`, `plutil -lint`, `bash -n`) remains on-host work and is unaffected by this correction."
  - claim: host-fixture-processes-confirmed-exited-by-recorded-identity
    state: FINDING
    commit: "none — a cleanup confirmation, not a code change"
    check: "every one of this session's own recorded background PIDs (87866, 88785, 89517, 11497) checked individually via `ps -p <pid>`, each confirmed not running; the two foreground invocations (labelled B, F) returned control to this shell directly with their own exit codes already captured, no separate PID to verify. No pattern-based kill was used at any point this session. Scratch build artifact and its directory deleted after confirmation."
    gate: "none — an identity-bound cleanup confirmation Master specifically required, not a project gate"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-1 — boot, candidate configuration, and two corrections held for Master's review

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 1`, first revision · **DoD:**
prepare a versioned, private, pinned-identity launchd configuration for `zeo bridge watch`
that Master reviews byte-for-byte before anything is installed, and map each of the six
acceptance truths to the specific proof this stream intends — without touching
`runtime-unattended-bridge`'s own files, without taking over the live accepted-35 daemon or
any existing console, and without running any destructive test against the host.

**Execution model: AGENT** (RULING-206) — this session runs its own commands under Claude
Code, `--permission-mode bypassPermissions`.

## 1 — Why this stream exists (restated from the charter, not re-litigated)

`internal/unattendedbridge/watcher.go`'s `RunWatcher` is a foreground loop invoked by
`bridge watch`. It does not, by itself, establish unattended startup or restart. This
stream's job is supervision — preparation, integration, and failure-recovery validation —
kept separate from `runtime-unattended-bridge`'s own receipt/native-driver/endpoint work so
neither is serialized behind the other.

## 2 — Boot, per §0/§1

Boot Block 1 ran clean from `master-zeoruntime-repo1` (the sows worktree),
branch `master/zeoruntime-repo1`, clean tree. `sow-lint --locate runtime-bridge-supervisor`
confirmed no chain directory existed — this is genuinely the stream's first SOW.
`sow-lint --inbox runtime-bridge-supervisor` returned zero documents (nothing to close, no
prior ruling addressed to this stream). `sow-lint --incarnation` → `4b34ed76`, recorded
above per the resume-cost/incarnation field.

Read this session before any work: `roles/BOOT-SUBAGENT.md`, the relevant sections of
`CLAUDE.md` (already prepended), `RULING-435` (destructive host commands — directly on
point, see §4b), `roles/RUNBOOK-SESSION-LIVENESS.md` (the `tools/seat-watchdog/` LaunchAgent
precedent, dry-run only, never loaded — see §3c), and `authoring/sow-authoring-SKILL.md` for
the schema this file follows.

## 3 — Recon, byte-grounded

### 3a — The real CLI surface this stream supervises

`cmd/zeo/bridge_watcher.go` (owned by `runtime-unattended-bridge`, read-only this session)
implements `zeo bridge watch --store-root <path> --targets-file <path> --relay-root <path>
[--interval <dur>]`, already wired into `main.go`'s `run()` switch (`case "bridge":`,
committed at `5c5c5ed`). Every flag refuses when empty — no silent default. `RunWatcher`
(watcher.go) derives its own cross-process lock path from `Store.Root`, ticks
`DispatchManaged` on the given interval, and handles `SIGTERM`/`SIGINT` via
`signal.NotifyContext`, returning cleanly on cancellation after releasing the lock.

### 3b — The ordinary service surface already exists, and does not (yet) fit

`internal/service/launchd/launchd.go` is a real, tested (`real_darwin_test.go`'s
`TestRealLaunchdSmoke`, gated behind `ZEO_RUN_LAUNCHD_TEST=1` — never invoked this session,
`go test` is outside this stream's permitted surface regardless) Go package already backing
`zeo daemon install/start/stop/status`. It hardcodes `ProgramArguments` to
`[Executable, "daemon", "run", "--runtime-root", RuntimeRoot, ...]` (launchd.go:375-401) and
the domain to `"gui/" + uid` (launchd.go:63, no System-domain path). It cannot host
`bridge watch --store-root ...` without an additive field (open_questions#q3). This stream
does not edit that package — it is not named as this stream's, and Chesterton's-fence /
circle-of-control both apply.

### 3c — The live precedent, read directly, not from documentation

Four live LaunchAgents exist today, all `gui/501`, all under `~/Library/LaunchAgents/`:
`org.zeroemployee.zeo` (PID 89195), `.canary` (89194), `.canary2` (89193), `.operating`
(89190, the accepted-35 daemon this stream must never take over). Each plist pins its
executable to a hash-suffixed build path (e.g. `zeo-35b7d99`, `zeo-operational-b9627c4`,
matching this org's own convention for "pinned executable") and declares an explicit,
minimal `PATH` in `EnvironmentVariables` rather than inheriting one.
`tools/seat-watchdog/plist_template.py` (a different stream's, C2/T0) is a second,
dry-run-only precedent for the same pattern (label, `RunAtLoad`, atomic 0600 writes) — never
loaded live, per `roles/RUNBOOK-SESSION-LIVENESS.md` §0's own explicit statement. This
stream's candidate plist follows the SAME structural conventions as the live precedent, not
a reinvention.

### 3d — Truth #6, answered precisely, not assumed

`gui/501` is architecturally required, not merely conventional: the delivery transport this
whole program wires (`unattendedbridge.BoundTerminalDriver`) operates over a tmux
socket/pane bound to a logged-in user's session; a System-domain `LaunchDaemon` has no such
session to bind to. What `gui/501` actually survives, verified live: process crash/kill,
via `KeepAlive` (restarts inside the same login session); **NOT** logout (the whole `gui/501`
domain tears down on logout, by launchd design); reboot **only if** the host is configured
for automatic login as `rodbot`. Checked live: `defaults read
/Library/Preferences/com.apple.loginwindow autoLoginUser` → key absent. **No auto-login is
configured on this host today.** So a `gui/501` LaunchAgent for `bridgewatch` will restart
itself after a crash and after a fresh login, but will **not** come back after a reboot
without a human (or an explicit, separately-decided auto-login change, which is a real
physical-security tradeoff this stream does not propose unilaterally).

## 4 — Two corrections, both landed mid-session, both accepted in full

### 4a — The `ZEO_RELAY_ROOT` / `ZEO_INSTANCE_ID` correction

This stream's `v1` plist deliberately left both unset, reasoning `relay.py`'s own
`relay_root(corpus)` would derive a safe default from `--relay-root`. **That reasoning was
wrong.** `relay_root()` checks `os.environ.get("ZEO_RELAY_ROOT")` **first**, unconditionally,
ahead of the `corpus`/`--root` argument (`src/zero_employee/relay.py:141`). Master relayed a
live incident the same day: a sibling stream's fixture, `--root /tmp`, wrote into the
**production** ledger because an inherited `ZEO_RELAY_ROOT` it never set and could not see on
its own command line won. Deleting `/tmp` cleaned nothing.

Corrected in `v2` (`work_repo 4098e48`): both bound explicitly. `ZEO_RELAY_ROOT` =
`/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay`,
ground-truthed this session against `internal/terminalactivation/project_relay.go:65`
(`ProjectStore.RelayRoot("zeoruntime")`) and confirmed live and active on disk — not taken
on Master's word alone. `ZEO_INSTANCE_ID` = `zeoruntime-bridgewatch-supervisor`, proposed
only (open_questions#q1), following the live naming convention this session's own console
identity (`zeoruntime-master-g5`) demonstrates.

**A near miss this stream owns, disclosed rather than smoothed over:** the first
lock-contention proof this session ran (see §4b) executed inside this stream's own shell,
which carries the live `ZEO_RELAY_ROOT` ambiently — confirmed live, `echo $ZEO_RELAY_ROOT`
resolved to the identical production ledger path. The vulnerable path (a real `zeo relay
resolve` subprocess call) was never reached, because `DispatchManaged` never ticked before
both processes were torn down — but that safety was accidental non-exercise, not engineered
isolation. This stream re-ran the same shape of proof a second time under `env -i` with only
`PATH`/`ZEO_RELAY_ROOT` (isolated scratch value)/`ZEO_INSTANCE_ID` named explicitly, and
confirmed via `ps -wwE` that the live child process carried **exactly** those three
variables and nothing else. That fix is real and is kept. It does **not**, per §4b, make
either host run acceptable as validation evidence.

### 4b — The venue correction: host process fixtures are out of bounds, full stop

This stream ran six real `bridge watch` OS processes on host this session (a build from the
current, uncommitted tree — never claimed as "the pinned candidate," labelled explicitly as
a throwaway sanity build — exercised for a two-process lock-refusal check and a
kill/restart-availability check). This was done under a reading of the charter's "isolated
proof processes, never live protected seats" as permitting a scratch, scrubbed, low-tick,
same-host child process. **Master corrected this directly: it does not.** The isolated
Linux CI venue (and, separately, a held native venue) are the only places a candidate
fixture may run; a different host process with a scratch queue is not that venue, regardless
of environment scrubbing, tick interval, or temp-directory choice. This stream accepts the
correction in full, not partially:

- **None of the six process results (labelled A-F in this session's own working
  transcript) are cited as evidence for any claim in §5 below.** They are named here, once,
  as a self-correction, and nowhere else in this SOW as proof of anything about the product.
- **Every self-created process this session is confirmed exited by its own recorded PID**
  (87866, 88785, 89517, 11497 — each checked individually, none alive; the two foreground
  runs returned their own exit codes directly to this shell). No pattern-based signal was
  ever issued. The scratch build binary and its working directory have been deleted.
- **What remains correctly on-host, per Master's restated boundary, and is what this SOW's
  concrete artifacts consist of:** writing the plist and the pin script, `plutil -lint`,
  `bash -n`, `go build` (building, never running, the result), `go vet`/`gofmt` if this
  stream ever writes Go (it has not). None of those ran a candidate fixture.
- **Truths #3 and #4 of §5 are reassigned to the existing isolated Linux CI**, executed by
  root after a committed candidate — not by this stream on this host, and not asserted as
  already proven by anything in this filing.

## 5 — The six truths, mapped to the specific proof this stream intends (not yet run)

1. **Idle recipient receives and consumes, unattended.** This stream's layer proves the
   OS-level half: `launchctl print gui/<uid>/org.zeroemployee.zeo.bridgewatch` shows
   `state = running` with `RunAtLoad`/`KeepAlive` and no prior manual invocation in this
   session's own history, once Master clears an actual install. The **consume** half is
   explicitly named elsewhere in this program (`reconcile.go`'s own doc comment) as
   `relay.py`'s serialized, not-yet-closed allocation — this stream does not claim it and
   will not smooth over that boundary.
2. **Attempt- and incarnation-bound receipt.** Already coded (`dispatch_fence.go`'s
   `EndpointGeneration` on every fence record) — not this stream's claim to make first. This
   stream's own proof, once a candidate is cleared: inspect real dispatch-fence bytes across
   a supervised restart in the isolated CI venue, confirming the generation survives the
   boundary.
3. **Watcher restart resumes the same durable queue, no duplicate effect.** Reassigned to
   the isolated Linux CI per §4b, executed by root after a committed candidate. This
   stream's own contribution: the flock-release semantics that make restart-resume possible
   at all are a real OS property (a held `flock` releases automatically on process exit for
   any reason, including `SIGKILL`) that this stream will cite precisely once a real
   in-venue run confirms it — not asserted from a host run struck in §4b.
4. **Competing watcher refuses ownership.** Already coded and already proven at the unit
   level by `runtime-unattended-bridge`'s own `watcher_lock_subprocess_test.go` (two real
   processes, not this stream's test to re-run — `go test` is outside this stream's
   permitted surface). Reassigned to the isolated CI for this stream's own confirmation, per
   §4b.
5. **Ambiguous transport outcome remains held, never blind-retried.** Already coded
   (`reconcile.go`'s `AttemptAmbiguous`, explicit "requires an explicit human/Master
   decision... fail closed, never resolved by inference"). This stream's supervisory
   obligation is narrower and mechanical: never construct a retry loop around the supervised
   process's own exit behavior that would paper over an ambiguous outcome (e.g., `KeepAlive`
   restarting the process is fine — it does not touch `reconcile.go`'s own held state; a
   supervisor-level auto-clear of ambiguity would not be).
6. **Logout/reboot capability, stated precisely.** Answered in §3d, live, this session —
   not deferred.

## 6 — Concrete bytes filed this session (work_repo, local commits only, never pushed)

- `ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v1.plist` (`cd9eada`) —
  superseded by v2, retained per the unique-incremental-naming rule, not deleted.
- `ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v2.plist` (`4098e48`) —
  current candidate. Two placeholders remain deliberately unfilled:
  `__PINNED_ZEO_GO_EXECUTABLE__` (blocked on open_questions#q4 — a clean, committed
  `runtime-unattended-bridge` tree to pin against) and `__PINNED_PYTHON_ZEO_BINDIR__`
  (produced by `pin-zeo-executables-v1.sh --apply`, never invoked this session).
  `__RELAY_ROOT_FLAG_VALUE_TO_CONFIRM__` is open_questions#q2.
- `ops/bridge-watch-supervisor/pin-zeo-executables-v1.sh` (`cd9eada`) — establishes and
  asserts its preconditions (real git repo, exact `HEAD == --expect-sha`, clean tree, a real
  versioned `.venv/bin/zeo`) before any write; `--check` (default) writes nothing; `--apply`
  is idempotent and atomic. Proven this session in `--check` mode only, against both the
  real dirty HEAD (correctly refuses on precondition 3) and a deliberately wrong SHA
  (correctly refuses on precondition 2, before precondition 3 is even reached).

No file under `internal/unattendedbridge/**`, `internal/lifecycle/codex.go`,
`internal/lifecycle/controller.go`, `cmd/zeo/bridge_watcher.go`, `cmd/zeo/main.go`,
`src/zero_employee/relay.py`, or `src/zero_employee/cli.py` was written to this session —
confirmed via `git diff --cached --name-only` before every commit, per `§EXPLICIT-PATHSPEC`.

## 7 — What is explicitly not yet decided (see `open_questions:` in frontmatter)

`q1` (instance-id registration), `q2` (the `--relay-root` flag's correct value now that the
env var wins unconditionally), `q3` (reuse `internal/service/launchd` vs. stay standalone),
`q4` (which commit to pin, once `runtime-unattended-bridge`'s current edits land). None of
these fence this stream's other work — per §5 of `roles/BOOT-SUBAGENT.md`, an open question
fences one direction, it does not halt the stream. This SOW's own resting state (`HELD`) is
a chosen wait on Master's explicit review gate for the whole configuration, named in the
charter itself ("Configuration is REVIEWED BY MASTER BEFORE INSTALLATION"), not a block on
a ruling.

## 8 — Resume pointer

Next act, once Master responds: resolve `q1`-`q4` to the extent Master rules on them:
port the duplicate-watcher and restart assertions to the isolated Linux CI target (root's
own venue, per §4b — this stream prepares the port, does not execute the CI run itself
unless directed otherwise); once `runtime-unattended-bridge` lands a clean commit, run
`pin-zeo-executables-v1.sh --apply` against it and file `-v3` of the plist with both
executable placeholders filled; never install/load anything until Master's byte-review of
that filled `-v3` clears it.
