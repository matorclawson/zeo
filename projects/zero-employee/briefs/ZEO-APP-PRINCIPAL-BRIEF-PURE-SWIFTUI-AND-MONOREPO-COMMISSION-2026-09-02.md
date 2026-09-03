---
genre: principal-brief
project: zero-employee
scope: "repository:repo_zero_employee; projects:zeo-runtime,zeo-app"
document_id: "ZEO-APP-PURE-SWIFTUI-MONOREPO-COMMISSION-2026-09-02"
created: 2026-09-02
updated: 2026-09-02
status: ACTIVE
authority: "Operator product and implementation decision; Principal validated against current corpus and work-repository bytes before execution decomposition."
predecessor_body_sha256: a26a89e21136219b2baca4fd328e05fb5b6d6380617acacd48a8b936b6e83dd4
source_body_sha256: 61694fb620280cb45bbd29d546153895c349878510e0b2626725abf67df5233b
org_validation_base: 4028cc251ef0358a9081c80b6e74d3ccff50d790
work_repo_validation_base: ec60ae0250f1253d69e17356f669ee90081ea74c
supersedes_in_part: "zeo-console-monorepo-packet-2026-09-01 interactive renderer, zeo-console project name, and Swift-plus-TypeScript implementation direction"
---

# ZEO App Principal Brief — Pure SwiftUI and Product-Monorepo Commission

FROM: Operator  
TO: Principal (ZEO App / ZEO Go)  
CC: Master (zeo-app), Sparring (zeo-app)  
AUTHORITY: Operator — product experience, implementation direction and build-program release  
MESSAGE TYPE: DECISION  
MESSAGE ID: msg_ff470917-e31c-4095-a48d-a7a6f4a96475  
CREATED AT: 2026-09-02T01:28:33Z  
CORRELATION ID: corr_zeo-app-native-build  
CAUSATION ID: msg_7e2cd40d-e4de-418f-82a5-ad34944c8a5f  
BOUND TO: rodriveracom/org-zeroemployeeorg@4028cc251ef0358a9081c80b6e74d3ccff50d790; rodriveracom/zero-employee@ec60ae0250f1253d69e17356f669ee90081ea74c  
SUBJECT: ZEO App renderer is pure SwiftUI; commission native quote vertical and non-disruptive product-monorepo structure

OUTCOME:

The renderer decision is made:

> **ZEO App A0–A3 will be a pure native macOS application whose ephemeral surfaces are rendered by precompiled SwiftUI components from a renderer-independent JSON protocol. TypeScript, React, Electron and an interactive `WKWebView` are not part of the application runtime.**

The product remains:

- **Go** for organizational authority, work, durable state, surface compilation and effects;
- **Swift/SwiftUI** for the native macOS experience;
- **JSON Schema and JSON messages** for the versioned boundary between them.

This is not a retreat from ephemeral software. JSON-driven native rendering implements the same model:

```text
ZEO Go observes organizational state
→ deterministic Surface Compiler emits bounded JSON
→ Swift validates the envelope
→ closed Swift registry renders native components
→ operator responds through a deliberate native control
→ Go re-observes state and accepts or refuses
→ surface resolves and disappears
```

The decision rests on product character as well as engineering. Native applications generally feel faster, more coherent and more beautiful on macOS. ZEO App is for Lucy and David, not developers. It should feel like a premium Mac product—not a website placed inside a window.

This message amends only the implementation direction and decision process in the earlier Outcome-First briefing:

- the bundled TypeScript renderer is removed from A0–A3;
- the symmetric Swift-versus-TypeScript spike is replaced by a Swift-first falsification packet;
- the protocol remains renderer-independent;
- a non-Apple trusted client is the reopening condition for another renderer;
- the native application build program and monorepo structure are released for Principal decomposition.

All previous outcome-first, voice-first, artifact-first, surface-ephemeral, no-visual-builder and renderer-non-authority doctrine remains operative.

---

## 1. Native product principle

### 1.1 “Native” is a product requirement

Native is not chosen merely to reduce dependencies. It expresses what ZEO should feel like:

- immediate;
- calm;
- trustworthy;
- integrated with the Mac;
- visually refined;
- respectful of platform conventions;
- familiar to a person who does not think in software abstractions.

The app should use macOS strengths directly:

- menu-bar presence;
- native windows, panels and sheets;
- keyboard navigation;
- VoiceOver and accessibility semantics;
- Dynamic Type and system typography;
- light, dark and high-contrast environments;
- reduced-motion preferences;
- system materials and vibrancy where appropriate;
- notifications;
- microphone and capture indicators;
- PDFKit and Quick Look;
- printing, export and sharing;
- secure application lifecycle and updates.

The app must not imitate a browser dashboard, mobile application stretched onto a desktop, or developer console.

### 1.2 The application should feel summoned, not launched

Mator is normally a compact presence. A surface appears because a business moment requires it.

The interaction should move fluidly among:

1. quiet menu-bar or compact presence;
2. voice or keyboard invocation;
3. small conversational response;
4. expansion into a judgment surface when necessary;
5. artifact review in a properly sized native window;
6. deliberate response;
7. completion and disappearance.

There is no requirement for a permanent sidebar, dashboard or module navigation.

### 1.3 Beauty serves comprehension

“Eye candy” does not mean decorative motion or glossy complexity. The visual design should make work feel prepared and cared for:

- strong typography;
- generous spacing;
- restrained depth and materials;
- clear hierarchy;
- excellent document presentation;
- subtle transitions that communicate state;
- familiar controls;
- native responsiveness;
- carefully designed empty, blocked and offline states.

Motion must explain appearance, transition or completion. It must not delay access to information or create visual theatre.

Operator taste is a legitimate product input. The Operator approves the visual direction through rendered signed-build evidence, not through code review or implementation administration.

---

## 2. Pure SwiftUI renderer ruling

### 2.1 Binding decision

For A0–A3:

- interactive surfaces use SwiftUI;
- component implementations are compiled into the signed application;
- surface input is JSON data only;
- no remote component or executable code is loaded;
- no JavaScript runtime is embedded for interactive surfaces;
- no TypeScript toolchain is introduced;
- no React dependency is introduced;
- no interactive web view has a bridge to ZEO Go;
- no browser storage participates in organizational state.

### 2.2 What remains renderer-independent

The following belong to `protocol/`, not Swift:

- envelope fields;
- version rules;
- surface purposes;
- component type identifiers;
- action identifiers and confirmation classes;
- typed value/reference schemas;
- expiry and supersession semantics;
- fixture JSON;
- accepted/refused response envelopes;
- compatibility rules.

A later iOS application can reuse SwiftUI components or the protocol. A later web client can implement a TypeScript renderer if it is independently chartered. The current Mac product does not prepay for that possibility.

### 2.3 Reopening condition

The renderer decision reopens only when at least one of these is true:

1. A non-Apple trusted client is authorized as a real product.
2. The Swift renderer fails a named acceptance threshold that a different renderer can plausibly solve.
3. A required business artifact cannot be presented or interacted with adequately through the native architecture.

Developer preference, theoretical portability and availability of web components are not reopening conditions.

### 2.4 Bounded `WKWebView` exception

An offline web view may be evaluated later as an artifact-typesetting utility—for example, converting controlled HTML into a PDF—only under a separate decision.

Such a utility must have:

- no actions;
- no ZEO Go bridge;
- no credentials;
- no remote scripts;
- no general navigation;
- no authority role;
- output bound as content-addressed artifact bytes before review.

It does not become the interactive renderer.

---

## 3. Correct native rendering boundary

### 3.1 Validation pipeline

`Codable` is not by itself complete JSON Schema enforcement. The implementation must separate:

```text
message byte and depth limits
→ JSON structural validation
→ Codable decoding
→ protocol-version validation
→ SurfaceSpec semantic validation
→ renderer-profile validation
→ component-specific prop decoding
→ reference and action validation
→ render
```

Validation must cover:

- required and prohibited fields;
- unknown envelope fields where the schema forbids them;
- maximum components and actions;
- string, array and nesting bounds;
- permitted surface purpose;
- timestamp and expiry consistency;
- unique component and action identifiers;
- reference existence;
- action/component relationship;
- artifact and evidence reference shape;
- renderer profile compatibility;
- component-specific value kinds;
- currency and unit compatibility;
- no action emitted by an unsupported component.

### 3.2 Open type, closed behaviour

Component `type` decodes as an open string so a newer valid envelope can reach a safe fallback.

Unknown component props must remain bounded raw JSON, not be decoded through a closed known-value enum before the registry sees the type.

Conceptually:

```swift
enum JSONValue: Decodable, Sendable {
    case null
    case bool(Bool)
    case number(Decimal)
    case string(String)
    case array([JSONValue])
    case object([String: JSONValue])
}

struct ComponentSpec: Decodable, Identifiable, Sendable {
    let id: String
    let type: String
    let props: JSONValue
}
```

The registry then distinguishes:

- **supported and valid** — decode strict component props and render;
- **supported but invalid** — render a safe invalid-component state and report a protocol incident;
- **unsupported** — render update-required fallback with no raw state and no action.

### 3.3 Immutable inputs

Swift value types are the default. `SurfaceSpec` and component props are immutable renderer inputs.

Allowed client state:

- focus;
- scroll position;
- expansion;
- temporary unsubmitted input;
- local animation phase;
- loading and submission state;
- accessibility preferences.

Prohibited client-owned state:

- accepted business facts;
- decision completion;
- work completion;
- effect completion;
- authoritative artifact selection;
- connection truth;
- durable organizational history.

SwiftUI `@State` and observable objects do not become an alternate database.

### 3.4 Native component registry

A closed `switch` or equally explicit native registry maps admitted identifiers to precompiled views.

The initial registry is earned by the quote journey. Expected concepts—not permission to scaffold all of them in advance—are:

- `briefing_text`;
- `missing_information_question`;
- `artifact_preview`;
- `comparison`;
- `exception_explanation`;
- `authority_action`;
- `completion_state`;
- `blocked_repair`.

Components are named internally by semantic purpose, not visual appearance such as card, widget or tile.

### 3.5 Typed values and references

Go resolves authoritative references before emission or emits bounded reference objects according to the final protocol decision.

Swift values should use explicit types such as:

- money with currency;
- percentage;
- quantity with unit;
- local date/time with declared zone;
- plain text;
- evidence-backed explanation;
- artifact reference;
- business identity;
- duration;
- uncertainty.

The renderer must not:

- compare different currencies silently;
- format an untyped number as money;
- fabricate a missing value;
- convert an unknown unit heuristically;
- render absent data as zero;
- hide a component failure as empty whitespace.

---

## 4. Native authority controls

### 4.1 Actions exist only from the spec

Buttons and other authority-consuming controls appear only from admitted `permitted_actions`.

Swift never invents an action based on component text or model output.

### 4.2 One audited control family

Create a small audited native action-control family that owns:

- consequence text;
- confirmation class;
- keyboard behaviour;
- VoiceOver behaviour;
- disabled and in-flight state;
- one-shot submission;
- cancellation;
- accepted/refused/replaced result;
- retry eligibility;
- prevention of accidental double submission.

Individual component views do not implement authority behaviour independently.

### 4.3 “Hands for authority”

Voice may:

- state intent;
- supply information;
- correct understanding;
- ask questions;
- propose a decision.

Authority-consuming acts require a deliberate manual interaction.

This does not require press-and-hold as the only mechanism. Irreversible or materially consequential acts should use an accessible native confirmation pattern, such as:

```text
review exact consequence
→ choose Continue
→ native confirmation sheet
→ choose Confirm
```

Every confirmation path requires keyboard and VoiceOver equivalents.

### 4.4 Response envelope

The exact response contract is owned by the shared protocol. It should carry only bounded information such as:

```yaml
surface_id:
state_version:
spec_digest:
action_id:
response_value:
response_digest:
client_protocol_version:
submitted_at:
```

Go treats all client fields as claims and re-observes authoritative state before acceptance.

---

## 5. Swift-to-Go process and bridge boundary

### 5.1 One product, multiple processes

“One native application” does not necessarily mean one operating-system process.

Expected topology:

```text
signed ZEO.app
  ├── SwiftUI application process
  └── bundled/installed ZEO Go coordinator process
```

The Principal must specify actual lifecycle, registration, update and failure behaviour. The documentation must not describe a Unix socket between components while also claiming they are the same process.

### 5.2 Bridge responsibilities

The Swift bridge may request only versioned application use cases such as:

- current presentation state;
- submit surface response;
- retrieve artifact bytes or a local safe handle;
- begin or stop an explicit capture session;
- query coordinator health;
- request safe repair guidance.

It is not a general HTTP client or arbitrary command interface.

### 5.3 Transport is not identity

A Unix-domain socket is a transport option, not proof of peer identity.

The bridge architecture must address:

- socket location and permissions;
- client/server peer authentication;
- protocol version handshake;
- request and response size limits;
- framing;
- correlation IDs;
- timeouts and cancellation;
- stale-socket recovery;
- daemon unavailable and upgrading states;
- replay or duplicate submission;
- incompatible app/runtime versions;
- refusal rather than fallback to unsafe alternate transport.

Whether this uses a raw Unix socket, XPC-adjacent helper, authenticated localhost or another native mechanism remains a Principal decision grounded in a spike. It must not broaden the app into a network service.

### 5.4 Concurrency

The bridge implementation should use Swift concurrency deliberately:

- an actor or equivalent serialization boundary for connection state;
- `Sendable` protocol types where appropriate;
- cancellation propagation;
- main-actor isolation for UI updates;
- no unobserved throwing `Task` whose failure disappears;
- explicit in-flight submission state.

---

## 6. Artifact experience

### 6.1 Artifacts are exact bytes

The quote presented to David must be the artifact later printed, exported or delivered.

```text
artifact produced
→ content digest recorded
→ Swift previews exact artifact bytes
→ decision binds digest
→ Go re-observes digest
→ those bytes are printed/exported/delivered
```

The surface renderer does not recreate the quote independently from fields after approval.

### 6.2 Native presentation

Use native preview infrastructure for admitted artifact types, beginning with PDF.

The artifact experience must support:

- excellent legibility;
- page navigation;
- zoom;
- print preview;
- printing;
- export/share;
- metadata in progressive disclosure;
- clear distinction between draft and final;
- exact-byte binding;
- unavailable or corrupted artifact state.

### 6.3 Paper-aware design

David may print the quote, email or briefing and mark it by hand. The product should respect that behaviour:

- printable layouts;
- sensible margins;
- monochrome legibility;
- no information conveyed only through animation or colour;
- recognizable business-document structure;
- clean signatures, totals and terms;
- output that remains useful outside ZEO.

---

## 7. Visual direction

### 7.1 Product character

The first design exploration should test a coherent native character:

- calm rather than busy;
- warm rather than clinical;
- premium rather than enterprise-admin;
- direct rather than conversationally verbose;
- document-centred rather than dashboard-centred;
- softly animated rather than static or theatrical;
- trustworthy without looking like compliance software.

### 7.2 Persistent and ephemeral surfaces

#### Compact Mator presence

Shows only truthful state and a natural invocation point.

#### Conversation capsule

Short exchanges, transcription status, missing-information prompts and progress explanations.

#### Judgment surface

Expands for comparison, exception, recommendation or consequence.

#### Artifact window

Presents exact quote/document bytes with native print and export.

#### Completion transition

Communicates what completed, what remains and when follow-up will occur, then dismisses.

### 7.3 Design-system restraint

Do not begin by constructing a broad design system.

Define only tokens and components required by the first vertical:

- typography hierarchy;
- spacing scale;
- corner and material treatment;
- semantic colours;
- focus and selection;
- motion durations and reduced-motion substitutions;
- document preview chrome;
- primary, secondary and consequential action treatments;
- blocked, offline and uncertainty presentation.

Generalize only after the second business journey proves reuse.

### 7.4 Operator taste review

The Operator reviews:

- rendered fixture screenshots or a signed build;
- motion capture where motion matters;
- real quote artifact;
- native feel;
- comprehension and emotional character.

The Operator is not asked to review Swift code, Xcode project changes or PR mechanics.

---

## 8. Product monorepo decision

### 8.1 One private product repository

ZEO Go runtime and ZEO App ship as one private proprietary product and should live in one repository with one release train.

Repository co-location enables:

- atomic protocol changes;
- shared fixtures;
- one exact product head;
- one CI truth;
- one packaging boundary;
- synchronized app/runtime versions;
- reduced cross-repository skew.

### 8.2 Repository is not project

The repository contains multiple governed project scopes:

- `zeo-runtime` — Go organizational runtime;
- `zeo-app` — Swift native application;
- `zeo-protocol` — cross-language contracts and fixtures;
- `zeo-packaging` — signed product assembly and distribution when authorized.

They are not new seat types.

Canonical seats remain:

- Principal;
- Master;
- Sparring;
- Operator.

Correct addressing:

```text
Master (zeo-app)
Sparring (zeo-app)
```

Incorrect invented seats:

```text
Swift Master
App Integrator
Successor App Master
UI Steward
```

A new model occupying the Master seat creates a new runtime binding, not a new organizational seat.

### 8.3 Non-disruptive root structure

Do not move the existing Go tree into `runtime/` merely to make the monorepo look symmetrical. A mass move would create import, tooling, fixture and history churn before the app benefits from it.

Recommended first structure:

```text
zeo/                              private product repository
├── go.mod                        existing Go module remains at root
├── cmd/                          existing Go commands
├── internal/                     existing Go implementation
├── compat/                       existing compatibility material, if present
├── app/
│   ├── ZEOApp.xcodeproj
│   ├── ZEOApp/
│   │   ├── App/
│   │   ├── Mator/
│   │   ├── Surfaces/
│   │   │   ├── Runtime/
│   │   │   └── Components/
│   │   ├── Artifacts/
│   │   ├── Voice/
│   │   ├── Bridge/
│   │   ├── Design/
│   │   ├── Generated/
│   │   └── Resources/
│   ├── ZEOAppTests/
│   └── ZEOAppUITests/
├── protocol/
│   └── surface/
│       └── v0/
│           ├── schema.json
│           ├── response.schema.json
│           ├── fixtures/
│           ├── invalid-fixtures/
│           └── README.md
├── packaging/                    later signed/notarized product assembly
├── docs/
│   ├── product/
│   ├── decisions/
│   └── operations/
├── tools/                        bounded generation/check scripts
├── Makefile
└── README.md
```

Paths that do not yet have behaviour should not be scaffolded merely to match the diagram. The diagram allocates ownership; packets create only required paths.

### 8.4 Generated bindings

`protocol/surface/v0/` is the source of truth.

Generated or mechanically synchronized outputs live with their consumers:

```text
internal/protocol/surfacev0/              Go
app/ZEOApp/Generated/SurfaceV0.swift      Swift
```

Rules:

- generated files identify their source schema and generator version;
- generated files are not manually edited;
- CI regenerates or checks drift;
- golden fixtures decode in both Go and Swift;
- semantic validation not expressible in generated types has matching fixtures;
- protocol changes require both consumer gates;
- no third TypeScript binding is generated for an unchartered client.

The Principal must select the code-generation approach. “Codable generated from JSON Schema” is a requirement to solve, not an assumed built-in capability.

### 8.5 Xcode structure

Begin with one application target, one unit-test target and one UI-test target.

Do not create a large internal Swift package architecture before the quote vertical. Use folders and clear dependency direction. Extract Swift packages only when independently testable reuse or build boundaries earn them.

The Xcode project may be checked in. Introducing an Xcode project generator is not authorized merely for aesthetic reproducibility; it must reduce a measured maintenance problem.

### 8.6 Root commands

The repository should provide stable root entry points such as:

```text
make go-test
make app-build
make app-test
make protocol-check
make verify
```

`make verify` becomes the product gate and must include all applicable runtime, protocol and app checks.

Path-filtered CI may avoid unnecessary expensive jobs for ordinary packets, but any `protocol/` change runs both Go and Swift consumers.

---

## 9. Monorepo governance and worktree rules

### 9.1 Explicit project registry

The repository's ZEO project registry should identify at least:

```yaml
projects:
  zeo-runtime:
    language: go
    owned_paths: [cmd, internal, compat]
  zeo-app:
    language: swift
    owned_paths: [app]
  zeo-protocol:
    language: schema
    owned_paths: [protocol]
  zeo-packaging:
    owned_paths: [packaging]
```

This is conceptual structure; the exact governed file format belongs to the operative organization schema.

### 9.2 Packet path fences

Every packet declares:

- project scope;
- exact intended paths;
- prohibited paths;
- whether `protocol/` is touched;
- required language gates;
- expected artifact or visible outcome.

A `zeo-app` packet does not receive implicit authority over Go runtime code. A cross-boundary change is either:

- one explicitly declared protocol packet with both gates and reviewers; or
- two coordinated packets bound to an accepted protocol head.

### 9.3 Worktrees

- canonical worktree remains on the protected base branch;
- Master creates one managed linked worktree per active packet;
- Sparring reviews from an independent clean worktree or exact archive;
- branch work never switches the canonical checkout;
- abandoned worktrees are reconciled from durable packet state;
- a runtime re-seat resumes the same stable seat and packet, not a new “Successor Master.”

### 9.4 Current app team

The incoming actors occupy:

- `Master` bound to project `zeo-app`;
- `Sparring` bound to project `zeo-app`.

They do not receive authority over `zeo-runtime` or `zeo-protocol` beyond the released packet.

Protocol changes require Principal release and cross-consumer conformance. Visual product judgment returns to the Operator only where explicitly identified.

### 9.5 GitHub is hidden product infrastructure

PRs and branches may remain provider transport during development. They are not Operator work and never become part of Lucy or David's experience.

The Operator must not be required to:

- rubber-stamp routine merges;
- close PRs;
- reconcile branches;
- interpret CI;
- relay Master/Sparring messages;
- decide implementation questions.

The internal governed flow should integrate independently accepted work. Operator attention is reserved for product taste, material risk and genuine business decisions.

---

## 10. Build sequence for the incoming Master and Sparring

The sequence is vertical and visible. Do not begin with a general framework.

### APP-0 — native substrate and first visible fixture

Goal: summon a real native ZEO window displaying a family-print-shop quote fixture.

Authorized concerns:

- non-disruptive `app/` and `protocol/surface/v0/` introduction;
- minimal Xcode application and tests;
- one hard-byte JSON fixture;
- bounded decoder and validator;
- native registry;
- briefing, comparison and artifact-preview components only as required;
- static PDF fixture preview;
- light/dark and keyboard basics;
- root build/test commands;
- CI build on the supported macOS runner.

No live Go bridge, voice, external effect or broad design system is required.

Visible acceptance:

> From a clean checkout, one command builds and launches a native ZEO App that presents a believable quote-review surface and exact PDF artifact without Node, npm, a browser view or a network dependency.

### APP-1 — protocol refusal and renderer integrity

Goal: prove the native renderer fails safely.

Required fixtures:

- malformed envelope;
- oversized envelope;
- unsupported protocol version;
- unknown component reaching fallback;
- supported component with invalid props;
- missing reference;
- currency mismatch;
- duplicate component ID;
- unknown action;
- unsupported component attempting action;
- expired and superseded surfaces;
- offline runtime presentation.

### APP-2 — authenticated Go bridge

Goal: replace static fixture loading with a bounded real runtime boundary.

Required:

- topology decision;
- version handshake;
- peer authentication;
- current-surface route;
- submit-response route;
- size and timeout limits;
- unavailable, upgrading and incompatible states;
- cancellation and error presentation;
- zero general command or network proxy.

### APP-3 — exact quote artifact and decision

Goal: review and decide against exact artifact bytes.

Required:

- content-addressed quote artifact;
- native preview;
- digest-bound response;
- stale-state refusal;
- changed-artifact refusal;
- deliberate accessible confirmation;
- print and export of the reviewed bytes;
- response replay refusal;
- surface resolution and retrieval.

### APP-4 — voice and proposed understanding

Goal: create the voice-in portion without allowing speech to become authority.

Required:

- explicit capture start/stop;
- visible capture state;
- utterance preservation under policy;
- transcription boundary;
- observation versus instruction distinction;
- proposed quote requirements;
- missing-information surface;
- operator correction;
- no voice consumption of consequential action.

### APP-5 — complete local quote outcome

Goal: execute the end-to-end local business journey.

Required:

- real pricing/business knowledge fixture or bounded local source;
- quote preparation;
- material exception logic;
- artifact production;
- exact review;
- deliberate decision;
- final artifact;
- completion explanation;
- retrieval and follow-up state.

External delivery may remain out of scope until the admitted Zeocore/ZEOconnect operation exists.

### APP-6 — connected effect

Goal: deliver the exact approved quote through the curated connection plane.

Required:

- ZEO Go authorization;
- Zeocore or ZEOconnect operation;
- exact artifact binding;
- duplicate-safe delivery;
- confirmed or ambiguous outcome;
- plain-language recovery;
- no credential in Swift or model context.

### APP-7 — product packaging

Goal: signed, installable, updatable product packaging.

This consumes later distribution doctrine and is not silently authorized by the app build commission.

---

## 11. Master contract

For each released packet, Master must:

- begin from exact protected base;
- use the declared `zeo-app` worktree;
- stay within exact paths;
- produce the visible vertical outcome;
- include tests at assertion mechanics;
- record actual `xcodebuild`/root-gate commands;
- avoid empty architecture scaffolding;
- avoid unrelated Go refactoring;
- stop if implementation reveals a product or authority contradiction;
- provide signed-build or captured rendered evidence where visual judgment is required;
- pause for independent exact-head review before integration.

Master does not wait for Operator taste on ordinary native conventions. It escalates only material visual/product alternatives that affect the intended experience.

## 12. Sparring contract

Sparring independently verifies:

- packet path fence;
- native-only runtime claim;
- no Node/TypeScript/React/web-view dependency;
- clean build from declared environment;
- schema/Swift/Go fixture correspondence where applicable;
- actual reachable unknown-component fallback;
- invalid-prop visible failure;
- no hidden client authority;
- action confirmation semantics by execution;
- keyboard and VoiceOver paths;
- exact artifact print/export binding;
- no secret or arbitrary network access;
- latency and memory measurements from release-like build;
- visible outcome against real fixture;
- no speculative component or framework expansion.

Sparring challenges bytes and behaviour. It does not edit Master's branch or substitute its own design taste for the Operator's.

---

## 13. APP-0 acceptance matrix

APP-0 is accepted only when:

1. Existing Go tests remain green without mass path relocation.
2. The repository builds the Swift app from a clean checkout.
3. No Node, npm, TypeScript, React or interactive web view is required.
4. The app decodes one versioned quote fixture.
5. The fixture renders through the same registry path intended for production.
6. The quote artifact preview displays exact fixture bytes.
7. Unknown component fallback is reachable through normal ingestion.
8. Invalid known props produce a distinct visible failure.
9. Missing values do not disappear silently or become zero.
10. The native window supports keyboard traversal.
11. VoiceOver reaches every material fact in the fixture.
12. Light and dark appearances remain legible.
13. Reduced-motion mode has no required information loss.
14. Print/export uses the artifact bytes under review.
15. The renderer makes no network request.
16. The renderer holds no credential.
17. There is no visual builder or editing canvas.
18. Root `make app-build`, `make app-test`, `make protocol-check` and `make verify` have truthful semantics.
19. CI executes the relevant app and protocol checks.
20. The Operator can judge a real rendered outcome without reading implementation evidence.

The Principal must add numeric latency and memory thresholds after measuring the first signed or release-like build. Do not invent numbers before measurement.

---

## 14. Explicit non-goals

The following are closed for A0–A3:

- TypeScript renderer;
- React;
- Electron;
- Tauri;
- Wails;
- interactive `WKWebView` surface runtime;
- browser client;
- iOS client;
- generic component library;
- visual builder;
- workflow editor;
- permanent dashboard architecture;
- arbitrary model-authored `SurfaceSpec`;
- model-generated Swift or UI code;
- dynamic plugins;
- broad third-party design system;
- broad Swift package decomposition;
- mass Go directory relocation;
- generic app framework for hypothetical future businesses;
- external effect before exact artifact review works locally.

---

## 15. Principal decisions required before APP-0 declaration

The Principal must dispose:

1. Exact supported macOS baseline for the first build.
2. Swift and Xcode toolchain pin.
3. Initial Xcode project and target structure.
4. APP-0 exact paths.
5. `protocol/surface/v0` source-schema strategy.
6. Swift/Go binding generation or synchronization method.
7. Bounded raw `JSONValue` implementation.
8. Envelope and semantic validator split.
9. Initial registry and component prop schemas.
10. Real family-print-shop quote fixture and artifact.
11. Native visual-direction fixture requirements.
12. Root build/test commands.
13. CI runner and truthful gate behaviour.
14. APP-0 performance measurement method.
15. Accessibility and print verification method.
16. Project registry and path-fence representation.
17. Master and Sparring runtime bindings.
18. APP-0 declaration fields and checkpoint expectation.

The Go bridge, process identity and service lifecycle may be decided in APP-2 if APP-0 does not create false assumptions about them.

## 16. Principal deliverables

Before Master begins APP-0, Principal provides:

1. **APP-0 charter** — sole visible outcome, exact scope and non-goals.
2. **Repository amendment** — non-disruptive tree and project registry.
3. **Native renderer contract** — decoding, validation, registry and fallback.
4. **Surface v0 schema** — smallest fixture-supporting envelope.
5. **Quote fixture pack** — JSON plus exact PDF artifact and expected rendering facts.
6. **Visual direction note** — native character, not a full design system.
7. **Test matrix** — the twenty APP-0 acceptance predicates.
8. **Build contract** — local and CI commands from clean checkout.
9. **Seat assignment** — Master/Sparring project scope and path authority.
10. **Packet chart** — APP-0 through APP-7 with closed later scope.

Documentation must enable immediate code work. It must not become another long design phase before a native quote surface appears.

---

## 17. Governing product test

The first native build should make the architecture emotionally and operationally legible:

> David speaks to Mator about a customer request. A calm native surface appears with the missing fact, the exact quote and the one exception that matters. It behaves like his Mac, shows a document he recognizes, prints beautifully and asks for one deliberate decision. Then it disappears while ZEO carries the work forward.

For every implementation proposal, ask:

1. Does this make that experience real sooner?
2. Does it feel native rather than web-shaped?
3. Does it reduce Lucy or David's attention burden?
4. Does Go remain authoritative?
5. Does Swift render and collect bounded input only?
6. Is this required by the quote vertical?
7. Are we adding a framework for a user or client that does not yet exist?

If the last answer is yes, stop.

CURRENT STATE: Pure SwiftUI renderer direction adopted; TypeScript/React interactive runtime closed for A0–A3; one private product monorepo adopted with non-disruptive Go-root layout; APP-0 awaits Principal's eighteen dispositions and ten deliverables.  
REQUIRED NEXT ACTION: Principal files the APP-0 charter, repository amendment, native renderer contract, quote fixture pack, build contract and exact Master/Sparring assignment; Master then declares and begins the first native visible packet.  
OPERATOR ACTION: Provide the real family-print-shop quote fixture or product-taste decision only when requested through a bounded Principal question. No PR, branch, CI or routine implementation action belongs to the Operator.  

ECHO: msg_ff470917-e31c-4095-a48d-a7a6f4a96475
