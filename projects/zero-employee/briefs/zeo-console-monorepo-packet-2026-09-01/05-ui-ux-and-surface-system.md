---
genre: principal-planning-input
project: zero-employee
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "05"
created: 2026-09-01
updated: 2026-09-01
status: PRINCIPAL_DRAFT
authority: "Predecessor planning input; non-operative until the grounded Principal disposition and independent Sparring review."
source_body_sha256: 4cdbd919f0b1ebd274667a983c240ef9294346d52587f9f3e7f7e547ee2aa2bb
---

# ZEO Console UI/UX and Surface System

Status: `PRINCIPAL_DRAFT`

## 1. Interaction architecture

The app has three layers of presence:

### Ambient

Menu-bar item and optional compact floating presence. It communicates truthful state and the next material need. It does not expose a miniature dashboard.

### Summoned

Keyboard shortcut or menu action opens Mator as a compact command/capture surface. The Operator may speak, type, paste or select a file.

### Materialized

The surface expands to the exact decision, artifact, comparison, timeline or repair required. It collapses after consumption.

A persistent library/recovery window remains available for search, history, privacy and repair. Ephemeral does not mean unrecoverable.

## 2. Window structure

### Menu-bar popover

- Mator state
- one-line current work statement
- next decision/blocker if any
- `Ask Mator`
- `Open Console`
- capture control
- privacy indicator
- coordinator/connection warning

### Main Console

Avoid a conventional six-module sidebar. Use a minimal rail or command palette exposing recovery domains:

- Now
- Decisions
- Artifacts
- Connections
- Log
- Search

These are retrieval lenses, not separate data systems.

### Surface stage

Central adaptive region rendering one `SurfaceSpec`. A stable evidence drawer opens from any grounded claim.

## 3. Visual principles

1. **Calm authority** — quiet default, high contrast only for material state.
2. **Evidence before animation** — movement reflects an observed transition.
3. **Artifacts dominate** — the quote, document or video is visually primary.
4. **Questions are bounded** — present the smallest decision that resolves the work.
5. **Consequences are plain** — explain business result before technical detail.
6. **Uncertainty is visible** — never smooth inference into fact.
7. **Native where it matters** — typography, menus, keyboard, accessibility, printing, Quick Look and window behavior feel macOS-native.
8. **No developer vocabulary** — no commits, JSON, OAuth scopes or stack traces in the default view.
9. **Progress without theater** — show last evidence and next expected event, not invented percent completion.
10. **Operator time is scarce** — default sorting uses materiality and deadline, not recency alone.

## 4. Design tokens

Initial semantic tokens, not final brand styling:

- `surface.background`
- `surface.raised`
- `text.primary`
- `text.secondary`
- `state.available`
- `state.working`
- `state.waiting`
- `state.blocked`
- `state.repair`
- `state.offline`
- `authority.reversible`
- `authority.irreversible`
- `evidence.observed`
- `evidence.inferred`
- `evidence.stale`
- `focus.keyboard`

Support light/dark mode, reduced motion, increased contrast, Dynamic Type-equivalent scaling and full keyboard navigation from the first component.

## 5. Finite component vocabulary

### Foundation

- `TextBlock`
- `StatusBadge`
- `EvidenceLink`
- `TimestampWithFreshness`
- `ActorSeatLabel`
- `Divider`

### Judgment

- `Question`
- `ChoiceSet`
- `NumericInput`
- `Comparison`
- `Recommendation`
- `Dissent`
- `Consequence`
- `ConfirmationHold`

### Work/evidence

- `Briefing`
- `Timeline`
- `ProgressEvidence`
- `ExceptionCard`
- `UncertaintyDisclosure`
- `ReceiptList`
- `CostValuePair`

### Artifacts

- `ArtifactPreview`
- `PDFPreview`
- `ImagePreview`
- `VideoPreview`
- `TranscriptPreview`
- `DiffPreview`
- `TablePreview`
- `QuotePreview`

### Connections/repair

- `ConnectionCard`
- `ExternalIdentity`
- `HealthState`
- `RepairAction`
- `RevocationAction`

### Capture

- `CaptureBar`
- `RecordingIndicator`
- `TranscriptDraft`
- `UtteranceConfirmation`

Unknown components fail closed to a text summary plus evidence links. Unknown actions are never rendered as active controls.

## 6. SurfaceSpec v1

Illustrative contract:

```yaml
schema_version: 1
surface_id: surface_...
purpose: DECISION
title: "The Windsor Hotel quote is below your normal margin"
projector_cutoff: 2026-09-01T10:00:00Z
state_version: 42
evidence_refs: [receipt_..., artifact_...]
components:
  - type: QuotePreview
    artifact_ref: artifact_quote_...
  - type: Comparison
    values_ref: projection_margin_...
  - type: Recommendation
    text_ref: proposal_...
actions:
  - action_id: approve_exception
    command: judgment.respond
    reversibility: IRREVERSIBLE
    confirmation: HOLD
expires_when:
  - decision_consumed
  - state_version_changed
fallback_text_ref: projection_text_...
```

Rules:

- all data references resolve to durable records/projections;
- display strings may be projected, but authority binds IDs and versions;
- Console cannot add an action absent from the spec;
- stale state disables action and requests refresh;
- rendered action returns a `SurfaceActionRequest`; Go re-authorizes it;
- surface expiration is explicit;
- the original reviewed artifact remains content-addressed.

## 7. Core journeys

### First launch for Operator dogfood

1. App verifies local coordinator.
2. Displays project/organization identity.
3. Explains local/private data posture.
4. Offers demo fixture or real organization—clearly separated.
5. Requests microphone permission only when Capture is invoked.
6. Opens Now with real evidence or an explicit empty state.

### Quote inquiry

1. Operator drags an email/document or speaks a request.
2. Mator shows extracted requirements with observed/inferred labels.
3. Missing fields appear as one bounded question at a time or one concise group.
4. Quote draft renders as the central artifact.
5. Margin/capacity exception appears only when material.
6. Operator revises or deliberately approves.
7. Local slice exports/prints; connected slice submits send request.
8. Log records the complete chain.

### Decision

1. Notification states business consequence, not “new packet.”
2. Surface opens exact artifact and options.
3. Evidence drawer explains source and uncertainty.
4. Voice can ask questions or propose a response.
5. Manual click/tap/hold consumes authority.
6. Surface resolves and log entry appears.

### Repair

1. Presence becomes `repair required`.
2. Plain-language explanation names the affected business function.
3. Connection card shows verified account and last healthy time.
4. Repair opens browser/system flow.
5. Result returns to same organization and connection.
6. Failure never silently selects another account.

## 8. Quote-specific surfaces

- Inquiry summary
- Requirements table with observed/inferred/missing states
- Pricing-source disclosure
- Quote preview
- Margin comparison
- Capacity/date conflict
- Customer identity and recipient check
- Revision history
- Send confirmation
- Follow-up schedule

The PDF is a durable artifact and remains readable without ZEO.

## 9. UI evidence and testing

- component fixtures for every valid type;
- invalid/unknown type fallback;
- snapshot and visual-regression tests in light/dark/high contrast;
- keyboard-only journeys;
- VoiceOver labels and focus order;
- stale-state refusal;
- artifact digest mismatch refusal;
- irreversible action hold/cancel behavior;
- reduced-motion behavior;
- no remote script/network access from renderer;
- screenshots are product judgment evidence, not implementation acceptance.

