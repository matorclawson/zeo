---
sow: runtime-bridge-supervisor
rev: b
n: 2
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 1
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826), two byte-review rounds this same session: msg relaying Principal's own read of the v2 plist (--targets-file rejection, KeepAlive semantics), and msg_685d606e relaying Principal's own read of pin-zeo-executables-v1.sh (eight discrepancies) plus a corrected q1 disposition"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 71cbd96ecc0eaf4b429e5799342ba6910582fe66
last_head_work_repo: 879dab156a31ecd72a1bbf39749462784648bc5a
open_questions:
  - id: q1-instance-id
    status: RESOLVED
    text: "RESOLVED, REVERSED from SOW-1's proposal. Master corrected: a daemon label is not a seat; do not invent a deciding identity. Verified this session the selected driver (bridge_relay_authority.go's relayAuthorityDirectory) always passes --instance explicitly and never reads ZEO_INSTANCE_ID. Removed from the plist entirely, v3."
  - id: q2-relay-root-flag
    status: RESOLVED
    text: "RESOLVED. Master confirmed twice: --relay-root and ZEO_RELAY_ROOT are separate parameters, both stay. Filled --relay-root with the sows corpus root (master-zeoruntime-repo1) in v3. Verified the bounded task Master asked for: root flows from _cmd_relay's --root through relay_mod.resolve(root,...) into instances_dir(corpus) = relay_root(corpus)/\"instances\" -- i.e. it funnels through the same relay_root() that checks ZEO_RELAY_ROOT first, so this flag is INERT for the one resolve call bridge_relay_authority.go makes while ZEO_RELAY_ROOT is bound -- recorded honestly in v3's own plist comment, not hidden."
  - id: q3-launchd-surface-reuse
    status: RESOLVED
    text: "RESOLVED. Master's disposition: stay standalone, do not edit internal/service/launchd (hardcoded to daemon run, not this stream's to change), record consolidation as a later finding rather than a live blocker."
  - id: q4-pin-target-commit
    status: OPEN
    text: "Still open, correctly deferred per Master's own q4 disposition ('correct as you had it'). runtime-unattended-bridge's tree remains under active edit this session (HEAD moved again mid-session, f60b7ae1... observed live). pin-zeo-executables-v2.sh is proven to refuse correctly on the current dirty tree; no --apply has been run."
ledger:
  - claim: targets-file-removed-from-programarguments-per-master-rejection
    state: DESIGN
    commit: "work_repo 879dab1"
    check: "org.zeroemployee.zeo.bridgewatch-v3.plist's ProgramArguments array no longer contains --targets-file or any value for it; plutil -lint → OK, run live this session. The candidate is explicitly documented, in the plist's own header comment, as NOT YET RUNNABLE if installed today, because bridgeWatchCommand (as it stands in the sibling's current tree) still hard-requires --targets-file non-empty -- a named, open gap, not smoothed over."
    gate: "none — a static config-authoring change, no installation performed"
  - claim: zeo-instance-id-removed-verified-not-required-by-selected-driver
    state: FINDING
    commit: "work_repo 879dab1"
    check: "cmd/zeo/bridge_relay_authority.go:105 read live this session: `exec.CommandContext(ctx, d.zeoBin(), \"relay\", \"resolve\", \"--root\", d.RelayRoot, \"--instance\", endpointID, \"--json\")` -- --instance is always supplied explicitly from a Go-side value; grep for ZEO_INSTANCE_ID in that file returns zero matches. The selected driver does not consult the environment variable at all, so binding it would have been exactly 'a fake seat to satisfy a config field,' per Master's own framing. Removed from v3's EnvironmentVariables entirely."
    gate: "none — a read-only source verification, no installation performed"
  - claim: relay-root-flag-filled-corpus-consumption-traced
    state: FINDING
    commit: "work_repo 879dab1"
    check: "src/zero_employee/cli.py's _cmd_relay: `root = _discover_root(_relay_flag(rest,\"root\")) or _discover_root(None)`, then for `resolve`: `relay_mod.resolve(root, seat=..., instance_id=...)`; relay.py's resolve() calls instances_dir(corpus) = relay_root(corpus) / \"instances\"; relay_root(corpus) checks ZEO_RELAY_ROOT first. Traced this session, not assumed: the corpus argument's only effect on the resolve call path is as relay_root()'s fallback, which ZEO_RELAY_ROOT already overrides. --relay-root filled with the sows corpus root (master-zeoruntime-repo1) per Master's confirmed disposition regardless."
    gate: "none — a read-only source trace, no installation performed"
  - claim: keepalive-specified-against-ground-truthed-exit-codes
    state: FINDING
    commit: "work_repo 879dab1"
    check: "cmd/zeo/governance.go:16 refusalExitCode=2; cmd/zeo/main.go's main() maps any other run() error to exit 1, nil to exit 0 (falls off the end); RunWatcher (internal/unattendedbridge/watcher.go) returns nil -> exit 0 ONLY via ctx.Done() (graceful SIGTERM/SIGINT), non-nil -> exit 2 ONLY at startup (bad interval, no Store.Root, or AcquireWatcherLock finding a live peer); a per-tick DispatchManaged error is passed to onTick and logged, never terminates the process (watcher.go's own loop confirmed read this session: the ticker case never returns after DispatchManaged, regardless of its error). v3 sets KeepAlive as a dict, SuccessfulExit=false (restart on any non-zero/crash, never on a clean intentional exit 0) plus ThrottleInterval=30 to bound the named residual risk of a persistent exit-2 loop."
    gate: "none — a static config-authoring change grounded in a read-only source trace, no installation performed"
  - claim: state-held-proven-terminal-restart-cannot-resurrect-ambiguity
    state: FINDING
    commit: "none — a proof by citation of already-committed, unedited sibling code, not a change"
    check: "internal/lifecycle/controller.go's tickCommand, read live this session: `status, err := c.Store.Status(commandID); if err != nil || status.State.Terminal() { return err }` is the FIRST check, before any dispatch logic. internal/lifecycle/types.go:193, read live: `Terminal()` returns true for StateHeld among others. So a command in StateHeld is skipped on every subsequent Tick, on this process or a freshly restarted one reading the same Store.Root, from the very first line of tickCommand -- proof that a restart, however triggered, cannot resurrect a held/ambiguous command into another dispatch attempt, satisfying Master's 'say so and prove it' for the KeepAlive semantic question."
    gate: "none — a citation-based proof against already-committed sibling code, no fixture executed, no installation performed"
  - claim: pin-script-v2-eight-defects-closed-against-v1s-own-header
    state: DESIGN
    commit: "work_repo 879dab1"
    check: "bash -n ops/bridge-watch-supervisor/pin-zeo-executables-v2.sh → clean, run live this session. Live --check against the real (dirty) work_repo HEAD (f60b7ae1...) correctly progresses through the new preconditions 1-2 then FAILS at precondition 3 with the exact modified/untracked file list printed, transcript captured. Preconditions 4-5's own logic (editable-install direct_url.json check, source-tree content hash) independently verified live this session outside the dirty-tree gate: venv zeo executable+versioned, direct_url.json confirms editable=true pointing at work_repo, source-tree sha256 computed successfully (5d1501b3...). --apply was never invoked (no valid --expect-sha target exists yet, per q4)."
    gate: "none — a static + live-precondition behavioral check of this stream's own new script in --check mode and standalone precondition testing; not the project's make verify, no candidate fixture run, no --apply run"
  - claim: go-vcs-self-report-tested-live-found-unavailable-here
    state: FINDING
    commit: "none — a live toolchain/repo-layout observation, not a code change"
    check: "`go build -buildvcs=true -o <tmp> ./cmd/zeo` from work_repo, then `go version -m <tmp>` this session → stamps `vcs=git` and `vcs.modified=true` (correctly reflecting the dirty tree) but OMITS vcs.revision entirely, on this toolchain (go1.27.0) against this repo's linked-worktree .git (`gitdir: /Users/rodbot/code/zeroemployeeorg/zero-employee/.git/worktrees/master-zeoruntime-repo2`, confirmed live via `cat .git`). This stream's original design (asking the compiled binary to self-report its source commit) does not work here; pin-zeo-executables-v2.sh instead attests source identity EXTERNALLY, at build time, via its own git preconditions, recorded in an immutable manifest — a design correction this stream made itself, before Master's review reached this specific point, and discloses here rather than silently folding in."
    gate: "none — a live toolchain probe, throwaway build only, never run as a service, deleted after the probe"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-2 — two review rounds addressed: `--targets-file` removed, `KeepAlive` grounded, pin script rewritten against eight named defects, `ZEO_INSTANCE_ID` reversed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 2`, supersedes `n: 1` ·
**DoD:** unchanged from SOW-1 — a Master-reviewed, versioned, private, pinned-identity
launchd configuration, installed only after clearance.

## 1 — What changed this rev, and why (two rounds, addressed in full each time)

### 1a — Round one: `--targets-file` rejected as a baked-in default; `KeepAlive` left implicit

Master's byte-review of SOW-1's v2 plist independently verified the label/domain
collision-freedom, the `ZEO_RELAY_ROOT` fix, the near-miss disclosure, and the
"`--relay-root` vs `ZEO_RELAY_ROOT`" naming distinction — all confirmed correct without
re-explanation here. Two items were not:

- **`--targets-file` was still in `ProgramArguments`.** Master had already rejected it, in
  an earlier ruling this program cites (RULING-440 Amendment 1 obligation A), as the
  production `write_authority`/target source — a file loaded once at startup cannot reflect
  a same-session demotion or rebind until restart. Baking a rejected mechanism into a
  *service configuration* is worse than leaving it a CLI flag: it becomes the thing nobody
  chose but everybody now depends on by default. **Removed entirely in v3** — see §2.
- **`KeepAlive` was `<true/>`, unconditional, with no exit-code reasoning.** Master's own
  framing named the risk precisely: a deliberate fail-closed exit to protect an ambiguous
  outcome, resurrected into another attempt by blind `KeepAlive`, would implement the exact
  failure truth #5 exists to prevent — in the *configuration*, not the code. Addressed in
  §3, with a proof, not an assertion.

### 1b — Round two: the pin script's own header overclaimed what its code delivered; `ZEO_INSTANCE_ID` reversed

Master relayed Principal's own direct read of `pin-zeo-executables-v1.sh` against its own
header comments and found **eight concrete discrepancies** — the header claimed properties
(content-hash reuse validation, immutable identity, two-artifact atomicity) the code never
implemented. Every one is closed in `pin-zeo-executables-v2.sh`, named against its own
defect number in that file's own top-of-file comment (not re-derived here — see the file
itself, committed at `work_repo 879dab1`). The short version: **the output root moved
outside the source tree** (v1's own output living inside `ops/` meant a first `--apply`
would dirty the checkout and fail v1's own claimed idempotent second run against its own
clean-tree precondition — v1 defeated itself on run two, caught by reading the code, not by
running it); **reuse is now content-hash validated**, never accepted on `-x` alone;
**Python identity now checks the venv's own `direct_url.json`** (confirming an editable
install genuinely bound to `work_repo`, not a frozen wheel and not a different tree) **plus
a content hash over `src/zero_employee/**/*.py`** at pin time, rather than trusting a
version string every one of this host's three separately-installed copies shares;
**publication is staged and atomic**, a single `manifest.json` written last as the sole
completeness marker; **nothing unrecognized is ever deleted**.

**A design correction this stream made on its own, before Master's review reached it:** the
original plan was to trust `go version -m <binary>`'s embedded `vcs.revision` as
after-the-fact proof of source identity. Tested live this session, it does not work here —
`go build -buildvcs=true` stamps `vcs=git` and correctly detects `vcs.modified=true` on the
dirty tree, but omits `vcs.revision` entirely, empirically, on this toolchain (`go1.27.0`)
against this repo's **linked-worktree** `.git` (a gitdir-pointer file, confirmed live).
`pin-zeo-executables-v2.sh` does not ask the binary to self-report what built it — it cannot,
here — it attests source identity **externally**, from its own git preconditions, at build
time, into an immutable manifest. Recorded as its own ledger claim (`go-vcs-self-report-
tested-live-found-unavailable-here`) rather than folded in silently.

**Master also named the honesty requirement directly, and it is now in three places, not
one:** this script's own header, this SOW, and — the one that actually matters for a future
reader who never sees either — **every manifest `--apply` produces carries the identical
`"honesty"` field verbatim**: a same-UID pin is a cooperative convention, not an immutable
guarantee, and this stream never claims otherwise.

**`ZEO_INSTANCE_ID` reversed.** SOW-1 proposed `zeoruntime-bridgewatch-supervisor` as a name
pending registration; Master's first review accepted that pending disposition; Master's
second review corrected it directly: *"A daemon process label is not a Principal/Master/
Sparring seat... leave ZEO_INSTANCE_ID UNSET unless the selected actual driver genuinely
requires an identity... do not manufacture a fake seat to satisfy a config field."* Verified
this session, ground-truthed rather than argued with either way: `bridge_relay_authority.go`
(the actual, wired driver `bridgeWatchCommand` uses) passes `--instance` **explicitly** on
every call and never reads the environment variable at all (`grep ZEO_INSTANCE_ID
cmd/zeo/bridge_relay_authority.go` → zero matches). The selected driver genuinely does not
need it. Removed in v3, not merely left blank.

## 2 — `KeepAlive`, specified against real exit codes, with a real proof

Ground-truthed this session: `refusalExitCode = 2` (`cmd/zeo/governance.go:16`); `main()`
maps any other `run()` error to exit 1, a nil error to exit 0. `RunWatcher`'s own loop
(`internal/unattendedbridge/watcher.go`) returns nil (→ exit 0) **only** via `ctx.Done()`
(a graceful `SIGTERM`/`SIGINT`); it returns non-nil (→ exit 2) **only at startup**, before
the ticking loop begins. A per-tick `DispatchManaged` error is logged via `onTick` and the
loop continues — it never terminates the process.

**The proof Master asked for, not an assertion:** this codebase has **no process-level
"deliberate exit to hold an ambiguous outcome" pathway at all.** `internal/lifecycle/
controller.go`'s `tickCommand` begins with `if err != nil || status.State.Terminal() {
return err }` — the very first check, before any dispatch logic — and `types.go:193`
defines `Terminal()` to include `StateHeld`. The instant a command is marked Held, every
subsequent `Tick`, on this process or a freshly restarted one reading the same
`Store.Root`, skips it immediately. **A restart cannot resurrect a held command into
another attempt, because the protection lives in durable per-command state, not process
survival.** `KeepAlive` is therefore set as `{SuccessfulExit: false}` — restart on crash or
a non-zero exit (2 or 1), never on the one intentional exit-0 path (a graceful stop) — with
`ThrottleInterval: 30` bounding, not eliminating, the named residual risk of a persistent
exit-2 loop (misconfiguration, or a stuck predecessor still holding the lock).

## 3 — `--targets-file` removed; this candidate is not yet runnable, and that is the point

`v3`'s `ProgramArguments` no longer names `--targets-file`. `bridgeWatchCommand`, as it
stands in the sibling stream's own current, still-in-flight tree, hard-requires it — so
this exact array would refuse at startup (exit 2) if installed today. That is the honest,
intended state: shipping a *runnable* configuration right now would mean either supplying
the rejected mechanism (not acceptable) or this stream inventing a workaround for a gap
that is the sibling's own allocation to close (the bound-terminal tmux socket/pane
resolution half `--targets-file` still legitimately serves has no other home yet — a named,
open item, coordinated through Master, not worked around).

## 4 — Concrete bytes this rev (work_repo, local commit `879dab1`, never pushed)

- `ops/bridge-watch-supervisor/pin-zeo-executables-v2.sh` — supersedes v1 (retained,
  unedited). `bash -n` clean; `--check` proven live against the real dirty tree (correct
  refusal at precondition 3); the new preconditions 4/5 (editable-install verification,
  source-tree content hash) independently proven live outside the dirty-tree gate.
  `--apply` never invoked — no valid pin target exists yet (q4, still open, correctly
  deferred).
- `ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v3.plist` — supersedes v2
  (retained, unedited). `plutil -lint` → OK. `--targets-file` removed, `ZEO_INSTANCE_ID`
  removed, `--relay-root` filled, `KeepAlive` grounded. Two placeholders remain, both
  correctly blocked: `__PINNED_ZEO_GO_EXECUTABLE__`/`__PINNED_PYTHON_ZEO_BINDIR__` (q4 —
  no clean committed tree to pin against yet).

No file under `internal/unattendedbridge/**`, `internal/lifecycle/codex.go`,
`internal/lifecycle/controller.go`, `cmd/zeo/bridge_watcher.go`, `cmd/zeo/main.go`,
`src/zero_employee/relay.py`, or `src/zero_employee/cli.py` was written to this session —
confirmed via `git diff --cached --name-only` before the commit, both were staged, exactly
two files landed.

## 5 — Resume pointer

Unchanged in shape from SOW-1 §8: `q4` remains the live blocker on producing a real,
`--apply`-d pin — wait for `runtime-unattended-bridge` to land a clean commit (their
`--targets-file` replacement is the one to watch for, since it's what makes this
candidate runnable, not just pin-able), then run `pin-zeo-executables-v2.sh --apply`
against it, fill both plist placeholders, and file `-v4` for Master's next byte-review.
Nothing installed, nothing loaded, no host fixture run, until cleared.
