---
sow: runtime-native-design-review
n: 1
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: none
restaufwand: 11
done_when: "Master rules on this review's verdict (accept-with-conditions, as recommended below) on the SOW-10+SOW-11 composite design - grep ruling/ for a RULING citing this SOW, or a coordinator message with a verdict, is the stopping predicate"
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5, relaying Principal REQUEST msg_1fe12395-1ac9-4ecc-80ca-5f94b667cfb9 (corr_runtime-recovery-20260910), commissioning this independent design review before any provisioning; scope updated mid-session by a Master coordinator message directing review of the composite SOW-10 (design) + SOW-11 (mechanisms, commit c549971c) rather than SOW-10 alone"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 7277ca533c73ef50dba241037da6bc7d47869ad7
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
ledger:
  - claim: independent-review-not-a-sparring-verdict
    state: FINDING
    commit: none
    check: "none - an explicit identity statement, not a runnable check. This artifact is authored by the freshly-commissioned stream `runtime-native-design-review`, a fresh subagent seat with no prior stake in the reviewed design. Runtime Sparring (zeoruntime-sparring-g5) is retired and absent and is not credited with any part of this review. Per RULING-361 (`ruling/RULING-361-...md`, s\"resolve before spawn\"), this is not, and must never be read as, a real Sparring consult - it is an independent design review, named as such on its own face, both in this frontmatter's `sow:` id and in body s0 below."
    gate: "none - identity/attribution statement"
  - claim: obligation1-fd-disposition-sow11-mechanism-sound-but-descendant-barrier-regressed-from-existing-uid-scoped-precedent
    state: FINDING
    commit: none
    check: "grep -n 'BARRIER (RULING-433' internal/nativeci/runner.go -> confirms this SAME codebase's EXISTING mechanism (runner.go, guestPrivilegeGuard commentary) already terminates every build_user process by NUMERIC UID, not by process group, exactly per RULING-433 s5.2's literal text ('Kill all build-user processes'). SOW-11 s5's NEW descendant-lifetime mechanism for the zeoctl/runner design instead uses `killpg` (process-group scope only), which a classic double-fork+setsid() session-detach evades (the exact detachment shape RULING-435's own incident test tried to exercise). This is a real regression from this codebase's own proven pattern, not a new invention needing verification from scratch - see body s2 for the full FD-route sweep (inheritance/closefrom, path re-open, fd-passing, /dev/fd, descendant survival) Master's message asked to be tested against."
    gate: "none - code-reading finding grounded in exact file:line citations, cross-referenced against RULING-433 s5.2's binding text"
  - claim: obligation2-rpc-v2-runner-go-383-defect-is-fail-closed-today-but-a-naive-name-only-fix-would-flip-it-fail-open
    state: FINDING
    commit: none
    check: "grep -n 'org.zeroemployee.zeo-native-rpc-v1' internal/nativeci/runner.go -> line 383, confirms the cited defect is live at work_repo HEAD a7cdd036. Read in full context (runner.go:382-390): the check is `test -f \"$root_rpc_plist\" || exit 88` - a PRESENCE requirement, not an absence check. Because the named path (v1) never exists on a guest running v2, this check ALWAYS fires exit 88 today, which is FAIL-CLOSED (refuses every run) - but by accident, not by design: the check's ORIGINAL polarity (require the root RPC plist to be PRESENT) is the OPPOSITE of what RULING-436/SOW-11 s4 now require (require the RPC-v2 LISTENER to be ABSENT). SOW-11's own restaufwand items 41 (rename v1->v2) and 42 (add an absence-of-listener check) are listed as two SEPARATE, independently-landable items with no stated ordering constraint - landing 41 alone, without 42's polarity flip, converts an accidentally-safe defect into an ACTIVELY UNSAFE 'confirmed present, proceed' pass-through for exactly the vulnerability this whole review chain exists to close. See body s3."
    gate: "none - direct grep + full-context read of the cited lines, cross-referenced against SOW-11 s2/s4/s12 items 41-42's own text"
  - claim: obligation2-host-observable-absence-is-ambiguous-between-host-external-dial-and-guest-relayed-self-report
    state: RULING-REQUESTED
    commit: none
    check: "none - a design-text ambiguity, not a runnable check. SOW-11 s4 step 3 requires the RPC-v2 absence be verified 'host-observably' but does not state whether the observation is a HOST-INITIATED dial-and-expect-refusal against the guest's vsock CID/port from OUTSIDE the guest (sound, no guest-resident code in the observation path), or an IN-GUEST command whose textual report is merely relayed to and trusted by the host (which would be a guest self-attestation of a security fact about itself - precisely the RULING-433 s1 shape ('nothing inside the guest may attest the guest') this chain has already paid for four times per RULING-436 s4. This is this review's leading candidate for a seventh instance of the recurring shape, and it is UNRESOLVED by SOW-11's own text either way - see body s3."
  - claim: obligation3-seven-settling-tests-incomplete-missing-alternate-auth-path-and-permittunnel
    state: FINDING
    commit: none
    check: "none - completeness analysis of SOW-11 s6's 7 named tests, cross-checked against OpenSSH's authorized_keys/sshd_config option semantics. Two concrete omissions found: (a) none of the 7 tests verify zeoctl has NO alternate authentication path (a locked/disabled password, no second unrestricted authorized_keys line, no PAM/GSSAPI/host-based fallback) - `command=` is a per-KEY annotation, not an account-wide policy, so an unlocked password would bypass the entire restricted-key model regardless of how correctly the one restricted key is configured; (b) `PermitTunnel` (TUN/TAP device forwarding) is a SEPARATE SSH capability that OpenSSH's `restrict` authorized_keys keyword does NOT cover (restrict expands to no-agent-forwarding,no-port-forwarding,no-pty,no-user-rc,no-X11-forwarding only) and must be set independently via sshd_config/Match - named nowhere in SOW-11 s6's Match-block description or its 7 tests. Per Master's framing, an omitted path is the finding. See body s4."
    gate: "none - protocol/option-semantics analysis, HYPOTHESIS-flagged where it depends on the unconfirmed Apple sshd build; settling tests named in body s4"
  - claim: obligation4-privilege-drop-order-and-regression-check-sound-toctou-judgement-independently-reproduced
    state: FINDING
    commit: none
    check: "grep -n 'BytesDigest(b) != r.SourceDigest' internal/nativeci/runner.go -> line 94; grep -n 'execute(runCtx, p, r, b, limited)' internal/nativeci/runner.go confirms the SAME in-memory buffer `b` that was just digest-checked is the one passed to execute(), never re-read by path - independently reproducing SOW-11 s8's own claim that this existing check is sound, rather than accepting it on the SOW's word alone. SOW-11 s7's setgroups(0,NULL)->setgid->setuid ordering and its setuid(0)-must-fail regression check are correct and well-targeted; one open precision named in body s5 for the NEW candidate-artifact-path re-check: whether it verifies-then-uses an ALREADY-OPEN, already-verified file descriptor (TOCTOU-safe) or checks-by-path-then-execs-by-path (still a narrow substitution window) is not stated, and 'immediate' re-check is not the same guarantee as an fd-bound one."
    gate: "grep -n confirms both cited lines and the call-site reuse of the same buffer, at work_repo HEAD a7cdd036"
---

# SOW-1 — Independent design review: SOW-10 (design) + SOW-11 (mechanisms) composite, `runtime-native-worker`'s distinct-control-account custody proposal

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

## 0 — What this document is, stated on its own face

This is an **independent design review** by the freshly-commissioned stream
`runtime-native-design-review`, a fresh subagent seat with no prior stake in
the design under review. **This is NOT a Sparring verdict.** Runtime Sparring
(`zeoruntime-sparring-g5`) is retired and absent; per RULING-361's own
"resolve before spawn" doctrine (a Master or Sparring seat states plainly
whether a real, addressable instance answers before spawning a fresh
subagent and calling the result real), this stream does not, and could not,
stand in for Sparring, and this SOW makes no such claim anywhere in its
frontmatter, its filename, or its body. It is what its own `sow:` id says it
is: an independent design review, filed as such.

**Scope, as directed mid-session:** the coordinator's original brief named
SOW-10 as the design under review. A mid-session Master message updated
scope: **SOW-11 has landed (`org@c549971c`, verified an ancestor of this
review's own `last_head_sow_repo` via `git merge-base --is-ancestor`) and is
now the design of record; SOW-10 remains the shape, SOW-11 answers the four
obligations with mechanisms.** This review reads and grades **both**, as a
composite - SOW-10 for the structural design (distinct `zeoctl` account,
fixed sudo-invoked immutable root runner, fork+setuid+`wait()`), SOW-11 for
the mechanism-level answers to FD disposition, RPC-v2 elimination sequencing,
forced-command boundary testing, and fail-closed UID/GID/group drop.

**Stance, as chartered:** adversarial. Starting hypothesis: the design does
not hold until its bytes and its reasoning prove otherwise. Six instances of
one recurring shape have already been paid for in this chain - an
attestation controlled by, derived from, or reachable by the party it
describes. This review assumes a seventh is present in SOW-11 and looked for
it; **s3 below names the strongest candidate found, and it is currently
unresolved by SOW-11's own text.**

**Boundary honored:** no code written, no config, no account, no key, no
sudoers rule, no `sshd` enablement. No `go test`. No host runtime mutation.
No guest lifecycle command. No probe against the unresponsive proof VM. All
grounding below is either a read of committed source in `work_repo` at HEAD
`a7cdd036` (grep output quoted, file:line cited) or a read of public,
already-fetched-and-cited documentation (`docs/operator-gateway-v1.md`,
already-committed at `35b7d99f`, independently re-verified byte-identical to
the current working copy this session) - never a new external fetch of
mutable upstream branches, per this chain's own hard-won pinning discipline.

## 1 — Verdict

**ACCEPT-WITH-CONDITIONS.**

The structural core - a distinct, non-`zeobuild` control account (`zeoctl`)
whose SSH session never itself drops to candidate privilege, a single fixed
`NOPASSWD` sudo rule to one immutable root runner, a `fork()`+`setuid()`
child that alone runs the candidate while the root parent alone calls
`wait()` and authors the verdict - is a genuine, well-reasoned improvement
over SOW-08's rejected VM-lifecycle design and SOW-09's rejected same-uid SSH
design. It correctly answers the "who authors the verdict" defect that broke
both predecessors, and SOW-11 substantially strengthens it with concrete,
mostly-correct mechanisms (channel separation over prefix-parsing, the
correct `setgroups`->`setgid`->`setuid` ordering with a `setuid(0)`-must-fail
regression check, and an independently-reproduced-sound TOCTOU judgement on
the existing source-digest recheck).

**This review does not recommend REJECT**, because none of the findings
below attack the *structural* shape the way Master's five grounds attacked
SOW-08 - no finding here shows the design collapsing PASS/FAIL/UNKNOWN, and
no finding shows the verdict being authored by a reachable party (the core
defect this whole chain has been hunting). **It does not recommend plain
ACCEPT**, because obligation 2's precondition (the pre-existing
unauthenticated root RPC-v2 path eliminated before any candidate executes)
is not yet closed with the exactness Principal's own standard demands, and
because s3 below surfaces a live, currently-unresolved ambiguity that is
squarely the shape this program exists to catch.

**Conditions, all blocking, before this design may proceed past review
toward implementation-and-isolated-verification (detail in s2-s5):**

1. **Fix the sequencing hazard between SOW-11 restaufwand items 41 and 42**
   (s3) - the `v1`->`v2` name correction and the presence->absence polarity
   flip must land as ONE atomic change, never as two independently-timed
   patches, or the "fix" actively reopens the vulnerability it appears to
   close.
2. **State explicitly, and only accept the sound answer, for "host-observable
   absence"** (s3) - a host-external dial-and-expect-refusal, never an
   in-guest self-report relayed to the host.
3. **Scope the descendant-lifetime barrier by build-user UID, not by process
   group** (s2) - reuse this same codebase's own already-correct,
   RULING-433 s5.2-compliant mechanism rather than the weaker `killpg`
   SOW-11 s5 currently proposes.
4. **Add the two named missing settling tests** (s4) - an alternate-
   authentication-path closure test for `zeoctl`, and a `PermitTunnel no`
   confirmation plus test, to the seven SOW-11 s6 already names.
5. **Specify the new candidate-artifact-path recheck as fd-bound, not merely
   "immediate-by-path"** (s5).

None of these five require new dependencies, guest access beyond what
Principal already plans to grant for the named settling tests, or a
structural redesign - they are precision-and-completeness gaps in an
otherwise sound direction, which is why this is ACCEPT-WITH-CONDITIONS and
not REJECT. But per Principal's own standard, obligation 1's class of defect
is what can void a design outright, and condition 2 in particular
(host-observable absence) is not yet resolved either way by SOW-11's text -
Master's ruling should treat conditions 1-2 as harder gates than 3-5.

## 2 — Obligation 1: FD/stream disposition, tested against every named route

SOW-11 s5's answer is the strongest section of the composite: separate
channels (not prefixes), explicit `close()` before `exec` (not `FD_CLOEXEC`
alone, though that is also set), candidate stdout/stderr redirected to the
existing `blob.go:35` (`maxLogBytes`) log mechanism, reuse of
`docs/operator-gateway-v1.md:31`'s proven "stdout is protocol only" framing
and `internal/operator/protocol.go`'s length-prefixed frame format
(`MaxFrameBytes` at line 13, `ReadFrame`/`WriteFrame` at lines 96/109 -
verified present at those exact lines this session), a mechanical
UNKNOWN-mapping decision table implementing RULING-433 s5.4, and a
request/replay binding via the existing per-request digest check and
deterministic `vmName(r)` (`runner.go:217`, verified `"zeo-native-run-" +
r.ID[:16]`, matching SOW-11's citation exactly).

Per Master's explicit instruction, each named route was tested against this
design, not merely read for plausibility:

- **Inheritance.** Addressed for the *named* control-result fd(s) via
  explicit `close()`. **Not addressed:** whether every OTHER inherited fd is
  also closed, via an enumerate-and-close-unless-allowlisted discipline
  (`closefrom()`/`close_range()`, or an explicit fd-table walk) rather than
  closing only the fds the design remembered to name. A `sudo`/`sshd`
  process chain can carry other open fds (log handles, systemd/launchd-passed
  descriptors) that a "close the control fd(s)" instruction, read narrowly,
  would not reach. **Settling test:** open several decoy fds in the runner
  before `fork()`+`exec()`, then from inside the exec'd candidate enumerate
  `/dev/fd` and confirm only stdin/redirected-stdout/redirected-stderr are
  present - nothing else, regardless of how many other fds existed in the
  parent.
- **Re-open by path.** SOW-11 never states the transport medium of "the
  control-result fd" - if it is the runner's own inherited stdout tracing
  directly back to the SSH session's network socket (no filesystem or
  UNIX-socket path at any stage), this route does not apply, because a
  socket has no path to reopen. If any intermediate stage introduces a
  named pipe or a path-bound UNIX socket, this route becomes live.
  **Requirement, not yet stated:** confirm no stage in
  `sudo`->forced-command->runner introduces a path-addressable IPC object for
  the control-result data; if one exists, test independently whether
  `zeobuild` can `open()`/`connect()` it directly, bypassing the SSH session
  and everything upstream of it.
- **Passing via UNIX socket (SCM_RIGHTS fd-passing).** An exotic but real
  route: `sudo`'s and `sshd`'s own internal privilege-separation
  architectures use monitor/child IPC over UNIX sockets. Whether either
  binary's own internal IPC could be abused by a same-uid local process to
  receive a passed fd is a defect in `sudo`/`sshd` themselves, not this
  design, and is out of scope to design around directly - named here as
  swept and set aside, not as a finding against this design.
- **`/dev/fd`.** On Darwin, `/dev/fd/N` resolves only within the CALLING
  process's own fd table (unlike a `/proc`-based system where another
  process's fds could be enumerated) - this route reduces entirely to the
  inheritance case above and adds nothing beyond it. The inheritance
  settling test above should explicitly include probing `/dev/fd` from
  inside the candidate to make this equivalence empirically checked, not
  merely argued.
- **A descendant that outlives the candidate - the strongest finding in this
  section.** SOW-11 s5 reaps descendants via `killpg` on "the candidate's
  own process group," with a grace period then `SIGKILL`. **This is weaker
  than this SAME codebase's own already-implemented, currently-committed
  mechanism**, documented in `runner.go` immediately after the permission-
  layout comment: *"The BARRIER (RULING-433 s5.2) terminates every
  build_user process by NUMERIC UID before the outcome is ever written."*
  `killpg` is scoped to a process GROUP; a candidate that double-forks and
  calls `setsid()` (standard, unprivileged, and exactly the daemonization
  technique the RULING-435 incident's own deleted test
  (`TestGuestProcessBarrierKillsABackgroundedDetachedProcess`) existed to
  exercise) creates a NEW session and process group that `killpg` on the
  ORIGINAL pgid will not reach. This SOW proposes a weaker mechanism than
  the one already proven correct three sections earlier in the very file it
  extends, with no stated reason for the divergence. **Requirement:** scope
  the post-`wait()` reaping step by build-user UID (enumerate and terminate
  every process owned by `zeobuild`'s uid, mirroring the existing barrier),
  not merely by the candidate's own process group. **Settling test:**
  reproduce the RULING-435-incident *shape*, but scoped safely per that
  ruling's own s4 (inside a disposable, non-production guest, under the
  actual `zeobuild` production identity, never on the host) - a candidate
  script that double-forks and `setsid()`s a detached sleeper before its own
  immediate command exits; confirm the redesigned barrier still reaps it.
  `killpg` alone should FAIL this test; that failure is the proof the gap is
  real, not hypothetical.

**Net on obligation 1:** the channel-separation answer is sound and directly
responsive to Principal's standard ("do not make safety depend on parsing a
special-looking line from an untrusted shared stream"). The descendant-
lifetime mechanism is the one piece that regresses from a stronger, already-
proven pattern in the same file, and should be corrected before this
condition is considered closed.

## 3 — Obligation 2: RPC-v2 elimination - the runner.go:383 hazard, and the live ambiguity in "host-observable"

SOW-11 s3-s4 correctly separates network connectability, authentication and
process control as three distinct properties (a table, not a collapsed
"reachable" cell), and correctly concludes: RPC-v2 is connectable, is
unauthenticated, and therefore process control is moot - any local caller is
treated as authorized. This is a plainer, more defensible restatement of the
original RULING-436 finding, and it is the right method (three separate
questions, never blurred into one).

**Finding A - the `runner.go:383` defect's direction, and a hazard SOW-11
names but does not sequence.** Read in full context:

```
internal/nativeci/runner.go:378-390 (guestCustodyPreconditions):
root_rpc_plist="${ZEO_ROOT_RPC_PLIST:-/Library/LaunchDaemons/org.zeroemployee.zeo-native-rpc-v1.plist}"
...
test -f "$root_rpc_plist" || exit 88
```

This is a **presence** requirement (`test -f ... || exit 88` fires when the
file is ABSENT). Because the deployed plist is `v2`, not `v1`, this check
fires on every run today - **fail-closed, by accident.** It is not a
security control against RPC-v2 at all: at the time this check was written
(per SOW-07/SOW-08's own history), a present root RPC plist was the
EXPECTED, DESIRED topology (RULING-434 s4.2 moved the agent to a root
LaunchDaemon deliberately, so `tart exec` could run as root) - RULING-436
later found that same expected topology to be the vulnerability. **The
check's polarity has never been updated to match that finding.**

SOW-11 s12 lists this as two separate restaufwand items: #41 ("fix the
`zeo-native-rpc-v1` -> `v2` name defect") and #42 ("extend
`guestCustodyPreconditions` to verify absence of the RPC-v2 listener").
**These must not land independently.** A future engineer who completes #41
alone - the "easy," obviously-correct-looking fix - would change the check
to `test -f ".../org.zeroemployee.zeo-native-rpc-v2.plist" || exit 88`,
which now FINDS the file (it genuinely exists) and lets the run PROCEED,
believing the precondition passed. That converts an accidentally-safe
defect into an **actively unsafe "confirmed present, proceed"** pass-through
for exactly the channel this whole review chain exists to close - a fifth
instance of the "custody argued from a file-presence property instead of an
open listener's actual absence" shape (RULING-436 s4's own instance #4,
recurring). **Requirement: items 41 and 42 land as one atomic change** - the
corrected name AND the inverted polarity (require ABSENCE of a live
listener, not presence of a plist file) in the same commit, reviewed
together, never as a quick rename followed later by "and now the real
check."

**Finding B - "host-observable absence" is ambiguous, and this review's
leading candidate for a seventh instance of the recurring shape.** SOW-11 s4
step 3 requires the RPC-v2 absence be verified "host-observably" before any
candidate byte is placed. Two readings are both consistent with that word,
and they have opposite trust properties:

- **Sound reading:** the HOST, from OUTSIDE the guest, directly attempts a
  vsock connection to the guest's CID at port 8080 (mirroring exactly how
  Principal's own original RULING-436 probe and this stream's own upstream-
  source read both independently landed on port 8080) and expects connection
  refusal. No guest-resident code participates in the observation at all.
- **Unsound reading:** the host asks something INSIDE the guest (over the
  new SSH/`zeoctl` channel, once it exists, or any other in-guest command)
  to check and report back - which makes a security-relevant fact about the
  guest's own state **attested by the guest itself**, precisely the shape
  RULING-433 s1 names ("nothing inside the guest may attest the guest") and
  which RULING-436 s4 already catalogued as this corpus's fourth instance.

**SOW-11's text does not distinguish between these**, and the review found
no sentence in s4 or s12 that resolves it either way. Per the review's
charter to assume a seventh instance is present and find it: **this is the
strongest candidate found.** It is not yet a confirmed defect - SOW-11 may
well intend the sound reading - but the design cannot be graded as having
closed obligation 2 while this ambiguity stands, because the unsound
reading is a live, textually-permitted interpretation of the exact clause
Master's own message asked this review to interrogate ("check what
host-observable absence actually observes"). **Requirement: SOW-11's next
rev states explicitly that the absence check is host-external (a direct
dial from outside the guest), never a guest-relayed self-report, before this
condition is considered closed.**

**Finding C - a circularity question and a durability question, both
narrower than A/B but worth naming.** (i) How does step 2 ("disable/unload
the RPC-v2 root listener") itself reach the guest? If via the RPC-v2 channel
being eliminated, that channel must still legitimately answer during its own
shutdown - a narrow, likely-benign window since no candidate byte exists yet
per the sequence's own step 4 gate, but the SOW should state which channel
performs the elimination (RPC-v2 itself, the new SSH channel, or a
template-bake-time removal with zero per-clone window - the strongest
option, per RULING-433 s7's own "seal after identity" philosophy) rather
than leaving it to "Principal's provisioning act, not designed here." (ii)
`Plan.TimeoutSeconds` is bounded up to 7200 seconds (`model.go:234`'s
validation, confirmed: `p.TimeoutSeconds > 7200` is the rejection bound) -
a two-hour candidate-execution window with only a ONE-TIME, pre-execution
absence check and no restated re-verification leaves open whether a
`KeepAlive`-style launchd respawn mid-run would go undetected until the next
clone. Neither (i) nor (ii) blocks acceptance on its own; both should be
answered in the same rev that resolves Finding A and B.

## 4 — Obligation 3: forced-command boundary - the seven tests are sound but not complete

SOW-11 s6 is a genuine improvement over SOW-10's draft: adopting `restrict`
(the catch-all) over an enumerated option list, per
`docs/operator-gateway-v1.md:15-21`'s own prior art - and independently,
this review had reached the identical conclusion before SOW-11's text was
read, by the same route Master's brief pointed at: SOW-10's own enumerated
list (`no-port-forwarding,no-X11-forwarding,no-agent-forwarding,no-pty`) is
*already* missing `no-user-rc` relative to what `restrict` would cover -
demonstrating in one concrete instance exactly the risk
`operator-gateway-v1.md:21`'s own caveat names. SOW-11 correctly treats
Apple's `sshd` actually recognizing `restrict` as a live, untested question
(test 1, `sshd -t`) rather than assuming it - correct, given this stream's
own Apple-fork finding (SOW-10 s2) about not inferring platform behavior
from upstream `openssh-portable`.

**Per Master's explicit framing - assess completeness, not merely
soundness - two concrete omissions:**

1. **No test verifies `zeoctl` has NO alternate authentication path.** The
   entire model rests on "the ONLY way in is the one `command=`-restricted
   key." But `command=` is a per-KEY annotation in `authorized_keys`, not an
   account-wide policy - it says nothing about whether `zeoctl` ALSO has a
   usable password, a second, unrestricted `authorized_keys` line, or a
   PAM/GSSAPI/host-based fallback enabled for that `Match` block. `/usr/bin/
   false` as login shell governs what runs AFTER authentication succeeds; it
   does not, by itself, prevent a DIFFERENT authentication method from
   succeeding in the first place. An unlocked or blank password, or a
   forgotten second key, would bypass the entire restricted-key model
   regardless of how correctly the one intended key is configured. **This is
   the single most consequential omission from the seven tests** - per
   Master's own framing, an omitted path is the finding, not a listed one.
   **Settling test, addable to SOW-11's own list:** confirm the account's
   password hash is locked/disabled (`*`/`!` in the shadow-equivalent
   field), confirm `PasswordAuthentication no` and
   `KbdInteractiveAuthentication no` apply to the `Match User zeoctl` block
   (not merely the server default, which could differ per-Match), enumerate
   every line in `zeoctl`'s `authorized_keys` and confirm exactly one exists
   with the exact `command=` restriction, and confirm `StrictModes yes` is
   in effect (`sshd`'s own refusal to honor `authorized_keys` under loose
   directory/file permissions) so the DAC expectations in SOW-11 s10 item 1
   are actually enforced by `sshd` itself, not merely assumed from file
   ownership.
2. **`PermitTunnel` (TUN/TAP device forwarding) is not named anywhere.**
   `restrict`'s documented expansion is
   `no-agent-forwarding,no-port-forwarding,no-pty,no-user-rc,no-X11-
   forwarding` - it does not include an equivalent for tunnel-device
   forwarding, because `PermitTunnel` is a server-config-level
   (`sshd_config`/`Match`) setting, not a per-key `authorized_keys` option at
   all, and so `restrict` structurally cannot cover it. OpenSSH's own
   default for `PermitTunnel` is `no`, so this is very likely already safe
   by default rather than a live hole - but SOW-11's Match-block description
   does not name it explicitly, and none of the seven tests attempt
   `ssh -w` to confirm it is refused. **Settling test, addable:** attempt
   `ssh -w 0:0 zeoctl@guest` (or the platform equivalent) and confirm
   refusal; state `PermitTunnel no` explicitly in the `Match User zeoctl`
   block rather than relying on an inherited default that a later,
   unrelated `sshd_config` change could silently override.

No third omission was found with comparable confidence after checking the
seven against: `ssh -N`-only connections (reduces to the forwarding tests
already named), concurrent multi-channel requests on one connection
(reduces to the per-clone/single-use replay question SOW-11 s5 already
carries as open restaufwand, not duplicated here), and legacy `scp`
protocol invocation (reduces to test 2's forced-command-substitution
generality, since a forced command overrides whatever command string a
client sends regardless of the wire protocol used to send it).

## 5 — Obligation 4: UID/GID/group drop and substitution - the best-specified section, one precision still owed

SOW-11 s7's `setgroups(0, NULL)` -> `setgid` -> `setuid` ordering is exactly
the POSIX-correct sequence (supplementary groups and GID must be dropped
*while still root*, since dropping the UID first removes the privilege
needed to adjust the others afterward) - this is the right answer to
"dropping UID alone while leaving GID/groups in place is the classic quiet
setuid defect," precisely on point for what the obligation named. The
post-drop re-verification (re-read every `get*id()` value and compare
exactly) and the `setuid(0)`-must-fail regression check are a genuinely
excellent, precise addition - the regression check specifically targets the
well-known footgun where a real (not merely effective) UID is left at 0,
allowing later re-escalation, and this review has nothing to add against
that design beyond confirming it is the correct shape.

**One platform note, raised and set aside rather than pressed as a
finding:** a well-documented class of bug exists where, on Linux, per-thread
credential semantics in a multi-threaded runtime (Go's own scheduler
included - see Go's addition of `AllThreadsSyscall` specifically to address
it) can leave a raw `setuid()` call affecting only the calling OS thread,
not the whole process, if performed outside the narrow, audited
immediately-post-`fork()` window. This review considered whether SOW-11 s7
needed to name this. On reflection, this class of bug is **Linux-specific**
(per-task credentials); Darwin/XNU - the guest OS confirmed by this chain's
own recovered baseline as macOS 14.8.7 - uses a single PROCESS-wide
credential shared by all threads, so the bug's precondition does not appear
to apply here. Named rather than silently dropped, per this review's own
charter, and precisely because this chain has already paid three times
(SOW-08 through SOW-11's own s2) for importing an assumption from the wrong
platform or the wrong fork - the same discipline applied to itself.
**Settling test, low-cost, no guest access needed:** a one-line confirmation
against Apple's published XNU credential model (`proc_ucred` is process-
wide) that this equivalence holds, rather than leaving it assumed.

**Substitution/TOCTOU - the judgement independently reproduced, one
precision still owed on the new path.** SOW-11 s8 declines to call
`runner.go:93-94`'s existing controller-side digest recheck a gap. This
review did not accept that judgement on the SOW's word; it re-read the
cited lines and the code immediately around them. Confirmed: `b, err :=
readBlob(...)`, `if err != nil || BytesDigest(b) != r.SourceDigest {
return ... }` at lines 93-94, and the SAME variable `b` (not a re-open of
the path) is what is passed to `execute(runCtx, p, r, b, limited)` later in
the same function. This is genuinely TOCTOU-safe for what it covers - verify
the content, then use the SAME in-memory bytes, never re-read by path -
and SOW-11's decision to decline flagging it as a gap is **affirmed by
independent reproduction, not merely accepted.**

What is NOT yet specified with the same precision is the parallel
requirement SOW-11 s8 states for the NEW component this design adds: "the
runner performs its own immediate digest re-check of the candidate artifact
against the Request-bound digest right before `exec`." **"Immediate" is not
the same guarantee as the existing mechanism's actual safety property.** The
existing check is safe specifically because it checks-then-uses-the-SAME-
BYTES, never checks-by-path-then-execs-by-path. If the new runner's
recheck instead opens the candidate path, hashes it, closes it, and then
separately `exec`s the same path by name, a narrow substitution window still
exists between the two syscalls, however small - the "immediate" framing
describes TIMING, not the FD-BINDING that makes the existing mechanism
actually safe. **Requirement:** the new recheck should open the candidate
artifact once, verify its digest against that SAME open file descriptor, and
then `exec` (or the platform equivalent of `fexecve`, or a Go-idiomatic
equivalent that execs the already-open handle rather than a path string)
using that SAME descriptor - mirroring the existing mechanism's actual
safety property, not merely its adjective.

## 6 — HYPOTHESES carried from SOW-10/SOW-11, status re-assessed, none closed by this review

This review builds no new guest-access evidence; it re-grades what SOW-10/11
already named as HYPOTHESIS against source and reasoning available without
guest access. None of the following are resolved by this review - each still
needs the settling test named, all of them Principal's or requiring an
isolated worker, per this stream's own boundary:

1. **Exact guest `sshd`/OpenSSH build, digest, signing status.** Still
   UNKNOWN. SOW-11 s2's explicit refusal to infer it from the OS build
   number is correct and this review adds nothing beyond endorsing that
   refusal - inferring it would be a fourth instance of the exact citation
   error this stream corrected three times already (unpinned `main`, wrong
   repository entirely, now an inferred version from a build number).
   Settling test unchanged: Principal reads `sshd -V` (or equivalent) from
   the actual guest artifact.
2. **DAC cross-UID signal/`ptrace` enforcement between `zeoctl` and
   `zeobuild`.** SOW-11 s10 item 4 correctly keeps this open with a
   `kill -0` settling test. Worth one added precision: `kill -0` tests
   SIGNAL permission; SOW-09 s5's original decisive question was about
   `ptrace`/`task_for_pid` (MEMORY-inspection) permission, a materially
   different check on macOS. Because `zeoctl` and `zeobuild` are DIFFERENT
   UIDs in this design (unlike SOW-09's same-uid SSH-as-`zeobuild` shape,
   where the harder question actually mattered), ordinary cross-UID DAC -
   which blocks both signaling and `ptrace` for a non-root, non-owning UID
   on every mainstream POSIX kernel including Darwin, without depending on
   any macOS-specific SIP/code-signing hardening - should already suffice.
   This is a plausible reason `kill -0` is an adequate settling test here
   where it would NOT have been for SOW-09's design, but SOW-11 does not
   state this reasoning explicitly, and it should, so a later reader does
   not mistake "we kept using SOW-09's weaker test" for "we didn't notice
   the question changed."
3. **`chflags schg` under this virtualization stack.** SOW-11 s9's test
   (schg a test file, clean reboot, attempt `noschg` as root, expect
   refusal) is a sound, cheap, non-destructive settling test, unchanged by
   this review.
4. **The `authorized_keys`/sudoers-file DAC sub-claims (SOW-11 s10 items
   1-2).** Sound as stated, unchanged, still Principal's to run.
5. **Whether the runner enforces single-use-per-clone replay refusal, or
   merely assumes VM disposability (SOW-11 s5, s12 item 45).** Still
   undecided; this review adds no new information here.

## 7 — What this review explicitly did not do

No code was written or touched in `internal/nativeci/**`, `internal/rpc/**`,
`internal/operator/**`, or anywhere else. No `go test` was run. No host was
mutated. No guest lifecycle command was issued. No probe was attempted
against the unresponsive proof VM (RULING-435, `org@422d04f9`, read in full
before this review touched anything executable - its own scope-of-prohibition
clause is why every settling test named above is stated as Principal's or an
isolated worker's to run, never this stream's). The only writes this session
are this SOW file and its directory. The only external fetches were re-reads
of already-committed, already-cited in-repo source
(`docs/operator-gateway-v1.md`, confirmed byte-identical between its accepted
commit `35b7d99f` and the current working tree via `git show`+`diff`) and
`grep`/`sed` reads of `work_repo` source at its current HEAD - no new
WebFetch of any mutable upstream branch was performed, consistent with this
chain's own hard-won pinning discipline.

## 8 — Restaufwand (all Master's/Principal's or a later implementation rev's, none this stream's to close)

1. Master's ruling on this review's ACCEPT-WITH-CONDITIONS verdict and its
   five numbered conditions (s1).
2. Land SOW-11 restaufwand items 41+42 as ONE atomic, polarity-correct
   change (s3, Finding A) - not two independently-timed patches.
3. SOW-11's next rev states explicitly whether "host-observable absence" is
   host-external or guest-relayed (s3, Finding B) - the leading candidate
   seventh-instance question, currently unresolved either way.
4. Name which channel performs RPC-v2's own elimination, and whether
   absence needs re-verification across a (potentially 7200-second)
   candidate-execution window, not merely once before it starts (s3,
   Finding C).
5. Re-scope the descendant-lifetime reaping step by build-user UID, reusing
   this codebase's own existing RULING-433 s5.2-compliant mechanism, rather
   than the weaker `killpg` SOW-11 s5 currently proposes (s2).
6. Add the alternate-authentication-path closure test and the `PermitTunnel
   no` confirmation+test to SOW-11 s6's seven (s4).
7. Specify the new candidate-artifact-path recheck as fd-bound
   (verify-then-exec-the-same-open-handle), not merely "immediate" by
   timing (s5).
8. All HYPOTHESES in s6 above, each with its named settling test, all
   Principal's or an isolated worker's to run - none closed by this review.
9. RULING-435's standing adversarial-suite requirement, scoped to `sshd` and
   the `zeoctl` path, still owed before any acceptance (carried from
   SOW-11 s12 item 46, unchanged).
10. Whether this design needs any amendment to RULING-433, 434 or 436 -
    still unassessed, not proposed by this review either (carried from
    SOW-11 s12 item 47, unchanged).
11. Thread A (the CI publication adapter, SOW-06) remains unaffected by
    this entire review and stays landed with its own previously-named gaps,
    untouched here.
