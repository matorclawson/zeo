---
sow: service-contracts
project: org
genre: sow
n: 1
rev: 1
schema_rev: 17
created: 2026-11-08
updated: 2026-11-08
status: DESIGN
lifecycle: DESIGN-MEMO
seat: architect
requested_by: "operator, 8 Nov 2026 about 02:20Z, forwarding the external council for zeoruntime's proposal and ruling that no service may hard-depend on another, recorded in evidence/DIRECTION-operator-no-hard-dependencies-between-services-2026-11-08.md"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeocontracts
done_when: "Four things are true. (1) zeocontracts carries the package format of section 3: manifest with provides and requires, pinned specs, fixtures, behavioural rules and compatibility policy, plus a consumer lockfile, each checked by a linter in its make verify. (2) zeomessenger publishes the smallest package that covers what zeoruntime uses today, passing that linter. (3) zeoruntime builds and passes make verify with rodriveracom/zeomessenger absent from go.mod and go.sum and no module cache holding it, its relay tests running against the zeocontracts fixtures. (4) The real Messenger passes the same package's provider checks. The zeoruntime and zeomessenger halves are their own SOWs in their own streams; this SOW closes when all four hold."
restaufwand: 4
abweichung: "none - first revision"
ledger:
  - claim: zeoruntime-build-requires-private-zeomessenger-source
    state: FINDING
    commit: self
    check: "evidence/INVENTORY-zeoruntime-coupling-to-zeomessenger-2026-11-08.md: go.mod line 9 requires rodriveracom/zeomessenger v0.0.0-20261009153422-34d8b2a87285 on canonical main 532d43af and on R7 26a08806, read with gh api and from the R7 source; the repository is PRIVATE; no vendor directory; internal/relay imports messagelog in schema.go, messages.go and log_history.go; relay is linked by cmd/zeo and four other packages"
    gate: "recon - read-only reading of go.mod, go.sum and imports, no code gate applies"
open_questions:
  - id: Q1
    claim: "Who owns relay's durable message store inside zeoruntime: Runtime as its own state, or Messenger, with Runtime holding only a projection. Proposal: settled record by record in the zeoruntime SOW's first act, from the code, and ruled by the Architect; the operator decides only if it moves data between hosts."
    status: OPEN
  - id: Q2
    claim: "Where the package format and the linter live. Proposal: zeocontracts holds FORMAT, schemas and fixtures; the linter is Go inside zeocontracts, with no new dependency until the checkpoint approves one."
    status: OPEN
next_three_acts:
  - "Architect: send this SOW with the R7 answer to the external council for zeoruntime, which builds the zeoruntime half and the linter."
  - "zeomessenger seat: draft the zeomessenger package from the inventory, for council review and the operator's merge in zeocontracts."
  - "Architect: open the zeoruntime and zeomessenger SOWs in their own streams, and verify the build without Messenger source on receipt."
---

# service-contracts SOW-1: contract packages, and no service hard-depends on another

## 1. Why this exists

On 8 Nov 2026 the external council for zeoruntime proposed a contract catalogue, a live service registry and a standard way to supervise services. The full text is in evidence/REQUEST-external-council-zeoruntime-contract-catalogue-2026-11-08.md, verbatim.

The operator agreed and ruled: "I agree that we can't have hard dependencies between services. It is unacceptable that we require the implementation of zeomessenger for zeoruntime to function."

This SOW is the decision and the plan. Under the one-work-repo rule, the code changes go into separate SOWs in each service's stream.

## 2. The rule

**No service needs another service's implementation to build, test or run.** It depends only on that service's published contract.

- **Build and test:** a service builds and passes its gate with no access to any other service's source repository. It uses pinned contract packages and fixtures only.
- **Run:** a service calls another service only through that service's authenticated API, and never reads or writes its storage. For each dependency, the service declares what it does while that dependency is unavailable.
- **Upgrade:** a provider upgrade within a contract's major version needs no consumer change. A breaking change needs a new major version and evidence that consumers have moved.

Today zeoruntime breaks all three rules for zeomessenger; evidence/INVENTORY-zeoruntime-coupling-to-zeomessenger-2026-11-08.md has the detail.

## 3. What is adopted from the council's proposal

The proposal is adopted as the direction, with these org specifics:

- **Responsibilities are split three ways.** zeocontracts states what a service promises; zeoruntime records what is installed and usable; zeoconnect checks who is calling and what they may do. A claimed service name or capability never grants a permission.
- **One package per service in zeocontracts,** at `specs/<service>/`, the home already chosen for the Rev 18 interfaces module. A package holds:
  - a manifest with `service_id`, owner, `provides` and `requires`; each requirement names its operations, what it is `required_for`, and its `on_unavailable` behaviour;
  - the specs: OpenAPI 3.1 and JSON Schema first; AsyncAPI 3.0 for real event interfaces; Arazzo 1.0 for important workflows;
  - behavioural rules: retry, cancellation, ordering, expiry and durability;
  - fixtures and mock scenarios, failures included;
  - a compatibility policy.

  Spec dialects and validators are pinned, never "latest".
- **Each consumer has a lockfile** recording the exact package version and digest it was built with.
- **Three records stay separate:**
  - the contract release: a council-approved merge in zeocontracts;
  - the build conformance receipt, from CI;
  - the instance observation, held by zeoruntime and carrying an expiry, so that a silent instance reads unknown and not green.

  Self-reporting never qualifies a service.
- **Bindings are explicit and configured first;** dynamic discovery comes later, if ever. The catalogue is not in the path of each call.
- **Effectful operations follow the council's §6:**
  - operation keys, with payload-conflict rejection;
  - a status or reconciliation API;
  - deadlines and bounded retries;
  - an outbox for "change state and notify".

  An outcome can be unknown, and is reported as unknown.
- **Four layers of evidence before deploy:** contract validation, consumer tests, provider verification and integration qualification. A mock never certifies a provider.
- **The Rev 18 interfaces module points at these packages.** Its four states map onto the evidence layers:
  - proposed: the package is drafted;
  - mocked: contract validation and consumer tests against fixtures pass;
  - implemented: provider verification passes;
  - verified: integration qualification passes.

**Not adopted now:** supervision policies (restart strategies and limits) and multi-instance selection. They come after the first pair works. The council's warning stands meanwhile: a dependency outage is never handled by restarting the consumer.

## 4. The first pair: Runtime and Messenger

These are the council's seven steps, with an owner for each:

| Step | What | Who |
|---|---|---|
| 1 | Inventory what Runtime uses from Messenger. The build half is done (evidence); the run-time half, Q1, is next | Architect, then the external council |
| 2 | The smallest accurate zeomessenger package: the record and receipt schemas, history paging and its limits, fixtures and failure cases | zeomessenger seat, council review, operator merges in zeocontracts |
| 3 | Replace the `messagelog` import with a narrow interface in Runtime and a thin adapter: no Messenger storage, server or retry code | External council, in zeoruntime |
| 4 | Prove the build and the gate without Messenger source (the acceptance test in the inventory, §5) | External council; the Architect re-runs it on receipt |
| 5 | Verify the real Messenger against the same package | zeomessenger seat |
| 6 | Build metadata, capability reporting and the deployment binding in Runtime | External council, after step 4 |
| 7 | Qualify notification delivery and scheduled wake separately | Architect, on the Mac mini |

**Order against the open zeoruntime work:**
1. Part 0 (R6 defects 8 and 9) stays first.
2. Steps 2 to 4 come next, ahead of Rev 18 parts B to D, because they unblock the council's own full gate.

Runtime with Agenda, ZeoApp and Pomar follow the same pattern afterwards.

## 5. What does not happen

- No dependency is added without the checkpoint: name, registry link, age and downloads, approved first.
- No contract becomes binding without passing council approval and the operator's merge in zeocontracts.
- Nothing is installed, and no seat is moved, by this SOW.
- Messenger's current behaviour is not changed in order to fit a contract. The contract describes what Messenger does; changes go through their own reviewed PRs.

## 6. Evidence in this folder

- evidence/DIRECTION-operator-no-hard-dependencies-between-services-2026-11-08.md: the operator's words.
- evidence/REQUEST-external-council-zeoruntime-contract-catalogue-2026-11-08.md: the council's proposal, verbatim.
- evidence/INVENTORY-zeoruntime-coupling-to-zeomessenger-2026-11-08.md: the build-time coupling, measured.
