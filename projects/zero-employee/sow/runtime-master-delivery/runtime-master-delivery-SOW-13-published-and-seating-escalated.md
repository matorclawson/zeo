---
sow: runtime-master-delivery
project: zero-employee
n: 13
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 12
status: HELD
lifecycle: ESCALATION
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: a8ff048ba8af36c6c277d8fca0c585acd69b1d4c
last_head_work_repo: 50d28c501cba6d462797796259ab9178c6908128
last_host: rodrivera
issue_first: true
requested_by: "Principal DECISION msg_e81cdd0d requesting publication clearance and msg_7790a475 correcting Master's seating disposition, under corr_runtime-recovery-20260910"
restaufwand: 6
done_when: "The publication clearance and its conditions are on the record, Master's registration-is-not-seating error is recorded, the process-census escalation is resolved by measurement, and the one blocker Master cannot dispose of is stated for Principal."
ledger:
  - claim: publication-cleared-and-succeeded
    state: SHIPPED
    commit: 50d28c501cba6d462797796259ab9178c6908128
    gate: "RULING-437 s2 checks 1-7 plus RULING-438 s1 check 8, verified condition by condition before clearance"
    check: "Full make verify v17 PASSED, request 6b5fce18, log SHA256 7e82b9e4 verified against accepted-35 receipt: Python 1274 pass 1 known skip, distribution wheel/sdist, installed entrypoint, registry, Go 31 packages format/vet/race. Published exact 50d28c5 to refs/heads/master/zeoruntime-repo2, receipt digest sha256:11df852c01a593ba665b988cefd727f5ab8963efd9307737486df567eeefc861. Pre-publication remote b9dc5788 VERIFIED ANCESTOR in a clean candidate - the one condition Master set. Publisher binary SHA256 8d6290cf reverified BYTE-IDENTICAL to the first publication, not rebuilt. NOT a trunk merge, NOT a live binary replacement, NOT seating or acceptance."
  - claim: master-called-registration-a-seating-disposition
    state: FINDING
    commit: self
    gate: "Principal DECISION msg_7790a475"
    check: "Master's 'final seating disposition' named zeo relay register commands only. A registry row does not start a Claude provider and does not prove a functional seat. Two register invocations would have produced two rows, zero working seats, and GREEN whoami/resolve output - because rows are exactly what those read. Presence handed over as behaviour, by the seat that required that distinction of every stream this session. Corrected: real provider startup, exact executable/profile/worktree/session binding, orientation packet, ResumeReceipt, native discovery and readiness FIRST; registration is step 6."
  - claim: process-census-escalation-resolved-by-measurement
    state: FINDING
    commit: self
    gate: "cross-reference of every --agent zeo-master PID against the operating-socket pane census"
    check: "The stream found 18 zeo-master and 17 zeo-sparring processes on one runtime-root and escalated rather than starting another write-capable process into a state it could not explain. Measured: 16 real masters and 15 real sparrings, EACH MAPPING 1:1 TO A DISTINCT PROJECT PANE - 3326 profrodorg, 6117 zeoorg, 9601 rasahq, 13695 rasacommunityresources, 48570 zeocore, 74017 ducktyper, 75618 sovereignagent, 77416 sovereignagentresources, 79456 zeoconnect, 81969 zeonewsroom, 84173 zeosite, 86257 zeoapp, 88179 zeocreator, 90347 profrod, 94037 profrodcommunityresources, 93826 zeoruntime-master which is Master itself. One pair per project across sixteen projects sharing one operating runtime-root. The ~12-minute window is a fleet boot. The 18/17 counts were grep -c matching its own shell."
  - claim: sparring-absence-corroborated-by-a-second-instrument
    state: FINDING
    commit: self
    gate: "two independent instruments agreeing"
    check: "There is NO zeoruntime-sparring pane. Every other project has a master/sparring pair; this project has only a master. First reported by the relay's own peer enumeration, now independently corroborated by the pane census. Two instruments agreeing is a stronger claim than either alone, and it is the clean-registration precondition - no prior instance to retire."
  - claim: seating-topology-fork-has-no-open-branch
    state: FINDING
    commit: a8ff048ba8af36c6c277d8fca0c585acd69b1d4c
    gate: "Principal instruction to disposition any managed-Go versus standalone-native fork BEFORE mutation"
    check: "Real provider startup requires either (A) the Go daemon's managed-launch mechanism - tmux pane options, seatprofile validation, owned by live accepted-35 PID 89190 - for which the stream has NO tool and NO documented interface; or (B) the standalone native runner, which IS the held native-custody component by name. Authorization to prepare and execute is real; the execution surface is empty. The stream investigated, found the fork, and stopped without guessing an invocation against a live daemon and without routing through a hold. ESCALATED to Principal, and RESOLVED SAME ROUND: Branch A EXISTS and is documented in accepted-35. git show 35b7d99:cmd/zeo/terminal.go routes terminal prepare-console, launch, console-status, provider-check and workspace allocation; docs/operator-console-launch-20260907.md documents terminal launch --runtime-root ROOT --spec FILE; docs/operator-seat-restoration-v3.md gives the prepare-console/workspace/profile sequence. The stream reported no documented interface because it did not find one, NOT because none exists - a recon gap, not an absent capability. No native-runner release was needed and the custody and signing holds remain untouched."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# SOW-13 — Published, and stopped at an empty execution surface

## 1 — What closed

`50d28c5` is published under RULING-437/438, checked condition by condition
before clearance rather than on assertion, with the ancestor verification Master
required as its one condition. The publisher binary was **byte-identical** to the
one that performed the first publication — a rebuilt publisher would have been an
unproven re-implementation wearing a proven name.

## 2 — What Master got wrong

**A registry row is not a seat.** Master's "final seating disposition" named
registration commands. Executed, they would have produced two rows, zero
functional seats, and **green `whoami`/`resolve` output** — because rows are what
those read. **Presence handed over as behaviour, by the seat that spent the
session requiring that distinction of everyone else.**

## 3 — What stopped, why stopping was right, and what it cost

The stream held rather than guess an invocation against a live daemon or route
through a named hold. **Holding was correct.** But the interface it reported
missing was present in accepted-35 all along, documented in two operator docs
and routed by `cmd/zeo/terminal.go`. **The escalation was right and its premise
was wrong** — a recon gap, not an absent capability, and the cheapest possible
version of that error since it cost one round-trip rather than a wrong act.

### The original framing, superseded

The stream was authorized to prepare **and execute** the restoration. It found
that both startup paths are closed — one has no interface it was given, the other
is a named hold — and **held.**

That is the correct outcome of "disposition any topology fork before mutation."
The alternatives were guessing an invocation against a live daemon holding
sixteen project seats, or routing through the native-custody hold. Both were
available; neither was taken.

## 4 — Discipline ledger

- **An escalation that turns out to be resolvable is still a correct
  escalation.** The stream could not see the pane census or the peer
  enumeration; from inside its task, 35 write-capable autonomous processes on one
  runtime-root was genuinely unexplained. **The fix is to give it the
  instrument, not to teach it to escalate less.**
- **The stream recorded the resolution as MASTER'S finding, cited, rather than
  as its own verification** — because it lacks the instrument to verify it. That
  attribution discipline is what makes a chain readable later: a claim carries
  the name of whoever could actually see it.
- **Authorization is not capability.** "Prepare and execute" was granted in good
  faith against an execution surface that turned out to be empty. A grant does
  not conjure an interface, and a stream that discovers this and stops has done
  the work correctly, not failed to deliver.
