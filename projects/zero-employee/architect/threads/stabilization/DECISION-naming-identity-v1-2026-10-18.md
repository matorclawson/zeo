**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Source:** the operator's message to the Architect, about 21:05 UTC, recorded as binding.

# DECISION: one naming and identity convention for software, seats, roles, sessions and instances (v1)

**Why:** names like "zeofetch" are used interchangeably for the software, its developer, its operational user and its running instance. That makes ownership and status ambiguous.

## Entity types and canonical names
| Type | Name form | Example |
|---|---|---|
| Software (repositories, packages, CLIs) | `<product>` | `zeofetch` |
| Seat developing and maintaining it | `<product>-maintainer` | `zeofetch-maintainer` |
| Seat using it to deliver a recurring operational outcome | `<product>-operator` | `zeonewsroom-operator` |
| A running instance | `<product>@<environment>`, with host and instance ids recorded separately | `zeofetch@production` |
| The human | **Operator Rod**, the decision authority. Machine records mark human and agent actors explicitly. | |
| Specialised roles | They keep their role names: architect, council reviewer, principal, sparring. Their software and running services get separately typed identities (for example, the `zeocouncil` software and `zeocouncil@mac-mini`). | |

## Rules
1. **Consumers are named by their own mission**, never as a generic "library creator" or "library consumer". `maintains`, `operates` and `consumes` are RELATIONSHIPS in the registry. A project can have several consumers without anything being renamed around its dependency. Example: `dt-library-maintainer` develops it; a library operational role owns collection upkeep where needed; `zeonewsroom-operator` consumes the library to make newsletters.
2. **Roles are separate from sessions.**
   - This does not authorize more terminals.
   - One seat may hold several declared roles, and each assignment records which role applies.
   - Roles move to separate seats when workload or independence requires it.
   - A seat's identity survives session replacement; a session is an execution binding.
3. **Operating is not deploying.** Using zeofetch to ingest newsletters gives no authority to deploy or administer its host; the deployment owner is a separate, named responsibility.
4. **Every status names the entity and the kind of state.** Seat responsiveness, service health and job completion are separate.
   - Write "zeofetch-maintainer is awaiting source review", "zeofetch-operator is awaiting a connection grant", "the zeofetch ingestion run has not started" or "zeofetch@production is unavailable".
   - Never write "zeofetch is idle".
5. **Structured records, not labels.** The distinctions live in the registry. The generated dashboard links four views:
   - software and their accountable maintainers;
   - operational owners and consuming projects;
   - deployed instances;
   - current sessions and execution runs.
6. **Reconcile without disruption.** Map the existing names to entity types, responsibilities and proposed canonical names, starting with zeofetch, dt-library, zeonewsroom, pomar, Runtime, zeomessenger and the architect/zeoarchitect distinction, then everything else.
   - Where one seat does both maintenance and operations, say so explicitly. A responsibility with no owner is assigned through the normal process.
   - **Stable ids and historical references stay.** Aliases are introduced, and routing is updated deliberately.
   - **No mass rename** that breaks mail, permissions, SOW references or running sessions.
7. **From now on, new reports use the explicit terms.** Registry and CLI support are built incrementally while delivery continues.

## Owners (Architect, same hour)
- **The mapping:** the Architect, with a read-only helper → `stabilization/IDENTITY-MAP-v1-2026-10-18.md`.
- **The typed registry:** zeo-rt-seats, extending the session registry. It holds seats, roles, sessions, software and instances, and the maintains/operates/consumes/deploys relationships, with alias records. It is the same registry the observer and the dashboard read: one authority.
- **Aliases in mail routing:** zeomessenger, deliberately and reviewed.
- **The dashboard views:** zeoarchitect, generating from the registry.
