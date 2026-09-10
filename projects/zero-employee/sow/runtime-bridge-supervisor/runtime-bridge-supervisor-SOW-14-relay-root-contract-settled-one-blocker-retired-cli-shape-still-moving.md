---
sow: runtime-bridge-supervisor
rev: n
n: 14
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 13
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master (PID 93826): the relay-root contract is settled and behaviorally proven (trigger b), explicitly named as retiring one of this stream's two blockers, filed per Master's own instruction rather than withheld under the prior round's silence-unless-triggered cadence correction"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: b12f41865c20a510c19f69cc0e549ee2f3034835
last_head_work_repo: 9822bbad1a418fafb91368253d6aaccab42b7b4c
open_questions:
  - id: q12-zeo-relay-root-vs-relay-root-contract
    status: RESOLVED
    text: "RESOLVED. The settled contract, exact flag form, so a future reader does not reconstruct it from a message: --relay-root <governance/SOW corpus root> plus --managed-relay-root <canonical project relay ledger, e.g. .../projects/zeoruntime/relay>, with the bridge's own ambient ZEO_RELAY_ROOT stripping KEPT, unweakened. This plist stops depending on an ambient env var to reach the canonical ledger and instead names it explicitly, as a flag -- the root is passed, never inherited. Behaviorally proven, not merely agreed: on work_repo 746f8fe, after fixture permissions were corrected to 0700, the explicit ManagedRelayRoot contract passes -- the intended shared ledger alone receives the message, while the conflicting ambient root and the separate corpus both remain untouched. This is the exact property whose absence would have routed production into corpus/executions/relay, this session's opening defect, now demonstrated closed by execution."
  - id: q11-version-skew-3aad8d32-vs-current-head
    status: OPEN
    text: "Deepened again, not resolved. A fourth fact: harness v7 has behaviorally confirmed the ack CLI's own Latest-only regression as a SEPARATE required change from the received-attempt-token fix -- the Controller deliberately polls all historical injections, so the code must select the exact immutable matching fence in All, not Latest, in both Poll and the ack CLI (an eighth case: a valid older dispatched fence rejected after a second fence is minted but never dispatched). The receiver-result path is being ruled on now. This stream still does not have a gate-passed commit carrying a final, stable CLI shape to write ProgramArguments against."
ledger:
  - claim: relay-root-contract-settled-exact-flag-form-recorded
    state: FINDING
    commit: "none — records Master/Principal's own settled contract and its own behavioral proof against work_repo bytes this stream does not own, not a change this stream made"
    check: "none — Master's own account is the authority, accepted by Principal: the explicit --relay-root (corpus) plus --managed-relay-root (canonical ledger) configuration, with ambient ZEO_RELAY_ROOT stripping kept on the bridge's own side, unweakened. Neither locally-correct fix (this stream's plist depending on the env var; the bridge's own stripping of it) was reverted -- the ambiguity that made them collide was removed by naming the root explicitly instead. Proven on work_repo 746f8fe, after fixture permissions were corrected to 0700: the intended shared ledger alone receives the message; the conflicting ambient root and the separate corpus both remain untouched."
    gate: "none — a citation of Master/Principal's own behavioral CI result, not independently re-run by this stream"
  - claim: one-of-two-blockers-retired-real-state-change-not-corroboration
    state: FINDING
    commit: "none — a state-change acknowledgment, not a code change"
    check: "none — Master's own framing, kept intact: this stream was doubly held (target-source undetermined AND root precedence unnegotiated); the precedence half is now closed and this stream may write --managed-relay-root against it once the final CLI snapshot arrives. Filed per Master's own instruction, distinguishing this from the prior round's correctly-withheld corroboration-only updates -- a real retirement of a blocker is exactly the kind of change on this stream's side that the cadence correction (SOW-13's own follow-up) named as still worth a filing."
  - claim: cli-shape-still-moving-fourth-fact-latest-vs-all-fence-selection
    state: FINDING
    commit: "none — records Master's own relay of harness v7's independent result against work_repo bytes this stream does not own, not a change this stream made"
    check: "none — Master's own account: harness v7 behaviorally confirmed the ack CLI binds to Latest where the Controller's own deliberate polling of all historical injections requires selecting the exact immutable matching fence in All instead, in both Poll and the ack CLI -- a second required CLI change beyond the received-attempt token SOW-13 already recorded, an eighth failing case (a valid older dispatched fence rejected after a second, undispatched fence is minted). Named as the reason this stream still does not write ProgramArguments against the current HEAD, now the sole remaining blocker."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-14 — the relay-root contract is settled and proven; one blocker retired; the CLI shape is still moving

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 14`, supersedes `n: 13` ·
**DoD:** unchanged. Filed per Master's explicit instruction ("File this one") as trigger (b)
under the cadence correction this stream accepted last round — a real retirement of a
blocker, not corroboration of an unchanged status.

## 1 — The contract, in its exact flag form

**`--relay-root <governance/SOW corpus root>` plus `--managed-relay-root <canonical project
relay ledger>`, with the bridge's own ambient `ZEO_RELAY_ROOT` stripping KEPT, unweakened.**
This plist stops depending on an ambient environment variable to reach the canonical
ledger and instead names it explicitly, as a flag — **the root is passed, never inherited.**
Neither side's locally-correct fix was reverted: the bridge continues to strip ambient
`ZEO_RELAY_ROOT` exactly as it already did; this stream's eventual plist will name the
canonical ledger directly rather than relying on that stripped variable surviving to reach
it. The ambiguity that made the two collide is removed, not resolved by picking a winner.

**Behaviorally proven, not merely agreed.** On `work_repo 746f8fe`, after fixture
permissions were corrected to `0700`, the explicit `ManagedRelayRoot` contract **passes**:
the intended shared ledger alone receives the message, while the conflicting ambient root
and the separate corpus both remain untouched. This is the exact property whose absence
would have routed production writes into `<corpus>/executions/relay` — this whole
engagement's opening defect — now demonstrated closed by execution rather than by reading.

## 2 — A real state change: one of two blockers retired

This stream has been doubly held since `SOW-11`: **target-source undetermined** and
**root precedence unnegotiated**. The precedence half is now closed. This stream may write
`--managed-relay-root` against the settled contract **once the final CLI snapshot arrives**
— not before, and not by pre-authoring a plist against a contract whose surrounding CLI
shape is still in motion.

## 3 — The remaining blocker, sharpened a fourth time

Harness v7 has behaviorally confirmed a **second, separate required CLI change**: the
acknowledgement command's own `Latest` binding is wrong where the Controller's deliberate
polling of *all* historical injections requires selecting the exact immutable matching
fence in `All` instead — in both `Poll` and the ack CLI. An eighth failing case: a valid
older dispatched fence rejected after a second, undispatched fence is minted. This stands
beside `SOW-13`'s received-attempt-token fact as a distinct defect, not a restatement of it.
The receiver-result path is being ruled on now. **This stream still has no gate-passed
commit carrying a final, stable CLI shape to write `ProgramArguments` against** — the sole
remaining reason to stay held.

## 4 — Resume pointer

Stay `HELD`, per Master's explicit confirmation that a settled contract is not itself a
green light. Resume filing only on the terms `SOW-13` already recorded: Master's sequencing
signal (a gate-passed commit with the final CLI shape), a further real change on this
stream's own side, or this stream finding something wrong with its own prior work. When the
sequencing signal arrives, the concrete next act is authoring a new plist version adding
`--managed-relay-root` per §1's settled form and completing `ProgramArguments` against
whatever flag set that gate-passed commit actually carries — not before. Execution surface
unchanged: authoring, static checks, filing. No push without a receipt, verified by
content-addressed comparison against this stream's own commit hash, every time.
