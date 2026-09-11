---
sow: runtime-native-worker
n: 14
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-13-marker-conceded-sealed-image-removal-plan.md
restaufwand: 35
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5: (1) Principal read pinned Tart 2.36.0 source (Exec.swift, ControlSocket.swift) confirming tart exec's dependency on the guest agent and a proxy-accept-before-upstream-dial trap in any future dial evidence; (2) SOW-13's four-facts-through-one-seal-check was an overreach - retain configuration inspection, no-respawn, privilege/drop/descriptor/auth, and endpoint coverage as SEPARATE obligations; (3) stop designing, implement the zeoctl/protected-root-runner as reviewed code plus a runnable proof plan; (4) one-sentence correction: exec-fails-after-removal is NOT elimination proof (affirming the consequent) - only exec-succeeds-after-removal validly falsifies total elimination; failure maps to UNKNOWN per RULING-433 s5.4, never to eliminated. Priority: this unit is not the critical path this round; build steadily, do not race, do not expand."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 05d2ff40b87d42aed2954c226efd8a254f1777dd
last_head_work_repo: 021f5b88803f23fcb7bde2b8f95fc690ffd93014
issue_first: true
done_when: "Master and Principal rule on the delivered runner core (021f5b8) and the corrected proof plan - accept as the implementation baseline, require changes, or find a defect - grep ruling/ for a RULING citing this SOW, or a coordinator message with a verdict, is the stopping predicate"
ledger:
  - claim: guest-resident-root-runner-core-delivered
    state: SHIPPED
    commit: "zero-employee@021f5b88803f23fcb7bde2b8f95fc690ffd93014"
    check: "gofmt -l cmd/zeo-native-runner/main.go (empty, clean); go vet ./cmd/zeo-native-runner/... (clean); go build -buildvcs=false ./... (clean, whole repo, darwin/arm64 - this host's own GOOS/GOARCH). No go test was run; no execution of the program itself was performed, per the standing boundary. Blob hash 2be51ee9e1b99dc79310e418d6f7aa9579f37362 confirmed identical between the local commit and origin/master/zeoruntime-repo2 by direct git rev-parse comparison, not by the push line."
    gate: "go build -buildvcs=false ./... && go vet ./... && gofmt -l ."
  - claim: syscall-credential-privilege-drop-verified-by-real-build-not-assumed
    state: FINDING
    commit: none
    check: "Compiled a standalone syscall.SysProcAttr{Credential: &syscall.Credential{...}} program on this session's own darwin/arm64 host and confirmed it builds cleanly - a fact previously carried as unstated assumption is now confirmed by a real build on the actual target GOOS/GOARCH pair, before being relied on in the delivered runner."
    gate: "none - a recon finding grounded in a real local build this session, not a project-gate-checkable claim"
  - claim: exec-based-affirming-the-consequent-corrected-in-the-proof-plan
    state: SELF-CORRECTION
    commit: none
    check: "none - body s3 restates the exec-based test as a one-directional falsifier only (exec succeeds after removal -> an endpoint survives, must be explained) and explicitly forbids reading exec failure as elimination evidence, mapping it to UNKNOWN per RULING-433 s5.4, matching Master's own one-sentence correction verbatim."
  - claim: four-obligations-retained-separately-not-recombined-through-the-seal
    state: DESIGN
    commit: none
    check: "none - body s4 keeps configuration inspection, no-respawn proof, privilege/drop/descriptor/auth tests, and candidate-reachable endpoint coverage as four separate obligations with their own evidence, per Master's correction to SOW-13's overreach; the seal is retained only for what it actually proves (the bytes are the reviewed bytes), not extended to cover properties it cannot establish."
  - claim: proxy-accept-before-upstream-trap-recorded-for-any-future-dial-evidence
    state: FINDING
    commit: none
    check: "none - body s5 records, for the record, that ControlSocket accepts the host-side Unix client BEFORE attempting the upstream guest connection (Principal's read of ControlSocket.swift:65-70, :83-98, :102-104), so any future dial-based evidence must observe the upstream result specifically, never the local accept - binding on whichever stream eventually builds a host-external probe."
---

# SOW-14 — the guest-resident root runner, delivered as reviewed code; the proof plan corrected on both the seal-overreach and the exec-fallacy

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

**Supersedes** SOW-13 (append-only; SOW-13's bytes stand, corrected in s4
below, extended everywhere else, not deleted). Binds
`operator-runtime-restoration`. **Custody stays BLOCKED - delivering this
code is implementation, not acceptance.** No `go test`, no host mutation, no
guest lifecycle command, no probe against the forensic or unresponsive proof
VMs (both preserved, untouched). No account, key, sudoers rule, or `sshd`
enablement - that remains Principal's bounded provisioning act once this
code is reviewed.

## 1 — What is delivered

`cmd/zeo-native-runner/main.go` (`zero-employee@021f5b88`), a new, small,
self-contained Go program implementing the trusted capturer designed across
SOW-9 through SOW-12:

- **FD disposition** (SOW-11 s5): the control/result message is this
  process's own stdout; the candidate's stdout/stderr are redirected to a
  dedicated log file, never inherited from this process's own streams.
- **Privilege drop** (SOW-12 s7), via Go's audited `os/exec` +
  `syscall.Credential` rather than a hand-rolled `fork()`/`setuid()`
  sequence - a bare `fork()` in a multi-threaded Go program without an
  immediate `exec` is documented as unsafe, and Go's own internal
  `ForkExec` already performs `setgroups`, then `setgid`, then `setuid` on
  the child, atomically, before `exec`. **Verified this session by a real
  build** (not assumed): a standalone `syscall.Credential`/`SysProcAttr`
  program compiles cleanly on this host's own `darwin/arm64` - a fact
  SOW-12 carried as unstated assumption is now confirmed by a build on the
  actual target `GOOS`/`GOARCH` pair.
- **Artifact binding / TOCTOU** (SOW-12 s7, reviewer SOW-2 s2, outcome-
  shaped): the candidate artifact is opened once, hashed over exactly the
  bytes read, and - if the digest matches - `exec`'d via `/dev/fd/<n>`
  against that same open file description (via `cmd.ExtraFiles`), never a
  second path-based `open()`.
- **RULING-433 s5.4's decision table**, implemented directly in
  `interpretWaitResult`: a clean kernel-reported exit maps to PASS or FAIL;
  a signal, an unrecognized wait status, or any other error maps to
  UNKNOWN - never promoted to a terminal success it cannot attribute.
- **The control message reuses the existing, already-tested frame format**
  from `internal/operator/protocol.go` (`WriteFrame`) rather than inventing
  a new wire shape.

**Disclosed deviation, stated plainly, not hidden:** SOW-12 s7 also specified
an explicit post-drop self-verification (re-read the dropped uid/gid/groups
and confirm exact match, plus a `setuid(0)`-must-fail regression check)
between the drop and the `exec`. Go's `os/exec` + `Credential` performs the
drop and the `exec` as one internal, atomic sequence with no user-code
injection point in between, so that exact self-check is not implemented.
This trades a hand-rolled, self-verified drop for an audited, widely-used
stdlib implementation - whether that trade is acceptable, or an independent
verification is still owed, is left to Master and Principal, named as open
in s6, not decided unilaterally here.

**Explicitly deferred, named, not silently dropped:** timeout/SIGTERM-then-
SIGKILL enforcement (`Plan.TimeoutSeconds`) is not implemented in this
increment - the program currently blocks on `Wait()` with no deadline of its
own. Descendant reaping is deliberately NOT this program's job; the caller
invokes the existing `guestProcessBarrier` (`internal/nativeci/runner.go`)
afterward, unmodified, per SOW-12 s5.

**Verification performed** (the standing boundary - no `go test`, no
execution of the program): `gofmt -l` clean, `go vet ./cmd/zeo-native-runner/...`
clean, `go build -buildvcs=false ./...` clean across the whole repo. Pushed
to `origin/master/zeoruntime-repo2` and confirmed by direct blob-hash
comparison (`2be51ee9...`, identical between the local commit and origin),
not by the push-line summary.

## 2 — Nothing else in the worktree was touched

`internal/terminalactivation/{seat_replacement.go,seat_replacement_test.go,legacy_reader_proof_test.go}`
and `src/zero_employee/relay.py`/`tests/test_relay.py` carried uncommitted
changes from other concurrent streams at the time of this work; none were
staged, none were touched. `git diff --cached --name-only` showed exactly
`cmd/zeo-native-runner/main.go` before commit.

## 3 — The exec-based test, corrected: a one-directional falsifier only

Master's one-sentence correction is adopted exactly, replacing this stream's
earlier, invalid framing: the pinned source proves **agent eliminated =>
this exec path cannot work** - a valid implication. Reading **exec fails =>
eliminated** affirms the consequent and does not follow: exec also fails from
a timeout, a broken host proxy, a stopped guest, a bad RPC, or a surviving
but unresponsive listener, any of which produces the identical failure.

**What the source actually licenses, and the only claim carried forward:**
if `tart exec` still **succeeds** against a clone from a template with the
daemon removed, that **falsifies** total endpoint elimination - an endpoint
survives and must be explained, never dismissed. If `tart exec` **fails**,
that establishes nothing on its own and is mapped to **UNKNOWN**, per
RULING-433 s5.4's one-directional rule showing up in this new place: an
unattributable result never becomes a terminal success, and an exec that
fails for an unknown reason is unattributable by definition. This check is
retained in the proof plan (s4) as a cheap, valid, one-directional pre-check
only - never as a substitute for the four retained obligations below.

## 4 — Four obligations, retained separately, not recombined through the seal

SOW-13 routed all four facts (plist gone, daemon unloaded, no alternate
endpoint, no respawn path) through `sealedTemplateContent()`/
`verifyTemplateContent()`. Corrected: **sealing a disk establishes byte
identity to that disk - it does not establish absence of every alternate
service, privilege-escalation route, or runtime respawn.** A sealed image
with a second service, a sudo path, or a `KeepAlive` respawn is
byte-identical to itself and still compromised. The seal is retained for
exactly what it proves - the bytes are the reviewed bytes - and no more.
Four separate obligations, each with its own evidence, **all through the
protected controller** (the `zeoctl`/root-runner path, s1):

1. **Actual configuration inspection.** Someone (Principal, at seal-review
   time, or the protected controller at runtime) reads the CONTENT of
   `sshd_config`, `sudoers.d`, and the `zeoctl` account's setup, not merely
   confirms it is unchanged since a prior review. The seal proves
   unchanged; it does not prove correct.
2. **No-respawn proof.** A launchd job that is absent from the image cannot
   respawn for that clone's first boot - the seal's genuine contribution -
   but this must be paired with confirmation that nothing during the
   pre-candidate provisioning window can re-register a job before the
   candidate exists (the existing phase-1-before-phase-2 sequencing,
   SOW-11 s4, carried unchanged).
3. **Privilege-drop, descriptor, and authentication tests.** Functional
   tests of the delivered runner itself (s1) and of the `zeoctl`/`sshd`/
   `sudo` chain once built - the seven forced-command boundary tests
   (SOW-11 s6, SOW-12 s6), the four DAC sub-claim tests (SOW-11 s10), and a
   functional confirmation that this runner's `Credential`-based drop and
   `/dev/fd` exec behave as designed on the real guest build - none of
   which the seal can stand in for.
4. **Candidate-reachable endpoint coverage.** The one-directional exec
   falsifier (s3), bounded to RULING-436 s2's own measured set (CID 0/2/3,
   port 8080), plus - if and when Principal identifies a real host-external
   dial interface - a corrected dial test that observes the upstream result
   specifically (s5), never the local accept.

## 5 — The proxy trap, recorded for the record

Principal's read of the pinned Tart 2.36.0 source
(`16d186c253a449ccbac640c38b3c00c91c9a68b9`) found `ControlSocket.swift`
accepts the host-side Unix client connection **before** attempting the
upstream connection to the guest (`:65-70`, then `:83-98` proxies bytes,
`:102-104` logs the upstream dial error). **A successful local accept proves
nothing about guest listener availability.** Any future dial-based evidence
this program or a later stream builds must observe the upstream result
specifically - the `:102-104`-equivalent error path - never stop at
"connected." Recorded here so this binds whichever stream eventually builds
a host-external probe, not re-discovered at that point.

## 6 — What remains open, named, not worked around

- Whether the disclosed FD-based `Credential` deviation from SOW-12 s7's
  exact self-verification is acceptable, or whether an independent
  post-drop verification is still owed (s1) - Master's and Principal's
  call, not decided here.
- Whether Darwin's `/dev/fd` fdesc filesystem behaves as designed for exec
  under Tart's specific guest configuration - HYPOTHESIS, unexecuted by this
  stream; settling test named in SOW-12 s7, unchanged.
- Timeout/SIGTERM enforcement inside the runner itself - not built this
  increment, named restaufwand (s1).
- The host-external vsock-dial interface - still Principal's open item,
  still not depended upon by anything in this SOW.
- Whether `tart exec` functions at all once the daemon is genuinely removed
  from an image (SOW-13 s5) - still the load-bearing empirical question
  behind the whole sequencing constraint that a reviewed replacement
  controller must exist before the old transport is eliminated in a usable
  fresh template.

## 7 — Scope and pacing, per Master's explicit priority

This unit is not the critical path this round; replacement repair and the
relay-ownership item take priority for restoring Sparring. This increment
delivers the runner's core - FD separation, privilege drop, artifact binding,
and the RULING-433 s5.4 decision table - and stops there deliberately,
consistent with "build steadily, do not race, and do not expand." The
`zeoctl` account, `sshd`/`sudo` configuration, and the timeout/descendant-
reaping wiring around this binary remain unbuilt and are not attempted this
round.

## 8 — Restaufwand delta (items 65-72, cumulative from SOW-13's list)

65. Master's and Principal's ruling on the delivered runner core (`021f5b8`)
    - accept as baseline, require changes, or name a defect.
66. Resolve whether the disclosed `Credential`-drop deviation from SOW-12
    s7 needs an independent verification mechanism added (s1, s6).
67. Principal's settling test for `/dev/fd` exec behavior on the actual
    guest build (s6, carried from SOW-12 s7).
68. Add timeout/SIGTERM-then-SIGKILL enforcement to the runner (s1, s7) -
    not built this round.
69. Wire the runner's invocation to the existing `guestProcessBarrier`
    (descendant reaping) and to the `zeoctl`/`sudo`/`sshd` chain once that
    provisioning exists - Principal's bounded act, not this stream's.
70. Execute the four separately-retained obligations' own tests (s4) once
    the surrounding infrastructure exists - none run this round.
71. Principal's continued ownership of the host-external vsock-dial
    interface and the `tart exec`-after-removal empirical question (s6).
72. Thread A (the CI publication adapter) remains unaffected and landed, its
    two previously named gaps still restaufwand.
