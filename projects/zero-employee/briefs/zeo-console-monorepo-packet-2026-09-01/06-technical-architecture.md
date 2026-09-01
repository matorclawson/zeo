---
genre: principal-planning-input
project: zero-employee
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "06"
created: 2026-09-01
updated: 2026-09-01
status: PRINCIPAL_DRAFT
authority: "Predecessor planning input; non-operative until the grounded Principal disposition and independent Sparring review."
source_body_sha256: 6014da06f98400b92b78e5424bf143a49cdf3b4290203f2024a38e11bdcd86af
---

# ZEO Console Technical Architecture

Status: `PRINCIPAL_DRAFT`

## 1. Process topology

```text
ZEO.app
├── Swift native shell
│   ├── menu bar and windows
│   ├── permissions/audio/notifications
│   ├── artifact preview/print/share
│   ├── WKWebView host
│   └── zeo-api URL-scheme bridge
├── bundled private TypeScript/React renderer
└── supervised local ZEO Go coordinator
    ├── organizational authority
    ├── Console projection API
    ├── SurfaceSpec projection
    ├── command/revalidation
    └── capability path to zeocore/ZEOconnect
```

Console is one installable product with multiple security/process components. One app does not require one process or one language.

## 2. Responsibility boundaries

### Swift shell

Owns:

- application lifecycle;
- menu-bar item;
- windows and native menus;
- keyboard shortcuts;
- microphone/system-audio permission prompts;
- explicit capture controls;
- local notifications;
- file import/export;
- Quick Look, PDFKit/AVKit integration;
- printing and sharing;
- WebKit configuration and bridge;
- helper/coordinator lifecycle and health;
- code-signing/notarization/update integration later.

Does not own:

- organizational state;
- decision validity;
- seat authority;
- retry policy;
- effect authorization;
- quote pricing semantics;
- connection credentials.

### TypeScript renderer

Owns:

- rendering `SurfaceSpec`;
- visual components and transitions;
- local view state such as expanded evidence drawer;
- accessibility structure within the web surface;
- form input collection before submission;
- artifact layout around native preview bridges;
- design tokens and visual regression fixtures.

Does not own:

- durable state;
- permitted action discovery beyond the spec;
- authorization;
- provider calls;
- secret storage;
- background work;
- arbitrary HTML/model code execution.

### ZEO Go

Owns:

- Console session authentication;
- projection cutoffs and state versions;
- `DecisionPacket` and `SurfaceSpec` composition;
- artifact/evidence resolution;
- `SurfaceActionRequest` validation;
- judgment and response receipts;
- work/effect state;
- zeocore/ZEOconnect capability requests;
- all authoritative persistence.

## 3. Frontend stack

Recommended:

- TypeScript strict mode;
- React;
- Vite for deterministic local bundling;
- CSS custom properties/design tokens;
- small internal component library;
- generated API/types from committed schemas;
- Vitest;
- Playwright component/journey tests.

Avoid initially:

- Electron;
- Tauri/Rust;
- Next.js/server-side rendering;
- remote CDN assets;
- runtime npm installation;
- generic low-code component frameworks;
- model-generated React;
- analytics SDKs that export organizational content.

Dependencies require an explicit inventory, license check, lockfile and provenance. The signed app bundles all executable frontend bytes.

## 4. WebKit security boundary

The renderer loads only bundled application resources.

Required configuration:

- strict Content Security Policy;
- no remote JavaScript, fonts or styles;
- navigation disabled except explicit allow-listed links opened in the system browser;
- no arbitrary new windows;
- no direct filesystem URLs;
- no direct localhost/provider networking from JavaScript;
- minimal `WKScriptMessageHandler` surface;
- structured messages with size bounds and schema validation;
- no secrets in JavaScript storage;
- clear renderer storage on logout/reseat where applicable;
- reject unknown bridge commands.

## 5. Local API transport

The existing governed local IPC boundary remains authoritative. JavaScript cannot connect directly to a Unix-domain socket, so Swift supplies a narrow bridge.

Recommended request path:

```text
TypeScript fetch zeo-api://v1/surfaces/current
→ WKURLSchemeHandler
→ Swift validates method/path/size/session
→ local UDS request to ZEO Go
→ bounded JSON response
→ Swift revalidates media/type/size
→ renderer
```

Benefits:

- no general localhost HTTP listener;
- one native mediation point;
- testable request/response contract;
- renderer cannot choose arbitrary socket paths;
- app identity and session can bind the bridge.

The scheme handler exposes only committed Console API routes. It is not an arbitrary proxy.

## 6. Console API v1

Initial read routes:

- `GET /v1/presence`
- `GET /v1/surfaces/current`
- `GET /v1/decisions`
- `GET /v1/decisions/{id}`
- `GET /v1/artifacts/{id}/metadata`
- `GET /v1/artifacts/{id}/content` with bounded range support
- `GET /v1/connections`
- `GET /v1/receipts`
- `GET /v1/search`

Initial command routes:

- `POST /v1/surface-actions`
- `POST /v1/capture-sessions`
- `POST /v1/capture-sessions/{id}/stop`
- `POST /v1/utterances/{id}/confirm`
- `POST /v1/connection-actions`
- `POST /v1/exports`

Every command requires:

- Console session ID;
- organization ID;
- external/human principal binding where authority is consumed;
- surface/decision ID;
- state version;
- action ID enumerated by the active spec;
- idempotency key;
- explicit input digest;
- current authorization evaluation.

## 7. Surface action protocol

```yaml
schema_version: 1
request_id: request_...
session_id: console_session_...
surface_id: surface_...
surface_state_version: 42
action_id: approve_exception
input:
  choice: approve
input_digest: sha256:...
idempotency_key: ...
submitted_at: ...
```

ZEO Go verifies that:

- surface exists and is current;
- action was present in exact spec;
- input validates;
- decision remains open;
- authenticated principal may exercise the required authority;
- artifact/evidence binding is unchanged;
- irreversible confirmation mechanics were satisfied;
- idempotency key has not been consumed with different input.

Denial produces a complete refusal receipt and no mutation.

## 8. Artifact transport

Artifacts remain content-addressed outside frontend state.

- metadata includes digest, media type, size, provenance and safe display name;
- Swift/native preview is preferred for PDF, media and Quick Look types;
- renderer never receives unrestricted host paths;
- artifact bytes are range-bounded;
- digest verified before authority-consuming display when required;
- external embedded content is disabled or sanitized;
- generated thumbnails bind source digest and generator version.

## 9. Capture and transcription

A0 uses microphone push-to-talk. Meeting/system audio follows only after privacy and permission testing.

Flow:

```text
explicit start
→ visible native capture state
→ bounded local audio artifact
→ transcription adapter
→ transcript + confidence/timing
→ ConversationObservation
→ optional correction/confirmation
→ DelegationProposal or judgment flow
```

Rules:

- raw audio retention is explicit and policy-bound;
- discarded audio means transcript remains derived observation;
- material authority requires manual confirmation;
- capture failures cannot fabricate empty success;
- no audio is sent to a provider without disclosed authorization;
- Python-side transcription during dogfood is an adapter, not organizational authority.

## 10. Connection path

Console never talks directly to zeocore or hosted ZEOconnect.

```text
Console action
→ ZEO Go ConnectionCommand
→ authority and organization binding
→ zeocore local API or hosted ZEOconnect
→ ConnectionProjection/BrokerExecutionReceipt
→ ZEO Go organizational disposition
→ Console projection
```

OAuth browser handoff may use hosted/public callback infrastructure, but its result returns through the bound enrollment session. Wrong organization, device, account or expired state refuses.

## 11. Build and source layout

```text
console/
├── App/
│   ├── ZEOApp.swift
│   ├── MenuBar/
│   ├── Windows/
│   ├── Bridge/
│   ├── Capture/
│   ├── Preview/
│   └── Resources/
├── Renderer/
│   ├── src/
│   │   ├── components/
│   │   ├── surfaces/
│   │   ├── api/
│   │   ├── design/
│   │   └── app/
│   ├── package.json
│   └── package-lock.json
├── Tests/
│   ├── Swift/
│   ├── Renderer/
│   ├── Journeys/
│   └── Fixtures/
└── ZEO.xcodeproj/
```

The Xcode project may be committed initially because one `Master (zeo-console)` owns it. If merge conflicts become measured, introduce a project generator through a separate ruling—not preemptively.

## 12. CI

Console gate:

- schema/client generation clean;
- npm clean install from lockfile;
- TypeScript typecheck;
- lint/format;
- renderer unit tests;
- Playwright component/journey tests;
- Swift build;
- XCTest;
- bridge contract tests;
- signed-bundle-resource manifest check;
- secret/path canary scan;
- no-network renderer test;
- visual-regression artifacts.

Protocol changes run Runtime Go contract tests and Console gates. Root `make verify` runs all supported gates.

## 13. Distribution boundary

Dogfood builds may be locally signed under a documented non-release profile. They are not Maria-ready releases.

Unit 11 still owns:

- Developer ID and notarization;
- signed DMG;
- update channels and signatures;
- migration/rollback;
- clean-Mac installation;
- first-ten-minutes onboarding;
- production repair;
- release secrets and protected workflows.
