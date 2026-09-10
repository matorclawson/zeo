---
sow: runtime-native-worker
n: 12
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-11-fd-disposition-rpc-v2-elimination-and-drop-fail-closed.md
restaufwand: 27
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5, relaying the independent runtime-native-design-review (ACCEPT-WITH-CONDITIONS, org@32918acb4), then self-correcting condition 2 in a second message owning the overstatement as Master's own. Five conditions total, one materially narrowed by Master's own correction: (1) the guestCustodyPreconditions v1-to-v2 name fix and the presence-to-absence polarity flip must land as one atomic change, never the name alone; (2, corrected) RULING-433 s1 has an exception for a principal the candidate provably cannot become - state the trust boundary explicitly per-fact, do not redesign the root-parent collector away; (3) reuse the existing UID-based guestProcessBarrier instead of the weaker killpg design; (4) two missing settling tests - zeoctl's per-key command= scope and PermitTunnel; (5) the artifact-binding fix is outcome-shaped (no substitution through the actual execution path), not a mandate to use fexecve specifically."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 32918acb4d0c367df2ca9a4a6e7fa005a5c717e5
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
done_when: "Master rules the corrected design coherent enough to authorize a concrete implementation and proof plan, or names what remains incoherent - grep ruling/ for a RULING citing this SOW, or a coordinator message with a verdict, is the stopping predicate"
ledger:
  - claim: condition2-trust-boundary-restated-per-ruling433-s1-exception-collector-not-redesigned-away
    state: DESIGN
    commit: none
    check: "none - body s2 states, per fact, which principal produces it and why the candidate provably cannot become that principal, per RULING-433 s1's actual second sentence (an exception for a principal the candidate provably cannot become, not a categorical ban). The root-parent collector is kept, not redesigned away, per Master's explicit instruction. Master's own overstatement in the prior round is recorded as Master's correction, not this stream's error."
  - claim: host-external-probe-composed-explicitly-bounded-not-self-proving
    state: RULING-REQUESTED
    commit: none
    check: "none - body s3 composes the five named elements (protected pre-candidate provisioning, independently verified controller inspection, sealed configuration, no-respawn path, bounded endpoint tests) and is explicit that a single refused connection or timeout is not proof every root-RPC path is gone or stays gone. The exact real, supported host-side interface for a direct vsock dial is NOT identified by this stream this round - named as HYPOTHESIS and restaufwand for Principal, who owns host provisioning and real hardware, rather than asserted."
    gate: "none - design/composition record with an explicit unresolved sub-question named, not a runnable check"
  - claim: sealed-configuration-leg-answered-by-existing-mechanism-not-new-code
    state: FINDING
    commit: none
    check: "grep -n 'sealedTemplateContent' internal/nativeci/templatecontent.go -> hashes every regular file directly under the Tart VM directory including disk.img as raw bytes, already invoked by verifyTemplateContent(p) at executeTart() (runner.go:559 per prior grep). Because disk.img IS the guest filesystem image, a passing verifyTemplateContent already proves the ENTIRE guest disk state - sshd_config, sudoers.d, the zeoctl account, the runner binary - is byte-identical to the reviewed template. This answers Master's 'sealed configuration' composition element with an existing, already-independently-reviewed mechanism, not new design."
    gate: "none - a recon finding grounded in a cited file:line read this session, not a project-gate-checkable claim"
  - claim: condition1-atomic-fix-specified-precisely-not-landed-pending-authorization
    state: DESIGN
    commit: none
    check: "none - body s4 specifies the exact atomic replacement (corrected v2 name AND presence-of-plist flipped to presence-of-a-disabled-marker, reusing the SAME proven pattern already used one line below for the legacy cirruslabs agent at runner.go's legacy_agent_disabled_marker) as text, not committed as code. Master's own words explicitly defer implementation: 'When the corrected design is coherent I will authorize a concrete implementation and proof plan' - no code touched this round, no go test, no host mutation."
  - claim: condition3-existing-uid-barrier-reused-killpg-design-withdrawn
    state: SELF-CORRECTION
    commit: none
    check: "grep -n 'guestProcessBarrierTemplate\\|guestProcessBarrier ' internal/nativeci/runner.go -> lines ~468-501, an existing, RULING-433 s5.2-compliant, UID-based pkill/pgrep barrier with its own exit-89 fail-closed escalation, already proven and unmodified. SOW-11 s5's killpg-based descendant-reaping design is withdrawn; this barrier, applied to the candidate's own uid, is adopted directly, unmodified. No new descendant-reaping mechanism is designed."
    gate: "none - self-correction, reusing cited existing code, no new code written"
  - claim: condition4-two-settling-tests-added
    state: RULING-REQUESTED
    commit: none
    check: "none - body s6 adds: (a) zeoctl authorized_keys enumeration confirming exactly one key line exists and it carries command=, since command= is per-key not account-wide, plus confirmation no password/alternate auth path exists account-wide or in any Match override; (b) an explicit PermitTunnel no settling test, since restrict does not cover tun-device forwarding. Neither run by this stream."
  - claim: condition5-artifact-binding-restated-outcome-shaped-not-mechanism-mandated
    state: DESIGN
    commit: none
    check: "none - body s7 restates the requirement as outcome-shaped (verified bytes cannot be substituted through the actual macOS-supported execution path used) rather than mandating fexecve, which may not exist on macOS. Two candidate mechanisms named, neither mandated: exec via /dev/fd/<n> against an fd opened once and hashed (Darwin/BSD-supported, HYPOTHESIS pending Principal's verification) or protected immutable staging (write verified bytes to a location made write-locked immediately after verification, before any execution step). Whichever is chosen must be proven to close the substitution window, not assumed to."
---

# SOW-12 — trust boundary restated per RULING-433 s1's actual exception; four conditions resolved with the fifth reframed outcome-shaped

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

**Supersedes** SOW-11 (append-only; SOW-11's bytes stand, corrected here in
one place - s5's descendant-reaping design - and extended everywhere else,
not deleted). Binds `operator-runtime-restoration`. **Custody stays BLOCKED.
No code touched in `internal/nativeci/**` or anywhere else this round, no
`go test`, no host mutation, no guest lifecycle command, no probe against the
unresponsive proof VM, no account, key, sudoers rule, runner binary, or
`sshd` enablement. This SOW resolves the five conditions from the
independent review (`runtime-native-design-review-SOW-1`, `org@32918acb4`)
and Master's own correction to condition 2; it does not request or assume
authorization to implement.**

## 1 — The correction, recorded plainly

Master's prior message called the in-guest-relay reading of "host-observable
absence" the **seventh instance** of the guest-attesting-itself shape. Master
then retracted that characterization, owning it as an overstatement of the
review's condition 2 and of RULING-433 s1 itself - not this stream's error.
**RULING-433 s1's actual second sentence:** "no artifact produced inside that
VM is evidence about the run **unless it is produced by a principal the
candidate provably cannot become.**" The exception is in the ruling's own
text. It does **not** categorically prohibit a protected guest control
principal from reporting facts - it prohibits attestation by a principal the
candidate *can* become. The root-parent collector designed in SOW-11 s5-s7 is
**permitted by this exception**, not tolerated in spite of it, and is **kept,
not redesigned away**, per Master's explicit instruction.

## 2 — The trust boundary, stated per fact, not as a slogan

Every fact this design relies on, its producing principal, why the candidate
provably cannot become that principal, and the test that demonstrates it:

| Fact | Producing principal | Why the candidate provably cannot become it | Settling test |
|---|---|---|---|
| The candidate's own exit status | The root parent runner, which never drops its own privilege (only the forked child does, SOW-11 s7) | One-directional privilege separation: the parent's own code path never executes candidate-derived bytes, never forks+execs itself again from candidate input, and has no code path that would let it become the child it spawned | Code review of the runner confirming the parent process never re-execs from candidate-influenced data, plus s7's `setuid(0)`-must-fail regression check proving the *child* cannot climb back, which is the same proof in the other direction |
| The RPC-v2 root listener is absent/unreachable | The host controller, dialing the guest directly, pre-candidate | The candidate is a guest-resident process; the host controller runs in a structurally separate execution context the candidate has no code-execution path into at all (not merely a privilege boundary - a different machine boundary) | The host-external probe composed in s3, bounded and named explicitly, not asserted from a single refused connection |
| The runner binary is unmodified | The template-provisioning process (pre-candidate, temporally separated) plus the guest's own immutability protection (SOW-11 s9) | The provisioning process does not run during the candidate's execution window at all - temporal separation, not merely privilege separation - and the protection mechanism resists modification even by a compromised root within one run (SOW-11 s9's stated limit) | The `chflags schg`-under-virtualization test already named in SOW-11 s9, unchanged |
| The `zeoctl` session/relay is untampered | The `zeoctl` account/process, a UID distinct from `zeobuild` | Ordinary DAC signal-permission rules require a matching UID (or root) to signal or inspect another process; `zeobuild` holds neither | The four DAC sub-claim tests already named in SOW-11 s10, unchanged |
| The guest's entire disk state (including `sshd_config`, `sudoers.d`, the `zeoctl` account, the runner binary) matches the reviewed template | The template-build/provisioning process, verified host-side | Provisioning happens before the candidate exists on the guest at all; the candidate never has a code-execution window during which it could be the provisioning process | `verifyTemplateContent(p)` (s3a below) - **already existing, already independently reviewed** |

No row claims a fact is trustworthy merely because it originates "inside the
guest" or "outside the guest" - each is graded on the specific principal and
the specific test, per Master's instruction.

## 3 — Host-external probe: composed explicitly, bounded, not self-proving

Master's framing adopted directly: a host-external dial is genuinely
stronger evidence, but a single refused connection or transport timeout is
**not** proof every root-RPC path is gone, still less that it stays gone.
Composed under RULING-433 s1's exception, every element named:

1. **Protected pre-candidate provisioning.** The RPC-v2 daemon's launchd
   registration is fully removed (not merely stopped once) during template
   preparation, before the candidate exists on the guest - matching the
   "no-respawn path" requirement below, not a separate step.
2. **Independently verified controller inspection.** The host directly
   tests the specific vsock endpoint (CID matching the guest, port 8080,
   the port `tart-guest-agent`'s RPC service was pinned to) and expects
   connection refused. **The exact real, supported host-side interface for
   this dial is not identified by this stream this round.** Tart's own
   process (not the `zeo` controller binary) is the one holding the
   Virtualization.framework VM object that vsock connections are typically
   scoped to on macOS; whether the controller can dial independently of
   Tart's own process, or must go through a Tart-exposed mechanism, is
   **HYPOTHESIS**, named as restaufwand for Principal, who owns host
   provisioning and real hardware, rather than asserted or guessed at.
3. **Sealed configuration.** Answered by an existing mechanism, not new
   design - see s3a.
4. **No-respawn path.** The daemon's launchd job must be removed (`bootout`
   or equivalent), not merely signaled to stop, and a launchd job with
   `KeepAlive` would otherwise respawn on a mere stop - the disabled-marker
   pattern in s4 exists specifically to require proof of the removal action,
   not just a point-in-time absence.
5. **Bounded endpoint tests.** The composed check covers the one named
   endpoint (vsock:8080, the RPC-v2 service). It does **not** claim coverage
   of every conceivable guest-resident channel - stated as a bound, not
   implied as exhaustive, per Master's explicit instruction.

### 3a — "Sealed configuration" is already answered by an existing, reviewed mechanism

Re-read `internal/nativeci/templatecontent.go` this session (not memory):
`sealedTemplateContent()` hashes every regular file directly under the
Tart VM directory - including `disk.img`'s raw bytes as one streamed blob -
sorted and folded over filename, already invoked by `verifyTemplateContent(p)`
inside `executeTart()`. Because `disk.img` **is** the guest filesystem image,
a passing `verifyTemplateContent` already proves the **entire** guest disk
state - `sshd_config`, `sudoers.d`, the `zeoctl` account, the runner binary,
all of it - is byte-identical to the template that was built and reviewed.
This element of Master's requested composition is answered by an existing,
already-independently-reviewed mechanism, not new design or new code.

## 4 — CONDITION 1: the atomic fix, specified precisely, not landed

Current, confirmed this session at `internal/nativeci/runner.go:383`:
```sh
root_rpc_plist="${ZEO_ROOT_RPC_PLIST:-/Library/LaunchDaemons/org.zeroemployee.zeo-native-rpc-v1.plist}"
...
test -f "$root_rpc_plist" || exit 88
```
Corrected **as one atomic unit**, name and polarity together, reusing the
**exact proven pattern already used one line below for the legacy
`cirruslabs` agent** (`legacy_agent_disabled_marker`) rather than inventing a
new shape:

```sh
root_rpc_disabled_marker="${ZEO_ROOT_RPC_DISABLED_MARKER:-/Library/LaunchDaemons/org.zeroemployee.zeo-native-rpc-v2.plist.disabled-zeo-v1}"
...
test -f "$root_rpc_disabled_marker" || exit 88
```

This changes the check from "prove the (wrong-named) daemon's plist is
present" to "prove the (correctly-named) daemon was explicitly disabled and
marked," mirroring the same pattern the file already trusts for the legacy
agent one line away - never a bare presence/absence flip on the same file,
which is exactly the "accidental fail-closed becomes an active green light"
trap named this round. **This is specified as text here, not committed as
code.** Master's own words: "When the corrected design is coherent I will
authorize a concrete implementation and proof plan" - implementation is the
next round's act, not this one's.

## 5 — CONDITION 3: the existing UID barrier is reused; the weaker design is withdrawn

Re-read `internal/nativeci/runner.go` this session, confirmed unmodified,
lines ~468-501: `guestProcessBarrierTemplate` already implements
`pkill -u __BUILD_UID__`, a `pgrep`-polled wait loop, an escalation to
`pkill -9`, and a hard `exit 89` if the target UID's processes have not
converged to zero - a UID-based reap that a double-fork/`setsid()` detach
does not evade, with its own proven fail-closed exit path. **SOW-11 s5's
`killpg`-based descendant-reaping design is withdrawn.** No new mechanism is
designed for this; the existing, already-proven barrier is applied to the
candidate's own UID directly, unmodified - the re-implementation failure
inverted, corrected by not re-implementing at all.

## 6 — CONDITION 4: two settling tests added

1. **`zeoctl` has no alternate authentication path.** `command=` restricts a
   *key*, not the *account* - a second key added to the same account without
   a forced command would carry no restriction at all. Settling test:
   enumerate `zeoctl`'s `authorized_keys` and confirm **exactly one** key
   line exists and it carries `command=`; separately confirm no password
   authentication is enabled for the account, checking both the global
   `sshd_config` setting and any `Match User zeoctl` override that could
   reintroduce it.
2. **`PermitTunnel no`.** Not covered by `restrict`. Settling test: attempt
   `ssh -w` (tun-device forwarding) against the restricted account and
   confirm refusal.

Neither test is run by this stream.

## 7 — CONDITION 5: outcome-shaped, no mechanism mandated

Restated per Master's correction: the requirement is that **verified bytes
cannot be substituted through the actual macOS-supported execution path
used** - not a mandate for `fexecve`, which may not exist on macOS and is not
assumed here. Two candidate mechanisms, neither mandated, both requiring
proof before either is chosen:

- **Exec via `/dev/fd/<n>`.** Open the candidate artifact once, read/hash
  through that fd, and if it matches the Request-bound digest, `execve`
  against `/dev/fd/<n>` referencing the same open file description rather
  than re-resolving the original path a second time. Darwin is BSD-derived
  and generally exposes `/dev/fd`; whether it behaves as required under
  Tart's specific guest configuration is **HYPOTHESIS**. Settling test:
  open a test file, then replace the file at its original path, then exec
  via `/dev/fd/<n>` and confirm the *original*, already-opened content runs,
  not the replacement.
- **Protected immutable staging.** Write the verified bytes to a location
  that is made write-locked (mirroring s9's `chflags schg` mechanism)
  immediately after verification, before any window in which substitution
  could occur, so that even a path-based re-open cannot return different
  bytes than what was verified.

Whichever mechanism is eventually chosen must be **proven** to close the
substitution window - demonstrated, not assumed by virtue of being named
here.

## 8 — Scope, unchanged

Design resolution only. No account, key, sudoers rule, runner binary, or
`sshd` enablement. No code touched. No `go test`, no host mutation, no guest
lifecycle command, no probe against the proof VM. RULING-435's adversarial
denial and forgery tests remain owed before any acceptance, scoped to
include `zeobuild` against `sshd` and the `zeoctl` path, not only the runner.
No new general research round is requested or performed beyond what was
needed to answer the five conditions with cited, live bytes.

## 9 — Restaufwand delta (items 49-56, cumulative from SOW-11's list)

49. Master's ruling on whether this design is now coherent enough to
    authorize a concrete implementation and proof plan.
50. Principal's identification of the real, supported host-side interface
    for a direct vsock dial against the guest's RPC-v2 endpoint (s3.2) -
    the one genuinely open sub-question in this round.
51. Land condition 1's atomic fix (s4) as one commit, once implementation is
    authorized - name and polarity together, never separately.
52. Principal's `command=`-per-key and `PermitTunnel no` settling tests
    (s6), plus every settling test named across SOW-9 through SOW-12, still
    outstanding.
53. Choose and prove one of s7's two candidate mechanisms (or another) for
    the artifact-binding requirement - undecided, deliberately, pending
    proof rather than assumption.
54. Build and review the root runner binary itself (FD disposition, UID/GID
    drop, the reused UID barrier, the chosen artifact-binding mechanism) -
    new, security-critical, guest-resident code, its own trust-table and
    RULING-435 adversarial treatment.
55. RULING-435's standing adversarial suite, scoped to `sshd` and the
    `zeoctl` path, still owed before any acceptance.
56. Thread A (the CI publication adapter) remains unaffected and landed, its
    two previously named gaps still restaufwand.
