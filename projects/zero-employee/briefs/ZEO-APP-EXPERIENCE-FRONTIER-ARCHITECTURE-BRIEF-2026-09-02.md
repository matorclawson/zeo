---
brief: zeo-app-experience-frontier-architecture
n: 38
slug: zeo-app-experience-frontier-architecture-2026-09-02
project: zero-employee
genre: brief
created: '2026-09-02'
updated: '2026-09-02'
status: ACTIVE
prepared_by: 'Principal zap1 (zeo-app)'
source_work_head: c7005ac868ed7232eb0c509cf2377e2ebcc6c7c2
source_org_head: cfc62f95ef8a9ec9ddf8739db564ab5c9546f62f
correlation_id: corr_zero_employee_console_program
decision_message_id: msg_180807fb-35b5-410b-b1c7-76f4293ad518
runtime_request_message_id: msg_5189c75b-6e5d-4b16-b483-90d57534b837
provenance: 'Principal architecture derived from BUILD-0 hard bytes, Quiet Authority Rev 2, the companion voice/ambient recon, RULING-416 H6/H9, and Operator taste feedback on 2026-09-02.'
authority: 'Product architecture and sequencing ground. Implementation release travels through the cited canonical DECISION; runtime semantics remain owned by zeo-runtime.'
---

# ZEO App experience frontier architecture

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `ACTIVE`

## 0. Product outcome

ZEO should feel like a trusted, unusually capable colleague who is quiet until useful,
brings one finished piece of business forward, asks for judgment only when judgment is
actually required, and then gets out of the way.

The next build is not "BUILD-0 with more polish." It must make three presently simulated
qualities real:

1. **voice truth** — the user can speak, stop, cancel, correct and recover;
2. **ephemeral causality** — surfaces appear because a real local or labelled fixture event
   arrived, not because a view button assigned its next enum case;
3. **relationship breadth** — the same identity can hold an urgent judgment, a customer
   artifact, a completion, and a weekly briefing without becoming a dashboard.

## 1. Fixed limits

This program consumes three capabilities and no more:

| Capability | Owns | Does not own |
|---|---|---|
| A0-V truthful voice | microphone capture, capture truth, transcription abstraction, cancellation, correction, recovery | authority, runtime commands, provider effects |
| A0-E ephemeral presentation | menu-bar presence, transient presentation, bounded app-local feed, deterministic fixture producer, local presentation store | wire protocol, transport, runtime ordering/replay semantics |
| A0-U experience depth | Windsor refinement, Weekly Briefing, permission/blocked/offline/stale appearances, accessibility and native export | dashboard, theme system, broad design system |

The five-capability limit is therefore not approached. The eleven-component ceiling remains
binding. A planning SOW must enumerate the component count before adding any new reusable
visual component; engineering cannot turn substates or adapters into registry claims to
evade the ceiling.

## 2. Local architecture before runtime

```text
real microphone ──→ voice session ──→ transcript proposal ──┐
                                                            │
deterministic fixture producer ──→ bounded ExperienceFeed ──┼─→ presentation store
                                                            │          │
future zep4-owned runtime adapter ───────────────────────────┘          ├─→ menu-bar presence
                                                                       ├─→ transient moment
                                                                       ├─→ document stage
                                                                       └─→ weekly briefing
```

`ExperienceFeed` is an app-local consumption boundary. Its name and data are not
`zeo.surface-spec/v1`, `zeo.surface-moment/v1`, a protocol decoder, or a precedent for the
runtime seam. The fixture producer exists so appearance, update, interruption, failure,
resolution and disappearance can be playtested deterministically now.

Views do not advance the global product state directly. They emit local user responses to
the presentation store. The store consumes the feed, applies the local presentation policy,
and exposes current render state. A later runtime adapter replaces the fixture producer; it
must not require rewriting the views.

## 3. Bounded feed behavior

The fixture system must exercise these cases before a runtime adapter exists:

- empty feed;
- first arrival while the app is inactive;
- update to the currently visible moment;
- duplicate fixture event;
- two urgent judgments arriving together;
- non-urgent item routed to Weekly Briefing;
- stale or expired item;
- cancellation while a surface is expanding;
- source interruption and reconnect;
- resolution followed by calm disappearance;
- late event after local resolution;
- malformed fixture rejected without a false success state.

The buffer is explicit and bounded. Overflow behavior is observable and tested; an
unbounded default is forbidden. Urgent judgment is serialized one at a time. Non-urgent
work batches into Briefing. This is app-local presentation behavior only; runtime delivery,
replay, identity, ordering, deduplication and expiry semantics remain zep4's holdings.

## 4. Surface choreography

### 4.1 Resting

Mator is reachable from a native menu-bar presence and the ordinary application window.
Resting has no continuous pulse, orbit, shimmer, waveform, or fake work indicator.

### 4.2 Voice summon

The first build uses an explicit press/hold or explicit start/stop control. A global hotkey
is admitted only after its conflicts, permissions, discoverability and cancellation have a
designed answer. Listening motion begins only after real capture succeeds.

### 4.3 Arrival

A material event may open a compact transient surface. It names the business outcome first,
uses one essential action, and lets the user open the full Windsor stage. It does not expose
packets, agents, JSON, receipts, runtime states, retries or transport vocabulary.

### 4.4 Expansion

Capsule-to-artifact expansion must read as one continuous object acquiring the room it
needs. Motion explains causality in 160–260 ms; Reduce Motion keeps the causal change through
a short fade. The artifact—not chrome—receives the visual emphasis.

### 4.5 Resolution

Completion always states the effect boundary. For the playground, "Nothing has been sent"
remains mandatory. The surface then compresses or dismisses in a way that feels finished,
not lost.

### 4.6 Weekly Briefing

Briefing is the positive alternative to a dashboard. It is summoned, finite, outcome-first,
and contains a few small business items with no global navigation or operational telemetry.
Items without a decision have no action. One item may open into the same judgment or
artifact anatomy already used elsewhere.

## 5. Voice implementation compatibility

BUILD-0 targets macOS 14. The installed SDK proves `SpeechAnalyzer` and
`SpeechTranscriber` require macOS 26. Therefore:

- one app-owned transcription interface isolates capture from recognition;
- the macOS 26 implementation is availability-gated;
- an Apple-framework older-OS implementation or explicit unsupported-state behavior is
  separately built and tested before the macOS 14 compatibility claim survives;
- no deployment-floor change is hidden inside the implementation packet;
- fixture transcripts cannot silently substitute for failed real capture.

The interface distinction is product-visible: capture live, processing, partial proposal,
final proposal, cancelled, and failed-recoverable are separate renderable states.

## 6. Visual depth without design-system sprawl

Quiet Authority Rev 2 remains the identity: Windsor Paper, warm porcelain, carbon ink,
sparse oxblood judgment, demoted harbor assurance, brass ornament only, strong document
typography, generous spacing and restrained depth.

The next visual work should improve composition rather than add decoration:

- create stronger scale contrast between the business outcome, evidence and controls;
- reduce container nesting and let documents occupy deliberate space;
- make the menu-bar and transient forms feel like the same object at different sizes;
- design light, dark, high-contrast and enlarged-text appearances as truthful equivalents;
- use micro-motion only to show arrival, expansion, capture or completion causality;
- preserve the printable artifact's own visual independence from fixture labelling;
- make blocked, offline, denied-permission and stale states as finished as success.

There is one identity, not multiple themes. Beauty is graded only through Operator eyes on
the runnable build.

## 7. Sequence and leases

### A0-E and A0-V — plan, preflight, then run concurrently

Master may commission them concurrently only with disjoint exact path leases.

- A0-E owns the feed abstraction, bounded fixture producer, presentation store,
  `MenuBarExtra` shell and transient host.
- A0-V owns audio capture, permissions, input truth, metering, transcription abstraction,
  cancellation and transcript recovery.
- Their first integration point is an app-local proposal event agreed in their planning
  heads. It is not a runtime protocol.

### A0-U — follows the A0-E exact head

A0-U deepens the existing identity once event-driven presentation exists. It adds Weekly
Briefing, the complete trust-state family, adaptive appearances, resizing and native
artifact export. It does not rebuild the foundation or broaden the component vocabulary by
default.

### BUILD-1

The first runnable containing real microphone truth plus one fixture-driven arrival goes to
Principal and Operator immediately after launch. The acceptance packet must not delay this
eyes-and-ears checkpoint. Sparring then reviews the exact implementation head adversarially.

## 8. Runtime seam reservation

zep4 owns:

- semantic event contracts;
- runtime identity and ordering;
- replay and deduplication guarantees;
- expiry and staleness semantics;
- backpressure and reconnection obligations;
- transport selection;
- protocol names and shared-path bytes.

zeo-app is a mandatory compatibility consumer before any runtime adapter lands. The current
program does not choose WebSocket, XPC, Unix sockets, distributed notifications, or any
other transport. No app work waits on that choice because deterministic fixtures exercise
the presentation boundary now.

## 9. Acceptance and adversarial probes

BUILD-1 is not accepted until:

1. real microphone permission, denial, unavailable/busy input and route change are rendered
   truthfully;
2. the user can start, stop, cancel, correct and recover without losing spoken work;
3. no capture animation runs without a live input;
4. partial and final transcripts are distinguishable without colour alone;
5. fixture events visibly retain synthetic provenance outside the artifact;
6. the feed proves bounded buffering, duplicate, stale, overflow, interruption, reconnect
   and late-arrival behavior;
7. no view claims runtime success or directly selects an external effect;
8. no protocol parser, network, credential, persistence, external effect or raw-audio
   default retention exists;
9. Windsor and Briefing survive light, dark, high contrast, enlarged text and Reduce Motion;
10. the Operator answers whether the result feels beautiful, quiet, trustworthy and worthy
    of running Lucy's and David's businesses.

## 10. Non-effects

This brief does not authorize a push, merge, runtime adapter, shared-path edit, network
connection, credential, persistence layer, provider effect, new dependency, always-on
microphone, copied competitor trade dress, dashboard, chatbot, theme selector, broad design
system, or voice-to-authority path. RIM0 and M0 still gate mergeability.

All decisions and findings introduced by this architecture are present in this brief: yes.
