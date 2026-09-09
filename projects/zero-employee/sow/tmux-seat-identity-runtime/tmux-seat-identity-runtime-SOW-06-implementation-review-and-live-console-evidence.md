---
sow: tmux-seat-identity-runtime
n: 6
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: Full SOW-01 restoration acceptance including authenticated activation,
  fault recovery and controlled cutover passes.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 and issue 602 external reviews
---

# Implementation review and live console evidence

Created 2026-09-07. Continues SOW-05. Status HELD on Claude authentication and
required code review. Full restoration is not accepted or complete.

## Exact review target

PR: https://github.com/rodriveracom/zero-employee/pull/85
Runtime head: 922038202681fb385758868f8804616762034e1e
Base: 9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7
Design discussion: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602

Both external comments 5570911400 and 5570959714 reviewed the design, not these
implementation bytes. Their approval is not code approval or production admission.
The Principal implemented the work alone under the Operator's explicit exception;
no second account is being presented as an independent reviewer.

## Problem and implemented behavior

The former terminal bridge conflated useful pane metadata with process adoption,
and a naive launch could choose the wrong workspace or inherit the wrong identity.
This increment exposes an OPERATOR_CONSOLE with authority NONE. It creates no
ActorEndpoint, binding, incarnation, production admission or accepted outcome.
It preserves the existing Principal and launches only new sessions on an explicit,
private runtime tmux socket. Occupied or unresolved targets are never reclaimed.

The coordinator durably reserves a target and filesystem-bound worktree before
creating a terminal. It records server/pane identity and the launcher's kernel PID,
UID, executable, parent and process birth. The child receives a random challenge
once through an authenticated Unix socket; nonce bytes never enter tmux argv,
pane_start_command, environment or journal. The store consumes redemption atomically.
Coordinator death before delivery loses the challenge and holds the intent rather
than minting another one. Provider execution requires an acknowledged receipt with
matching profile, spec, runtime revision and process identity.

Activation and observed provider execution are distinct states. Status can reconcile
an already activated process by its original birth and pinned provider image after
coordinator restart; status never executes a replacement. Credential evidence has
its own expiry. A closed client preserves execution; server loss reports unavailable.

Per-console git/gh entry points require a live activated provider ancestor. They
rebuild the credential environment and recheck the assigned branch, repository and
worktree filesystem identities, remote-routing digest, and pinned profile. Ordinary
commits can change HEAD. Git and gh network actions refresh API/SSH authentication
and repeat local checks before executing pinned tools. Global Git identity/location
overrides, arbitrary remotes, force push, author reuse without reset, hook bypass,
worktree/branch mutation and unsupported signing policy refuse. Existing hooks stay
in effect. This deliberately bounded tool surface is not full Master workflow parity.
Spec v2 adds remote-routing identity; old v1 specs require explicit replanning.

## Evidence actually obtained

- Full make verify passed for the final tree: 1156 Python tests and one documented
  existing skip, plus Go vet/race tests and the repository distribution checks.
  Log: terminal-canary-readiness-verify-01.log in the existing recovery folder.
- A clean binary built from exactly 9220382 passed TestLiveConsoleLaunchAndCoordinatorCrash
  separately with Master and Sparring profiles. Both used a disposable repository,
  a compiled non-agent console probe and an isolated tmux server. Log:
  terminal-console-live-9220382.log in that same recovery folder.
- The real canary verifies the startup environment, actual Git author identity and
  a commit through the generated tool entry point, identity-override refusal,
  tmux-confirmed client attachment and detach, terminal input, provider survival
  across coordinator SIGKILL/restart, repeat-launch identity preservation, and no
  respawn after losing the owned tmux server. The existing Principal pane's kernel
  identity was compared before and after both runs and remained unchanged.
- Package tests cover wrong peer/birth/nonce/profile/server, nonce replay, competing
  reservations, interrupted journal write/sync/link boundaries, strict RPC/spec
  decoding, changed checkout identity, late branch/remote/profile/auth-config drift,
  and command-line identity bypass attempts. Injected journal errors are not being
  claimed as real daemon kills at every external mutation boundary.
- One expanded canary run initially missed the startup marker on the current screen.
  A repeat passed without a runtime change, so the first failure did not establish
  a credential leak. The instrument now waits for explicit probe readiness and tmux
  attachment, and captures joined scrollback. The final exact-build runs above pass.

Implementation entry points:
- cmd/zeo/terminal_console.go and terminal_tool.go: child activation and guarded tools.
- internal/service/terminal.go and api.go: launch/status/challenge and kernel peers.
- internal/processidentity/: native process and Unix-peer observations.
- internal/terminalactivation/: durable reservation/redemption chain and private specs.
- internal/seatprofile/: pinned credential environment and workspace/action checks.
- internal/service/terminal_live_test.go: opt-in real host canary.

## Review request and limits

Please byte-review this exact head against the requirements in the two design
reviews. In particular, try to falsify challenge ownership/replay, crash ambiguity,
workspace substitution, credential routing, and the distinction between process,
authentication and organizational authority. Cite file/line and a reproducer for
findings. State which checks you ran and which host behavior you could not inspect.
A clean verdict here is an implementation verdict, not full restoration approval.

The private-filesystem and tool checks are a cooperative boundary. They do not
exclude a hostile same-UID writer, pin every development tool, or prevent direct
absolute-path tool invocation. Executable path/hash checks are not atomic immutable
resolution. No VERIFIED_ACTIVE authority claim is issued. If the full restoration
contract requires hostile same-UID isolation, this implementation does not satisfy
that requirement; a stronger credential/process custody mechanism is still needed.

Still unproved or unimplemented for full SOW-01: real SSH/HTTPS Git fetch/push and
provider-side attribution in an authorized nonproduction GitHub repository; review
permissions and provenance; actual coding-provider boot; actual launchd/desktop
credential context; every external crash transition; scoped rollback and reservation
release; full Master command/workspace parity; exclusive bridge cutover/retirement.
No production daemon, existing terminal or bridge hook was changed. No real Master
or Sparring was launched. The original cleanup/recovery remains preserved remotely.

## Authentication checkpoint and exact resumption

Installed Claude Code 2.1.231 reported loggedIn false, authMethod none, firstParty,
exit 1 from auth status in this execution context, with HOME /Users/rodbot and no
Claude/Anthropic environment variables. This is not a claim about credentials held
by an already-running process. The Operator was asked to run claude auth login
locally and reply done. No authentication retry has been attempted.

GitHub PR 85 separately reports REVIEW_REQUIRED. Do not impersonate another seat,
switch account to self-approve, or bypass branch protection. After the Operator's
login confirmation, recheck Claude auth once in the intended clean environment,
then continue the open canary/transport/recovery work above. Any real seat restoration
must preserve the existing Principal and remain explicit about console versus managed
authority. Do not turn this HELD record into a SHIPPED/full-parity claim merely because
the portable tests or the non-agent console canary passed.
