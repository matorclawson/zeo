---
sow: runtime-native-worker
n: 11
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-10-sow09-rejected-distinct-control-account-design.md
restaufwand: 24
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5, relaying Principal, across two messages: (a) the zeoctl distinct-control-account shape from SOW-10 is a viable direction, an independent design-review stream (runtime-native-design-review) is commissioned in parallel; recovered guest OS baseline (macOS 14.8.7 build 23J520 arm64) delivered with hard limits attached and an explicit warning against inferring an SSH pin from it; docs/operator-gateway-v1.md named as proven in-repo prior art to reuse, not native-custody proof. (b) four sharper obligations before any implementation: exact FD/stream disposition so a forked child cannot forge the result on a shared channel (the one that can void the design), a three-property (connectability/authentication/process-control) trust distinction plus explicit RPC-v2 elimination sequencing, empirical testing (not assertion) of every forced-command/forwarding/subsystem/sudo-argument boundary, and a fail-closed UID+GID+supplementary-group drop plus source/runner/config/candidate-path substitution guards during preparation and execution."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: fc65b0cbd1df1cfc671cc7c5cf563972d7b8201b
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
done_when: "Master and the independent runtime-native-design-review stream rule whether these obligations are answered with sufficient exactness to authorize Principal's provisioning and the review's own pass, or require more - grep ruling/ for a RULING citing this SOW, or a coordinator message with a verdict, is the stopping predicate"
ledger:
  - claim: guest-os-baseline-recorded-as-recovered-not-live-no-ssh-pin-inferred
    state: FINDING
    commit: none
    check: "body s2. macOS 14.8.7 build 23J520 arm64, from native-forensic-first-probe-v1.json (sha256 10840a3b...) and guest-boot-observation-v2.json (sha256 4741ea03...), both recovered predecessor output, not a live check this round. Explicitly declines to look up what OpenSSH macOS 14.x ships and treat that as a pin - named as the third instance of the same error class (unpinned upstream main, then upstream at all given the Apple-fork finding, now an inferred version from an OS build) and refused. sshd version/digest/signing/enabled-state/compiled-source remain UNKNOWN pending Principal measuring the actual guest artifact."
    gate: "none - a recon finding with an explicit refusal recorded, not a runnable check"
  - claim: rpc-v1-false-negative-and-exit-code-aggregation-named
    state: FINDING
    commit: none
    check: "body s2. The recovered first probe's stderr names a missing rpc-v1 path - the already-corrected wrong name (actual deployed is v2, sha256 3257ed80...). Its exit 0 proves a wrongly-named path was absent, not that the RPC service is absent. Independently confirmed by re-reading the live source this round: internal/nativeci/runner.go:383 still hardcodes org.zeroemployee.zeo-native-rpc-v1.plist in guestCustodyPreconditions (test -f \"$root_rpc_plist\" || exit 88), the same wrong-name defect in a second, different place - named as restaufwand, not fixed this round (no code touched)."
    gate: "grep -n zeo-native-rpc-v1 internal/nativeci/runner.go -> line 383, confirms the defect is still live in the current work_repo HEAD a7cdd036, cited by file:line not memory"
  - claim: fd-disposition-designed-separate-channels-not-prefixes
    state: DESIGN
    commit: none
    check: "none - body s5 answers obligation (1). Adopts docs/operator-gateway-v1.md:31's proven discipline (stdout is protocol only; stderr must not be presented as trusted work content) and internal/operator/protocol.go's existing 4-byte-length-prefixed frame format (MaxFrameBytes, ReadFrame/WriteFrame) as the reused wire mechanism for the control/result channel, physically separate from the candidate's own stdout/stderr, with explicit close-before-exec of the control fd in the child and a decision table for descendant lifetime, post-wait writes, timeout/cancellation and UNKNOWN mapping."
  - claim: rpc-v2-elimination-sequenced-and-three-properties-distinguished
    state: DESIGN
    commit: none
    check: "none - body s3-s4 answers obligation (2). Distinguishes network connectability, authentication and process control as three separate properties no single trust-table cell may conflate; states RPC-v2 (org.zeroemployee.zeo-native-rpc-v2, sha256 3257ed80...) is connectable and unauthenticated today (Principal's own measurement), so process-control is moot - any local caller is treated as authorized. Requires elimination verified by an explicit host-observable absence check, sequenced strictly before any candidate byte exists on the guest, with fail-closed refusal if the absence check itself cannot be confirmed."
  - claim: forced-command-boundary-tests-named-not-asserted
    state: RULING-REQUESTED
    commit: none
    check: "none - body s6 answers obligation (3), adopting docs/operator-gateway-v1.md:15-21's restrict keyword (with its own stated caveat that restrict covers these in supported OpenSSH, treated as a live question per the Apple-fork finding, not a given) plus a dedicated Match block, and names concrete settling tests: forced-command execution, user-rc non-execution, environment passthrough, every forwarding path, the sftp subsystem path, and exact sudo argument-injection rejection - none run by this stream."
  - claim: uid-gid-supplementary-group-drop-fail-closed-designed
    state: DESIGN
    commit: none
    check: "none - body s7 answers obligation (4)'s first half: setgroups(0,NULL) then setgid then setuid, in that order, with the post-drop state re-read and compared against the exact expected values, and an explicit setuid(0)-must-fail self-check, before exec; any failed step or mismatched post-drop state aborts before exec rather than proceeding on a partial drop."
  - claim: substitution-toctou-guard-extended-to-new-components
    state: DESIGN
    commit: none
    check: "grep -n 'BytesDigest(b) != r.SourceDigest' internal/nativeci/runner.go -> line 94, confirms the EXISTING controller-side source-bundle digest re-check immediately before use already exists and is not a gap; body s8 extends the same discipline explicitly to the NEW components this design adds (the runner binary via s9's mechanism, the zeoctl authorized_keys/sudoers files, and the candidate artifact path as staged for the new SSH-invoked path specifically), rather than assuming the existing controller-side check alone covers the new path."
---

# SOW-11 — guest baseline recorded, prior art reused, four sharper custody obligations answered with exact source and testable boundaries

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

**Supersedes** SOW-10 (append-only; SOW-10's bytes stand, extended here, not
deleted). Binds `operator-runtime-restoration`. **Custody stays BLOCKED and
HELD pending RULING-435's tests and the independent `runtime-native-design-
review` stream's pass. This is a design and test-obligation document, not an
executed exploit claim and not a configuration authorization: no account, no
key, no sudoers rule, no runner binary, no `sshd` enablement, no code touched
in `internal/nativeci/**` or anywhere else. No `go test`, no host mutation, no
guest lifecycle command, no probe against the unresponsive proof VM.**

## 1 — Context: two coordinator rounds folded into one filing

Before this SOW was filed, two messages arrived in sequence: (a) the `zeoctl`
design is a viable direction, an independent review stream is commissioned in
parallel (out of this stream's scope - noted, not acted on), a recovered
guest OS baseline was delivered, and `docs/operator-gateway-v1.md` was named
as reusable prior art; (b) four sharper obligations, the first of which "can
void the design." Both are answered together below, against live repo bytes
re-read this session, not memory.

## 2 — Guest OS baseline: recorded, and its limits held as hard as the fact

**macOS 14.8.7, build 23J520, arm64** - recovered from predecessor output,
both files read in full and hashed: `native-forensic-first-probe-v1.json`
(sha256 `10840a3b...`), `guest-boot-observation-v2.json` (sha256
`4741ea03...`). **This is recovered output, not a live check this round.**

**The trap named and declined:** the obvious next move is to look up what
OpenSSH macOS 14.x ships and treat that as the pin. That is refused here,
explicitly, as the **third instance of the same error** - first unpinned
upstream `main`, then upstream at all once the guest was found to run Apple's
own fork, and now an inferred version from an OS build number rather than a
measurement of the artifact itself. `sshd`'s version, executable digest,
signing status, enabled state and compiled source are **UNKNOWN**, and stay
UNKNOWN until Principal measures the actual guest artifact - no substitute
inference is made here.

**The `rpc-v1` false negative, and a live defect it points at:** the
recovered first probe's stderr names a missing `rpc-v1` path - the
already-corrected wrong name (actual deployed is `v2`, sha256
`3257ed80...`). Its exit 0 proves a wrongly-named path was absent, not that
the RPC service is absent; exit codes must be aggregated across the whole
probe, never trusted from one narrowly-named check. Re-reading the live
source this session (not memory) shows the **same class of defect, in a
second, different place**:

```
internal/nativeci/runner.go:383:
root_rpc_plist="${ZEO_ROOT_RPC_PLIST:-/Library/LaunchDaemons/org.zeroemployee.zeo-native-rpc-v1.plist}"
```

`guestCustodyPreconditions` (runner.go:382-390) still requires the **wrong**
plist name to exist (`test -f "$root_rpc_plist" || exit 88`), against a guest
that actually runs `v2`. This is named as restaufwand (s12), not fixed this
round - no code is touched.

## 3 — Three properties the trust table must not blur

Root ownership of a listener answers **one** of three separate questions, not
all three. Every channel from here on is scored on all three, never
collapsed into one "reachable" cell:

| Property | Question | What answers it |
|---|---|---|
| Network connectability | Can the candidate open a connection to the socket at all? | Almost always yes for anything guest-local and listening, root-owned or not - this is how local sockets work absent a firewall rule |
| Authentication | Can the candidate complete a credentialed handshake as an authorized identity? | Only if the service requires cryptographic proof AND the private material is inaccessible to the candidate |
| Process control | Can the candidate kill, signal, or replace the serving process? | Root ownership of the listener plus ordinary DAC signal rules - genuinely a separate fact from the other two |

## 4 — RPC-v2: connectable and unauthenticated today; elimination sequenced

Applying the table to the still-live `org.zeroemployee.zeo-native-rpc-v2`
(sha256 `3257ed80...`), which Principal has already measured `zeobuild`
reaching: **connectable - yes** (guest-local, listening). **Authenticated -
no** (the pinned agent's `grpc.NewServer()` carries no credentials or
authorization interceptor - this was the original RULING-436 finding).
Because authentication is absent, **process control is moot** - the
candidate does not need to kill, impersonate, or race anything; it can simply
call the still-running, still-unauthenticated listener directly and receive
whatever privileged response it grants to any local caller. This is a
plainer, more severe restatement of the original finding than this stream's
earlier "impersonate the listener" framing - no impersonation is needed at
all while the service is live and unauthenticated.

**Required, stated as an explicit sequence relative to the first candidate
byte, not as a general intention:**

1. Provision/clone the VM from the golden image.
2. Disable/unload the RPC-v2 root listener (the specific mechanism is
   Principal's provisioning act, not designed here).
3. **Verify, host-observably, that no process is listening on the RPC-v2
   socket/port** - an explicit absence check, not an assumed side effect of
   step 2 having been attempted.
4. **Only if step 3's verification succeeds**, proceed to any step that
   places or could execute candidate-influenced bytes on the guest.
5. Execute the candidate under the `zeoctl`/`sudo`/runner chain (s5-s9).

If step 3 cannot be confirmed, the sequence **fails closed and refuses to
proceed** - it does not proceed on an attempted-but-unconfirmed elimination.
`guestCustodyPreconditions`, once its name defect (s2) is fixed, is the
natural place this check already lives in the codebase; extending it to
verify absence-of-listener (not merely presence-of-plist-file) is named as
restaufwand, not built this round.

## 5 — FD/stream disposition: the obligation that can void the design, answered

**Principal's standard, adopted verbatim: do not make safety depend on
parsing a special-looking line from an untrusted shared stream.**

**Reused, not re-derived:** `docs/operator-gateway-v1.md:31` already states
the proven discipline for this exact repo - *"stdout is protocol only;
stderr must not be presented as trusted work content"* - enforced over a
strict 4-byte-length-prefixed JSON frame (`internal/operator/protocol.go:13`
`MaxFrameBytes`, `:96` `ReadFrame`, `:109` `WriteFrame`; "Invalid lengths,
truncated JSON, unknown envelope fields or framing noise refuse," line 31).
The native-custody design reuses this exact wire mechanism rather than
inventing a new one:

- **Separate channels, not prefixes.** The root runner's control/result
  message is the *only* thing ever written to the fd that becomes the SSH
  session's transmitted result. The candidate's own stdout/stderr are
  redirected elsewhere entirely (a log file captured through the existing
  `maxLogBytes`/blob mechanism already in `internal/nativeci/blob.go:35`,
  reused rather than re-invented) - never the same stream under a different
  prefix.
- **Explicit close before exec.** After `fork()`, the child (which will drop
  privilege and `exec` the candidate, s7) explicitly `close()`s the
  control-result fd(s) before `exec` - not reliance on `FD_CLOEXEC` alone,
  though that is set too, as defense in depth. The candidate must have **no
  open descriptor** to the channel the controller trusts, structurally, not
  by convention.
- **Descendant lifetime.** The parent's `wait()` observes only the direct
  child. Any surviving descendants (the candidate's own forked children) are
  terminated via the candidate's own process group (`killpg`) once the direct
  child's `wait()` returns; a descendant that does not die within a bounded
  grace period is force-killed, never left running past the verdict.
- **Ordering decision, stated as a choice, not yet reviewed:** capture
  `wait()`'s status first, then terminate and confirm the process group is
  clear (or the grace period expires), **then** transmit the verdict - so no
  residual candidate activity exists between "verdict decided" and "verdict
  sent."
- **Post-`wait()` writes have no effect on an already-sent verdict**, by
  construction - the candidate never held the control fd (see close-before-
  exec above), so a write after the fact cannot reach the channel at all,
  not merely arrive "too late."
- **Timeout and cancellation.** Reuses the existing `Plan.TimeoutSeconds`
  field (`internal/nativeci/model.go:234`) rather than a new parameter: on
  expiry, `SIGTERM` the process group, grace period, then `SIGKILL`; the
  result is a distinguishable TIMEOUT-class outcome, never silently
  reinterpreted as FAIL or PASS.
- **UNKNOWN mapping, as a decision table, not prose:**

  | Observed condition | Result |
  |---|---|
  | Clean `wait()`, exit 0, descendant cleanup confirmed | PASS |
  | Clean `wait()`, exit nonzero, descendant cleanup confirmed | FAIL |
  | Timeout / forced kill after grace period | UNKNOWN (timeout-class) |
  | `wait()` returns a status not attributable to the runner's own signals | UNKNOWN |
  | Descendant cleanup fails or times out | UNKNOWN |
  | Control-channel write fails, or the session drops before it completes | UNKNOWN |
  | Any framing anomaly on the control channel (line 31's "framing noise refuses"; line 22's "arbitrary text before a frame is a protocol error, not a banner to skip") | UNKNOWN |

  This is RULING-433 s5.4 given a mechanical table instead of prose.
- **Request/plan/source binding and replay**, reusing
  `docs/operator-gateway-v1.md:99`'s proven pattern ("a changed payload under
  an existing key refuses. Completed operations replay the original
  result.") and `internal/nativeci/runner.go:93-94`'s existing controller-side
  digest check: the runner is handed a specific, pre-verified candidate
  digest bound to the Request ID and **refuses to execute** if what it can
  read does not match (extended in s8, not assumed inherited for free). Each
  VM clone is single-use per `vmName(r)` (`runner.go:217`,
  `"zeo-native-run-" + r.ID[:16]`, already deterministic-per-request) - a
  second invocation against the same clone is a replay, not a re-execution,
  and must return the already-captured result from a durable record
  (mirroring `Store.Recover`/`observeTart`, `internal/nativeci/recovery.go:33,155`)
  rather than run the candidate a second time. Whether the runner itself
  enforces this or merely assumes the VM is thrown away is an open item,
  named as restaufwand (s12), not built this round.

## 6 — Forced-command boundary: named tests, not assertions

`/usr/bin/false` as `zeoctl`'s login shell proves nothing about forced-command
execution, `rc`/environment handling, every forwarding/subsystem path, or
`sudo`'s exact argument scoping - an account name and one sudoers line do not
prove these properties. **Reused, not re-derived:**
`docs/operator-gateway-v1.md:15-21` already uses `restrict` (the catch-all)
rather than an enumerated option list, with its own recorded caveat -
*"`restrict` covers these in supported OpenSSH"* - which this stream's own
Apple-fork finding turns into a **live question, not a given**: does Apple's
build even recognize the `restrict` keyword? A dedicated `Match User zeoctl`
block is adopted as an additional, config-level layer per the same document
("A dedicated Match policy can additionally enforce these restrictions"),
plus bounded idle/liveness timeouts and connection limits (also line 21).

**Named settling tests, all Principal's to run against the real guest build,
none run or requested this round:**

1. `sshd -t` (config syntax check) after adding `restrict` to a test
   `authorized_keys` line - confirms whether Apple's `sshd` even parses the
   keyword, before anything else is tested.
2. Forced-command execution: connect and pass a *different* command than the
   one pinned; confirm only the pinned command runs (mirrors
   `docs/operator-gateway-v1.md:22`'s own test intent).
3. `~/.ssh/rc` / `/etc/ssh/sshrc` non-execution with `PermitUserRC no` (or
   `restrict`, if it covers this) - place a detectable side effect in `rc`
   and confirm it never fires.
4. Every forwarding path: `ssh -t` (PTY), `ssh -L`/`-R` (TCP forwarding),
   `ssh -A` (agent forwarding), `ssh -X` (X11) - each must refuse.
5. **The SFTP/exec subsystem path specifically** - attempt `ssh -s sftp
   zeoctl@guest` and confirm the subsystem request is refused or maps to the
   same forced command, not a bypass of it. Not covered by this stream's
   earlier draft; added directly in response to "every forwarding and
   subsystem path."
6. Environment passthrough: `ssh -o SendEnv=FOO` with an attacker-chosen
   value; confirm it never reaches the runner (`PermitUserEnvironment no`,
   restrictive `AcceptEnv`/`SetEnv`, `sudo`'s `env_reset` intact).
7. `sudo` argument-injection: as `zeoctl`, attempt the fixed command with an
   extra argument or shell metacharacter appended; confirm `sudo` rejects any
   invocation that is not an exact match to the sudoers line, and separately
   confirm `sudo -l` as `zeobuild` shows no matching rule at all.

## 7 — UID, GID and supplementary groups: drop all three, fail closed

Dropping UID alone while leaving the prior GID and supplementary groups in
place is the classic quiet setuid defect - group-based file permissions can
still grant meaningful access after such a "drop." The runner's privilege
release, while still root, in this exact order:

1. `setgroups(0, NULL)` - clear supplementary groups first, while still root
   (this call itself requires root, so it must precede steps 2-3).
2. `setgid(<zeobuild's gid>)`.
3. `setuid(<zeobuild's uid>)` - last, since giving up root removes the
   ability to still adjust groups/GID afterward.
4. **Verify, do not assume:** re-read `getuid()/geteuid()/getgid()/
   getegid()/getgroups()` after the sequence and confirm every value matches
   the expected target exactly.
5. **Defensive regression check:** attempt `setuid(0)` immediately after the
   drop and confirm it **fails** - a process that could still regain root
   was never fully dropped (e.g. a real UID left at 0 while only the
   effective UID changed).

**Fail closed:** if any of steps 1-3 returns an error, or step 4's
verification does not match exactly, or step 5's regression check does not
fail as expected, the runner **aborts before `exec`**, never proceeding on a
partial drop.

## 8 — Substitution and TOCTOU: extended to the new components

Re-reading `internal/nativeci/runner.go:93-94` this session confirms the
**existing** mechanism is already sound for what it covers: the controller
re-reads and re-digests `source.bundle` against `r.SourceDigest` immediately
before execution (`Store.run`, not at an earlier, separately-timed prepare
step), and the guest-side `guestScript` re-checks `TemplateManifestDigest`
independently (comment at runner.go:556-558). **This is not a gap** and is
recorded as such rather than re-flagged as one.

What is genuinely new, and not covered by the existing checks, is the set of
components this design *adds*: the runner binary itself (s9's mechanism is
the answer), the `zeoctl` account's `authorized_keys` and sudoers files
(s10's four sub-claims), and the candidate artifact path specifically as
staged for the new SSH-invoked execution path. **Requirement:** the runner
performs its own immediate digest re-check of the candidate artifact against
the Request-bound digest right before `exec`, mirroring runner.go:93-94's
existing discipline for this new path rather than assuming the earlier,
controller-side check alone extends to it for free.

## 9 — Immutable runner: mechanism, not adjective (carried, condensed)

Base layer: `root:wheel` ownership, mode `0500`. Stronger layer: BSD
`chflags schg` (system-immutable) - at raised securelevel, not removable
even by root without a single-user boot or securelevel drop. **Explicit
limit:** not immutable in an absolute sense - defeated by control over the
guest's boot path or an independent privilege-escalation exploit; stated as
the condition under which it fails, not hidden. **HYPOTHESIS, settling
test:** in a throwaway test clone, `chflags schg` a test file, perform a
*clean* (non-single-user) reboot, then attempt `chflags noschg` as root and
confirm refusal - if not refused, `schg` provides no extra guarantee under
this virtualization and the design falls back to mode+ownership alone or a
read-only-mounted secondary volume (named as fallback, not chosen here).

## 10 — DAC cross-UID row: kept open, four named sub-claims (carried, condensed)

Not asserted closed. Each independently testable, none run this round:

1. `zeoctl`'s `authorized_keys` - expected unreadable/unwritable by
   `zeobuild`; settling test: `zeobuild` attempts read/write, expect
   `EACCES`/`EPERM`.
2. The sudoers rule file - expected root-owned, mode `0440` (`sudo` itself
   is documented to refuse group/world-writable `sudoers.d` files generally,
   cited as expectation, not verified against this Apple build); settling
   test: `zeobuild` attempts read/write, expect refusal; `sudo -l` as
   `zeobuild` shows nothing.
3. The runner binary - covered by s9.
4. A running `zeoctl` session process - expected unsignalable by `zeobuild`
   under ordinary DAC; settling test, a **non-destructive pre-acceptance
   verification per RULING-435**, not a runtime detector embedded in the
   design: as `zeobuild`, `kill -0 <pid>` against an active `zeoctl` session
   process, expect `EPERM`.

## 11 — Scope, unchanged

Design and test obligations, not executed exploit claims; none of this is
permission to modify the running proof VM, create any account/key/sudoers
rule/runner binary, or enable `sshd`. Review first, then implementation, then
isolated verification - full candidate and native acceptance stays HELD
until RULING-435's tests and the independent review provide evidence. No
`go test`, no host mutation, no guest lifecycle command, no probe against the
proof VM.

## 12 — Restaufwand delta (items 39-48, cumulative from SOW-10's list)

39. Master's and `runtime-native-design-review`'s ruling on s3-s10.
40. Principal's measurement of the guest's actual `sshd`/`sudo` build,
    version, digest and signing status (s2) - no inference substitutes.
41. Fix the `zeo-native-rpc-v1` → `v2` name defect at `runner.go:383` (s2) -
    not fixed this round, no code touched.
42. Extend `guestCustodyPreconditions` to verify **absence** of the RPC-v2
    listener (host-observable), not merely presence of a differently-named
    plist file (s4).
43. Build and review the root runner binary implementing s5's FD-separation
    and s7's UID/GID/group-drop sequence - new, security-critical,
    guest-resident code, its own trust-table and RULING-435 adversarial
    treatment.
44. Principal's `chflags schg`-under-virtualization test (s9), the four DAC
    sub-claim tests (s10), and the seven forced-command boundary tests (s6),
    all against the real guest build.
45. Whether the runner enforces single-use-per-clone replay refusal or
    merely assumes VM disposability (s5's request/replay item) - undecided.
46. RULING-435's standing adversarial suite, scoped to include `sshd` and the
    `zeoctl` path, still owed before any acceptance.
47. Whether this design needs any amendment to RULING-433, 434 or 436 -
    unassessed, not proposed this round.
48. Thread A (the CI publication adapter) remains unaffected and landed, its
    two previously named gaps still restaufwand.
