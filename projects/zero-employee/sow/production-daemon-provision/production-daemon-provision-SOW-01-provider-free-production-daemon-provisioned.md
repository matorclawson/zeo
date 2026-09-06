---
sow: production-daemon-provision
n: 1
schema_rev: 17
project: zero-employee
incarnation: d480d991
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
supersedes: none
predecessor: none
requested_by: "operator directive 2026-09-06"
restaufwand: 0
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-production-daemon-provision
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-production-daemon-provision-build-496206d8
branch: stream/production-daemon-provision/sow-01
last_host: matormini-01.local
last_head_sow_repo: aa678064e7422b421037727afdafa16b8a902ad7
last_head_work_repo: 496206d8fd4ff905584f83754084ecbbd4609519
ledger:
  - claim: exact-reviewed-runtime-built-and-installed-immutably
    state: SHIPPED
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "detached exact-head make verify -> 1092 passed, 1 documented unrelated skip, distribution GREEN, all race-enabled Go packages GREEN; make build-go -> binary SHA256 5544abe8447f46fff17eaeeda06b32868288549b1cf3e61159f0c3ea345a4b2d; go version -m -> go1.27.0, vcs.revision exact, vcs.modified=false"
    gate: "decision-bound clean build identity and full project gate"
  - claim: provider-free-production-daemon-running-and-restart-recovered
    state: SHIPPED
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "daemon status -> installed=true loaded=true running=true; launchctl moved PID 21948 to 22705 with runs=2 and prior exit=0; stable direct status RPC -> ready=true debug=false runtime_release_sha exact build_identity_available=true build_identity_modified=false; lsof binds PID 22705 to uid-501 mode-0600 socket"
    gate: "exact label, executable, root, permission mode, socket identity and restart recovery"
  - claim: effect-fence-and-canary-preserved
    state: SHIPPED
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "post-start and post-restart enumeration -> bindings lifecycle autonomy capabilities context-ledger meetings and memory each contain zero entries; canary PID 11318, start time, exact command, runs=1, root, binary and binary SHA256 107ab33d02e0462521e30abc22112d87e45d74a317defb7870633dce48a3b4c9 unchanged"
    gate: "no seat, capsule, reservation, provider, endpoint, binding, registry, admission, supervision, control or merge effect"
---

# Production daemon provision — SOW-01 provider-free stage shipped

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `SHIPPED`

## 1. Outcome and authority

The provider-free production daemon stage authorized by Principal decision
`https://github.com/rodriveracom/org-zeroemployeeorg/issues/224#issuecomment-5560625862`
is live. The production coordinator uses only label `org.zeroemployee.zeo`, runtime root
`/Users/rodbot/Library/Application Support/Zero Employee/orgs/org_local000000000000`,
and Claude permission mode `bypassPermissions`. Its executable is the immutable,
SHA-qualified path
`/Users/rodbot/.local/lib/zeo/zeo-production-496206d8fd4ff905584f83754084ecbbd4609519`.

This record does not authorize or report seat admission. Runtime PR #77 remains open at the exact
decision-bound head; this stream did not edit product code, alter that PR, or merge anything.

## 2. Preflight and exact build proof

Before the first mutation, the production runtime root, plist, binary, build worktree, and launchd
service were absent. Canary label `org.zeroemployee.zeo.canary2` was running as PID 11318 from
its separate binary and separate root. The source object resolved exactly to
`496206d8fd4ff905584f83754084ecbbd4609519`; runtime PR #77 and its remote branch still rendered
that exact head with Python, Go, macOS Unit 1, and `zeo` checks successful.

A clean detached worktree at that SHA passed full `make verify`: 1,092 Python tests passed, the
one independently documented unrelated sibling-org digest-hook test skipped, wheel/sdist
isolation passed, and every race-enabled Go package passed. `make build-go` produced a
19,528,882-byte binary with SHA-256
`5544abe8447f46fff17eaeeda06b32868288549b1cf3e61159f0c3ea345a4b2d`. `go version -m`
reported Go 1.27.0, the exact VCS revision, and `vcs.modified=false`.

The binary was installed by an atomic no-overwrite hard link and made read-only/executable at mode
`0555`, owned by UID 501. The installed digest and build metadata still match the build artifact.

## 3. Install, start, and restart evidence

`daemon install` created only the exact root, `bindings`, `service`, and plist before start.
Root, `bindings`, and `service` are UID 501 mode `0700`; the plist is UID 501 mode `0600` with
SHA-256 `95927fe8f439129a28e35cd2521b46fe8e4d5086e33065a39a2784c61bec5637`. Its program arguments
name the SHA-qualified executable, exact production root, and `bypassPermissions`. Pre-start
status was `installed=true`, `loaded=false`, `running=false`.

The first start rendered `installed=true`, `loaded=true`, `running=true` at PID 21948. The stable
Unix socket was UID 501 mode `0600`, and a direct framed `status` request reported `ready=true`,
`debug=false`, exact `runtime_release_sha`, `build_identity_available=true`, and
`build_identity_modified=false`.

One authorized loaded-service restart changed PID 21948 to PID 22705. Launchd reports `runs=2`
and the prior exit code as zero. A direct status request after restart returned the same exact clean
identity; stable inspection then proved socket inode 104918865, UID 501 mode `0600`, with PID 22705
holding the listener.

### Instrument correction: socket replacement window

An immediate post-kickstart `stat` ran during launchd's socket replacement window and observed no
path. It does not prove continuous socket availability during restart. In the same block, the later
direct RPC succeeded on the recreated socket. A subsequent A/A inspection proved the new socket's
mode, owner, inode, listener PID, and exact identity response. The bounded claim is restart recovery,
not uninterrupted availability.

## 4. Forbidden-scope and canary audit

The runtime's empty coordinator stores were enumerated after initial start and again after restart.
`bindings`, `lifecycle`, `autonomy`, `capabilities`, `context-ledger`, `meetings`, and `memory`
each contained zero entries. No seat branch or worktree, capsule, reservation file or receipt,
provider session, endpoint, binding, registry event, admission plan or apply, supervision action,
control turn, runtime-PR alteration, or merge was created or performed.

The daemon necessarily initialized its empty coordinator directories, lock, socket, logs, and
empty index database inside the authorized root. Those substrate artifacts are not actor or
admission effects.

The canary remained fully separate throughout. At final inspection it was still PID 11318 with its
original 2026-09-05 start time, `runs=1`, no prior exit, binary
`/Users/rodbot/.local/lib/zeo/zeo-operational-4c159106`, root
`/Users/rodbot/Library/Application Support/Zero Employee Canary 2`, and permission mode
`bypassPermissions`. Its binary SHA-256 remained
`107ab33d02e0462521e30abc22112d87e45d74a317defb7870633dce48a3b4c9`. It was never signalled,
restarted, repurposed, or written through this stream.

## 5. Resume pointer and channel audit

The daemon is ready for Principal inspection at production PID 22705. All provider and seat effects
remain closed exactly as the authorizing decision states. Principal may now accept or reject this
provider-free stage and separately decide the still-held progression; this SOW grants none of that
later authority.

All decisions and ruling requests from this stream are filed in the SOW chain: yes. This stream made
no decision or ruling request; it cites and executes the Principal's existing decision.
