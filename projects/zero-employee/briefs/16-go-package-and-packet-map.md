---
brief: zero-employee-go-remaining-program
n: 16
slug: go-package-and-packet-map
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Proposed Go package and implementation-packet map

Status: **PRINCIPAL DRAFT — repository names must be reconciled against current packages before charter filing**.

## Dependency direction

```text
cmd/zeo
  → internal/service (use-case orchestration)
    → internal/organization (2D identities/messages/packets)
    → internal/mandates (Unit 3)
    → internal/routing (Unit 4)
    → internal/policy (Unit 5)
    → internal/providers (Unit 6)
    → internal/capabilities (Unit 7)
    → internal/assurance (Unit 8)
    → internal/mator (Unit 9)
    → internal/channels (Unit 10)
    → internal/release (Unit 11)
  → internal/store (journals, projections, content store)
  → internal/domain (small shared value types only)
```

Domain packages cannot import provider, GitHub, CLI or SQLite implementations. Provider/channel adapters implement ports owned by the use-case/domain package. `internal/store` supplies persistence implementations but does not decide organizational policy. Avoid a catch-all `governance` package accumulating later-unit logic.

## Shared ports

```go
type Journal interface {
    Append(ctx context.Context, record CanonicalRecord) (Position, error)
    Read(ctx context.Context, from Position) (Iterator, error)
}

type Clock interface { Now() time.Time }
type IDSource interface { New(kind Kind) ID }
type BodyStore interface { Put(ctx context.Context, digest Digest, r io.Reader) error; Open(...) }
type ProjectionRebuilder interface { Rebuild(ctx context.Context, journal Journal) error }
type ExternalObserver[T any] interface { Observe(ctx context.Context, target Target) (T, error) }
```

Tests use fixed clock/ID sources and injected marshal/journal/projection failures. Production code must not call wall clock, random UUID or ambient cwd directly outside adapters.

## Unit 2D-III packages

`internal/organization/message.go`, `message_record.go`, `delivery.go`, `handover.go`, `resume.go`; store adapters `internal/store/message_journal.go`, `message_projection.go`, `body_store.go`; service cases `internal/service/messages.go`, `handover.go`; CLI `cmd/zeo/message.go`, `handover.go`; contracts under `contracts/organization/` and fixtures under `internal/organization/testdata/`.

Packet ownership:

- III-A owns message schemas/admission/journal/projection only.
- III-B adds delivery/inbox; cannot edit identity semantics without amendment.
- III-C adds handover bundle; cannot add resume effects.
- III-D adds resume/recovery and full matrix; documentation/evidence in separate final packet.

## Unit 2D-IV packages

`internal/organization/repository_observation.go`, `reconcile.go`, `stranded.go`, `collection.go`; Git read adapter under existing provider boundary or `internal/gitobserve` if already ruled; service `reconcile.go`; CLI `repository.go`, `reconcile.go`, `collect.go`.

Collection effect code is isolated from reconciliation evaluation. Tests must prove evaluation cannot reach filesystem mutation interfaces.

## Unit 3 packages

`internal/mandates/{mandate,version,predicate,amendment,judgment,decision}.go`; `internal/migrate/sow_adapter.go`; service and CLI counterparts. Mandate core imports organization IDs/receipts but not routing/providers. Predicate evaluation dispatches through a registry; it never switches on prose.

## Unit 4 packages

`internal/routing/{endpoint,orgchart,ownership_key,lease,route,delivery}.go`. Lease store uses transactional compare-and-swap projection plus journal record; fencing token verification is required at every effect port, not only acquisition.

## Unit 5 packages

`internal/policy/{allowance,usage,failure,retry,variance,refinement,attention,scheduler}.go`. Policy functions are deterministic over supplied observations/clock. Scheduler returns reasoned proposals; service layer performs effects after authority checks.

## Unit 6 packages

Existing `internal/providers` becomes/retains adapter home. The organizational attempt interface lives in `internal/organization` or a narrow `internal/execution` package; provider-specific structs cannot enter receipts. Subpackages `providers/codex`, `providers/claude` own CLI process translation.

## Unit 7 packages

`internal/capabilities/{definition,lease,broker,effect,credential}.go`; `internal/workspaces/{registry,lease,boot,gate}.go`; local adapters `credentials/keychain`, `forges/github`, and Git workspace implementation. Keep forge API use behind capability ports; no GitHub token in provider packages.

## Units 8–11 packages

- Unit 8: `internal/assurance/{assignment,evidence,verdict,acceptance,comparison,outcome}.go`.
- Unit 9: `internal/mator/{portfolio,briefing,decision_packet,response,render_hint}.go` after numbering reconciliation.
- Unit 10: `internal/channels` port plus `channels/telegram`, experimental `channels/whatsapp_linked`, later official adapter.
- Unit 11: `internal/release/{update,migration,backup,restore,parity,cutover}.go`; macOS app/packaging scripts outside internal runtime but governed by exact source receipts.

## Cross-package prohibitions

- No adapter writes journals except through service use cases.
- No SQLite query is authority without journal position/freshness.
- No provider/session type appears in mandate schemas.
- No channel transport ID is message identity.
- No Git branch/worktree name is organizational object identity.
- No UI/Mator rendering calculates new organizational state.
- No release migration silently rewrites immutable receipts.

## Implementation packet required fields

Every packet charter names: exact starting main; allowed paths; prohibited paths; public contract changes; schema version; migration need; journal event additions; projection additions; commands; refusal codes; deterministic tests; crash points; secret canaries; compatibility fixture; release fragment; docs/evidence path; expected checkpoint; independent review checklist; integration/cutover effects.

