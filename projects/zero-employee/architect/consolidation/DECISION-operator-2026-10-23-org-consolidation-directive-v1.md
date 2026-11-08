**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Owner:** the Architect, coordinating with the affected maintainers

# Operator directive, 2026-10-23 at about 12:15Z: consolidate sessions, standardize seat naming, move routine coordination into the software

The operator gave a written directive in chat, five parts long. The Architect owns it across the organization. In summary, in his structure:

1. **One operator workspace on matormini.** `tmux -L zeo2 attach` is the canonical entry point, with consistent names and a complete view of active work.
   - Separate where a session is accessed from where its workload executes. ENG-UK workloads such as Pomar stay isolated but become reachable and visible from the central workspace.
   - Do not assume live sessions can be moved. Choose a migration or reconnection method per case that preserves conversation continuity, working directories, uncommitted changes, running jobs and ownership.
   - Close old sessions only after verifying their replacements.
   - Resolve the session `93` and the duplicate `zbs`.
2. **A precise vocabulary and naming convention:** product or service; seat; agent session; execution environment; operator interface.
   - A tmux name must not be the authority for a seat, its permissions or its mailbox identity.
   - His starting preference is `<product>-<role>` (for example `zeocore-maintainer`, `dt-animationstudio-maintainer` in place of `ducktyper`, and `dt-newsroom-maintainer` in place of `zeonewsroom`), after a mandate audit.
   - Define when to use `maintainer`, `ops` and other suffixes. "Operator" must not be used interchangeably for him, for an organizational authority and for product operations.
   - Utilities must be identifiable as utilities.
   - Preserve stable identities and routing, with compatibility mappings.
3. **Move routine workflow execution into the software** (the most important part). Examples are database migrations and newsletter approval progression, which today need the zeocore maintainer.
   - For each repeated intervention, establish the owning product; the initiator (a command, an event or a schedule); the authorization; how execution, failure, retry and recovery are recorded; and how status is inspected.
   - The CLI invokes the same application logic as every other interface.
   - Respect product boundaries.
   - Distinguish requesting approval, recording an authorized decision and executing the approved action.
4. **Explicit responsibilities and coordination** among Runtime, Pomar, Messenger, Agenda, Ledger, Controlling and the Architect.
   - One owner and one authoritative state per lifecycle transition.
   - A machine-readable registry of each seat's identity, mandate, product, role, mailbox, execution host, environment and active session, with the operator view generated from it.
   - A running process, an available agent, an acknowledged assignment and completed work are distinct states.
   - Every permanent seat must justify itself against a command, service, schedule or temporary assignment.
5. **Deliverable:** a concise Markdown report in the organization repository, with its GitHub URL sent to him. It contains the verified inventory with an old-to-new mapping; the vocabulary and naming rules; a migration sequence with continuity checks, rollback and owners; the highest-value manual interventions to replace, starting with database migrations and newsletter approval progression; and unresolved decisions with a recommendation.
   - Proceed with discovery and reversible preparation within existing authority.
   - Coordinate any disruptive handoff with the affected seat.

**Success**, in his words: "I can enter one workspace on matormini, immediately understand who owns what and where it runs, and inspect work without asking agents to reconstruct the organization for me. Routine workflows should continue correctly across agent restarts, and maintainers should spend their time improving the software rather than manually keeping it moving."

## Relation to earlier decisions

- It refines DECISION-naming-identity-v3-2026-10-19, which named a seat `<repository>-<role>`.
- The `<product>-operator` suffix from v1 (2026-10-18) conflicts with his new rule that "operator" must not be used interchangeably. The report proposes its replacement.

## First steps taken (12:1xZ)

- A read-only inventory of every tmux session on both hosts and all sockets, written to `zeo-evidence/architect/inventory/`.
- An intervention census asked of zeocore, zeoconnect, zeoconnect-ops, zeonewsroom, zeo-rt, zeo-rt-sched, zeo-ledger and zeomessenger.
