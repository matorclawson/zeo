---
sow: runtime-bridge-supervisor
rev: k
n: 11
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 10
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): plist v4 returned, the zeo-verified/bare-zeo PATH finding named false and retracted, the ZEO_RELAY_ROOT-vs-relay-root cross-stream contract defect named and held, and the target-source unblock from the prior message withdrawn because the resolver it referenced was itself returned for revision"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 3c68e9026383e0a982b543a59003fd3f4d4d6223
last_head_work_repo: fc1cdd4b60347020ee3d215ec5d8df1465fe719e
open_questions:
  - id: q9-target-source-waits-on-bridge-stream
    status: OPEN
    text: "Doubly held. The canonical registry resolver this stream read as landed (bridge_relay_targets.go) was ITSELF RETURNED for revision this round -- its tmux:<socket>:<pane> convention overloading runtime_address for four consumers. An earlier 'you are unblocked' is explicitly withdrawn. This stream authors nothing against the target-source surface until Master relays an accepted CLI shape."
  - id: q11-version-skew-3aad8d32-vs-current-head
    status: OPEN
    text: "Named, not resolved. Verified live this session via git show 3aad8d32:cmd/zeo/bridge_watcher.go: the gate-19-certified commit's bridgeWatchCommand still requires --targets-file (the rejected mechanism) and has no --relay-sender-instance-id flag at all. The current, ungraded HEAD has the opposite shape. Plist v5's ProgramArguments is deliberately incomplete against both rather than guessing which to complete against. Resolves when either a newer commit passes a full gate with a stable flag set, or Master rules on re-introducing --targets-file at 3aad8d32 specifically."
  - id: q12-zeo-relay-root-vs-relay-root-contract
    status: OPEN
    text: "New this rev, held per Master's direct instruction not to fix unilaterally. relay.py's runRelay now strips ZEO_RELAY_ROOT from its own environment, correctly closing the live-ledger override hazard on its own terms -- but this plist's EnvironmentVariables still binds ZEO_RELAY_ROOT and depends on it outranking --relay-root's corpus-checkout value inside relay_root()'s env-first precedence. If ZEO_RELAY_ROOT is stripped before that precedence check is reached along any call path this service exercises, production writes would land in <corpus>/executions/relay -- the orphaned-registry defect this whole engagement opened against. Master is asking the bridge owner to settle one explicit root contract; this stream waits for that relay rather than guessing a fix."
ledger:
  - claim: zeo-verified-path-lookup-finding-was-false-named-plainly-not-folded-in
    state: SELF-CORRECTION
    commit: "none — a retracted claim, not a code change; the correction itself lands in work_repo fc1cdd4"
    check: "Timestamps read live this session, not asserted: `git log -1 --format=\"%cI %s\" a5626a0` → 2026-09-10T14:09:34+01:00, \"pin the zeo relay resolve entrypoint explicitly, never PATH-resolved\" -- adding a REQUIRED --zeo-bin flag to bridgeWatchCommand. This stream's own SOW-10 commit citing the opposite (a bare zeo PATH lookup with no pinning mechanism) landed at ae17f77, 2026-09-10T15:10:13+01:00 -- a full hour later. The claim was false at the moment it was written: this stream re-used an earlier-session read of bridge_relay_authority.go rather than re-fetching it fresh against a tree another stream was actively committing to, the exact §SHARED-MAIN discipline this stream had otherwise applied carefully (git HEAD, push receipts) and did not apply, this one time, to a source file's own content."
    gate: "none — a self-correction grounded in live timestamp evidence, not a runnable check"
  - claim: plist-v5-zeo-bin-replaces-symlink-link-script-retired
    state: DESIGN
    commit: "work_repo fc1cdd4"
    check: "plutil -lint ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v5.plist → OK, run live this session. --zeo-bin now points directly at pin-zeo-executables-v4.sh's own real, already-correctly-named wrapper file (PIN_DIR/python/zeo-verified) -- no symlink, no PATH dependency for zeo resolution. link-pinned-python-bindir-v1.sh (work_repo ae17f77) is retired, not deleted, per the never-delete convention; its own header's PATH-lookup claim is superseded by v5's header, which states the correction directly. PATH in v5 is minimal, confirmed live this session to be exactly what tmux needs on this host (`command -v tmux` → /opt/homebrew/bin/tmux)."
    gate: "none — a static plist-lint check and a live PATH confirmation; not installed, not executed as a service"
  - claim: version-skew-sharpened-3aad8d32-flag-shape-verified-against-current-head
    state: FINDING
    commit: "none — a read-only historical comparison, not a code change"
    check: "`git show 3aad8d32f8730286059ee3aafe3c7e274fb2ccc3:cmd/zeo/bridge_watcher.go` read live this session: bridgeWatchCommand's flags at that exact commit are --store-root, --targets-file (required), --relay-root, --zeo-bin (required), --interval -- no --relay-sender-instance-id. The current HEAD (fc1cdd4's own work_repo parent chain) requires --relay-sender-instance-id and has removed --targets-file entirely. Named as an unresolved tension (open_questions#q11), not guessed past."
    gate: "none — a read-only git show comparison"
  - claim: relay-root-contract-defect-recorded-held-not-fixed-unilaterally
    state: FINDING
    commit: "none — a held cross-stream defect, not a code change"
    check: "none — Master's own account of relay.py's runRelay change is the authority, not independently re-read by this stream this rev (relay.py is outside this stream's file ownership per its own charter). Plist v5's ZEO_RELAY_ROOT and --relay-root values are left byte-identical to v4 -- not asserted safe, left alone pending the single explicit root contract Master is negotiating with the bridge owner."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-11 — a self-correction, a sharpened version-skew finding, and a held cross-stream contract defect

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 11`, supersedes `n: 10` ·
**DoD:** unchanged. `lifecycle: SELF-CORRECTION` because the retracted finding is the
primary content this rev must own plainly.

## 1 — The `zeo-verified` finding was false, and it was false when it was written

Master accepted this stream's SOW-10 finding — that `bridge_relay_authority.go` resolved
`zeo` via a bare `PATH` lookup with no way to pin an absolute path — without independently
re-verifying it, praised it, and relayed it to the bridge stream as a finding. **That
finding was wrong, and it was wrong at the moment this stream wrote it, not merely
overtaken by later work.**

Verified live this session, by timestamp, not asserted: commit `a5626a0`
("pin the zeo relay resolve entrypoint explicitly, never PATH-resolved") landed at
**2026-09-10T14:09:34+01:00**, already adding a *required* `--zeo-bin` flag to
`bridgeWatchCommand`. This stream's own `SOW-10` commit (`ae17f77`) citing the opposite
landed at **2026-09-10T15:10:13+01:00** — a full hour later. **This stream re-used an
earlier read of `bridge_relay_authority.go` from earlier in this same session rather than
re-fetching it fresh against a tree another stream was actively committing to.** This is
exactly the `§SHARED-MAIN` discipline this stream applied carefully everywhere else this
session (finding its own commit by content, never by position; verifying every push by an
independent, content-addressed fetch) and did not apply, this one time, to a source file's
own bytes before citing them an hour stale. A plausible, well-argued finding is still a
claim, and this one needed the same freshness discipline as everything else.

## 2 — The fix: `--zeo-bin`, directly, no symlink

`plist v5` (`work_repo fc1cdd4`) passes the Python entrypoint explicitly:
`--zeo-bin /Users/rodbot/.local/lib/zeo/bridgewatch-pins/3aad8d32/python/zeo-verified` —
the pin script's own real, already-correctly-named wrapper file, no indirection. `PATH` no
longer carries the pinned bindir at all; it is now minimal, confirmed live this session to
be exactly what `tmux` needs on this host (`/opt/homebrew/bin/tmux`) — `zeo` resolution has
no `PATH` dependency left anywhere in this configuration.

**`link-pinned-python-bindir-v1.sh` is retired, not deleted**, per the never-delete
convention this whole session has held to. It solved a problem that did not exist by the
time it was authored; its own header's PATH-lookup claim is superseded by `v5`'s header,
which states the correction directly rather than leaving a stale claim standing
uncontradicted next to a working fix.

## 3 — A sharper version-skew finding, named, not resolved

Read live this session, `git show 3aad8d32:cmd/zeo/bridge_watcher.go`: the **only
gate-passed commit**'s `bridgeWatchCommand` still requires `--targets-file` (the rejected
mechanism) and has no `--relay-sender-instance-id` flag at all. The current, ungraded `HEAD`
has exactly the opposite shape. **A Go binary actually built from `3aad8d32` would refuse
against `v5`'s own `ProgramArguments`** (missing the `--targets-file` that specific binary
still demands) — this plist is not yet internally consistent with its own pin target, and
this rev does not pretend otherwise. `ProgramArguments` is left **deliberately incomplete**
against both CLI shapes rather than guessing which one to complete against
(`open_questions#q11`). This resolves one of two ways: a newer commit passes a full gate
with a stable flag set and the pin target moves forward under the rule this stream already
recorded (SOW-6), or Master rules on re-introducing `--targets-file` at `3aad8d32`
specifically — unlikely, given its own rejection, but not this stream's call.

## 4 — A new cross-stream contract defect, held, not fixed unilaterally

`relay.py`'s `runRelay` now strips `ZEO_RELAY_ROOT` from its own environment — correctly
closing the live-ledger override hazard from earlier this session, on its own terms. But
this plist's `EnvironmentVariables` still binds `ZEO_RELAY_ROOT` and depends on it
outranking `--relay-root`'s corpus-checkout value inside `relay_root()`'s own env-first
precedence. **If `ZEO_RELAY_ROOT` is stripped before that precedence check is ever reached
along a call path this service exercises, `--relay-root`'s corpus value wins instead, and
production writes land in `<corpus>/executions/relay`** — the exact orphaned-registry
defect this whole engagement opened against, recreated by two individually-correct fixes
meeting at a boundary neither owner could see alone.

**Not fixed here, on Master's own explicit instruction.** Both values in `v5` are left
byte-identical to `v4` — not asserted safe, left alone pending the single explicit root
contract Master is negotiating with the bridge owner (`open_questions#q12`).

## 5 — Target-source half: doubly held

The canonical registry resolver this stream read as landed (SOW-10) was **itself returned
for revision** this round — its `tmux:<socket>:<pane>` convention overloading
`runtime_address` for four consumers. The earlier "you are unblocked" is **explicitly
withdrawn**. This stream authors nothing against the target-source surface until Master
relays an accepted shape.

## 6 — Resume pointer

Three independent waits, none blocking the others: the target-source resolver's accepted
form (`q9`), a stable, gate-passed CLI shape to actually pin against (`q11`), and the single
explicit relay-root contract (`q12`). Execution surface unchanged: authoring, static checks,
filing. Verify any push by content-addressed comparison against this stream's own commit
hash, every time.
