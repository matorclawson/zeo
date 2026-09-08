# Zeo unified experience — Principal disposition and first implementation contract

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING / DESIGN CONTRACT; no new product acceptance.

**Revision:** Rev 2 supersedes Rev 1. Adds the runtime Principal's two-Mac contract received during this review and tightens the reference-model evidence boundary.

## Outcome and authority

The Operator has rejected the generic visual character of the tested console. That negative perceptual verdict governs. The passing tmux, runtime and screenshot checks remain valid within their measured scope; they never established a desirable product. Quiet Authority remains Zeo's house character. The correction is to apply it to a useful working surface with crafted native interaction, rather than treating default controls around a terminal as the application's visual direction.

Both attachments to issue 641 are incorporated as Operator-delivered product direction. Their recollection of Rev 7 is stale: console PR 94 is now merged, the strict signed-window screenshot gate passed, and writable terminal control and daily-use acceptance remain unreleased. Runtime PR 83 is also merged; its native consumer and browser-auth journey remain missing. This disposition supersedes the suggestion that a four-seat console should become the product's default home. Focus/Pair/Four remains appropriate inside deliberate Show details inspection, attached to the same work. A user may keep that expert view open as long as useful.

Judge Dredd execution authority remains in effect for the unavailable Master/Sparring period. It permits implementing the bounded work and making project-scope dispositions, not fabricating independent review or the Operator's visual verdict. No new organization-wide SurfaceSpec purpose or calendar grant is silently introduced.

## 1. Reconciliation of the two briefs

| Tension | Principal disposition |
| --- | --- |
| Maximize decisions per operator-hour versus avoid turning Rod into an approval station | Accepted outcomes per unit of attention governs. Decisions per hour is a diagnostic cost measure, never a target to maximize. Direction-setting, writing, teaching, relationships and rest are legitimate uses of capacity. |
| Rest is absolute versus a named pre-authorized exception may cross rest | No automatic rest interruption is enabled by default. The initial contract has an empty rest-exception allowlist. Any future exception requires a separately explicit, scoped Operator instruction; a generic EXCEPTION label cannot bypass rest. |
| Surfaces appear in their scheduled window versus inspection is always available | Scheduling governs automatic salience. Deliberate inspection remains available before and after a window without re-notification or implicit ratification. Opening details does not approve an effect. |
| Today is earned by the briefing versus Today only when a real plan exists | The direction authorizes the meaning of Today. Production Today is not implemented until it projects real durable work and a real proposed/ratified window. No fixture rows or empty fake organization is shipped as Today. |
| Console use should decrease versus Rod needs accessible existing agents now | Expert access must be dependable and direct. Terminal escape rate measures missing organizational support, not a prohibition on deliberate expert work. A successful console does not become the home or the whole product. |
| Dogfood 24/7 versus time in app is not success | The organization can continue around the clock within authority; Rod's work is supported whenever needed and his absence is planned. He is not required to monitor Zeo continuously. |
| Operator never plans versus corrections are first-class authorship | Zeo generates sequencing, estimates and placements. Rod gives availability and direction, ratifies material commitments and corrects the proposal. A one-time availability statement is not a daily task-planning ritual. |
| Meetings reachable by asking versus prior work discoverable without chat | Work history and source records are discoverable directly from context/search. Voice is an additional input, not the only way to find a transcript or unfinished work. |

No unresolved taste principle needs another strategy approval. The current visual study needs the actual Operator verdict. External calendar access is not needed to make this planning packet concrete and has not been granted or performed.

## 2. Ground: capability, demonstration and acceptance are separate

Source ground is zero-employee main 77f776f4801d9d6b530141609a1e80cb9faaea24. The packet includes relevant complete files and hashes; older evidence is identified by its own revision.

| Capability | Current bytes | What is established | Still missing or unaccepted |
| --- | --- | --- | --- |
| Local meeting capture/transcription | Meeting/MeetingCapture.swift, MeetingStore.swift, MeetingRecord.swift, MeetingNotesLibrary.swift; existing capture tests | Implemented local capture/storage/derived-note paths and prior local evidence | This round does not run a real meeting or renew microphone/system-audio/accessibility acceptance. |
| Voice/dictation | Voice/VoiceCapture.swift, VoiceCommand.swift, VoiceState.swift, VoiceNoteStore.swift | Local input and fallback note behavior exist | Context-bound work/plan correction is not wired; recognition does not authorize effects. |
| Document-change work | internal/meetings/document_change.go and document_change_store.go | Immutable source/action/proposal bindings, exact material retrieval, content-bound review and authorization | One native surface spanning the live journey is missing. |
| Submission and recovery | internal/service/document_change.go; internal/delivery/pull_request_github.go and document_change_profile.go | Runtime owns credential-bound, idempotent delivery and receipt/recovery kernel; tests exercise it | A new runtime-initiated browser authorization continuation and live app-to-PR proof are not established. Preconfigured Keychain credentials are not that browser flow. |
| Read-only consoles | internal/consoleview; OperatorConsole.swift; ConsoleRenderer | Actual signed app selection, pause/resume, restart, withdrawal and four-corner screenshots passed; source identities/dimensions unchanged | Operator rejected the generic look. No input, four-split simultaneous observation, entitlement inference or daily-use acceptance. |
| Temporal production plan | No implementation found in searched internal/, contracts/ or app source for the proposed plan/attention/SurfaceSpec concepts | The reference policy model in this packet executes synthetic constraints only | Durable Go plan state, projection, ratification, scheduling, suppression and restoration remain implementation work. |
| Shared native experience | Existing QuietAuthority, ZeoVisualLanguage, ZeoGlyph and separate app entry points | House vocabulary exists; the new separate study compiles and renders it around one example work item | The study has no runtime, calendar, capture or delivery connection. It is not a replacement app or live journey proof. |

SOW references: zeo-operator-dogfood SOW-04/05/06, zeo-app-ada-2027 SOW-05, console recon SOW-16/17. The earlier SOW claim that PR 83 awaited merge is superseded by GitHub's merged state; the listed native integration gaps still match source. No source file named SurfaceSpec was mistaken for a working generic renderer/compiler.

## 3. Ten Principal decisions

### D1 — durable plan and decision-point representation

Go owns a versioned immutable PlanRevision plus append-only ratification, correction, hold and closure records. Swift receives a projection and sends semantic commands. A plan is a proposal about human engagement, not effect authority. For the first journey, the work reference is the existing organization/project plus MeetingID and ActionID; proposal revisions stay attached to that work. Do not create a second task identity merely to draw a row.

Required PlanRevision fields: schema_version; plan_id; revision_digest; operator_id; horizon_start/end in UTC; timezone as an IANA zone; availability_revision; attention_policy_revision; ordered organization-state references and freshness; algorithm_version; proposed_at; previous_revision; scheduled engagement records; held records with reasons. The digest covers canonical normalized inputs and output; now is an explicit recorded input, never a hidden wall-clock read. Repeated inputs must yield the same result.

Each engagement carries engagement_id, work_ref, organization_id, purpose, readiness_evidence_refs, readiness_state, engagement_range_minutes, conservative_reserved_minutes, dependency_refs, proposed_window_id, proposed_start/end, artifact_revision and fallback. Internal estimates come from evidence or an explicitly uncertain default; the Operator is not asked to estimate. Ratification binds the exact plan revision with compare-and-swap semantics. Changed relevant state invalidates affected proposals and says what changed; previous approval never migrates to different artifact bytes. Unrelated changes do not gratuitously withdraw an unchanged reviewed document.

### D2 — attention policy and rest

AttentionPolicy is versioned, scoped to one operator, with decision windows, protected rest intervals, routine presentation behavior, scope-qualified suppressed question classes, and separate cross-window/rest exception allowlists. Both allowlists start empty for the first proof. The runtime resolves classifications against actual work/effect evidence; an actor's urgency claim alone is insufficient.

Plain-language policy: Ordinary material is prepared quietly and brought forward in the agreed window. You can inspect it whenever you choose. Nothing automatically crosses protected rest. A missed review is held with its context, not approved, discarded or silently rolled forward. An answer such as never ask me this again applies to the confirmed scope of that question class; it does not authorize the underlying external action. If work cannot continue within authority, it holds without manufacturing an emergency.

### D3 — calendar authority

The first proof accepts one explicit availability statement from Rod and records it as versioned runtime input. Zeo proposes the placement; Rod does not drag tasks into slots. No Google account is connected, no event is read and no calendar is written by this increment or study. This is a narrow starting source for availability, not a final calendar product.

The later connector is read-only availability intake by a separately scoped grant. Busy/protected time removes proposed capacity; conflicts fail closed and are named. A stale calendar must not produce a confident free-time claim. Availability, timezone/DST conversion, source revisions and last-success timestamps belong in the plan basis. Exact provider scopes, token handling and retention must be verified before that connector is implemented. No assumption that an unoccupied calendar interval is work time. No shared event creation or external appointment movement is implied by plan ratification.

### D4 — multiple organizations share one capacity ledger

Reserve attention against operator_id across every entitled organization. Organizations contribute candidate engagements; they do not each book an independent shift. Normalize availability once, subtract protected/busy intervals, then allocate coherent blocks with stable tie-breaking. First-proof policy is explicit priority, then readiness/deadline and stable work identity. A requested trade-off is presented once across organizations. Holds and causes remain visible on deliberate inspection.

A future fairness rule must be versioned and tested; the reference model makes no optimal scheduling or starvation-freedom claim. An organization without data entitlement may consume a private busy reservation in the operator's projection without exposing its confidential work to another organization. No cross-organization disclosure follows merely from a shared human calendar.

### D5 — plan projection and SurfaceSpec

Extend the semantics of BRIEFING for a finite operator-plan projection rather than inventing a tenth surface purpose. This is a proposed protocol direction, not a claim that a Go SurfaceSpec compiler exists. Version negotiation and unsupported-component refusal are mandatory when that compiler is implemented. Swift must not execute generated code or turn unfamiliar fields into authority.

The first connected review uses the existing typed document-change protocol. Its minimum screen needs work identity, the observed interpretation, exact proposed bytes, consequence, source evidence, review validity and semantic actions. A generic surface engine is not a prerequisite for proving that bounded journey. The eventual plan projection adds one concise plan introduction, ordered prepared engagements, coherent windows, explicit holds, a ratify/correct affordance and a truthful quiet state. It does not add a machine calendar or activity feed.

### D6 — meeting to plan intake

Preserve Observation → Proposed understanding → Operator instruction → Authorized effect as distinct meanings. Capture produces private source evidence and derived interpretations with provenance; it cannot mint a committed effect from every suggestion. Confirming understanding may authorize preparation within a stated scope, not submission. Existing ActionID anchors the first work; immutable ProposalID/material/digests identify each proposed document revision.

Zeo creates the review engagement after readiness is established and proposes a place inside declared capacity. Not now creates a durable hold and retains the exact work; it is not approval or a fresh automatically scheduled obligation. Multiple suggestions remain separate proposals until accepted as commissions. Source excerpts remain private; outgoing GitHub receipts contain only the allowed privacy-safe identifiers/digests. Source timestamps should seek evidence once native media navigation is actually wired; a study timestamp is only an illustration.

### D7 — summon and dictation

Summon is app-wide input into the current work/plan context. It carries work_ref, current projection revision and a context freshness check. Spoken corrections become proposed semantic commands resolved by the runtime, then confirmed where consequence requires it. A changed focus or stale work revision cannot route speech to a different actor. Dictating text never implicitly sends it, executes a terminal command or submits a PR.

Voice and text exercise the same content-bound authority path. Existing spoken Submit for review still requires consequence read-back and explicit confirmation; misrecognition refuses. No permanent chat transcript becomes the home. A correction such as not today creates durable state with a precise work/class scope; do not generalize it into global suppression without establishing the intended meaning.

### D8 — shutdown

Shutdown is a runtime-acknowledged statement of the verified horizon: next engagement, what may continue, what holds, the policy revision, included organizations and freshness. Promise nothing needs you until a time only when the runtime can support that claim across the represented scope. If an organization is unavailable or observation is stale, say what is unknown instead of giving false reassurance. The app closing is not itself a shutdown, approval, actor termination or retirement of a seat.

Default rest remains quiet even if new routine work arrives. Authorized work may continue; work needing new authority holds. A violation of an acknowledged shutdown is a recorded policy defect. An incomplete review remains retrievable after app/runtime restart. This makes 24/7 organizational operation compatible with the human sleeping.

### D9 — cadence and profiles

Daily Rod windows and David's single weekly window are configuration over the same plan/work lifecycle. Keep one product identity and interaction grammar. The Operator profile can deliberately expose admitted seats, console, worktrees and detailed receipts; the consumer profile contains no terminal. Profile visibility does not create authority. Multiple organizations are supported by the operator-capacity contract, not multiple independent homes competing for time.

The existing two build profiles are technical separation, not proof of a unified product. They may stay separate during the approved recovery work; one live journey must eventually use the same work identity across capture, review and details. No new feature-wide Meetings/Voice/Terminal/Calendar navigation is adopted as the solution.

### D10 — what Today renders first

Today is the first real proposed review engagement from a real meeting-derived documentation change, with its recommendation, consequence, declared review window and current readiness. Ratifying that plan does not authorize submission. Opening it early is deliberate inspection. If the runtime cannot produce the plan, the app explains the missing connection or preparation state without fictional entries. A truly empty, verified plan may be quiet; unknown is not empty.

The invariant test is behavioral: one live work identity survives input, correction, preparation, inspection, review, effect receipt, hold/restart and discovery. The Operator never creates a second task row, enters an estimate or schedules fragments by hand. The separate taste study in this packet intentionally does not implement Today.

## 4. The first native screen sequence

1. **Intake in context.** Record/speak/type from the same shell. Live recording remains obvious and stoppable. After actual processing, show proposed understanding beside source evidence. Existing work may enter directly without recording.
2. **Prepared work.** One coherent document-like surface carries the intended outcome, recommendation and proposed review window. Zeo supplies the plan; the Operator can correct it. No source-lane management or meeting-product detour.
3. **Review the change.** The actual proposed document is the visual center. Its source is adjacent and subordinate; the action explains that a PR would be opened, not merged. Review validity and acting identity are available at the decision, not hidden in logs.
4. **Show details, deliberately.** Reveal progress, evidence and the relevant admitted actor within the same work. Focus/Pair/Four can be used for the existing four-pane workflow. Returning preserves the draft, selection and exact reviewed revision. Current study tiles are visibly disconnected illustrations, not terminals.
5. **Authorization and receipt.** If credentials need setup, the runtime opens the browser and resumes the same pending work after authorization. Submit uses the existing idempotent effect identity; uncertainty triggers observation/reconciliation, never blind replay. Completion says what actually happened and offers the receipt.
6. **Hold or shutdown.** Not now preserves context. A runtime-backed stopping point names what continues, what waits and the next agreed engagement. The work remains directly discoverable without opening a chat.

The native study exercises the visual vocabulary and local navigation of understanding → review → details → consequence preview → hold/return. It does not record a real meeting, bind runtime identity, schedule, submit or produce a receipt. All four rendered states visibly say they are examples. No visual or source-only evidence is promoted to live journey acceptance.

## 5. Visual repair: Things-level craft with Zeo's identity

Things is the craft reference for clear hierarchy, concealed secondary detail, precise native behavior and keyboard fluency, not the task/timeboxing model. Its own feature explanation emphasizes expanding work in place, quick finding and a collapsible secondary navigation area. Zeo should earn the same care in its own work relationship. Reference: https://culturedcode.com/things/features/ . No proprietary imagery or source is copied into the implementation.

Keep Warm Porcelain and Paper, Carbon ink, restrained Oxblood for material judgment, ZeoGlyph, readable system typography and calm motion. Use the existing QuietAuthority tokens. The old large presentation framing and the generic terminal utility are both rejected as the target shape. A modest outcome heading gives way to the artifact; secondary provenance and diagnostics reveal on demand. One warm document surface is sufficient; do not add decorative card walls, gratuitous gradients, mascots, terminal-themed ornament or giant empty headline slides.

The study uses 29-point outcome type, 15–16-point reading text and 13-point qualifying text. Small uppercase section labels retain the existing eyebrow role. It is deliberately Windsor Paper, not a new competing theme. Native controls keep normal focus/keyboard semantics; command-return previews the example decision, command-shift-D toggles details, and Escape dismisses its preview sheet. Reduce Motion follows the existing QA timing helper. These source choices do not establish VoiceOver, motion, dark appearance or human usability acceptance.

The acceptance question for Rod is concrete: without explanation, can he identify the work, the recommended change, its source and the consequence; find details and unfinished work; and use the surface without feeling he is operating an agent utility or watching a presentation? The image is a taste checkpoint. A connected build and real working session remain the verdict. Current console screenshots are behavior evidence and carry the Operator's explicit negative visual verdict.

## 6. Eight requested deliverables and their honest state

| Deliverable | Provided here | Implementation/evidence limit |
| --- | --- | --- |
| Attention-constraint model | Drum = declared human windows; buffer = ready engagements; rope = bounded preparation whose next demand fits capacity or is explicitly held | No production commissioning throttle is implemented by the reference model. |
| Production-plan contract | D1, D3, D4: typed record fields, revision basis, capacity merge, ratification/hold semantics | Go persistence, commands and restoration still need implementation. |
| First-proof projection specification | D5/D10 plus six-screen sequence | No generic SurfaceSpec compiler or fixture-filled Today is claimed. |
| Meeting-to-plan intake | D6/D7, preserving existing work/action/proposal/effect identities and voice/text authority equivalence | The native adapter and end-to-end live proof remain missing. |
| Plain-language and encoded attention/rest policy | D2/D8 and executable present() reference with explicit allowlists/suppression inputs | The encoding is a review model, not a deployed runtime enforcement boundary. |
| Operator-day and David-week fixtures | Both synthetic schedules executed in the reference model, with exact logs and ten tests | A real multi-organization day and real David week were not executed. They require the connected runtime and real declared availability. |
| Metric definitions and measurement points | Section 7 | No fabricated counts, aggregated score or four-hour-week achievement. |
| Non-goals ledger | Section 8 | Scope preserves the existing live proof rather than attempting every integration at once. |

The ten reference checks cover deterministic input permutation and revision changes; multi-organization non-overlap; one weekly window; no splitting a 45-minute session across 30- and 15-minute gaps; empty/invalid input; missed-window hold; zero routine rest presentation; deliberate inspection versus scheduled salience; durable class suppression; and preserving a usable free prefix before later-ready priority work. The first model unnecessarily discarded that prefix; v2 fixes it and adds a direct case. Model outputs are proposals only. No test blesses its own generated expected answer.

## 7. Measurement contract

Record raw events first: work proposed/accepted; plan proposed/ratified/corrected/invalidated; engagement ready/opened/explicitly paused/resolved; attention presented/dismissed/suppressed with cause and policy; shift closed; effect requested/uncertain/reconciled/receipted; and an optional declared reason for leaving Zeo. Every record binds work/plan/artifact revisions and observed timestamps. App dwell time, keystrokes and idle periods do not establish completed thinking.

Primary outcome: accepted outcomes divided by measured human engagement, with the definition of acceptance and observation gaps explicit. Separately measure orientation/administration cost and interruptions. Ratification latency is plan presented to explicit ratification, with away time and revisions visible. Queue age is ready_at to the actual engagement, not actor start time. Preparation readiness is ready before the agreed window; corrections per ratified plan are interpreted by cause, not automatically minimized. Rest violations count automatic presentations outside the authorized policy and target zero. Avoided-question rate compares eligible repeated question classes with suppressions backed by a durable answer. Terminal escape rate counts departures caused by missing Zeo capability, distinguished from deliberate expert work.

Do not rank success by decisions per hour, calendar occupancy, actor utilization, commits or time in app. Aggregate only after ten ratified shifts; before that publish the raw first-run observations and limits. Any four-hour-weekly relationship remains an aspiration to test. No metric is presently instrumented merely because this contract names its event.

## 8. Minimum next connected implementation and ownership

Keep the existing meeting → app/README.md → submitted PR proof as the first production slice. Go owns work/proposal/material truth, current review validity, a single declared engagement window/hold record, actor admission, authorization continuation, effects and receipt. Swift owns the native review surface, ordinary language, local draft/navigation/focus, source presentation, accessible input, and semantic commands over the typed protocol. The app stores no GitHub credential and cannot turn a calendar event or preview into authority.

Sequence implementation around the missing connection: bind existing local capture evidence to the confirmed runtime action; display the runtime-reconstructed material and exact consequence; implement the missing runtime-initiated browser authorization/resume boundary; send one explicit semantic submit and show its observed receipt; retain Not now and restart restoration on that same work. Add only the single declared review window and presentation/hold behavior needed by that proof. General calendar synchronization, a general scheduling UI and an arbitrary surface compiler are not prerequisites.

The temporal model and native design study specify boundaries without claiming this production wiring. Existing recovery and console releases remain preserved. Media/editorial reuse follows the live development proof: one Prof Rod artifact uses the same work/window/hold/receipt lifecycle with a different viewer. Do not bolt on another task manager or claim the reuse case executed from its description.

In-flight binding: local capture/recovery enables trusted intake; document-change runtime enables exact preparation and authority/effect recovery; browser auth enables continuation of a pending decision; native review enables artifact judgment; console admission/recovery enables on-demand inspection; four-pane work enables expert comparison under details; attestation and first-run counters measure orientation and missing support. Old independent feasibility destinations are not the target information architecture.

Non-goals: task planner; external calendar editor; machine Gantt; permanent chat shell; agent monitoring dashboard; separate destination for every feature; false busy/free claims; inferred permission from a pane label; writable console release through a layout change; invented progress or completion; forced interruptions because work happened to finish; general multi-business integrations before the existing proof.

## 9. Verification and experience gates

The native study must compile with warnings as errors and remain excluded from normal/Operator app build inputs. Hosted-view renders are explicitly identified as renders; the first ImageRenderer attempt omitted the native scroll content and is retained as a failed instrument. No actual study button walkthrough on a locked desktop is claimed. The model tests are bounded design simulations. The complete repository gate must pass before code is committed.

Production acceptance remains: one real meeting/dictated requirement, confirmed interpretation, exact prepared material, one agreed engagement window, native actor inspection within the same work, content-bound voice/text authority, runtime/browser continuation, one observed PR receipt, hold/restart discovery, truthful shutdown, and then an editorial reuse case. Cases must include changed target bytes, unrelated base movement, missed/unready windows, same-human conflicts, expiry/disconnect, duplicate/uncertain effect response, absent human input and an empty verified plan. No missing item is silently renamed future enhancement.

Taste questions: Does the work become clear before the machinery? Does this retain Zeo's personality without the presentation feel? Can Rod find unfinished work without a chat? Does opening details preserve his place? Does he understand what continues when he leaves? Does the connected session reduce administration? These remain questions for the Operator on artifacts and a build, not answers inferred from source.

## 10. Runtime counterpart received during this review

The runtime Principal comment on issue 641, https://github.com/rodriveracom/org-zeroemployeeorg/issues/641#issuecomment-5592536200, carries the contract committed at 138f0e73381d8d9fddfc852de6f43bee93b974e7. Its complete bytes are embedded in this packet. The counterpart reports the Operator's client-Mac / matormini deployment clarification. Adopt that boundary: native capture, local drafts, accessible surfaces and a private last-good cache on the client; durable work, plans, actor/worktree lifecycles, credentials, authorization and effects on matormini. The existing local Unix socket and its peer checks cannot establish this remote relationship.

App implementation must consume a versioned typed transport, scoped handshake, capability projection, host-neutral artifact/work identities, operation-status queries and resumable change feed. Selected client transcript bytes cross the boundary with consent, digest, bounded size and a durable receipt; a client path is never a runtime-host path. A pairing credential on the client is distinct from provider/acting-seat credentials on the runtime. Cached views retain observation time and connection state. Offline drafts do not queue approval for automatic execution after reconnect. Two-device revision conflicts refuse; a timed-out effect is reconciled by its original operation identity.

The runtime Principal proposes an app-managed restricted SSH gateway as the first Operator adapter. Accept it as the proposed integration boundary subject to the named authentication, revocation, host-pinning and cross-org negative fixtures. It is not a deployed gateway and not an unrestricted shell tunnel or raw control-socket forward. No SSH configuration, key, calendar or remote service was changed by this study. Keep transport details out of work surfaces. Server-owned lifecycle must survive client close/sleep; the disconnected client cannot issue a fresh shutdown promise.

R1 gateway plus the bounded R2/R3 plan/intake/review/receipt adapter is the common next implementation seam. The app work described in section 8 must include actual client-Mac to matormini evidence before product acceptance. A same-machine socket test does not substitute. R4 inspection/provisioning and R5 sustained operation remain in the full operator-independence objective. This disposition does not authorize this app worktree to overwrite another Principal's runtime implementation.

The reference model is deliberately narrower than the proposed production contract. It accepts already-normalized minute intervals; it does not implement timezone/DST conversion, calendar freshness, durable storage, fair scheduling, entitlement enforcement, full PlanRevision fields or compare-and-swap ratification. Its stable ordering is priority then organization/work identity; readiness limits placement, and deadline ordering is absent. Its digest covers normalized inputs, not the complete production revision contract. The suppression test demonstrates repeated supplied policy inputs; it does not prove durable suppression across restart. These limitations qualify every shorthand reference to a plan or durable class suppression earlier in this document. Ten passing examples are evidence for those examples only.
