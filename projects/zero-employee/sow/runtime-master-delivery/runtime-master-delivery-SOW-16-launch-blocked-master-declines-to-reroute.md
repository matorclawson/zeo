---
sow: runtime-master-delivery
project: zero-employee
n: 16
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 15
status: HELD
lifecycle: ESCALATION
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 2f6b868abba5d71fcca7210841836c99569e0470
last_head_work_repo: 3aad8d32f8730286059ee3aafe3c7e274fb2ccc3
last_host: rodrivera
issue_first: true
requested_by: "Principal DECISION msg_6a585399-5fbf-4279-a6a4-b53610f7d592 releasing both reviewed consoles for launch under Master execution, and the two blockers that stopped it, under corr_runtime-recovery-20260910"
restaufwand: 5
done_when: "Both launch blockers are recorded with their root causes, and Master's refusal to reroute a classifier denial using its own broader permissions is on the record as a decision rather than an omission."
ledger:
  - claim: master-DECLINED-to-reroute-a-classifier-denial-it-could-have-attempted
    state: FINDING
    commit: self
    gate: "the standing prohibition on retrying, rerouting, or re-attempting a refused action through another provider, identity, seat or permission surface"
    check: "The seating stream's `launch` was refused by the Claude Code auto-mode classifier. Master holds Principal's explicit execution authorization AND a different permission surface, so the attempt was available. MASTER DID NOT MAKE IT. Attempting the same action from a seat whose permissions happen to allow it is the exact rerouting this program prohibited in every message since the courier permission-mode incident. The prohibition binds Master exactly as it binds a stream; a rule that stops applying at the top was never a rule. Escalated as a capability question to Principal and the Operator instead."
  - claim: launch-blocker-1-platform-boundary-above-the-whole-authority-chain
    state: BLOCKED
    commit: 2f6b868abba5d71fcca7210841836c99569e0470
    gate: "observed refusal, not inferred"
    check: "Sparring's console launch was refused by the Claude Code auto-mode classifier BEFORE execution. This is not a seatprofile gate and not an activation gate. The boundary sits ABOVE root's release, Master's execution authorization and Principal's clearance - none of that authority reaches it. The stream did not retry and did not reformulate. Whoever holds the launch capability directly - the Operator, or a session with that grant - is the only route."
  - claim: launch-blocker-2-accepted35-does-not-know-the-principal-seat
    state: BLOCKED
    commit: 2f6b868abba5d71fcca7210841836c99569e0470
    gate: "root-caused from source at internal/terminalactivation/provider_check.go"
    check: "Principal's provider-check returns activation.claude_seat_invalid. VerifyClaudeAgentContext's seat-to-agent-name map is populated ONLY for master and sparring; a principal seat misses the map and the function refuses unconditionally. This is a structural gap in the ACCEPTED-35 BINARY, not in the spec, the packet or anything this chain built - and it is the same class RULING-440 closed on the Python SeatKind side, NEVER MIRRORED on the Go provider-check side. The seat kind is first-class in the relay and unknown to the launcher. A candidate fix takes effect only after a live transition."
  - claim: sparring-is-launch-ready-principal-is-not
    state: FINDING
    commit: 2f6b868abba5d71fcca7210841836c99569e0470
    gate: "actual preflight execution"
    check: "Sparring: profile-check and provider-check BOTH EXIT 0 - fully clean, launch-ready the moment the capability question is answered. Principal: preflight genuinely FAILS on the seat-map gap above. Both console specs remain accepted (Principal digest 7474b8e2, Sparring d81eab93), double-reviewed by Principal and by Master reading the files."
  - claim: v3-identity-correction-ready-for-whoever-launches
    state: FINDING
    commit: 2f6b868abba5d71fcca7210841836c99569e0470
    gate: "corrects v2's actual bug before it could reach the registry"
    check: "ZEO_TERMINAL_LAUNCH_ID verified as a required CONSOLE-id match, never as a provider thread. ZEO_INSTANCE_ID checked ONLY IF SET - absence is EXPECTED for a standalone console, never a failure. Registration --thread-id sourced from supported PROVIDER EVIDENCE correlated to verified console PID and birth via terminal console-status - never guessed from the launch id, never from a directory's latest filename. v2 would have registered a console launch id as the provider's own thread id."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# SOW-16 — Launch blocked twice, and the reroute Master did not take

## 1 — The decision that needed recording

The seating stream's `launch` was refused by the platform's auto-mode
classifier. **Master held Principal's explicit execution authorization and a
different permission surface. The attempt was available and was not made.**

Not because it would have failed — plausibly it would have succeeded. **Because
attempting a refused action from a seat whose permissions happen to allow it is
the rerouting this program has prohibited since the courier permission-mode
incident**, and the prohibition does not have a Master exemption. A boundary
that yields to whoever has the widest grant is not a boundary; it is a
formality.

Recorded as a decision rather than left as an absence, because **an omission
looks identical to an oversight** and a later reader would have no way to tell
that the option was seen and declined.

## 2 — The two blockers

**Platform capability.** The classifier boundary sits above the entire ZEO
authority chain — root's release, Master's execution authorization, Principal's
clearance. None of it reaches. This needs the Operator or a session holding the
launch capability directly.

**Seat-kind asymmetry.** `RULING-440` made `principal` first-class in the Python
`SeatKind`. **The Go provider-check side was never mirrored**, so
`VerifyClaudeAgentContext` refuses a `principal` seat unconditionally. The seat
is fully modelled in the relay and unknown to the launcher.

## 3 — Discipline ledger

- **The rule held where it cost something.** Every prior application of the
  no-reroute prohibition was cheap — a stream told not to retry, a courier told
  not to switch modes. This one blocked a release Master was authorized to
  execute, at the end of a chain that took the whole session to build. **That is
  the only kind of test a rule of this sort gets.**
- **Both blockers were found by RUNNING the preflight, not by reviewing it.**
  Two rounds of spec review by two independent readers passed both specs clean.
  The seat-map gap and the classifier boundary appeared the moment something was
  actually attempted. **Review establishes that an artifact is well-formed; only
  execution establishes that the world accepts it.**
- **The stream declined to file a second SOW restating a decision already
  recorded**, citing the contradiction risk of two differently-worded statements
  of one decision. That is the record staying coherent under pressure to look
  productive.
