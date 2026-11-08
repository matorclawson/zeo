# Decision: the relay mail records are Messenger's; Runtime and Messenger stop sharing code and store

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE
By: the Architect, 02:59Z on 8 Nov 2026. It answers service-contracts SOW-1 Q1, which that SOW leaves to the Architect unless data moves between hosts; this decision moves none.

## What was found

1. **Runtime imports Messenger's code.**
   - zeoruntime pins the private `rodriveracom/zeomessenger` and imports `messagelog` in `internal/relay`: record type, decoders, history paging.
   - Evidence: INVENTORY-zeoruntime-coupling-to-zeomessenger-2026-11-08.md.
2. **Messenger runs on Runtime's binary and store.**
   - zeocontracts `services/zeomessenger.yaml`, `consumes`: "zero-employee (zeo relay binary) … the only mail store; every action runs through the relay message log". The source is `bin/zmsg:261`.
   - `data`: the mailbox's "format is zero-employee's relay" (`cmd/zmsgd/main.go:64`).
   - So the coupling runs both ways.
3. **Messenger's own boundary record already gives it these records.** `docs/runtime-boundary-v1.md` at zeomessenger 2d76776725d1, from operator direction of 9 Oct 2026, assigns:
   - to Messenger: "Logical posts, conversation identity, recipient fan-out, inbox, read acknowledgements, replies and history", and "message retention";
   - to Runtime: endpoints, generations, leases, admission, and recording whether a delivery was injected.

   It plans to move post, fan-out, ack, answer, import and status into "one Messenger transaction implementation". On Messenger main, `messagelog.TransactionLog` already holds that algorithm.
4. **The same record says** "Runtime may import Messenger's communication-only packages at an exact reviewed version". The operator's 8 Nov ruling supersedes that sentence: no service needs another's implementation.

## Decided

1. **Ownership.** Post, inbox, acknowledgement, answer, import, status and history records are **Messenger's state**. Endpoint binding, generations, leases, admission and injection outcomes are **Runtime's**. This is the 9 Oct table, unchanged.
2. **The target.**
   - Messenger owns its store and its code: the transaction log, history and retention.
   - Messenger stops shelling out to `zeo relay`. Runtime's relay keeps only Runtime's part.
   - Each side reaches the other only through a published contract in zeocontracts:
     - Messenger provides delivery, inbox and history;
     - Runtime provides activation and admission, which asks Runtime to act on a delivery.
3. **How the 9 Oct migration plan changes.** Its five steps stay, but "publish the dependency before Runtime adopts it" becomes "publish the contract". Runtime never adopts `TransactionLog` by import.
4. **The interim, so that the zeoruntime gate can run before the move.**
   - Runtime removes the `messagelog` import. It may decode the published record format with its own small decoder, tested against the zeocontracts zeomessenger fixtures.
   - Runtime adds no new mail logic. The interim decoder is deleted when the store has moved.
5. **The live mailbox is not touched by any of this until a separately reviewed cutover,** run with the operator present, as the 9 Oct record also requires. No historical record is rewritten.
6. **Who does what.**
   - **Runtime half:** the external council for zeoruntime.
   - **Messenger half:** the zeomessenger seat, given a named exception to the cleanup order when the operator releases that work.
   - **The contracts, both ways:** proposed by each owner, approved by the council and merged by the operator in zeocontracts.
   - **The first package, the record format and history:** drafted by the Architect, at threads/zeocontracts-zeomessenger-package-draft-20261108/.

## Also found, for Messenger's owner

These are in the pinned `messagelog`, from the package draft's probes (README-DRAFT.md):
- History panics when `sha256` is a JSON object (history.go:153).
- With neither the post's nor its status's `sha256` present, the consistency check passes without checking anything.
- `DecodeValue` does not refuse invalid UTF-8, unlike `Decode`. Both accept an escaped lone surrogate.

The contract will state the digest as a required string once Messenger's owner confirms.

## Addendum, 03:44Z: the record-by-record ruling

The external council's R8 inventory of Runtime's relay store (zeoruntime fe5400d3, `docs/service-contracts/relay-ownership-review.md`) agrees with points 1 and 2 above. It asks for a ruling on each kind of record. The test throughout is the 9 Oct boundary table:
- delivery into an **inbox**, and the conversation around it, is communication, which is Messenger's;
- delivery into an **actor's session**, with its leases, attempts and outcomes, is execution, which is Runtime's.

| Records today in Runtime's relay store | Owner | How |
|---|---|---|
| `posts/*.json` | Messenger | Whole record |
| `messages/*.json`, `kind=message`: the recipient entry, inbox, ack, answer and communication carry-forward | Messenger | Keyed by message ID |
| The same records: the generation fence and the carry-forward decision | Runtime | Messenger applies a carry-forward only against an explicit current Runtime generation, never on its own (9 Oct, step 2). The two halves are bound by message ID plus generation. |
| `messages/*.json`, other kinds: queue records, transport states, leases, attempt counters, delivery incarnation, unknown outcomes | Runtime | This is dispatch into actor sessions. Where such a record carries a post's content, Runtime keeps a reference (post ID and digest), not an owned copy. Legacy provider and process delivery stays Runtime's until it is retired. |
| `dead-letter/*.json` | The owner of the transport that ended | A failed injection is Runtime's terminal evidence; a failed inbox delivery is Messenger's. Each keeps its message identity. Attempts are never reset and nothing is retried during a migration. |
| Consumption receipts and business results | Runtime | Messenger's acceptance or acknowledgement never proves that work started or finished |
| `instances/*.json` | Runtime | Execution binding and generations. The derived project-membership view is marked as a projection and names its source. |
| `principal-authority.json` | Runtime | Until an approved zeoconnect integration replaces it. A message identity never becomes a grant. |
| `reconciles/*.json`, `supervisor.json`, lock files | Runtime | Local coordination and recovery evidence |
| History pages | Messenger | Served under the published history contract. In the interim, Runtime computes them from its local store by that contract's rules and fixtures. |

**Two clarifications from R8, adopted:**
- **Runtime's store is the authoritative copy today, not a replica.** Any move is an explicit migration:
  - an explicit snapshot;
  - identities, receipts, generations and unknown outcomes preserved;
  - the old writer fenced;
  - reconciliation with the provider;
  - a tested rollback;
  - a reviewed cutover, with the operator present.

  It is never a resync, never a dual writer, and nothing is deleted automatically.
- **Layers.** The first package (zeocontracts `specs/zeomessenger/`) covers the data layer only: record decoding and history paging. Message submission, reconciliation by key, ack and answer, and delivery receipts are service operations. Each needs its own approved contract, with authentication, before Runtime calls Messenger for them. The R8 table of Runtime's needs is the starting list.
