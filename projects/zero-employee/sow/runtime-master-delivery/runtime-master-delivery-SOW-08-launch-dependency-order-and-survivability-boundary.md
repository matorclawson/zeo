---
sow: runtime-master-delivery
project: zero-employee
n: 8
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 7
status: HANDOVER
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodrivera
last_head_sow_repo: 761d62ef
last_head_work_repo: 60af52e50dcc45a3843cfa6cb67f6c2af3608674
issue_first: true
requested_by: "Principal EVIDENCE msg_61a2c161-06bd-4bef-9a07-b311d7bbdb75 under corr_runtime-recovery-20260910, which asked Master for a concrete launch dependency order for the actual standby Claude Principal and restored Sparring once rehearsal and authority obligations pass, noting that definitions alone do not meet the operator goal"
restaufwand: 10
done_when: "A reader can tell exactly which gates must pass before a standby Principal is seated and Sparring restored, in what order, and which greens do NOT license the next step."
ledger:
  - claim: launch-dependency-order-is-strict-not-advisory
    state: FINDING
    commit: self
    gate: "each step is a precondition for the next; a green at step N licenses only step N+1"
    check: "1 authority obligations closed (RULING-440 s1 + Amendment 1 A-D). 2 replacement rehearsal green with survivor guard intact. 3 standby Claude Principal seated at write_authority none, addressable, issuing nothing. 4 Sparring restored at write_authority ruling-only. 5 bridge non-deciding canary after its candidate passes an isolated gate, submitted by Master not the stream. 6 deciding handoff, explicit and reviewed, never implied. Steps 3 and 4 are the operator goal; steps 1 and 2 are load-bearing and NOT yet met."
  - claim: raw-console-fleet-proof-does-NOT-close-the-survivability-item
    state: FINDING
    commit: self
    gate: "independent review HOLD recorded at org@8eadeb46, carried in SOW-05"
    check: "The queued fleet proof exercises FOUR fleet consoles in a container with an unrelated preserved pane on a SEPARATE DISPOSABLE SOCKET, and is explicitly raw-console old-to-new survival, NOT project replacement. The open item is whether a full daemon restart survives for 30+ OTHER LIVE PANES on the real socket. A decoy pane cannot be distinguished from a real pane by the mechanism under test, which is exactly why the independent review HOLD was recorded. A green here is real evidence about the coordinator restart path and is NOT license for a live transition."
  - claim: claude-to-claude-transport-already-exists-and-codex-does-not
    state: FINDING
    commit: 761d62ef
    gate: "read-only ListAgents from this seat, plus primary docs at code.claude.com/docs/en/cross-session-messaging"
    check: "ListAgents enumerated 32 peer sessions, all interactive and idle, each with a tmux pane address. Claude Code >=2.1.224 supports ListAgents/SendMessage across same-machine sessions and starts a receiver turn when idle; Master runs 2.1.231. NO Codex session appeared - the live root Principal provider PID 24803 is absent - so Codex interoperability is NOT established and the bound-terminal tmux adapter remains necessary for that peer. Crash persistence is established for NEITHER transport. Channels is preview/opt-in and must not be assumed available."
  - claim: master-over-applied-its-own-ruling-and-corrected-it
    state: FINDING
    commit: 761d62ef
    gate: "RULING-440 Amendment 2"
    check: "Master relayed RULING-440 s1 to the bridge stream as forbidding dispatch and ack spanning two writes. s1 governs LOCAL state; an external effect cannot join a filesystem atomic replace. Amendment 2 states the scope, names the correct pattern (persist intent before the effect, preserve ambiguity without blind resend, reconcile against a receiver-bound acknowledgement), keeps sent/observed/consumed/incorporated distinct, and records that exactly-once delivery cannot be inferred from one local record."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

# SOW-08 — Launch dependency order, and the green that will be over-read

## 1 — The order

Strict. Each step is a precondition for the next, and **a green at step N
licenses step N+1 and nothing further.**

1. **Authority obligations closed.** RULING-440 §1 plus Amendment 1's A–D: one
   canonical record; **every decision consumer reading through it**; existing
   rows, markers and intents explicitly migrated or explicitly refused; one
   commit encoding `ever-bootstrapped` **and** current owner; a named crash-vs-
   power-loss durability boundary. **Nothing seats before this**, because
   seating a standby against split authority is precisely how a second decider
   appears.
2. **Replacement rehearsal green**, survivor guard intact and unweakened. This
   is what establishes that replacing one seat does not take out its neighbour —
   the precondition for touching any live seat at all.
3. **Standby Claude Principal seated at `write_authority: none`** — addressable
   by explicit instance, able to receive transport canaries and file a readiness
   receipt, **issuing nothing.** Root remains sole decider.
4. **Sparring restored at `write_authority: ruling-only`** — which remains a
   valid role policy and must not auto-render unready for not being
   workspace-write.
5. **Bridge non-deciding canary**, only after its candidate passes an isolated
   gate. Submitted by **Master**, not by the stream.
6. **Deciding handoff** — explicit, reviewed, last. **Never implied by any
   preceding step.**

**Steps 3 and 4 are the operator's actual goal.** Steps 1 and 2 are load-bearing
and are not yet met.

## 2 — The green that will be over-read

The queued fleet proof is good work and it is **not** the survivability proof
the live transition is waiting on. It exercises **four** fleet consoles in a
container, with an unrelated preserved pane on a **separate disposable socket**,
and is explicitly **raw-console old-to-new survival, not project replacement.**

The open question — recorded since SOW-05 and carrying an independent-review
HOLD — is whether a full daemon restart survives **for 30+ other live panes on
the real socket.** A decoy pane **cannot be distinguished from a real pane by
the mechanism under test**, which is the whole reason that HOLD exists.

So: **a green there is genuine evidence about the coordinator restart path, and
it is not license for a live transition.** Recorded now, before the result
arrives, so the boundary is not drawn after seeing a number.

## 3 — Discipline ledger

- **Bounding a claim is cheapest before the result exists.** Written afterwards,
  the same sentence reads as an excuse for an inconvenient green. This entry is
  dated ahead of the run on purpose.
- **Master over-applied its own ruling within an hour of filing it.** RULING-440
  §1 governs local state; it was relayed to the bridge as though it governed an
  external effect, which would have demanded something unbuildable. Amendment 2
  fixes the scope. **A rule stated at one layer will be applied at every layer
  unless its scope is written into it** — and the author is the least likely
  reader to notice, having never needed the boundary in order to understand it.
- **The transport the bridge was hand-building already ships.** A read-only
  `ListAgents` enumerated 32 idle peers with pane addresses. The stream was not
  wrong to build the tmux adapter — it is still required for Codex, which does
  not appear in that enumeration — but half the work was already available and
  nobody checked until Principal read the docs. **Ask what the platform already
  does before building the platform.**
