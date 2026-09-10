---
sow: runtime-native-worker
n: 9
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-08-sow07-corrected-and-authentication-chain-design.md
restaufwand: 16
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 verdict: SOW-08 s3's two-phase VM-lifecycle design REJECTED on five grounds, one a direct RULING-433 s5.4 violation. Directive: file SOW-08 with this verdict recorded, then return a bounded ANALYSIS ONLY of whether already-installed platform OpenSSH can supply an authenticated control/result channel with real trust anchors, per Principal's adopted direction. Nothing installed, enabled, or keyed this round."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 4e03d36ef0c7244cb79fdc1aca1aba0eefcb72b4
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
done_when: "Master rules on the s3 SSH-channel analysis (proceed to a bounded design-for-implementation, require the post-auth ptrace question closed first, reject the direction outright, or find a sixth instance hiding in it) - grep ruling/ for a RULING citing this SOW, or a coordinator message with a verdict, is the stopping predicate"
ledger:
  - claim: sow08-two-phase-vm-lifecycle-design-rejected-and-voided
    state: VOIDED
    commit: 72a86ea9c0e029db9a38c11abe66a07afd26c621
    check: "none - a Master verdict recorded verbatim in body s1, not a runnable check. Five grounds: (1) RULING-433 s5.4 violation - an unattributable clean halt was encoded as terminal PASS, the exact inversion the clause forbids; (2) live empirical ambiguity - a read-only tart exec /usr/bin/id against the proof VM timed out after 10s at 00:47:31Z while host Tart PID 61188 stayed live, and an earlier guest shutdown timed out at 30s with Tart still reporting running, so the very lifecycle signal the design would key PASS/FAIL off is currently failing to answer at all; (3) RULING-434's own zeobuild GUI session (gui/502) can very plausibly initiate a non-admin shutdown/halt itself, forging a PASS, and the design never enumerated that path nor sibling paths (launchctl reboot halt, pmset idle-to-shutdown, watchdog, host-side tart stop, panic, OOM, disk-full, hypervisor failure); (4) the supervisor's OUTPUT channel was made hypervisor-observable but its DECISION is still authored by new, guest-resident, unaudited, trusted code - moving the wire does not move the authorship; (5) collapsing PASS/FAIL/UNKNOWN into halted/not-halted loses UNKNOWN, which RULING-433 s5.4 exists specifically to protect. What the design got right, carried forward: removing the candidate-reachable RPC response as the verdict source, and the per-component trust table method itself."
    gate: "none - retraction record"
  - claim: ssh-bounded-analysis-server-identity-and-listener-uid-separation
    state: FINDING
    commit: none
    check: "WebFetch https://raw.githubusercontent.com/openssh/openssh-portable/master/README.privsep -> 'The forked sshd-session child process will drop privilege to that of the authenticated user' while 'The parent sshd-session process continues to act as a privileged monitor process, performing actions that require privilege when requested via RPC' - the root-owned master listener is never killable or replaceable by an unprivileged zeobuild candidate, which structurally closes the exact impersonate-the-listener attack RULING-436 found against the vsock RPC agent. See body s3-s4."
    gate: "none - a recon/analysis finding grounded in a cited upstream-source fetch, not a project-gate-checkable claim; the URL is the verification"
  - claim: ssh-bounded-analysis-residual-gap-post-auth-session-process-is-same-privilege
    state: RULING-REQUESTED
    commit: none
    check: "none - the open question for ruling. The per-session process that holds the negotiated transport keys, calls wait() on the executed command, and writes the exit-status channel message back to the controller has, per README.privsep, ALREADY dropped to the candidate's own uid by the time it does so. Checked whether OpenSSH's own macOS privilege-separation sandbox closes this: WebFetch https://raw.githubusercontent.com/openssh/openssh-portable/master/sandbox-darwin.c -> sandbox_init(kSBXProfilePureComputation, SANDBOX_NAMED, ...) with setrlimit of file size/open files/processes to zero. That named profile, by its placement in the privsep source and its total-denial shape, is the PRE-AUTHENTICATION network-parsing child's hardening, not the post-auth session/exec process's - it does not appear to cover the process this analysis is worried about. This inference is read from source structure, not a live capability test, and is reported as UNVERIFIED, not asserted. Body s5 states this as the decisive remaining question."
---

# SOW-09 — SOW-08's design rejected and recorded; a bounded analysis of an SSH-based authenticated channel

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

**Supersedes** SOW-08 in this same chain (append-only; SOW-08's own bytes stand,
annotated by this verdict, not deleted). Binds `operator-runtime-restoration`.
**Custody stays BLOCKED. Nothing was installed, enabled, or keyed this round.
No code was written to `internal/nativeci/runner.go` or any other file. No
`go test`, no host mutation, no guest lifecycle command. The proof VM remains
untouched and unresponsive; unflushed-write causation stays a hypothesis, not
a finding.**

## 1 — Verdict on SOW-08 s3, recorded verbatim in substance

Master REJECTED the two-phase kernel-`wait()` + hypervisor-observed-shutdown
design on five grounds:

1. **A direct RULING-433 s5.4 violation.** That clause is one-directional: an
   outcome that is absent, unreadable, malformed, or not attributable to the
   controller yields UNKNOWN, never a terminal success. A clean VM halt is
   **not attributable** to a specific cause. Encoding it as PASS inverts the
   clause the design was supposed to honor.
2. **Empirically, right now, the signal the design would key off is failing
   to answer.** A read-only `tart exec /usr/bin/id` against the proof VM timed
   out after 10 seconds at 00:47:31Z while host Tart PID 61188 stayed live; an
   earlier guest shutdown attempt timed out at 30 seconds with Tart still
   reporting the guest `running`. Building a PASS/FAIL channel on exactly the
   signal that is failing to answer as this is written is building on
   measured sand, in Master's words.
3. **A concrete forgery path exists, created by RULING-434 itself.** Giving
   `zeobuild` a real Aqua GUI session (`gui/502`) to satisfy the launchd gate
   plausibly also gives it the ability to initiate a non-admin shutdown. The
   design never enumerated that path, nor its siblings: `halt`,
   `launchctl reboot halt`, `pmset` idle-to-shutdown, a watchdog, host-side
   `tart stop`, a kernel panic, OOM, disk-full, or hypervisor failure — any of
   which could land the guest in the same observed "halted" state as a real
   PASS.
4. **Moving the wire does not move the authorship.** The chain was still
   candidate exit → kernel `wait()` → **supervisor decides** → supervisor
   shuts the guest down → host observes. Making the output channel
   hypervisor-observable does not make the decision independent — the
   supervisor is new, guest-resident, unaudited, trusted code, exactly the
   profile with no operating history to lean on.
5. **State-space collapse.** PASS/FAIL/UNKNOWN became halted/not-halted.
   "Not halted" conflates FAIL with UNKNOWN; "halted" conflates PASS with
   every failure path named in point 3. Losing UNKNOWN is the regression
   RULING-433 s5.4 exists to prevent.

**What the design got right, and is carried forward into s3 below:** removing
the candidate-reachable RPC response as the verdict source was the correct
move — that was the actual fifth-instance defect in the prior SOW-06/07
proposal, and it stays closed. The per-component trust table (reachable /
replaceable / signalable / believed-downstream, classified strictly as
untrusted-and-harmless or trusted-and-unreachable, never both) is kept as the
working method for everything below.

## 2 — Scope of this round: bounded analysis only

Per Master's explicit instruction, adopting Principal's direction: evaluate
whether **already-installed platform OpenSSH** can supply a standard
authenticated control/result channel in place of encoding success in VM
lifecycle. This is analysis, not configuration. Nothing is installed, enabled,
or keyed. No credential is generated or transferred. Every claim below is
either grounded in a cited fetch of real OpenSSH source, or explicitly flagged
as unverified and requiring Principal's guest-side confirmation — the exact
discipline this stream was corrected on twice already (SOW-07's wrong pin,
wrong plist name).

## 3 — Property-by-property: what SSH can plausibly supply

| Required property (Master's list) | How SSH supplies it |
|---|---|
| Protected server identity | Guest's sshd host key generated once at golden-image build time, before any candidate code exists; private key file root-owned, mode 600, unreadable by `zeobuild`. |
| Controller-only ephemeral client authentication | A fresh keypair generated by the **controller** (host) per clone/run; private key never leaves the host; public key injected into the guest's `authorized_keys` during phase-1 templated setup, before candidate code runs. |
| Per-clone credential lifecycle | New keypair per run, discarded by the controller after the run; the injected public key lives only in that one clone's writable layer, never baked into the shared golden image. |
| Exact host-key verification | `StrictHostKeyChecking=yes` against a **pinned** `known_hosts` entry keyed to the golden image's own host-key fingerprint, recorded once at image-build time — never `accept-new`, never TOFU. |
| Build-UID separation | The SSH login account is `zeobuild`, matching RULING-434's identity, not root or an admin account. |
| Deterministic trusted execution and capture | `ssh -o BatchMode=yes -o StrictHostKeyChecking=yes ... zeobuild@<guest-ip> '<command>'`, exit status relayed over the SSH protocol's own exec-channel "exit-status" request — a real, decades-audited wire format, not a bespoke typed response. |
| No host credentials exposed to the candidate | The controller's ephemeral private key and its own `known_hosts` pin are never placed anywhere in the guest filesystem. |

## 4 — What grounding against real source showed

Fetched `https://raw.githubusercontent.com/openssh/openssh-portable/master/README.privsep`
(pinned-URL discipline carried forward from SOW-08's correction — this is the
live upstream doc, cited by exact URL, not memory):

> "The forked sshd-session child process will drop privilege to that of the
> authenticated user" while "the parent sshd-session process continues to act
> as a privileged monitor process, performing actions that require privilege
> when requested via RPC."

This is a genuine, structural win over the vsock RPC agent: the **master
listener stays root-owned** and cannot be killed, signalled, or replaced by an
unprivileged `zeobuild` candidate — the specific "kill the real listener,
squat the port, present a fake identity" attack RULING-436 found against
`tart-guest-agent` does not apply to it. Combined with the pinned host key
(s3, row 1/4), a candidate cannot stand up an impostor server that the
controller's exact host-key check would accept.

## 5 — The residual gap this analysis surfaces, not yet closed

The same document states the **per-session** child — the one specific process
handling one authenticated connection — drops to the candidate's own uid.
That is also, by ordinary OpenSSH architecture, the process that holds the
negotiated transport keys, calls `wait()` on the executed command, and writes
the "exit-status" channel message back to the controller. **By the time it
reports the verdict, it is running at the SAME privilege as the candidate.**
This is a continuation of ground 4 in the SOW-08 rejection (verdict authored
by a reachable party), not a clean removal of it — the attack surface has
moved from "impersonate the network identity" (now closed, s4) to "tamper with
the live, same-uid session process before it reports truthfully" (open).

Checked whether OpenSSH's own privilege-separation sandboxing on macOS closes
this. Fetched
`https://raw.githubusercontent.com/openssh/openssh-portable/master/sandbox-darwin.c`:
it calls `sandbox_init(kSBXProfilePureComputation, SANDBOX_NAMED, &errmsg)`
alongside `setrlimit()` calls driving file size, open-file count, and process
count all to zero. By its placement in the privsep source (the pre-auth,
network-input-parsing stage — the highest-risk, still-unauthenticated code
path) and by the totality of what it denies (a "pure computation" profile
cannot even open a file or fork), this reads as the **pre-authentication**
child's hardening, not the **post-auth** session/exec process's. **This is an
inference from source structure, not a live capability test, and is reported
as unverified** — the decisive remaining question is empirical: does macOS's
default security posture (SIP, code-signing restrictions on `ptrace`/
`task_for_pid`) prevent one same-uid process from attaching to or inspecting
another's memory for the *specific, Apple-shipped* `sshd-session` binary? If
yes, the residual gap may be structurally closed by the platform itself,
independent of anything this stream builds. If no, a same-uid `zeobuild`
candidate could in principle attach to the live session-reporter process and
forge its exit-status message, which is the same defect RULING-433 s5.4 and
this SOW-08 rejection both target — just relocated, not removed.

**Net assessment:** SSH closes the identity/listener-impersonation attack that
broke the vsock RPC agent. It has **not** been shown to close the
same-privilege-verdict-authorship attack that broke both the RPC agent and the
two-phase design — that specific question now has a name (`ptrace`/
`task_for_pid` reachability against `sshd-session` post-auth) and a concrete
way to test it, but it is untested by this stream.

## 6 — Dependency and verification disclosure

- **No new package dependency.** OpenSSH client and server ship with the
  macOS base system already assumed by RULING-434's GUI-domain requirement;
  nothing here crosses the NEW-DEPENDENCY checkpoint (no name to vet, no
  registry, no slopsquatting exposure).
- **Not independently verified: whether this specific guest golden image has
  Remote Login/sshd present or enabled.** This stream has no guest access and
  is not claiming this fact — it is named as something Principal must confirm,
  exactly the discipline SOW-07 was corrected for skipping.
- **Not proposing any amendment to RULING-433, 434, or 436 yet.** This
  direction looks compatible with 433's custody model (the distinct `zeobuild`
  uid is preserved, not widened) and does not disturb 434's GUI-domain
  requirement (SSH authentication is a separate channel from the GUI login
  used to satisfy the launchd gate). Whether it can be certified compliant
  with 433 s5.4 specifically depends on closing s5's residual gap first — that
  is reported as owed, not assumed satisfied.

## 7 — What is explicitly not done this round

No `sshd` enabled anywhere, no key generated, no `authorized_keys` written, no
`known_hosts` pinned, no code changed in `internal/nativeci/**` or anywhere
else, no `go test`, no host mutation, no guest lifecycle command. The two
public fetches against `openssh-portable`'s own published source are the only
external reads this round, both cited by exact URL.

## 8 — Recommended next step, for ruling, not self-authorized

Either: (a) Principal empirically tests macOS's default `ptrace`/
`task_for_pid` posture against a live `sshd-session` process from a separate,
same-uid, unprivileged process on the actual guest image — this single test
settles whether s5's residual gap is real or theoretical; or (b) explore a
`ForceCommand`-style root-retained wrapper that performs the `setuid`/exec/
`wait()` itself and relays the verdict through a channel a same-uid process
cannot reach — which reintroduces new org-authored code and would need its
own trust-table and RULING-435 adversarial-forgery treatment, named here only
as a fallback, not proposed as the design.

## 9 — Restaufwand delta (items 22-27, cumulative from SOW-08's list)

22. Master's ruling on this SOW's s3-s5 SSH analysis.
23. Principal's empirical `ptrace`/`task_for_pid` test against `sshd-session`
    on the real guest image (s5, s8a).
24. Confirmation of Remote Login/sshd presence on the actual golden image
    (s6).
25. If the SSH direction proceeds: design and review of the phase-1 templated
    `authorized_keys` injection step, the pinned-host-key provisioning step,
    and the per-clone ephemeral-keypair lifecycle on the controller side —
    none of which are built yet.
26. RULING-435's standing requirement — adversarial denial and forgery tests —
    still owed for whichever channel is eventually accepted, SSH included.
27. Thread A (the CI publication adapter) is unaffected by this round and
    remains landed with its two previously named gaps (no baseRef param in
    the `Prepare` interface; `runNativeCI` not yet wired to
    `DiscoverCI`/`PublishCIReceipt`) still restaufwand.
