---
sow: runtime-principal-definition
n: 20
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-19-cleared-by-master-held-for-roots-launch-decision.md
requested_by: "Master zeoruntime-master-g5: root released both specs for actual accepted-35 launch after preflight, under Master execution (you execute, I gate), with an identity correction required to packet step 4 before registration (ZEO_TERMINAL_LAUNCH_ID is the console id, not the provider thread id; ZEO_INSTANCE_ID absence is expected for a standalone console) and an instruction to run the existing profile/provider/workspace preflight first, stopping and reporting rather than proceeding on a partial pass"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: a7ed76c4
last_head_work_repo: 50d28c501cba6d462797796259ab9178c6908128
issue_first: true
ledger:
  - claim: preflight-run-sparring-clean-principal-genuinely-blocked-by-accepted-35-itself
    state: FINDING
    commit: none
    check: "zeo-35b7d99 terminal profile-check (principal, sparring): both exit 0, api/ssh AUTHENTICATED, authorship GIT_IDENT_VERIFIED, authority NONE. zeo-35b7d99 terminal provider-check --spec zeoruntime-sparring-g6.spec: exit 0, {authentication: OBSERVED_UNSPECIFIED_LOGIN, launch: UNVERIFIED, authority: NONE}. zeo-35b7d99 terminal provider-check --spec zeoruntime-principal-g1.spec: exit 1, activation.claude_seat_invalid. Root-caused by direct read, internal/terminalactivation/provider_check.go, VerifyClaudeAgentContext: the seat-to-agent-name lookup map is populated only for keys master and sparring; a seat value of principal misses the map, the lookup returns the empty string, and the function returns activation.claude_seat_invalid unconditionally -- this map has never been extended to include principal, on the accepted-35 binary currently running. This is not a defect in the spec, the packet, or this stream's execution -- it is a structural gap in the accepted binary itself, mirroring (on the Go/provider-check side) the exact SeatKind gap RULING-440 already closed on the Python relay side."
    gate: "n/a -- read-only preflight commands, no mutation, no test of candidate code; genuine tool output"
  - claim: launch-itself-is-outside-this-streams-tool-permission-not-a-zeo-doctrine-gate
    state: BLOCKED
    commit: none
    check: "zeo-35b7d99 terminal launch --runtime-root ... --spec zeoruntime-sparring-g6.spec (the one seat with fully clean preflight) -> refused BEFORE execution by the Claude Code harness's own auto-mode classifier: 'Permission for this action was denied by the Claude Code auto mode classifier... STOP and explain... let the user decide.' This is a platform tool-permission boundary, not a ZEO seatprofile/doctrine gate, and sits ABOVE Master/Principal/root's authorization -- none of that authority reaches this layer. Not routed around: no alternate invocation attempted, no retry, no reformulation."
    gate: "n/a -- BLOCKED at the tool-permission layer; requires the operator to grant this specific capability or run the command themselves"
  - claim: v3-identity-correction-drafted-for-whoever-does-execute-launch
    state: FINDING
    commit: none
    check: "none -- a packet correction, not a runnable check. Drafted in the body: ZEO_TERMINAL_LAUNCH_ID verified as a REQUIRED match against the console id; ZEO_INSTANCE_ID equality checked ONLY if actually set (absence expected for a standalone console, never a failure); the registration --thread-id now sourced from supported provider evidence correlated to the verified console PID and birth (via terminal console-status), never guessed from the launch id or a directory's latest filename."
    gate: "n/a"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-20 — preflight run, one structural accepted-35 gap found, launch itself outside this stream's tool permission

## Preflight results, both seats

**Sparring: clean.** `profile-check` and `provider-check` both exit 0 --
`authentication: OBSERVED_UNSPECIFIED_LOGIN`, `authority: NONE`. Nothing in Sparring's
own preflight blocks its console from launching (its REGISTRATION remains separately
HELD on the already-filed `project.relay_foreign_instance` disposition, SOW-16 -- a
different, already-disclosed matter, unaffected by this preflight run).

**Principal: genuinely blocked, and not by anything in this chain's own work.**
`provider-check` fails: `activation.claude_seat_invalid`. Root-caused by direct read,
`internal/terminalactivation/provider_check.go`, `VerifyClaudeAgentContext`:

```go
want := map[string]string{"master": "zeo-master", "sparring": "zeo-sparring"}[profile.Profile.Seat]
if want == "" {
    return errors.New("activation.claude_seat_invalid")
}
```

**This map has never been extended to include `principal`, on the accepted-35 binary
currently running.** It is not a defect in the console spec, the boot packet, or this
stream's execution -- every value in the spec (`profile_file`, `arguments: ["--agent",
"zeo-principal"]`) is correct; the CHECK ITSELF cannot recognize `principal` as a valid
seat for this purpose at all, unconditionally, for any spec, on this binary. This
mirrors, precisely, the `SeatKind` gap RULING-440 already closed on the Python relay
side (`src/zero_employee/schemas/relay.py`) -- except this is the SAME class of gap,
unclosed, on the Go/provider-check side. Per instruction ("if preflight fails, stop and
report -- do not proceed on a partial pass"): **Principal's launch was not attempted.**

## `launch` is outside this stream's tool permission -- a harder boundary than any ZEO gate

Sparring's preflight was fully clean, so its console launch was attempted:
```
zeo-35b7d99 terminal launch --runtime-root /Users/rodbot/.local/share/zeo/runtime-operating-20260909   --spec .../terminal-activation/zeoruntime-sparring-g6.spec
```
**Refused before execution, by the Claude Code harness's own auto-mode classifier** --
not a `zeo:`-prefixed internal error, not a seatprofile refusal, a platform-level tool
permission denial: *"Permission for this action was denied by the Claude Code auto mode
classifier... STOP and explain to the user what you were trying to do and why you need
this permission. Let the user decide how to proceed."*

**This sits above the ZEO doctrine layer entirely.** Root's release, Master's execution
authorization, Principal's clearance -- none of that reaches this boundary, because it is
not a ZEO seatprofile or activation gate at all; it is the underlying agent platform's own
safety classifier, refusing the literal act of starting a new process, independent of
what any seat inside this org's own authority chain has cleared. Not routed around: no
alternate invocation attempted, no retry, no reformulation, per the standing "an actual
tool denial is captured and escalated, never reformulated" discipline. **This stream
cannot execute `launch` for either seat.** Whoever holds that specific tool permission
(the operator, directly, or a session with a different permission grant) is the one who
can run it -- naming this precisely rather than implying the block was closer to resolved
than it is.

## v3 identity correction, drafted for whoever does execute launch

Master's correction to packet v2's session-identity step, folded in for when this is
actually run:

- `$ZEO_TERMINAL_LAUNCH_ID` identifies the MANAGED CONSOLE, never the Claude provider's
  own session/thread. Required to equal `zeoruntime-principal-g1` (or
  `zeoruntime-sparring-g6`) -- a hard stop on mismatch.
- `$ZEO_INSTANCE_ID` is populated only for configured project-console membership.
  **These standalone consoles may legitimately have it ABSENT.** Check equality ONLY IF
  it is actually set; absence is expected, never a failure.
- `ZEO_RELAY_ROOT` bound explicitly, as already specified (unchanged from v2).
- The registration `--thread-id` is sourced from **supported provider evidence,
  correlated to the verified console PID and birth** -- query
  `terminal console-status --runtime-root <root> --id <console id>` for the running
  console's verified PID/birth, then obtain the Claude provider's own reported
  session/thread identity through whatever supported introspection the provider itself
  exposes at that PID, correlating the two before trusting either. **Never** guessed from
  the launch id, and **never** guessed from a directory's most-recently-modified
  filename. This corrects v2's actual bug: v2 used the confirmed launch id as the
  registration thread-id, which is exactly the plausible-looking-but-wrong value Master
  named.

This correction touches ONLY the session-identity step -- v2's role and authority
safeguards (write_authority stays `none`, `propose`-only grant, no implicit
bootstrap/promotion, registration gated behind explicit clearance) are unchanged and
still apply.

## What remains, explicitly

`launch` has not run for either seat -- Principal blocked by a genuine accepted-35 gap
(not this chain's to fix; it is Go source in `internal/terminalactivation`, outside this
stream's Python/relay scope, named here for whoever owns that package), Sparring blocked
by this stream's own tool permission, not by anything in the ZEO chain. Both
registrations remain paused as instructed, independent of the above. `93826`, `24803`,
the fleet, and the retired `dryrun-principal` row untouched throughout -- nothing was
started, additive or otherwise.

## Location and commit record

No code, role-text, or allocation change this revision. Two real preflight runs (one
clean, one genuinely failed) and one genuine tool-permission refusal, all reported as
observed. Local commit only, nothing pushed, per RULING-437.
