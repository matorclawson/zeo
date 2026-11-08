**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** ACTIVE

# CHARTER: ZEO Controlling and Reporting, seat zeocontrolling-maintainer

genre: charter · issued by: the Architect, on the operator's mandate of 2026-10-19 about 23:37Z (quoted in full in the records request; this charter does not restate it) · binds: RULING-476 (delivery first; no new runner, scheduler, mailbox or identity system) · repository: rodriveracom/zeocontrolling (private, gold), fork matorclawson/zeocontrolling, local checkout /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocontrolling (initial commit 15c1ccf) · mailbox id: zeocontrolling · seat name: zeocontrolling-maintainer · language: Go.

## 1. Charter, in one paragraph
Build and maintain ZEO's controlling and reporting software. It is a CLI-first, agent-first tool (zeoctl) that answers, with evidence, what the organization has committed to, what is executing, waiting, blocked, overdue, delivered or accepted, who owns the next action, and what it all costs. It works only as DERIVED, read-only views over the authoritative systems. The goal is to take reporting off the Architect and the product seats, not to add paperwork.

## 2. Ownership boundaries
**Owns:**
- the zeocontrolling code;
- its source adapters;
- metric definitions;
- report templates;
- the scheduled report job;
- the deterministic snapshot store (immutable issued reports).

**May:** find discrepancies, ask the owning seat for a targeted correction, explain deviations, and recommend action.

**May NOT:**
- change priorities;
- accept deliverables;
- grant permissions;
- invent obligations;
- add gates;
- acknowledge or answer mail;
- close commitments;
- write any authoritative state.

**Authoritative sources, which are never copied into an editable board:**

| Domain | Authoritative source | Note |
|---|---|---|
| Commitments | Runtime (zeo commitment) | Until zeo-rt-ledger's commitment store merges, the interim source is COMMITMENTS-REGISTER.md, labelled as hand-kept. |
| Messages and delivery | Messenger (zmsg export --json) | |
| PRs and merges | GitHub | |
| Deploys | the deploy receipts of the seats' CD | |
| Jobs and capacity | the scheduler's job state | |
| Decisions and rulings | the org records | |
| Usage | the session transcripts and Runtime's existing cost tooling | |

A missing event or field is contributed to its owning component, under requester-implements.

**Accountability stays where it is:**
- the Architect: coordination and priority;
- product owners: delivery;
- the operator: his reserved decisions.

## 3. Reuse, and the agreed split with existing work (from the 2026-10-19 inventory)

**zeoarchitect** keeps its `board` command, which builds the operator READY page from its journal, and its commitment work:
- zeoarchitect-SOW-12, the generated C1 board;
- zeoarchitect-SOW-15, the milestone due 2026-10-20 06:00Z.

zeocontrolling READS those outputs and does not rebuild them. When zeoctl's operator brief covers the READY page, zeoarchitect and the Architect agree in writing whether that page moves; nothing moves by default.

**Runtime (zeo-rt, zeo-rt-ledger)** owns:
- commitments (`zeo commitment ... --json` and the board projection, not yet merged);
- the SOW work ledger (`internal/workledger`);
- the seat registry;
- the existing cost and controlling code: `--session-cost`, `--repo-cost`, `--kosten`, `--soll-ist`, `--restaufwand`, `internal/ciusage`, `internal/money`.

zeoctl calls or imports these and does not fork them. A stale rate table (model_rates.toml, 2026-08-17) is fixed in Runtime, as a contribution.

**Messenger** owns the mail export. zeoctl uses `zmsg export --json --since <watermark>`, a read-only path that never acknowledges anything.

**Not reused, and not rebuilt:** the stale zeoarchitect-board and zeoarchitect-store worktrees, and the Architect's hand scripts. The scripts are retired once zeoctl covers them.

## 4. Initial implementation scope (first version, narrow)
One command, `zeoctl report tracks --period <from>..<to> [--json|--md]`, over the operator's three current tracks:
1. Messenger and Runtime on Hetzner.
2. The Rasa newsletter.
3. Reliable Pomar execution.

**Per outcome it shows:**
- the owner;
- the current evidence, with links;
- the blocking dependency;
- the next action;
- the original commitment;
- the current forecast, with the baseline kept;
- the available cost, marked as measured, billed, allocated or estimated, and never zero when it is unknown.

**Every report carries:**
- the period;
- the generation time;
- the freshness of each source;
- its coverage gaps;
- unknown or conflicting evidence, shown explicitly.

Numbers and dates are computed deterministically. An LLM may only summarize a finished snapshot.

**The demonstration proves, with tests:**
- the same snapshot reproduces the same facts;
- an acknowledgement never shows as completion;
- a merged PR never shows as a deployment;
- a stale or unavailable source stays visible;
- the scheduled job runs without the seat's session;
- a corrected source updates the current view without rewriting an already-issued report.

**Not in the first version:**
- organization-wide coverage;
- cost allocation rules;
- stakeholder reports.

These are the next increments, in that order. Missing cost instrumentation does not block the first report.

## 5. Access, bounded
- **Read:**
  - the mailbox through zmsg export;
  - GitHub through the seat's existing read route;
  - the org records repo;
  - the scheduler and Runtime CLIs, read-only (--json);
  - the session transcripts, for token usage only, never message content.
- **Write:** only its own repository (through the supported PR route) and its own snapshot directory.
- **None:** no secrets, no send or publish rights, and no mutation of any authoritative store.

## 6. First backlog
1. Repository skeleton: Go module, the Makefile verify gate, and a CONTRIBUTING.md stating these boundaries.
2. Source adapters, read-only, with freshness stamps: mail export, GitHub PRs, records, the commitments register (interim), scheduler jobs.
3. The deterministic snapshot model and the immutable issued-report store.
4. The `report tracks` command, with Markdown and JSON output.
5. The six demonstration tests.
6. A scheduled run under launchd, writing to its snapshot directory.
7. The first issued report, sent to the Architect.

## 7. Receiving owners and review
- Code PRs to rodriveracom/zeocontrolling: the council reviews, and the Architect signs.
- Contributions to Runtime and Messenger: their maintainers receive them.

## 8. First demonstration
Target: 2026-10-20 16:00Z, the first `zeoctl report tracks` run from authoritative data, with the six tests. The seat confirms or corrects this from its own sizing within its first hour, with evidence.
