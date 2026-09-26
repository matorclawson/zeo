---
brief: zeo-app-ephemeral-software-principal-briefing
n: 31
slug: zeo-app-ephemeral-software-principal-briefing-2026-09-01
project: zero-employee
project_target: zeo-app
genre: brief
created: '2026-09-01'
updated: '2026-09-01'
status: OPERATOR-COMMISSION-VALIDATED-BY-BRIEF-32
prepared_by: Operator
provenance: 'Operator-authored body imported byte-for-byte from the shared main checkout; source body SHA-256 1c8e205a653f581c9433d3714d0de7e6256bc9ed89f1b7813088a6ffbd3ea3f8. Frontmatter added by Principal zep3; it carries no validation or adoption.'
validation: 'See 32-zeo-app-ephemeral-software-principal-hard-byte-validation-2026-09-01.md; ADOPTED WITH BINDING AMENDMENTS.'
---

# ZEO App Ephemeral Software — Principal Architecture Briefing

FROM: Operator  
TO: Principal (ZEO app)  
CC: Principal (ZEO Go), Master (ZEO app), Sparring (ZEO app)  
AUTHORITY: Operator — product direction and architecture commission  
MESSAGE TYPE: DECISION  
MESSAGE ID: msg_786044aa-6829-4867-b8e9-27c7c38242be  
CREATED AT: 2026-09-01T19:03:53Z  
CORRELATION ID: corr_zeo-app-ephemeral-software  
CAUSATION ID: none  
BOUND TO: ZEO app planning packet dated 2026-09-01; operative ZEO Go authority architecture; Operator direction that the product is ZEO, not “ZEO Console”  
SUBJECT: Commission the declarative TypeScript Surface Runtime that makes ephemeral software real inside the native ZEO macOS app

## Outcome

The native macOS product is named **ZEO**. Its repository project key is `zeo-app`; its source root is `app/`. “Console” is not the product name and should not appear in customer-facing language.

The app will implement **ephemeral software** through a private, ahead-of-time-built TypeScript component runtime hosted inside a native Swift/SwiftUI application. ZEO Go will send typed, versioned JSON surface descriptions. The renderer will compose already-reviewed components into temporary, task-specific interfaces. No model-generated executable code, runtime TypeScript compilation, remote JavaScript, arbitrary HTML or general web application is authorized.

The governing product thesis is:

> **Voice-first input, artifact-first output, surface-ephemeral interaction.**

The governing technical thesis is:

> **Durable truth lives in ZEO Go. Swift owns the trusted native shell. Precompiled TypeScript owns visual composition. JSON describes a temporary projection; it never creates authority.**

This briefing gives the Principal the complete architecture target, the non-negotiable boundaries, the first vertical slice, the packet sequence and the acceptance fixtures to turn into durable rulings and implementation charters.

---

## 1. Why this exists

Lucy from the ice-cream shop and David from the print shop do not want a CRM, a workflow builder, a developer console or a chatbot with a permanent transcript. They want their business to move forward while they focus on customers, craft, judgment and relationships.

Their software should appear when there is something concrete to understand, correct, approve, repair or receive:

- a customer inquiry needs missing information;
- a quote is ready to review;
- a margin exception needs judgment;
- a connection needs repair;
- a completed artifact is ready to print or send;
- a risk or uncertainty must be made visible.

Once the need is resolved, the active interface should leave. The quote, decision, evidence, receipt, connection and work history remain durable and retrievable.

This is what “ephemeral” means here:

> The **projection** is temporary. The **organization’s memory and accountability are not**.

The design should feel less like navigating a software product and more like a capable organization placing the right paper, comparison, question or control in front of the operator at the right moment.

---

## 2. Binding product vocabulary

| Concept | Binding name | Meaning |
|---|---|---|
| Customer-facing application | **ZEO** | The signed native macOS product |
| Repository project | `zeo-app` | The app project within the private product monorepo |
| Source root | `app/` | Swift shell and private renderer source |
| Visual subsystem | **Surface Runtime** | The system that renders ephemeral interfaces |
| Durable UI description | `SurfaceSpec` | Versioned declarative JSON emitted under Go control |
| One materialized instance | `SurfaceSession` | A bounded projection tied to exact organizational state |
| User action submission | `SurfaceActionRequest` | An untrusted request that ZEO Go revalidates |
| Rendering evidence | `SurfacePresentationReceipt` | Record of the exact spec, renderer and artifact digests presented |
| Multi-step temporary experience | `InteractionFlowSpec` | A later, bounded state graph composed from the same grammar |

Do not use these as customer-facing names:

- Console;
- dashboard;
- control plane;
- workflow runner;
- packet viewer;
- agent terminal;
- MCP client;
- JSON renderer.

Those may describe internals in engineering documents where necessary, but never the persona experience.

---

## 3. The architecture in one view

```mermaid
flowchart TD
    Truth["Durable state and receipts<br/>ZEO Go"]
    Compiler["Surface Compiler<br/>Go"]
    Bridge["Trusted native shell<br/>Swift / SwiftUI"]
    Runtime["Surface Runtime<br/>precompiled TypeScript"]
    Action["SurfaceActionRequest<br/>untrusted input"]

    Truth --> Compiler
    Compiler -->|"versioned SurfaceSpec JSON"| Bridge
    Bridge --> Runtime
    Runtime --> Action
    Action -->|"revalidate against current truth"| Truth
```

The flow is deliberately asymmetric:

1. ZEO Go projects what may be shown and which actions may be offered.
2. Swift mediates the local trust boundary and native capabilities.
3. TypeScript renders and gathers input.
4. Every action returns to ZEO Go as an untrusted proposal.
5. ZEO Go decides whether the action is still valid and records the result.

The renderer never becomes a second authority plane.

---

## 4. The four-layer model

### 4.1 Durable organizational truth

Owned by ZEO Go:

- organizations;
- seats and runtime bindings;
- mandates, packets, attempts and work state;
- business knowledge and configuration;
- decisions and judgments;
- artifacts and their digests;
- receipts and evidence;
- connections and external identities;
- effect authorizations and effect outcomes;
- deadlines, freshness and occupancy.

The app cannot calculate, infer or mutate these records directly.

### 4.2 Surface need

ZEO Go recognizes that current durable state requires human perception or judgment. It creates a typed `SurfaceNeed`, for example:

- `QUESTION_REQUIRED`;
- `DECISION_REQUIRED`;
- `ARTIFACT_REVIEW_REQUIRED`;
- `EXCEPTION_DISCLOSURE_REQUIRED`;
- `CONNECTION_REPAIR_REQUIRED`;
- `WORK_EXPLANATION_AVAILABLE`;
- `COMPLETED_ARTIFACT_AVAILABLE`.

A need is not yet UI. It states the organizational reason an interface may exist.

### 4.3 Surface session and declarative spec

The Go Surface Compiler converts the need into one bounded `SurfaceSession` and one immutable `SurfaceSpec` tied to:

- organization;
- subject and app session;
- purpose;
- projector cutoff;
- exact state version;
- exact decision/work/artifact identifiers;
- evidence references;
- allowed actions;
- expiry conditions;
- safe fallback.

### 4.4 Materialized interface

The Surface Runtime turns the spec into a temporary visual experience using only a committed component registry. The renderer may hold transient presentation state—scroll position, expanded evidence, unfinished form input—but no organizational truth.

When the need resolves, the surface expires and leaves the active stage. It may later be reconstructed from receipts and current truth, but an expired surface never regains authority.

---

## 5. Non-negotiable authority boundary

The following table is binding.

| Concern | ZEO Go | Swift shell | TypeScript Surface Runtime |
|---|---:|---:|---:|
| Organizational truth | Owns | Reads projections | Reads projections |
| Surface purpose and permitted actions | Owns | Transports | Renders only |
| Business rules and quote pricing | Owns | No | No |
| Decision validity | Owns | No | No |
| Effect authorization | Owns | No | No |
| Action revalidation | Owns | Transports | No |
| Native lifecycle and windows | No | Owns | No |
| App permissions and capture indicators | Commands policy; receives evidence | Owns mechanics | Displays state |
| Keychain / signing integration | Requests through bounded service | Owns approved adapter boundary | Never accesses |
| PDFKit, Quick Look, printing, share | Supplies exact artifact | Owns | Requests native presentation |
| Visual composition | Supplies spec | Hosts | Owns rendering |
| Local form/view state | No | Limited | Owns, transient |
| Provider/network calls | Through governed capability path | Only explicit OS handoff | Never |
| Secrets | Never exposed to UI projection | Never exposed to renderer | Never receives |

### 5.1 Models cannot mint controls

A model may propose:

- explanatory text;
- a question;
- a summary;
- an ordering of already-authorized components;
- which evidence may be useful;
- a recommended option with reasoning.

A model may not create:

- a new command;
- an action identifier;
- an authorization requirement;
- an executable component;
- arbitrary HTML, CSS or JavaScript;
- a provider URL;
- a secret-bearing field;
- a new business mutation.

Only deterministic Go code can bind action IDs to committed commands and current authority.

---

## 6. Why TypeScript is correct—and what “TypeScript runtime” does not mean

TypeScript is an authoring language for the component system, not a language compiled or interpreted for each surface.

### 6.1 Build time

During development and release:

```text
TypeScript + components + styles
→ typecheck
→ tests
→ bundle/minify
→ signed application resource manifest
→ notarized ZEO.app
```

The distributed application contains ordinary precompiled JavaScript and static assets. It does not contain a TypeScript compiler, Node.js runtime, package manager or development server.

### 6.2 Runtime

At runtime:

```text
SurfaceSpec JSON
→ JSON parse
→ schema/version validation
→ component-registry lookup
→ React render
```

There is:

- no TypeScript transpilation;
- no `npm install`;
- no Vite development server;
- no model call in the render path;
- no generated React source;
- no dynamic module download;
- no remote executable content;
- no arbitrary `eval` or `Function` construction.

### 6.3 Why not build every surface directly in SwiftUI

SwiftUI remains essential for the product shell, permissions, capture, windows, previews, printing, updates and macOS behavior. But using SwiftUI for every evolving surface would slow component iteration, make a later second client more expensive and tempt product logic into the native adapter.

The private TypeScript renderer gives us:

- rapid component development by coding agents;
- a strong schema/type boundary with generated types;
- easy visual fixtures and regression tests;
- flexible composition without compiling a new native view for every surface shape;
- a future path to render the same protocol on another trusted client;
- clear separation between product presentation and authority.

The result is hybrid by design: **native product, web-rendered declarative stage, Go-owned truth**.

---

## 7. Native product topology

```text
ZEO.app
├── Swift / SwiftUI shell
│   ├── menu-bar presence
│   ├── windows and native menus
│   ├── capture and privacy indicators
│   ├── notifications and shortcuts
│   ├── PDFKit / Quick Look / AVKit
│   ├── print, export and share
│   ├── WKWebView host
│   └── narrow zeo-api bridge
├── private precompiled Surface Runtime
│   ├── JavaScript bundle
│   ├── CSS/design tokens
│   ├── component registry
│   └── local signed assets
└── supervised ZEO Go service
    ├── durable organizational state
    ├── projection and Surface Compiler
    ├── command validation
    ├── receipts and artifacts
    └── governed connection/effect path
```

One product does not require one operating-system process or one language. The boundaries must be explicit, authenticated and tested.

---

## 8. SurfaceSpec v1 contract

The Principal must charter `SurfaceSpec v1` as a protocol object, not a frontend convenience.

### 8.1 Proposed envelope

```json
{
  "schema_version": "zeo.surface/v1",
  "surface_id": "surface_01...",
  "session_id": "surface_session_01...",
  "organization_id": "org_01...",
  "purpose": "DECISION",
  "title": "The Windsor quote is below your normal margin",
  "summary": "Approve a lower margin or revise the price before the quote is sent.",
  "projector_cutoff": "2026-09-01T10:00:00Z",
  "state_version": 42,
  "fresh_until": "2026-09-01T10:05:00Z",
  "bindings": {
    "decision_id": "decision_01...",
    "work_id": "work_01...",
    "artifact_ids": ["artifact_quote_01..."]
  },
  "evidence_refs": [
    {"id": "receipt_01...", "digest": "sha256:..."},
    {"id": "artifact_quote_01...", "digest": "sha256:..."}
  ],
  "layout": {
    "kind": "FOCUSED_REVIEW",
    "regions": [
      {"id": "primary", "width": "FLEX"},
      {"id": "evidence", "width": "COLLAPSIBLE"}
    ]
  },
  "components": [
    {
      "component_id": "quote",
      "type": "QuotePreview",
      "region": "primary",
      "props": {"artifact_ref": "artifact_quote_01..."}
    },
    {
      "component_id": "margin",
      "type": "Comparison",
      "region": "primary",
      "props": {
        "subject": "margin",
        "current_value_ref": "projection_margin_current_01...",
        "baseline_value_ref": "projection_margin_policy_01..."
      }
    },
    {
      "component_id": "recommendation",
      "type": "Recommendation",
      "region": "primary",
      "props": {"proposal_ref": "proposal_01..."}
    }
  ],
  "actions": [
    {
      "action_id": "approve_margin_exception",
      "label": "Approve this exception",
      "command": "judgment.respond",
      "authority_class": "MATERIAL",
      "reversibility": "IRREVERSIBLE",
      "input_schema_ref": "zeo.input/empty-v1",
      "confirmation": {"kind": "PRESS_AND_HOLD", "duration_ms": 900}
    },
    {
      "action_id": "revise_quote_price",
      "label": "Revise the price",
      "command": "quote.revise_price",
      "authority_class": "REVERSIBLE",
      "reversibility": "REVERSIBLE",
      "input_schema_ref": "zeo.input/money-v1",
      "confirmation": {"kind": "CLICK"}
    }
  ],
  "expires_when": [
    {"kind": "DECISION_CONSUMED", "id": "decision_01..."},
    {"kind": "STATE_VERSION_CHANGED", "from": 42},
    {"kind": "ARTIFACT_DIGEST_CHANGED", "id": "artifact_quote_01..."}
  ],
  "fallback": {
    "text": "A quote margin decision is required.",
    "evidence_refs": ["receipt_01...", "artifact_quote_01..."]
  }
}
```

### 8.2 Required invariants

1. Every spec has a recognized schema version.
2. Every spec binds one organization and one surface session.
3. Every authority-sensitive spec binds an exact state version.
4. Every displayed material claim resolves to evidence or an explicitly labeled projection.
5. Every artifact required for judgment binds a content digest.
6. Every action is enumerated in the spec.
7. Every action maps to a committed Go command identifier.
8. Every action declares authority and reversibility.
9. Every action declares an input schema.
10. Every irreversible action declares manual confirmation mechanics.
11. Expiry is explicit and rechecked before action.
12. Unknown components preserve a safe textual fallback.
13. Unknown actions are never presented as enabled controls.
14. A renderer cannot add, widen or relabel an action without changing the signed/spec digest.
15. Displayed human text never substitutes for bound identifiers or versions.

### 8.3 What is not in the spec

- executable source;
- arbitrary URLs;
- CSS supplied by a model;
- raw SQL or provider queries;
- access tokens or secrets;
- host filesystem paths;
- arbitrary callback names;
- unrestricted markup;
- business-policy expressions;
- model prompts;
- permission grants.

---

## 9. SurfaceActionRequest and refusal semantics

The renderer sends input; it does not execute the action.

```json
{
  "schema_version": "zeo.surface-action/v1",
  "request_id": "request_01...",
  "organization_id": "org_01...",
  "app_session_id": "app_session_01...",
  "surface_id": "surface_01...",
  "surface_session_id": "surface_session_01...",
  "surface_state_version": 42,
  "surface_spec_digest": "sha256:...",
  "action_id": "approve_margin_exception",
  "input": {},
  "input_digest": "sha256:...",
  "idempotency_key": "idem_01...",
  "interaction_evidence": {
    "confirmation_kind": "PRESS_AND_HOLD",
    "confirmation_duration_ms": 1024
  },
  "submitted_at": "2026-09-01T10:02:00Z"
}
```

ZEO Go must revalidate:

- current authenticated human principal;
- organization and app-session binding;
- exact spec digest;
- exact state version;
- decision/work status;
- action membership in the exact spec;
- input schema and digest;
- artifact/evidence bindings;
- confirmation requirement;
- authority policy;
- idempotency state;
- expiry, revocation and freshness.

A refusal must produce a complete deterministic receipt, consume no authority, create no partial mutation and trigger no external effect.

Duplicate requests with the same key and the same input return the same result. Reuse of the key with different input refuses.

---

## 10. Finite component grammar v1

The first release should be intentionally small. A component is admitted only when it supports a real persona judgment or artifact journey and has failure, accessibility and evidence behavior defined.

### 10.1 Foundation

| Component | Purpose |
|---|---|
| `TextBlock` | Plain bounded narrative or instruction |
| `StatusBadge` | Truthful finite state, never inferred activity |
| `TimestampWithFreshness` | Time plus stale/fresh semantics |
| `EvidenceLink` | Open exact receipt, artifact or source |
| `Divider` | Visual structure only |

### 10.2 Judgment

| Component | Purpose |
|---|---|
| `Question` | One bounded missing-information request |
| `ChoiceSet` | Enumerated options supplied by Go |
| `NumericInput` | Schema-bounded number/money/quantity |
| `Comparison` | Current vs baseline/policy/prior |
| `Recommendation` | Labeled proposal with evidence |
| `Dissent` | Strongest material alternative or objection |
| `Consequence` | Plain-language outcome of a choice |
| `ConfirmationHold` | Native-like deliberate irreversible confirmation |

### 10.3 Work and evidence

| Component | Purpose |
|---|---|
| `Briefing` | Current outcome, material state and next need |
| `Timeline` | Receipt-grounded event sequence |
| `ProgressEvidence` | Last evidence and next expected event—not percent theater |
| `ExceptionCard` | Policy, capacity, uncertainty or quality exception |
| `UncertaintyDisclosure` | Observed/inferred/unknown distinction |
| `ReceiptList` | Bounded evidence drill-down |
| `CostValuePair` | Bounded resource/value comparison |

### 10.4 Artifacts

| Component | Purpose |
|---|---|
| `ArtifactPreview` | Generic metadata and native preview request |
| `PDFPreview` | Exact content-addressed PDF |
| `ImagePreview` | Exact image artifact |
| `VideoPreview` | Exact media review with bounded controls |
| `TranscriptPreview` | Transcript plus confidence/source markers |
| `DiffPreview` | Before/after content review |
| `TablePreview` | Bounded data table |
| `QuotePreview` | Branded quote artifact and business summary |

### 10.5 Connections and repair

| Component | Purpose |
|---|---|
| `ConnectionCard` | Business connection, not developer integration |
| `ExternalIdentity` | Verified account/business identity |
| `HealthState` | Current connection health and last successful evidence |
| `RepairAction` | Start a governed repair ceremony |
| `RevocationAction` | Deliberately revoke a connection |

### 10.6 Capture

| Component | Purpose |
|---|---|
| `CaptureBar` | Explicit capture start/stop state |
| `RecordingIndicator` | Unmissable privacy state |
| `TranscriptDraft` | Derived observation with uncertainty |
| `UtteranceConfirmation` | Correct or confirm proposed meaning |

### 10.7 Admission contract for later components

Every new component must provide:

- business need and persona trace;
- JSON schema;
- generated TypeScript and Go types;
- safe empty/loading/stale/offline/error states;
- accessibility semantics;
- keyboard behavior;
- light/dark/high-contrast fixtures;
- maximum content and payload bounds;
- evidence semantics;
- unknown-version behavior;
- visual-regression fixtures;
- a proof that it cannot mint authority.

---

## 11. InteractionFlowSpec: later, not first

Some jobs require several temporary steps: fill missing quote details, compare pricing, review the quote, confirm sending. Do not encode this as arbitrary client routing or a frontend-owned workflow.

After single-surface v1 is proven, ZEO Go may emit a bounded `InteractionFlowSpec`:

```text
step A: clarify requirements
→ step B: review quote
→ step C: resolve exception
→ step D: confirm send
```

Rules:

- the state graph is finite and schema-validated;
- Go owns transitions;
- the client cannot skip or invent a step;
- every step has its own current-state binding;
- durable organizational actions occur only through Go commands;
- browser navigation history is never business workflow state;
- resume reconstructs from Go truth, not client storage.

The Principal must keep this out of the first implementation packet so the team proves the single-surface authority boundary before introducing flow semantics.

---

## 12. Performance and “snappy” experience

The operator must never wait for TypeScript compilation, a coding agent or a model before an already-known surface can appear.

### 12.1 Performance architecture

- Bundle the renderer ahead of time.
- Keep one constrained `WKWebView` warm after app launch.
- Preload the component registry, fonts and design tokens from signed local resources.
- Maintain a local read projection of current presence, next decision and recent artifacts.
- Precompute likely surfaces when durable state changes, not only when the window opens.
- Stream bounded artifact metadata first; load large content progressively.
- Use native PDFKit/Quick Look/AVKit for heavyweight artifacts.
- Never place model inference in the paint or click-response path.
- Submit actions optimistically only at the presentation layer; never claim organizational success before a receipt returns.

### 12.2 Proposed budgets for A0

These are acceptance targets for local fixture data on a supported development Mac; the Principal may tighten them after measurement but should not silently weaken them.

| Event | Target |
|---|---:|
| Menu-bar popover visible after click | ≤ 100 ms |
| Warm app window visible | ≤ 150 ms |
| Cached SurfaceSpec first meaningful paint | ≤ 100 ms after bridge response |
| Local current-surface API response, p95 | ≤ 50 ms |
| Action acknowledgement that submission was received | ≤ 100 ms |
| Deterministic local refusal or acceptance receipt, p95 | ≤ 250 ms excluding external effects |
| Evidence drawer open | ≤ 100 ms |
| Initial artifact metadata | ≤ 100 ms |
| Cold app meaningful state | ≤ 2 s on supported hardware |

External provider or model work is asynchronous and visibly receipt-grounded. A slow provider must not freeze the app.

### 12.3 No activity theater

Permitted progress language:

- “Last evidence received 18 seconds ago.”
- “Waiting for Google to confirm delivery.”
- “Blocked: the connected account needs repair.”
- “Working: quote calculation started; next checkpoint expected by 10:12.”

Prohibited:

- invented completion percentages;
- endless spinners with no evidence;
- “all good” inferred from silence;
- animations implying a model is working when no live attempt exists.

---

## 13. Trusted Swift bridge and WebKit restrictions

The Surface Runtime is not a general browser.

### 13.1 Resource policy

- Load only signed/bundled application resources.
- Apply a strict Content Security Policy.
- Disallow remote scripts, styles, fonts and modules.
- Disallow `eval`, dynamic function construction and WebAssembly initially.
- Disallow renderer-originated public network requests.
- Disallow arbitrary filesystem access.
- Open allow-listed external links only through an explicit Swift/system-browser handoff.
- Disable arbitrary navigation, popups and new windows.
- Store no secrets in cookies, local storage or IndexedDB.

### 13.2 API bridge

Recommended path:

```text
TypeScript request: zeo-api://v1/surfaces/current
→ WKURLSchemeHandler
→ Swift method/path/size/session validation
→ bounded Unix-domain-socket request to ZEO Go
→ bounded typed JSON response
→ Swift response/media validation
→ Surface Runtime
```

The bridge exposes a committed route allow-list. It is not an arbitrary socket, HTTP or filesystem proxy.

### 13.3 Initial routes

Read:

- `GET /v1/presence`
- `GET /v1/surfaces/current`
- `GET /v1/surfaces/{id}`
- `GET /v1/decisions/{id}`
- `GET /v1/artifacts/{id}/metadata`
- `GET /v1/artifacts/{id}/content` with bounded range support
- `GET /v1/connections`
- `GET /v1/receipts`
- `GET /v1/search`

Commands:

- `POST /v1/surface-actions`
- `POST /v1/capture-sessions`
- `POST /v1/capture-sessions/{id}/stop`
- `POST /v1/utterances/{id}/confirm`
- `POST /v1/connection-actions`
- `POST /v1/exports`

The A0 packet should implement only the subset needed for its vertical slice.

---

## 14. Artifact-first rendering

The visible business artifact—not a conversation—is the center of the experience.

Artifacts remain content-addressed outside renderer state. Metadata includes:

- artifact ID;
- digest;
- media type;
- size;
- safe display name;
- source/provenance;
- generator and version where relevant;
- created-at and supersession state;
- review/decision bindings.

Native previews are preferred for PDF, image, audio/video and Quick Look types. The renderer receives a safe handle, never an unrestricted host path.

If the artifact digest changes after a surface is created or reviewed:

- the surface expires;
- authority controls disable;
- the operator is told that the artifact changed;
- a new surface and review are required.

A prior approval never silently transfers to new bytes.

---

## 15. Voice and capture boundary

Voice-first does not mean voice-only or voice-authoritative.

The hierarchy is:

```text
ConversationObservation
→ ProposedDelegation
→ OperatorInstruction
→ AuthorizedEffect
→ EffectReceipt
```

- Speech merely heard is observation.
- A likely request inferred from speech is a proposal.
- Speech explicitly addressed and attributed to the operator may become an instruction.
- Policy and material confirmation determine whether an effect is authorized.
- The Broker’s result becomes evidence, not retrospective authority.

Voice may:

- invoke Mator;
- ask questions;
- dictate text;
- correct extracted requirements;
- propose a choice;
- request that a decision surface open.

Voice may not by itself:

- consume an irreversible decision;
- send a quote;
- publish content;
- revoke a connection;
- approve a material exception;
- create a reusable credential;
- override a refusal.

Every authority-consuming act requires a deliberate hand action on the rendered surface. Irreversible actions require the confirmation mechanic declared by the spec.

---

## 16. First complete product trace: Lucy and David quote desk

The first business function is not a media-studio workflow. It is a common governed quote capability that works for at least two distinct small businesses.

### 16.1 Common flow

```text
inquiry
→ structured requirements
→ missing-information surface
→ governed pricing/capacity work
→ material exception surface, if required
→ branded quote artifact
→ deliberate send decision
→ governed external effect
→ effect receipt
→ follow-up
```

### 16.2 Lucy fixture

Lucy runs an ice-cream shop. An inquiry requests catering for an event.

ZEO extracts:

- customer identity;
- event date and time;
- location;
- guest count;
- product/flavor needs;
- dietary constraints;
- service/delivery needs;
- contact and response channel.

ZEO asks only what is missing, consults current menu/pricing/capacity/calendar records and prepares a branded quote. A capacity, discount or margin exception becomes a focused judgment surface. The quote can be printed or exported locally. Sending requires the governed connected-effect path.

### 16.3 David fixture

David runs a print shop. An inquiry requests printed materials.

ZEO extracts:

- customer identity;
- quantity;
- dimensions;
- paper/stock;
- color and finish;
- artwork readiness;
- production deadline;
- delivery address;
- contact and response channel.

ZEO consults pricing and production rules, asks for missing fields and surfaces margin/capacity/deadline exceptions. It produces the same quote protocol and surface family with different business configuration and template.

### 16.4 Required ephemeral surfaces

1. Inquiry understanding: observed, inferred and missing fields.
2. One bounded missing-information question.
3. Quote artifact preview.
4. Margin/capacity comparison if material.
5. Recipient/external identity confirmation.
6. Send authorization.
7. Ambiguous/failure/repair surface if the effect is uncertain.
8. Completion and follow-up artifact.

The implementation is not accepted if it is only a chat box that produces a PDF.

---

## 17. Surface lifecycle and recovery

```mermaid
stateDiagram-v2
    [*] --> Proposed
    Proposed --> Active: validated and presented
    Active --> Suspended: app closes or goes offline
    Suspended --> Active: revalidated from Go truth
    Active --> Consumed: action receipt recorded
    Active --> Expired: state/artifact/freshness changed
    Suspended --> Expired: resume validation fails
    Consumed --> Archived
    Expired --> Archived
```

### 17.1 Rules

- `Active` is not durable authority; it is a presentation status.
- Closing the window does not lose work or create a refusal.
- Resuming reconstructs from current Go truth.
- Unsubmitted form state may be retained only as explicitly labeled local draft state.
- A stale surface is never silently refreshed while preserving an irreversible confirmation gesture.
- An expired surface remains explainable through its presentation receipt.
- Search/history retrieves the durable decision/artifact/work, not a zombie interactive page.

### 17.2 SurfacePresentationReceipt

Record at least:

```json
{
  "schema_version": "zeo.surface-presentation-receipt/v1",
  "presentation_id": "presentation_01...",
  "surface_id": "surface_01...",
  "surface_spec_digest": "sha256:...",
  "renderer_build_digest": "sha256:...",
  "component_registry_version": "1.0.0",
  "artifact_digests": ["sha256:..."],
  "organization_id": "org_01...",
  "app_session_id": "app_session_01...",
  "presented_at": "2026-09-01T10:01:00Z",
  "first_meaningful_paint_ms": 61,
  "fallbacks_used": [],
  "accessibility_mode": "DEFAULT"
}
```

This receipt proves what was presented; it does not prove the human understood it or authorized anything.

---

## 18. Design and experience doctrine

1. **Calm authority.** Quiet default; urgency only for material state.
2. **Artifacts dominate.** Quote/document/media is visually primary.
3. **Evidence before animation.** Motion reflects observed change.
4. **Bounded questions.** Ask only what unblocks work.
5. **Consequences before implementation detail.** Explain the business outcome first.
6. **Uncertainty remains visible.** Never smooth inference into fact.
7. **Native where it matters.** Windows, menus, shortcuts, accessibility, printing, privacy and previews feel macOS-native.
8. **No developer vocabulary.** No commits, PRs, JSON, scopes, tokens, stack traces or packets in the default persona view.
9. **Progress without theater.** Show evidence and expectations, not invented percentages.
10. **Operator time is scarce.** Order by materiality and deadline, not notification recency.
11. **Voice in, artifacts out, hands for authority.** This is a product law, not a tagline.
12. **Ephemeral does not mean hidden.** Search, history, privacy, repair and evidence remain reachable.

### 18.1 Permanent shell

The app may retain a small stable shell for:

- Mator presence;
- search and recovery;
- artifacts;
- decisions requiring attention;
- connections and repair;
- privacy/capture controls;
- settings and diagnostics.

These are retrieval and safety affordances, not six permanent business modules. The default experience is Mator plus the presently justified surface.

---

## 19. Security and failure posture

### 19.1 Mandatory refusals

| Injection | Required result |
|---|---|
| Unknown component | Safe text/evidence fallback; no invented control |
| Unknown action | Not rendered; direct submission refuses |
| Unsupported schema version | Refuse active render; display bounded update/compatibility state |
| Stale state version | Disable/refuse; fetch current truth |
| Changed artifact digest | Expire surface and require new review |
| Missing evidence reference | Visible incomplete state; authority controls unavailable |
| Duplicate same action/key/input | Same idempotent result |
| Same key, different input | Refuse |
| Already-consumed decision | Refuse; no second effect |
| Renderer alters recommendation locally | Digest/test detects; no authority change |
| Public network request from renderer | Block |
| Undeclared bridge route | Refuse |
| Oversized JSON/artifact response | Bounded refusal |
| Remote script embedded in artifact | Never execute |
| Secret or host path in renderer payload/log | Canary failure |
| Coordinator restart | Fresh app session; old action request invalid |
| Wrong organization/session | Refuse |
| Voice proposes irreversible effect | Manual surface required |
| Capture starts without explicit action/indicator | Impossible/refuse/stop |
| Provider timeout after dispatch | `AMBIGUOUS`; no blind retry |

### 19.2 Renderer compromise assumption

Design as if the renderer can become confused or malicious. It still must not be able to:

- read credentials;
- reach providers;
- submit an undeclared command;
- bypass state-version checks;
- access arbitrary files;
- convert a presentation action into authority;
- fabricate a successful receipt;
- mutate Go persistence directly.

This is why the Swift bridge is narrow and Go revalidates every command.

---

## 20. Protocol ownership and monorepo governance

The private product monorepo contains multiple projects. Repository identity is not project identity.

Initial project keys:

- `zeo-runtime` — Go authority/runtime;
- `zeo-app` — Swift shell and private TypeScript Surface Runtime.

Proposed roots:

```text
zeo/
├── <existing Go tree remains in place initially>
├── app/
│   ├── macos/
│   ├── renderer/
│   ├── fixtures/
│   └── tests/
├── protocol/
│   ├── surface/
│   ├── app-api/
│   └── generated/
├── packaging/
└── projects/
```

Do not move the existing Go tree into `runtime/` during the first app packets. Add the app/protocol structure first; a root move is a separate migration with module-path, CI, hook and packaging consequences.

### 20.1 Ownership

- `zeo-runtime` owns protocol semantics and Go command behavior.
- `zeo-app` owns renderer behavior and native adapter mechanics.
- `protocol/` is a shared boundary requiring explicit cross-project packet ownership.
- Generated bindings are derived bytes with reproducibility checks.
- An app packet may not edit Go internals merely because they share a repository.
- A runtime packet may not edit visual components without declaring the cross-project scope.

### 20.2 Seats

Do not invent “Swift Master,” “UI Sparring” or “Console Principal.” The canonical seats remain Principal, Master and Sparring; their work is qualified by project and runtime binding:

```text
seat: Master
project: zeo-app
binding: master-zeo-app-<id>
```

The seat persists across model changes. “Successor Master” remains invalid.

---

## 21. Implementation packet sequence

The Principal should mint bounded packets in this order. Parallelism is allowed only after ownership and dependencies are explicit.

### EA-0 — Doctrine and protocol charter

Scope:

- name/product vocabulary;
- four-layer model;
- authority boundary;
- `SurfaceSpec v1` invariants;
- component admission rules;
- security/non-goals;
- protocol ownership in the monorepo.

Output: documentation/schema charter only. No implementation.

Acceptance: Sparring can reconstruct every permission and refusal from durable bytes without this chat.

### EA-1 — Monorepo/app skeleton

Scope:

- `app/`, `protocol/`, project registry and CI routing;
- minimal signed-development Swift app shell;
- bundled static renderer placeholder;
- build reproducibility and lockfiles;
- no authority command yet.

Acceptance:

- native app opens;
- bundled asset loads offline;
- project-scoped gates work;
- renderer has no network;
- no Go-root relocation.

### EA-2 — SurfaceSpec schemas and generated bindings

Scope:

- `SurfaceSpec`, components, actions, expiry, fallback;
- `SurfaceActionRequest`;
- `SurfacePresentationReceipt`;
- fixtures for valid/invalid/unknown/stale cases;
- generated Go and TypeScript types.

Acceptance:

- deterministic canonical encoding/digest;
- cross-language fixtures agree;
- unknown versions/types fail as ruled;
- generated bytes reproduce exactly.

### EA-3 — Surface Runtime foundation

Scope:

- TypeScript strict-mode project;
- ahead-of-time bundle;
- registry and foundational components;
- design tokens;
- safe fallback;
- Vitest and visual fixtures;
- no action authority.

Acceptance:

- representative spec paints from local JSON;
- no runtime compile or network;
- unknown component fallback works;
- light/dark/high contrast and keyboard behavior pass.

### EA-4 — Swift bridge and Go read projection

Scope:

- constrained `WKWebView`;
- `zeo-api` scheme handler;
- bounded bridge;
- app-session handshake;
- presence/current-surface read APIs;
- warm-view lifecycle and measurements.

Acceptance:

- wrong route, session, method and oversized payload refuse;
- current fixture surface appears within budgets;
- coordinator restart invalidates old session;
- no secrets or host paths cross the bridge.

### EA-5 — First authority loop

Scope:

- one real receipt-grounded decision fixture;
- `SurfaceActionRequest`;
- Go revalidation;
- deterministic refusal/success receipt;
- idempotency;
- presentation receipt;
- one deliberate confirmation control.

Acceptance:

- stale/digest/duplicate/different-input/consumed-decision probes;
- renderer cannot submit undeclared action;
- manual action produces exactly one bound receipt;
- no external effect yet.

### EA-6 — Artifact review and export

Scope:

- content-addressed artifact metadata/content;
- native PDF preview;
- digest verification;
- print/export/share;
- changed-artifact invalidation.

Acceptance:

- exact artifact displayed and printed;
- changed bytes invalidate approval;
- renderer never receives unrestricted path;
- remote content cannot execute.

### EA-7 — Quote desk A1

Scope:

- Lucy and David fixtures;
- inquiry understanding;
- missing-information surface;
- governed calculation fixture;
- exception judgment;
- branded quote artifacts;
- retrieval by customer/job description;
- no external send required.

Acceptance: both persona traces complete with the same protocol and distinct business configuration.

### EA-8 — Voice/capture A0

Scope:

- push-to-talk;
- explicit indicator;
- local audio artifact;
- transcription adapter;
- observation/instruction distinction;
- correction/confirmation surface;
- no voice-only effect.

Acceptance: capture/privacy/low-confidence/duplicate/crash/refusal fixtures.

### EA-9 — Connected quote A2

Scope:

- connection projection;
- exact recipient/external identity;
- governed draft/send operation through ZEO Go and zeocore/ZEOconnect;
- execution receipt;
- `AMBIGUOUS` state and repair.

Acceptance: one exact send, duplicate safe, wrong account refuses, timeout does not blind-retry, revocation blocks new effect.

### EA-10 — InteractionFlowSpec, only if earned

Scope: bounded multi-step temporary flow after single-surface authority is proven.

Acceptance: client cannot skip/invent steps; resume derives from Go truth.

---

## 22. What may run in parallel

After EA-0 and project registration:

| Workstream | May proceed with | Must wait for |
|---|---|---|
| Swift shell skeleton | renderer foundation | project registry and build boundaries |
| TypeScript component fixtures | Swift skeleton | SurfaceSpec charter |
| Go projection prototype | visual tokens | SurfaceSpec charter |
| Quote artifact design | shell work | artifact contract before authority |
| Persona fixture writing | all implementation | protocol semantics only for execution |

Serialize changes to:

- `protocol/` schemas;
- app/runtime bridge routes;
- shared CI/packaging;
- component action semantics.

Parallel work uses separate managed worktrees with declared path/ownership keys. Abandoned worktrees become `STRANDED_RISK`, not invisible workspace debris.

---

## 23. Acceptance matrix for the first coherent head

The first coherent ephemeral-software head must prove at least:

### Protocol

- valid known component renders;
- unknown component falls back safely;
- unknown action is absent and direct submission refuses;
- unsupported schema version refuses active rendering;
- stale state disables/refuses;
- missing evidence prevents authority;
- canonical digest matches Go and TypeScript fixtures;
- duplicate same key/input is idempotent;
- same key/different input refuses;
- consumed decision refuses.

### Security

- renderer public networking blocked;
- remote scripts/assets blocked;
- undeclared bridge path refused;
- oversized request/response refused;
- malformed JSON yields no partial command effect;
- secrets, tokens, host paths and credential canaries absent from renderer payloads/logs;
- coordinator restart invalidates old sessions;
- wrong organization/app session refuses;
- app asset manifest detects mutated bundle bytes.

### Presentation

- cached warm surface paints within budget;
- keyboard-only action path works;
- VoiceOver reads title, consequence, evidence and action;
- reduced motion preserves meaning;
- light/dark/high contrast preserve critical content;
- empty/loading/stale/offline/blocked/repair are distinguishable;
- exact artifact visible before material approval;
- no developer vocabulary appears in default persona fixtures.

### Business

- Lucy fixture completes local quote;
- David fixture completes local quote;
- missing fields never fabricated;
- observed/inferred/missing states distinguishable;
- stale pricing becomes explicit exception/refusal;
- margin/capacity exception does not silently resolve;
- printed/exported bytes equal reviewed artifact digest;
- later connected-send fixture emits one effect or explicit ambiguity.

### Evidence

- `SurfacePresentationReceipt` binds spec, renderer and artifact digests;
- action result binds the exact action request and state version;
- every material claim has evidence drill-down;
- mutation-sensitivity test proves at least one rejected shortcut would break the suite;
- exact-head independent review includes Swift, TypeScript, Go and cross-language fixtures.

---

## 24. Explicit non-goals

The Principal must keep the first architecture and packets free of:

- Electron, Tauri, Wails or a browser-only product shell;
- mobile client;
- permanent six-tab SaaS dashboard;
- general workflow builder;
- arbitrary model-generated UI/code;
- runtime TypeScript compilation;
- remote component marketplace;
- user-installed frontend plugins;
- arbitrary MCP/OpenAPI tools in the app;
- generic authenticated proxy;
- provider calls from the renderer;
- frontend-owned business state;
- voice-only irreversible decisions;
- remote analytics exporting organizational content;
- moving the Go repository root as part of app bootstrapping;
- full Unit 11 distribution claims before their actual gates;
- media-studio specialization as product identity.

The November media loop may dogfood artifact review, transcription and publishing, but it must not define the app. Lucy and David remain the product fixtures.

---

## 25. Principal decisions required

The Principal should return one coherent architecture packet resolving:

1. Exact `SurfaceSpec v1` object boundaries and canonical encoding.
2. Whether specs are signed, digest-bound within an authenticated local session, or both in A0.
3. App-session handshake and local caller authentication.
4. Exact Swift/Go bridge transport and route allow-list.
5. Component registry versioning and compatibility window.
6. Unknown component/version fallback rules.
7. Artifact handle and native-preview protocol.
8. Surface freshness, expiry and resume semantics.
9. Presentation-receipt persistence and privacy limits.
10. Generated Go/TypeScript binding toolchain and reproducibility.
11. Accessibility test baseline.
12. Initial performance measurement harness and supported development Mac baseline.
13. Which A0 components are admitted; every omitted component remains unimplemented.
14. Exact EA-0 through EA-5 file fences and ownership keys.
15. The decision on React versus a smaller TypeScript view layer, justified against component/test velocity without changing the protocol boundary.

These are Principal architecture decisions. They are not delegated to a coding agent by implementation momentum.

---

## 26. Required Principal deliverables

Return durable files suitable for independent Sparring review:

1. Ephemeral-software architecture ruling.
2. `SurfaceSpec v1` protocol charter.
3. Component vocabulary and admission contract.
4. Surface lifecycle and authority ruling.
5. Swift/TypeScript/Go trust-boundary threat model.
6. Local bridge protocol and failure taxonomy.
7. Performance budget and measurement plan.
8. Accessibility and visual-quality acceptance contract.
9. Lucy/David quote-desk interaction trace.
10. Packet map EA-0 through EA-10 with exact dependencies, file/path fences and ownership keys.
11. At least twenty failure-injection fixtures, including every injection named in this briefing.
12. Open-decision and non-goal register.

Each document must classify inputs as operative, proposed, provisional or deferred. Chat prose does not become doctrine merely by being quoted.

---

## 27. Sparring review contract

Sparring should challenge the Principal packet against these questions:

1. Can the renderer create or widen authority by controlling JSON, labels or local state?
2. Can a stale/expired surface submit a successful action?
3. Can the app prove which artifact and recommendation were actually presented?
4. Can the system recover after app/coordinator restart without reviving stale authority?
5. Does any path require runtime compilation, a model call or provider call before basic rendering?
6. Can remote content execute or escape into general navigation/networking?
7. Are unknown versions/components/actions safe?
8. Is the renderer fast because work is prebuilt and projections are local, rather than because evidence checks were removed?
9. Does Swift remain an adapter rather than a second domain implementation?
10. Does TypeScript remain presentation code rather than organizational state?
11. Do Lucy and David complete the quote function without technical vocabulary?
12. Is the architecture general without becoming a workflow-builder platform?
13. Are all durable claims reconstructable without this chat?
14. Are packet boundaries small enough for fast independent review?
15. Does the product still feel native, calm and visually impressive?

The strongest dissent the Principal must answer:

> A hybrid Swift/WebKit/TypeScript application introduces more boundaries and testing burden than pure SwiftUI. Why is that complexity justified before product-market proof?

The expected answer may not be “because web development is easier.” It must demonstrate that the finite declarative grammar materially accelerates safe ephemeral composition, preserves a reusable protocol, supports coding-agent velocity and keeps native responsibilities in Swift without creating a browser product.

---

## 28. Definition of success

Ephemeral software is real when all of the following are true:

- ZEO can materialize a task-specific interface from durable state without generating executable UI code;
- the interface appears immediately from local deterministic data;
- it contains only audited components and exact permitted actions;
- it disappears when its purpose resolves;
- the durable business artifact, decision and evidence remain retrievable;
- stale or changed state removes authority mechanically;
- the renderer cannot access credentials or providers;
- Lucy and David can complete the quote experience without knowing Git, APIs, OAuth, agents or JSON exist;
- ZEO can prove what was shown, what the human did, what was authorized and what effect occurred;
- adding a new business surface is mainly schema/component composition, not a new permanent application module.

The final product should feel magical because the right software appears at the right time—not because safety, state or evidence are hidden.

---

## Required next action

Principal (ZEO app): file the twelve-deliverable architecture packet in the governed org repository, with this briefing cited as Operator product direction. Separate binding decisions from proposals, resolve the fifteen named Principal decisions, and route the exact-head packet to Sparring before authorizing implementation.

Master: no implementation is authorized by this briefing alone.

Sparring: prepare the review contract above, but do not edit the Principal’s packet or pre-approve architecture absent filed bytes.

OPERATOR ACTION: None after delivery of this briefing.

ECHO: msg_786044aa-6829-4867-b8e9-27c7c38242be
