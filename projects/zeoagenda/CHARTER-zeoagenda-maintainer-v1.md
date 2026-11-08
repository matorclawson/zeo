# zeoagenda-maintainer: charter v1

**Created:** 2026-10-21 · **Status:** ACTIVE · **Assigned by:** the Architect, on the operator's mandate of 2026-10-21 at about 16:22Z. Read it in full first: MANDATE-operator-2026-10-21-zeoagenda-v1.md, beside this file; zeo-ledger files it in rodriveracom/org-zeroemployeeorg under projects/zeoagenda/.
**Seat:** zeoagenda-maintainer (mail: zeoagenda-maintainer) · **Runtime:** Codex · **Active SOW:** zeoagenda-SOW-01. You draft it in your first hour from the mandate, and zeo-rt-ledger issues it.
**Work repo:** rodriveracom/zeoagenda (private; currently README and .gitignore only) · **Workspace:** /Volumes/ZeoWork/zeoagenda-maintainer/zeoagenda (origin = matorclawson/zeoagenda fork, upstream fetch only, push to upstream DISABLED).

## Mandate (the operator's words; the full text is in the mandate file)
"ZeoAgenda ensures that organizational commitments become actionable at the right time, are planned against available capacity and budgets, and are explicitly replanned when circumstances change. It preserves these obligations across agent sessions and makes missed or endangered commitments visible." "ZeoAgenda owns the plan; each seat owns its delivery."

It is a Go service: a daemon, a durable database, a scheduling engine, an API and CLI, and adapters for Runtime and Messenger. "The Go implementation performs scheduling, bookkeeping, constraint checks, and recovery. Agents make the judgments involved in planning and prioritization."

## First outcome (operator's acceptance scenario)
The eight-step first acceptance scenario of Part 2, proved with a controllable clock, then the seven-day recurring pilot of Part 1: "session replacement, service downtime, a missed execution window, duplicate-trigger handling, and a budget-related deferral. Every occurrence must have an accountable owner and an explicit outcome."

## First week, in order
1. **Alignment, before you design any contract.** The Architect has asked six maintainers to tell you what they already expose that zeoagenda can consume, wrap or extend, and what they would need to add:
   - zeo-rt (Runtime and its work and session registry);
   - zeomessenger;
   - zeocontrolling;
   - zeoapp;
   - pomar;
   - zeo-ledger.

   Collect their answers into ONE alignment record, ALIGNMENT-zeoagenda-v1.md in your workspace, with one table per component: what exists now (exact API, CLI, file or contract, with repo path and commit), what zeoagenda consumes as is, what it wraps, what is missing and who implements it, and the boundary or must-NOT. A claim without a path and commit is UNKNOWN.

   Note: Runtime already holds work management (the board, claim and next-task). Its scheduler zeo-rt-sched and its summons of ephemeral seats are the closest existing pieces, so read them first and do not build a second copy.
2. SOW-01, from the alignment: the data model (obligation, occurrence, attempt), the lifecycle, the decision rights, and the contracts you need from each component. Each contract is named, owned and dated.
3. The daemon skeleton with a controllable clock, its store and the recurrence engine, with tests first.

## Working rules
- **Go only for the service.** Follow the org's Go gate (make verify: format, lint, vet, test with race, mutants for the scheduler core).
- **Requester implements:** when you need a capability from another component, you propose it to its maintainer, agree it, then implement and PR it in their repo for their receiving. Never wait indefinitely; never build a parallel copy inside zeoagenda.
- **Reuse before you build:** if Runtime, Messenger or Ledger already does a piece (scheduling summons, delivery and acknowledgement, records), wrap it. A second scheduler or a second commitment register is a defect.
- **Execution means a Runtime request,** never a process you start yourself. Communication means Messenger. Authority and evidence mean Ledger references. Budget means Controlling. You own the plan and the occurrence state only.
- **PRs from your fork,** one open PR per repo, body line 1 exactly `sow: <your SOW id>`, and every commit carries it. zeoreviewer or the council reviews, the Architect signs, zeomerger merges. Until the merger lists your branch prefix zeoagenda-maintainer/, do local work and open no PR.
- **Mail** as zeoagenda-maintainer (zmsg); every message carries a `sow:` line. Ask the owners for facts directly. Mail the Architect when a slice is finished, when you are blocked, or with a conflict that needs a decision (conflict, recommendation, decision deadline).
- **MUST NOT:**
  - no credentials in the repo;
  - no production act;
  - never another seat's files;
  - no new dependency without the council first (name, registry link, age, downloads);
  - never start, wake or type into another seat;
  - never grant budget or authority you were not given.
