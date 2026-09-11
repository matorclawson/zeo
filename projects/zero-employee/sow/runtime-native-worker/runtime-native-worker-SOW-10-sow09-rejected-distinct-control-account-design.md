---
sow: runtime-native-worker
n: 10
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-09-sow08-rejected-ssh-channel-bounded-analysis.md
restaufwand: 18
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 verdict, relaying Principal: SOW-09's SSH-under-zeobuild shape does not implement separate result custody (sixth instance of the same shape), and SOW-09 repeated the exact citation error it had just corrected (mutable upstream master branch cited as if pinned, and - found independently this round - the wrong repository entirely, since Apple ships its own OpenSSH fork, not openssh-portable). Directive: evaluate a distinct protected control account or privileged fixed-command controller where the trusted capturer never runs at the candidate's privilege at any point in the chain; do not propose a ptrace detector; downgrade prior citations to HYPOTHESIS with pin/method/evidentiary-weight stated for any external reference used again."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 1dc65c8e4c4d0a1ec8d62db6f96efad7c0900a73
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
done_when: "Master rules on the s3 distinct-control-account / fixed-command-controller design (accept, amend, reject, or name a seventh instance of the same shape in it) - grep ruling/ for a RULING citing this SOW, or a coordinator message with a verdict, is the stopping predicate"
ledger:
  - claim: sow09-ssh-under-zeobuild-design-rejected-and-voided
    state: VOIDED
    commit: 1dc65c8e4c4d0a1ec8d62db6f96efad7c0900a73
    check: "none - a Master/Principal verdict recorded verbatim in body s1. The defect: authenticating the TRANSPORT (who you connected to) proves nothing about who AUTHORED the bytes coming back; logging in as zeobuild means the process capturing the result runs at the candidate's own privilege, so the candidate can influence what that process reports. This is the same recurring shape met for the sixth time. Principal's line, quoted: 'SSH authenticates a channel; it does not make arbitrary output truthful.'"
    gate: "none - retraction record"
  - claim: sow09-citation-discipline-violation-self-corrected-and-compounded
    state: SELF-CORRECTION
    commit: none
    check: "SOW-09 cited https://raw.githubusercontent.com/openssh/openssh-portable/master/README.privsep and .../master/sandbox-darwin.c, calling master 'pinned-URL discipline' - master is a mutable branch, not a pin, the exact error corrected one round earlier over SOW-07's main-branch citation. Both prior citations are downgraded to HYPOTHESIS in body s2, not evidence. Independently found this round, not raised by Master or Principal: the citations were also the WRONG REPOSITORY - WebFetch against https://github.com/apple-oss-distributions/OpenSSH confirms Apple ships its own OpenSSH fork for macOS with named Apple-specific patches (EndpointSecurity integration, sshd-keygen-wrapper, sshd-fvunlock) not present in upstream openssh-portable, so even a correctly pinned upstream citation would describe different code than what the guest actually runs. gh api repos/apple-oss-distributions/OpenSSH/tags was attempted to find an exact version/macOS-build mapping and was refused by this seat's own remote-action fence (zeo: seatprofile.action_remote_refused) - an instrument refusal, not a finding about the guest, and named as such rather than silently dropped."
    gate: "none - self-correction record, not a runnable check"
  - claim: distinct-control-account-fixed-command-design-proposed
    state: RULING-REQUESTED
    commit: none
    check: "none - a design proposal (lifecycle ESCALATION), not a landed change. See body s3-s4. Proposes a dedicated non-login control account whose ONLY capability is a single NOPASSWD sudo rule invoking one fixed, immutable, root-owned runner binary; that runner forks, setuid-drops ONLY the forked child to zeobuild, execs the candidate, and the root parent calls wait() on it - the kernel-delivered exit status is captured, printed, and relayed back through the control account's still-unprivileged-but-never-zeobuild SSH session, so no process at the candidate's privilege ever authors or touches the verdict. No ptrace-based detector is proposed; the shape is intended to remove the problem structurally rather than detect it after the fact, per Master's explicit instruction."
---

# SOW-10 — SOW-09's SSH-under-zeobuild design rejected; citations downgraded to hypothesis; a distinct-control-account design proposed

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

**Supersedes** SOW-09 in this same chain (append-only; SOW-09's own bytes stand,
annotated by this correction, not deleted). Binds `operator-runtime-restoration`.
**Custody stays BLOCKED and unaccepted. Nothing is installed, enabled, or
keyed this round; no credential is moved; no wrapper is claimed trusted by
having been merely described. No lifecycle or process-attachment probe is
proposed against the unresponsive proof VM, or anywhere else.**

## 1 — Verdict on SOW-09, recorded

Master, relaying Principal, rejected the SSH-login-as-`zeobuild` shape:

> "SSH authenticates a channel; it does not make arbitrary output truthful."

If the SSH login is as `zeobuild`, the process capturing the result runs at
the candidate's own privilege, so the candidate can influence what that
process reports. Authenticating the transport proves who you connected to; it
proves nothing about who authored the bytes coming back. SOW-09 closed the
RPC-reachability hole (S4 of SOW-09) and reintroduced the custody hole one
layer up - the **sixth** instance of the same recurring shape in this ruling
chain. Master was explicit: do not make a same-UID `ptrace` probe the
mandatory next step - detecting tampering after the fact is strictly worse
than a structure in which same-UID custody does not exist in the first place;
a detector is what gets built when the shape cannot be fixed, and here it can.

## 2 — The citation error, corrected and found to be worse than flagged

SOW-09 cited `https://raw.githubusercontent.com/openssh/openssh-portable/master/README.privsep`
and `.../master/sandbox-darwin.c`, describing this as "pinned-URL discipline."
It was not - `master` is a mutable branch, the exact defect this stream
retracted a CLOSED verdict over one round earlier (SOW-07 citing `main`
instead of the pinned `cb39b12`). **Both citations are downgraded to
HYPOTHESIS as of this SOW; neither is treated as evidence about the guest's
actual behavior below.**

Checking further, independently of what Master/Principal raised: fetched
`https://github.com/apple-oss-distributions/OpenSSH` this round. It confirms
Apple ships **its own fork** of OpenSSH for macOS, with Apple-specific
patches named in the repository (EndpointSecurity integration, a
`sshd-keygen-wrapper`, `sshd-fvunlock`) that do not exist in upstream
`openssh-portable`. **This means the prior citations were not merely
unpinned - they were the wrong source tree entirely.** A correctly pinned
commit of `openssh-portable` would still not establish what Apple's shipped,
patched `sshd` actually does; only Apple's own distribution, at the exact tag
matching the guest's exact macOS build, would. Attempted
`gh api repos/apple-oss-distributions/OpenSSH/tags` to find that exact
tag-to-build mapping; this seat's own remote-action fence refused it
(`zeo: seatprofile.action_remote_refused`) - an instrument refusal, reported
as such, not silently dropped and not treated as evidence about the guest
either way.

**Standing rule adopted for this SOW and after:** any external reference
entering a design states (a) the exact pin/tag/commit, (b) how it was
obtained, and (c) precisely what it does and does not prove about the
deployed artifact. Where the deployed artifact is Apple's own fork and this
stream has no guest access and no verified Apple-tag-to-macOS-build mapping,
**every claim below about OpenSSH's internal behavior is stated as HYPOTHESIS,
not evidence**, pending Principal's confirmation of the guest's exact
`sshd -V` output and, ideally, the matching Apple OSS distribution tag.

## 3 — Proposed design: a distinct control account plus a fixed, privileged, immutable runner

The requirement, stated precisely: **the trusted capturer must never run at
the candidate's privilege at any point in the chain.** This design tries to
satisfy that structurally, combining both alternatives Master named rather
than choosing one:

1. **A distinct protected control account, `zeoctl`** - not `zeobuild`, not
   root, not admin, no interactive shell of its own (`/usr/bin/false` or
   equivalent as its login shell). The candidate has no legitimate path to
   this account. This is the only account the controller's SSH client ever
   authenticates as.
2. **`zeoctl`'s `authorized_keys` entry is fully restricted**: the
   controller's per-clone ephemeral public key (same ephemeral-per-clone
   lifecycle as prior rounds) is installed with
   `command="<fixed invocation>",no-port-forwarding,no-X11-forwarding,no-agent-forwarding,no-pty`
   - the account can run exactly one fixed command per connection and nothing
   else; no lateral movement, no arbitrary shell, ever.
3. **The fixed invocation is a single, fixed, non-parameterized-beyond-the-
   pinned-artifact `sudo` call to one immutable root-owned runner binary**:
   `zeoctl` has exactly one `NOPASSWD` sudoers line naming that one binary,
   nothing else. `zeoctl` itself never has general root access.
4. **The runner binary is the actual trusted capturer, and it runs as root
   only for the narrow duration of this call.** It: forks; the **child**
   `setuid`s to `zeobuild` and `exec`s the candidate under the same sanitized
   `env -i HOME=... PATH=...` boundary already established in
   `runner.go`; the **parent stays root** and calls `wait()` on the child -
   a kernel-delivered exit status, not a self-report - then prints a fixed,
   unambiguous result line to its own stdout and exits. It has no network
   access of its own, accepts no candidate-controlled arguments beyond the
   already-verified candidate artifact path, and is placed read-only,
   root:wheel-owned, on the golden image with no write path from either
   `zeoctl` or `zeobuild` - the "immutable runner" property Master named as
   still owed.
5. **The result travels back to the controller entirely inside `zeoctl`'s
   session** - the runner's stdout is `sudo`'s stdout is the forced command's
   stdout is the SSH channel data `zeoctl`'s (never `zeobuild`'s) session
   process relays over the already-authenticated channel. At no point does a
   process running at the candidate's privilege touch, author, or relay the
   verdict.

**No same-UID `ptrace` probe is proposed anywhere in this design or as a next
step.** The separation between `zeoctl` and `zeobuild` is intended to be
structural (two distinct, non-root UIDs; ordinary UNIX/macOS DAC forbids one
unprivileged UID from signaling or attaching to another's processes without
an explicit escalation neither account is granted) - a claim that itself
needs verification per s5, not a claim this SOW asks accepted on description
alone.

## 4 — Trust table, carried forward and updated

| Component | Reachable by candidate? | Replaceable by candidate? | Signalable by candidate? | Classification |
|---|---|---|---|---|
| Host `tart run` / Virtualization.framework | No | No | No | trusted-and-unreachable |
| Guest `sshd` master listener (root) | No (root-owned, DAC-enforced) | No | No | trusted-and-unreachable |
| `zeoctl` session process (post-auth, never drops to `zeobuild`) | No (distinct UID, DAC-enforced - **hypothesis pending s5**) | No | No (**hypothesis pending s5**) | trusted-and-unreachable, pending verification |
| Fixed root runner (the actual capturer) | No | No (immutable, read-only, root-owned) | No | trusted-and-unreachable |
| Candidate (forked child, `setuid` to `zeobuild`) | n/a (is the candidate) | n/a | n/a | untrusted-and-harmless - no elevated privilege, no path to signal `zeoctl` or root |

Every row is stated as one classification, never both, per standing
discipline. The one row marked pending verification is s5's open item, not
asserted as closed.

## 5 — What is explicitly NOT established here, and what closes it

This is a design candidate for review, **not** authorization to configure
SSH, **not** permission to move any credential, and **not** a claim that any
wrapper described above is already trusted merely for having been described.
Specifically outstanding, all HYPOTHESIS until Principal confirms against the
real guest:

- **Exact guest OS and OpenSSH build.** Principal's read of `sshd -V` (or
  equivalent) from the actual golden image, and, if obtainable, the matching
  tag in `apple-oss-distributions/OpenSSH` - not upstream `openssh-portable`
  at any ref.
- **UID-separation enforcement fact.** That macOS's default DAC posture
  actually forbids `zeobuild` from signaling or otherwise reaching a
  `zeoctl`-owned process - stated here as ordinary UNIX expectation, not
  verified against this specific system. This is a **structural** property to
  confirm, not a **detection** mechanism to build - consistent with Master's
  instruction not to substitute a same-UID probe for the fix.
- **Restricted authentication in practice.** That the `authorized_keys`
  `command=`/no-\* restrictions actually prevent any command other than the
  fixed invocation - a config-review item once (if ever) this proceeds to
  implementation, not built or tested this round.
- **Immutable runner.** The binary does not exist yet; its exact source, size,
  and review are unbuilt work, named as restaufwand, not claimed done.
- **Lifecycle.** Per-clone ephemeral key injection during phase-1 templated
  setup, single-use-per-connection invocation, and revocation after - carried
  from prior rounds' design, not re-litigated here, still unbuilt.
- **Adversarial proofs (RULING-435, standing).** Owed before any acceptance,
  for whichever channel is chosen. Proposed test *shapes* only, not run this
  round, not requested to run: (a) from a process running as `zeobuild`,
  attempt to signal/inspect a `zeoctl`-owned process, expect `EPERM`; (b)
  attempt to invoke the fixed sudo rule with any argument other than the
  pinned artifact path, expect rejection; (c) attempt to write to the runner
  binary as either `zeoctl` or `zeobuild`, expect permission denied. These are
  named as the tests this design would need to survive, not evidence that it
  already has.

## 6 — Dependency and verification disclosure

No new package dependency (OpenSSH and `sudo` already ship with the macOS
base system assumed by RULING-434). No config, key, account, or sudoers rule
has been created. The only external reads this round were two WebFetch calls
(the mutable-branch openssh-portable pages, now downgraded to HYPOTHESIS per
s2) and one WebFetch plus one refused `gh api` call against
`apple-oss-distributions/OpenSSH` - all cited by exact URL/command, with the
refusal reported rather than silently retried or worked around.

## 7 — Boundary honored this round

No `sshd` enabled, no key generated, no `authorized_keys` or sudoers entry
written, no runner binary written, no code changed in `internal/nativeci/**`
or anywhere else, no `go test`, no host mutation, no guest lifecycle command,
no process-attachment probe proposed or run. The proof VM remains untouched.

## 8 — Restaufwand delta (items 22-30, cumulative from SOW-09's list)

22. Master's ruling on this SOW's s3-s5 distinct-control-account design.
23. Principal's confirmation of the guest's exact `sshd`/OpenSSH build and,
    if obtainable, its matching Apple OSS distribution tag (s2, s5).
24. Principal's confirmation of the DAC cross-UID signaling/ptrace
    expectation in s5 - stated as a structural property to confirm, not a
    detector to build.
25. If this direction proceeds: design and review of the fixed root runner
    binary itself (new, security-critical, guest-resident code - its own
    trust-table and adversarial-test treatment, per RULING-435).
26. Design and review of the `zeoctl` account provisioning, its
    `authorized_keys` restrictions, and the sudoers NOPASSWD rule - config
    review, not built.
27. Per-clone ephemeral-key and single-use-invocation lifecycle on both
    controller and guest sides - unbuilt.
28. RULING-435's standing adversarial denial/forgery tests (s5's three named
    shapes) - owed before any acceptance, for whichever channel is chosen.
29. Whether this design needs any amendment to RULING-433, 434, or 436 is
    still unassessed pending s5's verifications - not proposed this round.
30. Thread A (the CI publication adapter) remains unaffected and landed, its
    two previously named gaps still restaufwand.
