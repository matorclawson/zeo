---
genre: principal-planning-input
project: zero-employee
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "01"
created: 2026-09-01
updated: 2026-09-01
status: PRINCIPAL_DRAFT
authority: "Predecessor planning input; non-operative until the grounded Principal disposition and independent Sparring review."
source_body_sha256: efd26da16a131fa1de971c4d6890e4b80a36c62a1a0da9443a321781e455b12f
---

# Authority Classification and Recommended Dispositions

Status: `PRINCIPAL_DRAFT`  
Packet: `planning_53bae14c-7f05-45a6-bfc0-667b07104b8c`

## 1. Authority classes

| Matter | Class | Consequence |
|---|---|---|
| Build a native macOS ZEO Console | `OPERATOR_DECISION_RECEIVED` | Program planning must include it; implementation still requires chartered packets |
| Convert current private repo into a monorepo | `OPERATOR_DECISION_RECEIVED` | Migration must be designed; no path mutation before reviewed migration packet |
| Runtime and Console are distinct projects | `OPERATOR_DECISION_RECEIVED` | Project registry and independent occupancies required |
| Console v0 five capabilities | `OPERATOR_DECISION_RECEIVED` | Scope fence; a sixth capability requires amendment |
| Quote desk is key customer function | `OPERATOR_DECISION_RECEIVED` | Product charter and journeys center Lucy and David |
| TypeScript frontend | `OPERATOR_DIRECTION` | Technical packet uses a private TypeScript renderer inside a native shell |
| Swift/native macOS integration | `ACCEPTED_ARCHITECTURE_INPUT` | Swift owns operating-system integration and app shell |
| Repository/project doctrine in this packet | `PROPOSED` | Requires Sparring ruling before operative use |
| Additive root-Go monorepo layout | `PROPOSED` | Recommended over immediate `runtime/` move |
| Cross-project packet and review matrix | `PROPOSED` | Required before two project teams share the repo |
| Surface specification under `protocol/` | `PROPOSED` | Requires Unit 9 compatibility disposition |

## 2. Recommended Principal decisions

### D1 — Repository and project are distinct governed objects

Adopt:

> One repository may contain multiple projects. Repository identity governs Git, integration and protected-base state. Project identity governs purpose, authority, occupancy, packet scope, review and owned paths.

The repository is `zero-employee`. Initial projects:

- `zeo-runtime`
- `zeo-console`

`zeo-product-release` is not a permanent third project or seat system. It is a cross-project packet class used when producing the one shipped product.

### D2 — Canonical seats remain unchanged

Adopt:

> Operator, Principal, Master and Sparring remain the only canonical seats. Every occupancy and message additionally binds `project_id`.

Valid:

```text
FROM: Master (zeo-console)
```

Invalid:

```text
FROM: Swift Master
FROM: Console Integrator
FROM: Successor Console Master
```

Language is capability evidence on the runtime binding, not seat identity.

### D3 — One primary project and one owning Master per packet

Adopt:

- a packet names exactly one `primary_project_id`;
- one Master owns the coherent outcome;
- secondary project paths require an explicit `cross_project_scope`;
- no two active packets may own the same path key;
- multiple projects may work concurrently only on disjoint ownership keys.

### D4 — Runtime owns organizational semantics

Adopt:

> `zeo-runtime` owns canonical organizational records, command semantics, authority evaluation, receipt meaning and source surface schemas. `zeo-console` owns native presentation, interaction, accessibility and operating-system integration. Console cannot define organizational truth.

Console may propose a protocol change. Runtime must accept and own its semantic definition.

### D5 — Protocol is a shared path with one semantic owner

Adopt:

- `protocol/` source schemas are owned by `zeo-runtime`;
- Console is a required compatibility consumer;
- generated bindings are reproducible outputs;
- a protocol semantic change receives runtime review plus Console compatibility evidence;
- a breaking protocol change touching Console behavior receives exact-head verdicts from both project Sparrings.

This avoids an ownerless “shared” directory and avoids creating a fifth seat or third permanent project.

### D6 — Additive monorepo conversion

Adopt:

> Keep the Go module and existing Go paths at repository root initially. Add `console/`, `protocol/`, `packaging/`, project manifests and project-aware gates. Do not move the Go tree into `runtime/` during active Unit 2 work.

The directory layout can be reconsidered after the product has two stable release consumers. Monorepo status comes from governed project boundaries, not cosmetic nesting.

### D7 — Native shell plus private TypeScript renderer

Adopt provisionally:

- Swift/SwiftUI owns app lifecycle, menu bar, windows, audio permissions/capture, notifications, printing, file dialogs, Quick Look/PDFKit, update/security hooks and the WebKit boundary.
- React/TypeScript owns declarative surface rendering and the high-iteration visual layer.
- bundled web assets are signed with the app and load no remote executable code.
- TypeScript reaches ZEO Go only through the Swift bridge to the governed local IPC API.

No Electron, generic browser server, Tauri or direct provider connection is required.

### D8 — Console A0 may precede full Unit 9 closure only as a named kernel slice

Adopt:

> The Console may consume a deliberately extracted minimum projection/decision contract before full Unit 9 closes, but this earns `CONSOLE_KERNEL_ACCEPTED`, not `UNIT_9_CLOSED`.

The slice must use real receipts and exact artifacts. Fake visual state is permitted only in UI unit tests and must be labeled fixture data.

## 3. Decisions deliberately not made here

- Final public product name shown in the macOS menu bar.
- Whether the eventual Maria/Lucy release uses the same Console name.
- Hosted ZEOconnect pricing or entitlement policy.
- App Store distribution versus notarized direct distribution.
- Permanent local transcription engine.
- Automatic meeting detection or wake word.
- Native iOS application.
- General-purpose user-authored surface components.
- Full quote-domain pricing model.
- Moving Go code into `runtime/`.

## 4. Required doctrine filings

1. `MONOREPO_PROJECT_IDENTITY`
2. `PROJECT_SCOPED_OCCUPANCY`
3. `CROSS_PROJECT_PACKET`
4. `SHARED_PATH_SINGLE_OWNER`
5. `CONSOLE_PROJECTION_NONAUTHORITY`
6. `VOICE_INPUT_MANUAL_AUTHORITY`
7. `DECLARATIVE_SURFACE_SPEC`
8. `CONSOLE_KERNEL_ACCEPTED_NOT_UNIT9_CLOSED`
9. `SIGNED_BUNDLED_WEB_ASSETS_ONLY`
10. `PROTOCOL_BREAKING_CHANGE_DUAL_REVIEW`

