# Inventory: how zeoruntime depends on zeomessenger today

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE
By the Architect, read-only, 02:27Z on 8 Nov 2026. Source: zeoruntime-src of the external council's R7 return, HEAD 26a08806b1c1b6269db1492ff68ef58d27fbbadd. That source is the council's candidate, not yet our canonical main; the import below already exists on canonical main 532d43af, since R4 to R7 did not add it.

This is step 1 of the introduction plan in REQUEST-external-council-zeoruntime-contract-catalogue-2026-11-08.md, done for the build-time half only.

## 1. The build needs Messenger's private source

- `go.mod` line 9 requires `github.com/rodriveracom/zeomessenger v0.0.0-20261009153422-34d8b2a87285`, a pseudo-version from 9 Oct 2026. `go.sum` pins it, `h1:kfggOefGn8CdmAXjk0u1eIyoHB5Dx+HKPGbcBJY8le0=`.
- `rodriveracom/zeomessenger` is a **private** GitHub repository (`gh repo view`: PRIVATE, main at 2d76776725d1). There is no `vendor/` directory.
- **Consequence:** nobody can build `zeo`, or run its `make verify`, without read access to Messenger's private source or a warm module cache. That is why the external council writes in R7 that its "full gate and service build remain blocked by private Messenger access". It also means the pinned copy is a month older than Messenger's main, and nothing checks that the two still agree.

## 2. What is imported

One package, `messagelog`, is imported by one zeoruntime package, `internal/relay` (27 Go files, about 8,000 lines), in three files:

| File | Uses |
|---|---|
| `internal/relay/schema.go:9,17,73` | `messagelog.Record` as relay's record type; `messagelog.Decode` |
| `internal/relay/messages.go:284` | `messagelog.DecodeValue` for delivery receipts |
| `internal/relay/log_history.go:7-34` | `MaxHistoryPageBytes`, `HistoryOptions`, `HistoryRow`, `HistoryPage`, `History`, `HistorySource`: message history paging, ordering, cursors and limits |

The comment at `log_history.go:10-11` states the intent: "Messenger owns ordering, filtering, cursors, limits and communication JSON decoding." So the shared rules were put in a Go library rather than in a published contract.

## 3. How far it reaches

`internal/relay` is imported by `cmd/zeo` (8 files), `internal/service` (9), `internal/workspacetools` (2), `internal/runtimecutover` (1) and `internal/custodianrecovery` (1), not counting tests. Every `zeo` binary therefore links Messenger code.

## 4. A data coupling as well as a code coupling

`internal/relay` keeps its own durable store (`store.go`: folders, locks, `saveMessage`) of message and delivery records, in Messenger's record format, decoded with Messenger's code. Two services then depend on one storage format. A change to `messagelog` changes what Runtime can read from its own disk.

**Not yet established** (step 1's second half, for the council): which of these records are Runtime's own state, which are a projection of Messenger's, and which operations Runtime actually needs from Messenger at run time. Each one becomes an entry in Runtime's `requires` list, or is dropped.

## 5. The acceptance test this gives

With `rodriveracom/zeomessenger` removed from `go.mod` and `go.sum`, and no module cache, `zeo` builds and `make verify` passes. That runs under GOPROXY=off, GOFLAGS=-mod=mod and an empty GOMODCACHE apart from public, admitted modules. Relay's tests then run against zeocontracts fixtures, not against Messenger's code.
