---
genre: principal-recon
project: zero-employee
scope: "zeo-app:terminal-unplug; ux:voice-first-ephemeral-conversation; runtime:operator-client-api; dogfood:org-workflows"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 product and architecture recon under Operator direction. This brief requests adversarial review and authorizes no work-repository mutation, protocol mint, runtime effect, app release, branch integration, or external action."
correlation_id: corr_zeo_app_terminal_unplug
org_ground: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
runtime_main_ground: df65d83fce9963d8e9d32fb9e6f77a3a569ef74e
app_observed_tip: a9f30c144f1f4f552caec6aa0a4b767129f2dfca
monorepo_m0_pr: 40
monorepo_m0_head: 9e79062b21779cf5b9c06a2d17de0269fe89824e
app_prs_observed: [43, 46, 47, 50]
related_briefs: [20, 22, 24, 26, 28, 31, 33, 34, 41, 46]
related_programs: [RIM0, M0, MG-A, COORD-T0, COORD-T1, COORD-T2, APP-0, APP-1, APP-2, Unit-2D-III, Unit-3, Unit-4, Unit-5, Unit-7, Unit-8, Unit-9]
---

# Principal recon — unplug the terminal through governed conversation

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## 0. Outcome

ZEO App should become the Operator's ordinary way to speak to, inspect and direct the
organization. It should not become a graphical terminal, a GitHub client, a dashboard, or a
chatbot that owns organizational meaning.

The product model is:

```text
voice or text
  → immutable OperatorUtterance
  → runtime interpretation proposal
  → concise conversational response
  → ephemeral typed moment when evidence, artifact, status or authority is needed
  → governed runtime command or deliberate decision response
  → immutable receipt
  → compact conversation entry and optional drill-down
```

The conversation is durable; its visual presentation is ephemeral. A window may disappear without
losing the utterance, message, work state, decision, artifact or receipt. The Swift app persists no
organizational authority. It renders runtime-owned projections and may keep only a disposable,
rebuildable presentation cache.

The terminal remains as a headless compatibility, recovery and verification surface. “Unplugging”
means Lucy, David and the Operator no longer need to know commands, paths, branches, SHAs, PRs or
GitHub issue syntax for ordinary work. It does not mean deleting the CLI or hiding evidence from
technical seats.

The first dogfood vertical is not autonomous business execution. It is the workflow the Operator
performs most often today:

> Ask the Principal for current status, receive a grounded project briefing, and cause exactly the
> same-project Master and Sparring to receive relevant canonical updates without copy/paste.

This consumes the already-adopted message gateway and Coordination Controller. The app must not
create rival chat storage, routing, status, or agent-injection mechanisms.

## 1. Hard-byte ground

### 1.1 The current app is a truthful frontend POC, not an organizational client

At observed app tip `a9f30c144f1f4f552caec6aa0a4b767129f2dfca`:

- `app/README.md` declares `FRONTEND_POC`, no backend, persistence, runtime protocol adapter,
  credentials or external effect;
- `ZEOPlaygroundApp.swift` creates one ordinary `WindowGroup`, not a menu-bar presence or
  conversation shell;
- `Summoned.swift` owns the hero phase directly in SwiftUI state;
- `VoiceCapture.swift` performs explicit real microphone/file capture and on-device speech
  recognition with cancel and failure paths;
- `VoiceCommand.swift` recognizes exactly one local intent, `showTodaysQuote`;
- the recognized intent opens a synthetic Windsor fixture and `DecisionShelf` records only local
  view state; and
- the code explicitly says it parses no surface protocol and performs no network, credential,
  persistence or external effect.

That is honest A0/VQ evidence. It proves capture and presentation mechanics, not readiness to run
the organization.

### 1.2 The app lineage is not integrated and cannot be treated as the next base

The provider state observed on 2026-09-04 is a stacked chain:

```text
main df65d83f
  ↛ PR 40 M0 head 9e79062b (BEHIND, DRAFT)
      → PR 43 playtest candidate
          → PR 46 VQ-1
              → PR 47 inference spike

VQ-1 branch
  → signing/notarization branch f8f5dc8
      → PR 50 microphone entitlement a9f30c1
```

PRs 43, 46 and 47 target non-main feature branches. PR 50 targets the signing branch. None makes the
app fleet-visible on protected main. Comparing the observed app tip to current main also produces
unrelated runtime differences, including deletion of the later T0-R0 release fragment and removal of
Codex runtime code. That comparison is an ancestry warning, not an app change manifest.

No new app-to-runtime work should stack on PR 50. M0/RIM0 disposition and a fresh changed-path
reconciliation onto current main precede implementation. Review must prove accepted app bytes were
preserved without importing stale-base runtime reversions.

### 1.3 The Go service has a secure local skeleton but almost no product API

At runtime main `df65d83fce9963d8e9d32fb9e6f77a3a569ef74e`:

- `internal/service/api.go` exposes length-framed JSON over a mode-0600 Unix-domain socket, verifies
  peer ownership, caps frames at 1 MiB and applies a ten-second connection deadline;
- `internal/service/coordinator.go` supports only `status`, `repair.index`, `debug.seed` and
  `debug.execute`;
- the Go organization layer has packet/session/attempt/occupancy commands, but they are CLI entry
  points rather than a complete Operator-facing application service; and
- the durable execution store and receipt path exist, but conversation, canonical messaging,
  attention, artifacts and decisions are not exposed through this socket.

The socket is reusable transport substrate. It is not yet the ZEO App contract.

### 1.4 The installed Python CLI contains the workflows, but not one authority plane

Installed `zeo 0.12.0` exposes orientation, work, next, board, triage, intake, envelope, seat polling,
session, relay, workspace and Git lifecycle commands. Current source shows important limitations:

- `schemas/relay.py` supports only `master|sparring|stream`, omits Principal and project-qualified
  seat identity, and uses six relay kinds rather than the nine canonical message types;
- `RelayMessage.state=delivered` can mean adapter-command success rather than actor consumption;
- relay data is a local operational ledger, explicitly not a replacement for SOWs, rulings or the
  eventual mailbox;
- `session.py` is a Master-session projection and GitHub-review binding, not a conversation model;
- `seat_poll.py` reads GitHub issue comments directly; and
- brief 41 already rules that GitHub is a transport adapter, not the message authoring path, while
  Go owns admission semantics and provider-neutral status.

Therefore the app must not shell out to a collection of CLI commands and call that integration. The
CLI and app should become two clients of the same runtime application services. During migration,
thin CLI adapters may invoke those services while legacy read-only commands remain available.

### 1.5 Existing doctrine already fixes the product boundaries

This proposal incorporates rather than reopens these holdings:

- conversation is the default operating surface; visual UI appears for understanding, evidence,
  artifact handling or authority;
- the unit of ephemeral software is one moment, with one authority question;
- voice creates utterances, drafts and proposals, never authority-bearing effects;
- hands consume authority, and irreversible acts never accept voice confirmation;
- the Console/App owns no organizational truth, credentials or journals;
- presence, messaging and coordination are separate objects;
- `update the others` expands to exactly the other two same-project triad members;
- GitHub Issues is a replaceable transport backend; and
- normative-source enumeration and bidirectional conformance precede injection tests.

## 2. Product anatomy

ZEO App needs four presentation layers, not four independent data systems.

### 2.1 Ambient presence

A SwiftUI `MenuBarExtra` shows only:

- Mator reachable / reconnecting / unavailable;
- microphone off / explicitly live;
- one current high-value attention count;
- the current project or conversation context; and
- summon, speak, and stop-capture actions.

It is not the org chart, a running activity feed or a source of vacancy. Apple documents
`MenuBarExtra` as access to commonly used functionality while an app is inactive. That fits
reachability, not authority or long-form work.

### 2.2 Governed conversation

The principal window is a conversation between the Operator and Mator. It contains:

- one project context at a time;
- a chronological stream of concise typed entries;
- text composition and explicit push-to-talk;
- visible delivery/processing/blocked/completed truth;
- exactly bound references to decisions, artifacts, evidence and receipts; and
- a recoverable cursor to prior conversation without exposing machine logs by default.

This is not a raw model transcript. Model reasoning, tool chatter, shell output and unadmitted
provider text are absent. The runtime projects only admitted organizational events and human-facing
responses.

### 2.3 Ephemeral moments inside conversation

When ordinary prose is insufficient, the conversation expands one entry into an existing governed
moment kind: `QUICK_CHECK`, `PICK_ONE`, `FILL_GAP`, `EXCEPTION`, `REVIEW` or `BRIEF`.

Examples:

- “What is the current status?” returns a short spoken answer and inline `BRIEF`;
- “Why is delivery blocked?” expands an evidence timeline with receipt drill-down;
- “Show me today’s quote” expands the quote artifact and one margin `EXCEPTION`;
- “Tell the other two” previews exactly two recipient dispositions before submission; and
- “Approve the exception” cannot be consumed from speech; the deliberate decision surface appears.

The moment collapses after resolution to one durable summary row with its result and receipt. Its
full artifact remains reachable.

### 2.4 Paperwork and technical drill-down

The Log remains a receipt-grounded projection. A technical seat can inspect exact IDs, heads,
provider locators, checks, worktrees and refusal evidence. Lucy and David see business consequences
first. One underlying object supports both views; no simplified UI ledger competes with technical
truth.

## 3. Conversation is durable; the surface is ephemeral

The apparent tension is resolved by separating records from presentation:

| Concern | Durable owner | App behavior |
|---|---|---|
| utterance | runtime ledger | renders transcript/provenance; raw audio absent by default |
| organizational message | governed message gateway | renders delivery and consumption projection |
| actor/model response | runtime conversation event | renders concise admitted content, not hidden reasoning |
| work status | packet/session/receipt projections | renders current state at an explicit cutoff |
| decision | Unit 2D/3 decision object | renders one authority moment |
| artifact | content-addressed artifact store | previews exact bytes and exposes provenance |
| receipt | runtime ledger | renders outcome and drill-down |
| navigation/cache | app-local presentation cache | disposable and rebuildable from runtime cursors |

SwiftData may later hold the presentation cache, but it must be configured as a projection with a
declared rebuild path, schema version, source cursor and digest. Apple describes SwiftData's
`ModelContainer` as persistent app-model storage; using it without this boundary would accidentally
create a second organizational database. CloudKit synchronization is forbidden until separately
ruled because it changes custody and cross-device authority assumptions.

Raw audio is not retained by default. The record distinguishes capture metadata, verbatim
transcript proposal, correction, admitted utterance and later interpretation. If transcription is
unavailable, the app says so; fixture text never silently substitutes.

## 4. Runtime-owned conversation contract

The destination adds these provider-neutral objects to zeo-runtime. Names are proposed for review,
not minted schemas.

### 4.1 `Conversation`

```yaml
conversation_id: conv_<uuidv7>
organization_id: org_<uuid>
project_id: project_<uuid>
participants: [operator identity, Mator service identity]
opened_at: <server time>
last_event_cursor: <opaque monotonic cursor>
retention_policy_ref: <committed policy>
```

An organizational seat may be an addressed party inside a message event; it is not impersonated as
the conversational assistant.

### 4.2 `ConversationEvent`

Closed initial kinds:

```text
OPERATOR_UTTERANCE
MATOR_RESPONSE
MESSAGE_STATUS
WORK_UPDATE
PRESENCE_UPDATE
ATTENTION_MOMENT
DECISION_RESULT
ARTIFACT_READY
EFFECT_RECEIPT
BLOCKER
SYSTEM_REFUSAL
```

Every event carries stable ID, conversation ID, project, server cursor/time, causation, correlation,
source object references, visibility classification and content digest. Display text is either
canonical content or a versioned template plus typed slots. Unknown kinds remain readable through
fallback text and cannot enable actions.

### 4.3 `OperatorUtterance`

```yaml
input_mode: VOICE | TEXT | FILE
capture_ref: <metadata, never implied raw-audio retention>
verbatim_text: <exact text>
corrected_text: <optional human correction>
submitted_digest: <digest of the admitted text>
requested_project_context: <explicit project id>
idempotency_key: <client-generated stable key>
```

An utterance is evidence of what the Operator supplied. It is not yet a command, decision or
authority grant. Interpretation produces a separate proposal with confidence, ambiguity and the
candidate governed use case.

### 4.4 `ConversationActionProposal`

The runtime may propose one of a closed set:

```text
QUERY_STATUS
QUERY_NEXT_ATTENTION
QUERY_PRESENCE
SEND_ORGANIZATIONAL_MESSAGE
CREATE_INTAKE_DRAFT
OPEN_ARTIFACT
OPEN_DECISION
DEFER_ATTENTION
CANCEL_CAPTURE
```

Read-only queries may execute under the conversation's authenticated Operator context. Mutations
require the governed use case's own admission and confirmation rules. The proposal never contains a
shell command supplied by a model.

## 5. Client API, not CLI automation

The first app API extends the existing local service boundary. It remains Unix-domain, same-user and
versioned; whether final packaging supervises the Go coordinator as a LaunchAgent or uses an XPC
wrapper remains an APP-2 packaging decision.

### 5.1 Query methods

```text
app.bootstrap
presence.list
attention.list
conversation.list
conversation.read
conversation.events.after
work.project-summary
message.delivery-status
artifact.metadata
artifact.open-local
receipt.read
```

### 5.2 Command methods

```text
conversation.submit-utterance
conversation.correct-utterance
message.prepare
message.submit
decision.respond
attention.defer
intake.prepare
intake.submit
capture.record-boundary
```

Each command requires request ID, client idempotency key, authenticated identity, project context,
expected source cursor/digest and an explicit response receipt. Stale cursors, unknown project,
ambiguous identity or mismatched rendered digest refuse.

For v0, `conversation.events.after` may use bounded cursor polling. The existing ten-second socket
deadline and single-response framing do not support an indefinite event stream. Streaming or XPC
push must not be improvised inside the UI packet; it requires its own lifecycle, backpressure,
reconnect and duplicate-delivery contract.

Apple's XPC documentation supports process separation, on-demand launch and privilege isolation,
and `SMAppService` supports packaged LaunchAgent registration on modern macOS. These are relevant
packaging precedents, not authority to move the runtime into Swift or grant the app shell access.

## 6. Terminal-to-app migration matrix

| Current terminal/provider act | ZEO App outcome | Runtime owner | First vertical |
|---|---|---|---|
| `zeo orient`, `next`, `triage`, `work`, `board` | ask “What needs me?”; spoken summary plus `BRIEF`/attention moment | orientation + work projections | DOG-0 |
| inspect org chart / ask who is alive | Presence sheet with independent occupancy, availability and freshness axes | presence projection | DOG-0 |
| `seat-poll`, heartbeat scripts | silent ambient freshness; incident only on meaningful transition | watchdog/coordination supervisor | DOG-0 |
| write envelope, lint, `gh issue comment` | compose or dictate; recipient preview; runtime generates, admits, lints and transports | MG-A/message gateway | DOG-1 |
| “update the others” copy/paste | exact same-project triad expansion and two peer dispositions | Coordination Controller | DOG-2 |
| ask Principal “current status?” | status probe; grounded receipt; concise answer plus inline status brief | Coordination Controller + work projection | DOG-2 |
| GitHub issue inbox | governed conversation entries; provider locator in paperwork only | message transport adapter | DOG-1 |
| GitHub PR/check watching | “review ready / revision needed / integrated / failed certification” outcome | Delivery Controller | later DOG-3 |
| `zeo intake new/promote` | voice/text capture → editable intake proposal → governed submit | intake service | DOG-3 |
| open/read SOWs and rulings | current obligation or decision timeline with exact artifact drill-down | artifact/work projection | DOG-3 |
| approve business exception | one decision moment, manual response, exact receipt | Unit 2D/3 response ingestion | DOG-4 |
| inspect artifact on disk | native preview/share/export of content-addressed bytes | artifact service | DOG-4 |
| branch/worktree/CI doctor | technical health drill-down or incident, not Operator routine | workspace/CI/delivery controllers | later technical mode |
| manual reseat sequence | governed lifecycle progress and only legitimate Operator checkpoint | rotation controller | later ROT vertical |

The CLI remains the deterministic oracle for parity during migration. Each migrated workflow needs
the same fixture run through API and CLI, with normalized result equality. Once app dogfood passes,
the Operator path moves to the app; the CLI remains available for automation and recovery.

## 7. The first dogfood journey

The first real workflow is deliberately narrow and useful now.

### DOG-0 — read-only organization lens

1. Launch ZEO App from a clean, current-main product build.
2. App connects to a debug-safe runtime and obtains `app.bootstrap`.
3. Menu-bar presence shows connected/reconnecting/unavailable truth.
4. Operator opens conversation and asks by voice or text: “What is the current status in
   zeo-runtime?”
5. Runtime returns an explicitly cutoff-bound project summary from governed projections.
6. App speaks no more than a concise answer and renders an inline `BRIEF` with current frontier,
   Master/Sparring presence, blockers, next event and evidence drill-down.
7. No actor is woken and no organizational message is emitted in DOG-0.

### DOG-1 — governed message through the app

1. Operator says: “Ask the Principal for a fresh status.”
2. Runtime resolves project and exact Principal binding; ambiguity refuses.
3. App shows recipient, purpose and zero-authority consequence.
4. Operator submits the message by hand.
5. MG-A creates the canonical message, runs admission/lint, persists before transport, and uses the
   GitHub adapter without exposing issue syntax.
6. Conversation renders queued, transport-accepted and consumed as distinct states.
7. The app never calls `gh` and never receives a write credential.

### DOG-2 — bounded project standup

1. Coordination Controller receives the Principal's admitted status receipt.
2. It derives exactly Master and Sparring as the same-project peers.
3. It prepares canonical relevant updates or closed `NO_RELEVANT_DELTA` dispositions.
4. Safe provider adapters inject into exact idle sessions; busy actors are not interrupted.
5. The app renders one project outcome, not three raw agent transcripts.
6. Operator performs zero copy/paste and zero GitHub interaction.

DOG-2 is the point at which the current repeated terminal loop is genuinely unplugged.

## 8. App behavior and visual hierarchy

The resident frame stays minimal:

```text
┌ project context · presence · attention ┐
│                                        │
│  concise conversation                  │
│  [inline ephemeral moment when needed] │
│                                        │
│  🎙 hold to speak       message…       │
└────────────────────────────────────────┘
```

- No permanent sidebar is required in the first dogfood build. Project switching can be a compact
  context control with recency and explicit identity.
- No bubbles for every machine event. Human utterances, Mator responses and typed outcomes have
  distinct but quiet treatments.
- Long evidence, logs and source artifacts open as native detail windows or sheets; they do not
  flood the thread.
- One unresolved authority moment may remain expanded. Multiple items form an attention list but
  cannot merge their authority.
- A dismissed moment leaves a compact, searchable receipt row.
- Text is first-class. Voice is the default input gesture, not the only accessible input.
- Notifications are reserved for high-value new attention and are coalesced. Apple's HIG advises
  concise, valuable notifications, avoiding repeats, and not relying on badges as the only signal.

## 9. Trust and authority boundaries

1. Swift owns capture truth, native rendering, accessibility, windows, notification presentation,
   artifact preview, and deliberate input gestures.
2. Go owns organizational identity, admission, routing, state, decisions, effects, receipts and
   provider-neutral transport status.
3. The app cannot execute arbitrary shell commands or arbitrary runtime method names.
4. The app does not hold GitHub, model-provider or organization write credentials.
5. A runtime response does not become trusted merely because it arrived over the local socket; every
   actionable object retains source identity, cutoff, digest and expiry.
6. Voice never synthesizes a click, approval or irreversible confirmation.
7. Provider acceptance, actor prose and model completion are not effect receipts.
8. Conversation history is access-controlled organizational data; notification previews omit
   confidential content.
9. App Intents may later expose safe navigation or capture actions to Siri/Shortcuts, but Apple
   describes App Intents as executable app actions. No authority-consuming ZEO decision becomes an
   App Intent without a separate ruling and equivalent confirmation/evidence contract.
10. Local inference may assist transcription or wording, but it cannot own message admission,
    recipient resolution or status truth.

## 10. Sequence

### U0 — lineage convergence, no new feature

- dispose RIM0/M0;
- reconcile the app stack onto current runtime main with a closed path manifest;
- prove stale-base runtime deletions are absent;
- integrate only reviewed app and topology bytes; and
- establish one current app base.

### U1 — client contract and fixture server

- mint read-only bootstrap, presence, attention, work-summary and conversation-event schemas;
- add invalid/stale/unknown fixtures and generated Swift bindings;
- extend the Go socket with read-only fixture methods;
- build a Swift client with reconnect, cursor and fallback behavior; and
- retain zero message/effect mutation.

### U2 — conversation shell and DOG-0

- add menu-bar presence and conversation window;
- integrate existing truthful capture behind `OperatorUtterance`;
- render status `BRIEF`, presence and refusal states;
- dogfood the status question from app launch to evidence drill-down; and
- compare normalized CLI/API results.

### U3 — consume MG-A and DOG-1

- add message prepare/submit/status methods only after MG-A lands;
- app renders generated canonical envelope preview but does not author raw envelope syntax;
- GitHub adapter remains behind runtime; and
- dogfood one Principal status request with zero terminal/provider action.

### U4 — consume Coordination Controller and DOG-2

- trigger the existing governed coordination use case;
- render the resulting status and two peer dispositions;
- prove busy-safe same-session delivery and consumption receipts; and
- run a measured full day before fleet enrollment.

### U5 — intake, artifacts and decisions

Migrate intake capture, artifact review and deliberate decisions only as their owning runtime units
become operative. Do not widen U2 merely to make the demo appear complete.

## 11. Acceptance floor

### Source and contract

1. Enumerate authoritative obligations from exact briefs/schemas before implementation mapping.
2. Bidirectional diff finds missing required behaviors and unauthorized extras.
3. Each mapped refusal probe is demonstrated red against a known-bad control before green.
4. CLI/API parity fixtures compare normalized semantic results, not output strings alone.

### Conversation

5. Voice and text produce identical admitted utterance semantics.
6. Correcting a transcript preserves original and corrected text separately.
7. App restart reconstructs the conversation from runtime cursors with no lost or doubled event.
8. App cache deletion changes no organizational truth and rebuilds deterministically.
9. Unknown event kind renders fallback and enables no action.
10. Raw model/tool transcript never appears as admitted conversation content.

### Messaging and coordination

11. Message is durable before transport; transport-accepted and consumed remain distinct.
12. App process crash after submit does not duplicate a message or effect.
13. App has no GitHub write token and never invokes `gh`.
14. “Update the others” addresses exactly same-project Master and Sparring.
15. Vacant, ambiguous or stale binding refuses without substitute recipient.
16. Busy actor is not interrupted; missed causes coalesce.
17. `NO_RELEVANT_DELTA` is refused when a relevant unconsumed peer message exists.
18. Provider outage preserves the message as pending and reports the consequence plainly.

### Voice and authority

19. Microphone motion occurs only with real live capture and stops in the same transition.
20. Capture cancel produces no admitted utterance.
21. Speech can open a decision but cannot answer it.
22. Irreversible decision requires accessible deliberate manual confirmation.
23. Failed transcription never substitutes fixture text.

### Ephemeral presentation

24. A status answer is concise in speech and expands to evidence only on request.
25. Resolving a moment collapses it to a receipt row without losing drill-down.
26. One authority question remains one independently answerable object.
27. No dashboard, generic card grid, terminal output or GitHub vocabulary appears in the Operator
    default journey.
28. VoiceOver, keyboard, reduced motion, enlarged text and offline/reconnect paths remain usable.
29. Notifications coalesce and disclose no confidential body text.
30. The Operator completes DOG-2 without terminal command, GitHub page, copy/paste or manual relay.

## 12. Measurements

Dogfood records:

- terminal/provider interactions avoided;
- Operator copy/paste count;
- time from utterance to grounded status;
- repeated facts or project identity corrections;
- message delivery and consumption latency separately;
- actor turns and token cost caused by status coordination;
- false/irrelevant interruptions;
- unresolved moment count;
- time spent in evidence drill-down;
- app reconnects and cache rebuilds; and
- whether the final result was understood without machinery vocabulary.

The success measure is not “chat works.” It is that the organization advances with less Operator
coordination labor while preserving or improving evidence, authority and recovery.

## 13. Non-effects

This brief does not:

- authorize implementation or modify the zero-employee work repository;
- make the current stacked app branches mergeable;
- select or bypass RIM0/M0 disposition;
- create a new chat ledger, agent seat, messenger or authority plane;
- permit the app to shell out, call GitHub directly, hold provider credentials or write org files;
- choose an indefinite streaming transport;
- authorize CloudKit, cross-device sync, ambient recording or raw-audio retention;
- make App Intents an authority path;
- allow voice confirmation of decisions;
- replace the CLI as recovery and parity instrumentation;
- broaden the six governed moment kinds; or
- claim that a beautiful POC is wired to real organizational behavior.

## 14. External platform evidence

Observed from Apple documentation on 2026-09-04; moving platform claims must be rechecked at the
implementation head:

- [MenuBarExtra](https://developer.apple.com/documentation/swiftui/menubarextra) — access to commonly
  used functionality while the app is inactive;
- [SpeechAnalyzer](https://developer.apple.com/documentation/speech/speechanalyzer) — asynchronous
  speech analysis whose input, output and session control are decoupled;
- [XPC](https://developer.apple.com/documentation/xpc) — process separation, on-demand lifecycle and
  privilege isolation across a defined protocol;
- [SMAppService](https://developer.apple.com/documentation/servicemanagement/smappservice) — packaged
  LoginItem/LaunchAgent/LaunchDaemon registration and status on modern macOS;
- [App Intents](https://developer.apple.com/documentation/appintents) — executable app actions exposed
  to Siri, Spotlight, Shortcuts and other system experiences;
- [ModelContainer](https://developer.apple.com/documentation/swiftdata/modelcontainer) — an app-model
  persistence boundary with schema and migration behavior; and
- [Notifications](https://developer.apple.com/design/human-interface-guidelines/notifications/) —
  high-value, concise, nonrepetitive notifications, with badges never the sole essential signal.

These sources support native mechanics. They do not determine ZEO authority, retention, routing or
organizational semantics.

## 15. Questions for Sparring

1. Does durable conversation plus ephemeral presentation preserve the adopted doctrine, or does the
   resident thread become an unruled seventh surface kind?
2. Is `ConversationEvent` a necessary projection envelope, or does any proposed field duplicate the
   Unit 2D-III message ledger or Unit 3 Chief-of-Staff objects?
3. Is bounded cursor polling an acceptable first socket contract, or does it create a second poller
   that conflicts with the Coordination Controller?
4. Does the first DOG-0/1/2 sequence consume MG-A and COORD rather than silently rebuilding them?
5. Are any commands classified read-only that can materially alter attention, actor activity or
   organizational meaning?
6. Does retaining the CLI as parity/recovery preserve optionality without leaving the Operator on
   two competing paths indefinitely?
7. Is the proposed project-context control sufficient to prevent cross-project routing mistakes?
8. Which acceptance probe would expose a visually convincing but hollow app-to-runtime integration?

## 16. Rest state

**RESTING STATE: `SPARRING_REVIEW_REQUESTED / IMPLEMENTATION_NOT_AUTHORIZED`.**

The next act is exact-head Sparring review followed by Principal disposition and dependency-map
placement. No app or runtime packet starts from this recon alone.
