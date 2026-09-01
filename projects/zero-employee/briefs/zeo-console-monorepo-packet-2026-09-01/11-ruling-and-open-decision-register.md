---
genre: principal-planning-input
project: zero-employee
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "11"
created: 2026-09-01
updated: 2026-09-01
status: PRINCIPAL_DRAFT
authority: "Predecessor planning input; non-operative until the grounded Principal disposition and independent Sparring review."
source_body_sha256: 28b7370366b5b557232866a4f93afa3df091ff9b968419280d18f7f642accf47
---

# Ruling and Open-Decision Register

Status: `PRINCIPAL_DRAFT`

## A. Rulings required before M0

### R1 — Repository/project separation

One repository may contain multiple governed projects. Every packet, occupancy, message and receipt binds both identities.

### R2 — Project-scoped canonical seats

Canonical seat kinds remain Operator, Principal, Master, Sparring. Project scope qualifies assignments; language/runtime does not create seats.

### R3 — Path ownership and admission

Every writable path belongs to one ownership key and primary project. Active path leases exclude overlapping packets repository-wide.

### R4 — Cross-project packet

Defines local, producer, consumer, atomic, release and migration change classes; one owning Master; review matrix; integration rules.

### R5 — Shared path has one semantic owner

Runtime owns protocol meaning; Console is mandatory compatibility consumer. “Shared” never means ownerless.

## B. Rulings required before C1

### R6 — Console projection nonauthority

Console renders projections and submits requests. It does not calculate organizational truth, authorize effects or persist canonical records.

### R7 — Declarative SurfaceSpec

Finite schema-validated components/actions; no generated executable UI; unknowns fail closed; stale versions refuse authority.

### R8 — Voice input/manual authority

Voice creates observations/proposals/drafts. Deliberate manual action consumes authority; irreversible decisions never use voice confirmation in v0.

### R9 — Bundled renderer security

Private TypeScript renderer ships as signed bundled bytes, loads no remote executable code and reaches Go only through the native allow-listed bridge.

### R10 — Kernel accounting

`CONSOLE_KERNEL_ACCEPTED` does not imply Unit 9 or Unit 11 closure.

## C. Rulings required before connected quote

### R11 — zeocore/ZEOconnect boundary

Public single-tenant engine versus private hosted custody/multitenancy/operations; identical authorization and receipt semantics.

### R12 — Quote effect

Exact `gmail.send_approved_quote` operation, artifact/recipient binding, idempotency, ambiguity and reconciliation.

### R13 — External identity selection

Connection enrollment and repair must prove the intended Google account/business identity and organization binding.

## D. Open decisions with recommended decision point

| Decision | Decide by | Current recommendation |
|---|---|---|
| React renderer versus pure SwiftUI | before C0 charter | hybrid Swift shell + React/TS renderer |
| Xcode project generation | after measured conflict | commit ordinary project initially |
| Transcription engine | before C4 | adapter boundary; select by measured local quality/privacy |
| Local versus hosted Google custody for dogfood | before R1/ZC2 integration | choose explicitly per connection; never implicit fallback |
| Product-visible name `Console` | before external demo | internal component name may remain; product is ZEO |
| Visual identity | during C1 with Operator mockups | separate taste judgment, no architecture expansion |
| App distribution | Unit 11 | notarized direct distribution remains likely |
| Go tree move to `runtime/` | after accepted Console release | default no move without demonstrated benefit |
| Native iOS | after macOS product evidence | deferred |
| Meeting/system audio | after push-to-talk evidence | separate privacy packet |

## E. Explicit prohibitions

- No Console implementation before M0 and packet release.
- No monorepo path migration during active Unit 2D recovery.
- No direct renderer-to-provider/zeocore calls.
- No secret material in public protocol or frontend.
- No “Swift Master,” `Integrator` or other invented seat.
- No second organizational truth store in Console.
- No fake dashboard state presented as dogfood evidence.
- No provider mutation in A0/A1.
- No social connector before Google/quote vertical works.
- No media-only product acceptance.
- No Unit 11 completion claim from dogfood build.

## F. First filing order

1. Multi-project monorepo doctrine (R1–R5).
2. Console product/interaction doctrine (R6–R10).
3. M0 migration charter.
4. C0/R0 charters after M0 closure.
5. Connection/quote rulings when their packets approach.

This order lets governance become mechanical before multiple project bindings begin writing the same repository.

