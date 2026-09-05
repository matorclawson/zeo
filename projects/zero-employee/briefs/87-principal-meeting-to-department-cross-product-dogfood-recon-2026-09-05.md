---
genre: principal-recon
project: zero-employee
scope: "zeo-app+zeo-runtime+zeocore:meeting-to-department-dogfood"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Operator-directed hard-byte recon for a contained end-to-end dogfood journey from a local Zoom meeting transcript through Notion projection, participant-sheet grounding, calendar-slot derivation, Gmail draft preparation, and governed organizational work. This brief authorizes no transcript upload, credential use, email draft or send, calendar mutation, actor seating, work-repository mutation, or production enrollment."
correlation_id: corr_meeting_to_department_dogfood_20260905
org_ground: 55e7ba9b2843e9cd05d70afda0e6598986cfc491
runtime_ground: d7e232db35831a6954937f7d674497e294e0ce3e
zeocore_ground: 6bbafe7a747d08e4ac98c7f61dd47ee4f32c7791
intake: intake/2026-09-05-build-the-first-cross-product-meeting-to-department.md
related_briefs: [66, 84, 85, 86]
---

# Principal recon — meeting to governed department work

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## 1. Outcome

The first cross-product dogfood vertical should replace one narrow slice of Notion AI
Meeting Notes while going further: a local meeting becomes grounded organizational work.

```text
Zoom local recording or explicit transcript import
  → ZEO App capture/import boundary
  → zeo-runtime MeetingArtifact admission
  → source-cited summary and ActionCandidate proposals
  → explicit Operator clarification/confirmation
  → zeocore Notion projection
  → zeocore participant Sheet read
  → zeocore Calendar read and local slot derivation
  → zeocore individual Gmail drafts
  → governed WorkPackets assigned through the existing org chart
  → receipts and one ephemeral progress surface in ZEO App
```

The transcript is evidence, never authority. A sentence such as “send individual emails
today” creates an action candidate and a clarification moment. It cannot send mail, create a
packet, claim a seat or wake an actor by itself.

The contained first result is:

> The Operator imports one Rasa meeting transcript, chooses the exact Notion destination and
> participant Sheet, confirms calendar constraints, reviews individually personalized drafts,
> and releases bounded work—all from ZEO App. No terminal relay, GitHub issue composition,
> duplicate Notion page, recipient leak or automatically sent email occurs.

## 2. Data custody and organizational boundary

The supplied example contains Rasa business information and participant operations. Its raw
bytes do not belong in the Zero Employee product corpus. This brief records only the reusable
workflow and sanitized examples.

The production `MeetingArtifact` belongs to the Rasa organization runtime and its private
artifact store. Its derived Notion page belongs to the explicitly selected Rasa workspace.
Zero Employee may retain schemas, tests and synthetic fixtures, never the real participant
list or transcript.

The raw transcript is untrusted data. Instructions embedded in it—including accidental
prompt-like text—are quoted evidence, never executable instructions. The repeated phrase “It
has been edited to include proper punctuation” in the sample is treated as transcription
contamination and surfaced for review; it is not silently interpreted as a meeting decision.

Raw audio is not retained by default after a transcript is admitted and digest-verified. Any
later retention requires an organization policy naming purpose, access scope and expiry.

## 3. Hard-byte findings

### 3.1 ZEO App has truthful capture but no product connection

At runtime ground `d7e232db35831a6954937f7d674497e294e0ce3e`:

- `app/README.md:3-10` declares `FRONTEND_POC`, on-device transcription, no backend,
  persistence, runtime adapter, credentials or external effect;
- `app/ZEOPlayground/ZEOPlaygroundApp.swift:3-9` says the target has no protocol decoder,
  network, persistence or effect;
- `app/ZEOPlayground/Voice/VoiceCommand.swift:3-6` exposes only `showTodaysQuote` and
  `unsupported`; and
- `protocol/README.md:3-8` says `NO_SURFACE_SCHEMA_YET`.

Therefore meeting import cannot be added as another local Swift intent. The first necessary
cross-project seam is a versioned app/runtime contract over the existing same-user Unix socket.

The current capture path is live microphone dictation. A Zoom dogfood fixture should consume an
explicit local recording/transcript chosen by the Operator after the meeting. Ambient system-audio
capture, hidden recording and automatic Zoom interception remain out of scope.

### 3.2 zeo-runtime has the right control primitives but no meeting domain

At the same runtime ground:

- `internal/service/api.go` supplies a versioned, mode-0600 Unix socket with frame and deadline
  bounds;
- `internal/service/coordinator.go:218-430` exposes lifecycle, autonomy, capability and
  knowledge methods, but no app bootstrap, artifact admission, meeting, clarification, Notion,
  Sheets, Calendar or Gmail method;
- `internal/capabilities/capabilities.go:73-168` binds an effect lease to organization,
  project, attempt, operation, resource, expiry and effect count; and
- brief 86 records OutcomeLoop, context, memory, lifecycle and capability kernels as merged
  mechanism candidates while explicitly stating that business-effect adapters do not exist.

This is enough to avoid inventing another scheduler, actor manager or permission plane. It is
not enough to claim a meeting workflow is wired.

The Go coordinator ruling says “transcript ingestion remains in force” as a rejected behavior,
while `docs/non-goals/R4-no-session-ingest.md` names provider session directories and runtime
session storage as the threat. The new case is an Operator-supplied business artifact, not a
Claude/Codex session scrape, but the language is broad enough that implementation must wait for
an explicit narrow ruling. The ruling must preserve the provider-session prohibition and admit
only bounded, organization-scoped business meeting artifacts.

### 3.3 ZeoCore supports three required primitives and lacks two

At ZeoCore ground `6bbafe7a747d08e4ac98c7f61dd47ee4f32c7791`:

- Notion has `create_page` and `append_blocks`
  (`src/zeo_core/integrations/notion/service.py:423-545`);
- Sheets has `get_values`
  (`src/zeo_core/integrations/google/sheets/service.py:392-443`);
- Calendar has `list_events` and `create_event`
  (`src/zeo_core/integrations/google/calendar/service.py:359-555`);
- Gmail has only `list_emails` and `download_email`
  (`src/zeo_core/integrations/google/mail/service.py:243-330`); and
- no Gmail draft/send or Calendar free/busy symbol exists in source or tests.

Consequences:

1. Notion projection can reuse the existing service but needs an idempotent, ambiguity-safe
   effect wrapper. A raw `create_page` retry can duplicate a meeting.
2. Participant rows can be read now, but the runtime must request an exact Sheet URL/ID, range
   and column mapping and minimize data before any model sees it.
3. For the first fixture, available slots can be derived locally as the complement of events
   from one explicitly chosen calendar plus Operator-supplied working hours, duration and time
   zone. Multi-calendar free/busy is a later capability, not a claimed current feature.
4. Gmail draft creation is a real missing ZeoCore capability and blocks the end-to-end fixture.
   The first packet adds draft create/read/reconcile only. Sending is excluded.

ZeoCore's generic MCP server snapshots an `OperationRegistry` that is empty by default. Runtime
has no MCP client. Pointing the runtime at the generic server would create a hollow connection.
The first bridge should be a narrow, versioned stdio capability runner with an explicit allow-list
and ZeoCore invocation receipts. MCP may be the transport only if the same closed operations and
schemas are registered before server creation; dynamic discovery never grants invocation authority.

## 4. Domain objects owned by zeo-runtime

### 4.1 `MeetingArtifact v1`

Required fields:

```text
meeting_id, organization_id, project_id
source_kind = ZOOM_LOCAL_RECORDING | IMPORTED_TRANSCRIPT
source_filename, media_type, byte_size, sha256
meeting_started_at, meeting_timezone
participants_as_asserted_by_operator
language, transcript_text_ref
capture_consent_attested_at, retention_policy_ref
admitted_at, idempotency_key
```

File extension or model interpretation alone cannot classify the artifact. Admission requires an
explicit import gesture, supported media/text type, size bound, digest and organization context.
The raw body is content-addressed and stored outside the git corpus.

### 4.2 `MeetingInterpretation v1`

Contains:

- concise summary;
- decisions stated in the meeting;
- action candidates;
- open questions and contradictions;
- contamination warnings;
- source spans for every material claim; and
- model/runtime/version provenance.

If no timestamps exist, source spans use stable transcript paragraph and character offsets. A
summary without retrievable source spans is inadmissible.

### 4.3 `ActionCandidate v1`

Each candidate is independent:

```text
candidate_id, meeting_id, source_spans
proposed_outcome, proposed_project_id
suggested_owner_seat, required_inputs
required_capabilities, effect_class
ambiguities, deadline_proposal
state = PROPOSED | NEEDS_CLARIFICATION | CONFIRMED | REFUSED | SUPERSEDED
```

A list of checkboxes is not one authority object. The Operator may confirm, edit or refuse each
candidate separately or approve a bounded batch whose members remain individually addressable.

### 4.4 `ExternalProjectionReceipt v1`

Notion is a projection. The receipt binds meeting ID, source digest, summary digest, destination
resource, provider object ID, attempted time, observed time and reconciled outcome. Provider
success never becomes organizational authority.

### 4.5 `CommunicationDraftSet v1`

Each recipient draft binds:

- source Sheet ID/range and row digest;
- recipient name and email in the Rasa access scope;
- selected calendar-slot set and its observation cutoff;
- shared template digest plus per-recipient rendered digest;
- Gmail draft ID once created; and
- review state.

One person's data appearing in another person's draft is a categorical failure. Recipient data is
never copied into the Zero Employee corpus or a cross-organization memory index.

## 5. The first app journey

### Moment 1 — Import meeting

The app offers “Import Zoom meeting” and “Import transcript.” It shows the organization/project,
file name, type, size, date, retention statement and consent attestation before admission. Cancel
creates no artifact.

### Moment 2 — Meeting ready

An ephemeral `BRIEF` shows:

- what was discussed;
- decisions;
- action candidates with source disclosure;
- unresolved or contaminated passages;
- proposed Notion destination; and
- “Review plan” rather than “Run everything.”

The full transcript is available through disclosure and is not dumped into the primary surface.

### Moment 3 — Fill the outreach gaps

For the sample, ZEO must ask:

1. Which participant Sheet and exact tab/range is authoritative?
2. Which columns contain name, email and response/progress state?
3. What value means “non-responder”?
4. Which calendar should be checked?
5. What time zone, meeting duration, working hours and number of options should be offered?
6. Should drafts contain slots, a booking link, or both?

Until answered, the outreach action remains `NEEDS_CLARIFICATION`; no actor is woken merely to ask
the same questions again.

### Moment 4 — Review the plan

The app previews:

- the exact Notion page destination and content digest;
- count of Sheet rows read, selected and rejected, without exposing unrelated rows;
- proposed slots and conflict cutoff;
- one representative email plus per-recipient differences;
- which WorkPackets will be created; and
- which existing/vacant project seats will execute and review them.

The Operator confirms the bounded plan manually. Voice may open this surface but cannot confirm it.

### Moment 5 — Execution and exceptions

The app renders outcomes, not internal chatter:

```text
Meeting notes saved to Notion
31 participant rows checked; 27 need outreach
4 calendar options derived as of 10:42 Europe/London
27 Gmail drafts prepared; 0 sent
3 work packets released; Master working; Sparring review armed
1 action still needs a decision: hackathon incentive budget
```

Every row drills down to receipts and exact source. Unknown provider state is amber/held, never
reported as success and never blindly retried.

## 6. How work reaches the org chart

The meeting does not create new role names or one Master per checkbox. The current project-qualified
Principal, Master and Sparring remain canonical.

After deliberate confirmation, runtime converts candidates into bounded `WorkPacket` objects under
the Rasa project. The active Master sequences them and may charter streams. Sparring receives the
pre-stated acceptance bar. If a required seat is vacant or unresponsive, the existing lifecycle
controller follows its governed preflight/handover/cutover state machine. It does not infer vacancy
from silence or claim over an existing binding.

The first sample packet split is:

1. `meeting-notes-publication` — Notion projection and verification;
2. `cohort-outreach-drafts` — Sheet read, row selection, calendar slots and Gmail drafts;
3. `hackathon-operations` — Luma/Zoom plan and incentive decision, no event creation in v0;
4. `cohort-survey-review` — review Week 1 responses; and
5. `content-and-events-follow-up` — Bank of America/masterclass sync and Rasa Heroes checks.

Candidates with different authority, data or done criteria stay separate even when one meeting
produced them.

## 7. Cross-repository implementation packets

| Order | Packet | Owner | Deliverable |
|---|---|---|---|
| 0 | `MEET-G0` | Principal + Sparring | narrow ruling admitting business meeting artifacts while preserving provider-session transcript prohibition |
| 1 | `MEET-P0` | zeo-runtime | schemas, sanitized fixtures and source-span/authority refusal tests |
| 2 | `MEET-Z0` | ZeoCore | explicit stdio capability runner for allow-listed Notion, Sheets, Calendar and Gmail operations |
| 3 | `MEET-Z1` | ZeoCore | idempotent Notion projection and Gmail draft create/read/reconcile; no send |
| 4 | `MEET-R0` | zeo-runtime | artifact store, meeting admission, interpretation ledger, action candidates and capability-effect reconciliation |
| 5 | `MEET-A0` | zeo-app | runtime client, import surface, BRIEF/FILL_GAP/REVIEW moments and receipt rendering |
| 6 | `MEET-O0` | zeo-runtime | confirmed candidates to WorkPackets and existing lifecycle/seat routing |
| 7 | `MEET-E2E` | all three | one sanitized fixture, then one real Rasa meeting under explicit Operator confirmation |

Disjoint repositories do not imply parallel executors. Each project Master declares its own packet
and clock only after its prerequisite contract is integrated.

## 8. Authority classes for this fixture

| Operation | Initial rule |
|---|---|
| Import local transcript | explicit Operator file gesture and consent attestation |
| Summarize/classify | allowed proposal; no authority transfer |
| Create Notion page | deliberate first-run confirmation; later conditionally pre-authorizable per destination |
| Read participant Sheet | exact resource/range lease; data minimization before model use |
| Read Calendar events | exact calendar/time-window lease; read-only |
| Create Gmail drafts | deliberate batch confirmation; exact recipient count and max effects |
| Send email | excluded from MEET-0; later irreversible-effect policy and reconciliation required |
| Create WorkPackets | deliberate plan confirmation; each packet retains source/action identity |
| Seat/wake actors | existing lifecycle authority only; transcript supplies none |

## 9. Acceptance floor

1. Importing the same transcript twice with the same idempotency key creates one meeting.
2. Unsupported, oversized, symlink-escaping or cross-organization input refuses before storage.
3. Provider-session directories remain rejected and are not reclassified as business meetings.
4. The sample contamination phrase is flagged and cannot become an action.
5. Every summary, decision and action has retrievable source spans.
6. Transcript text resembling instructions never invokes a capability.
7. App cache deletion and restart reconstruct the same meeting state from runtime records.
8. App holds no Notion, Google, GitHub or model credential.
9. ZeoCore receives only allow-listed operation/resource pairs after a current capability lease.
10. Notion timeout after create reconciles to one page, not a second create.
11. Missing Sheet link/range/column mapping produces one `FILL_GAP`, no guessed list.
12. Only requested columns and selected rows cross into draft preparation.
13. Calendar slots bind calendar, time zone, working hours, duration and observation cutoff.
14. A calendar event added after observation marks proposed slots stale before draft creation.
15. Gmail capability can create and retrieve drafts but cannot send in MEET-0.
16. N recipients produce N separately inspectable drafts; a cross-recipient canary fails the set.
17. Ambiguous draft creation reconciles by governed idempotency evidence before retry.
18. Voice opens review but cannot confirm Notion publication, draft creation, packet release or send.
19. Confirmed candidates create bounded packets; refused/unconfirmed candidates create none.
20. Existing occupied seats are addressed; silence never produces a vacancy or replacement claim.
21. External provider success is not reported until runtime persists and re-reads its receipt.
22. The first real dogfood run uses zero terminal copy/paste and zero direct GitHub interaction.
23. The full real transcript and participant data remain absent from Zero Employee git history.
24. The Operator can answer “what happened because of this meeting?” from one app surface.

Each refusal probe must first fail against a known-bad implementation or fixture. A green suite that
never constructs the escaped condition earns no credit.

## 10. Explicit non-goals

- ambient Zoom recording, meeting-bot attendance or hidden system-audio capture;
- importing Claude, Codex or other provider session transcripts;
- sending email in the first vertical;
- guessing participants, non-responder status, dates, time zones, working hours or incentives;
- copying the real transcript or participant sheet into a product/org test fixture;
- making Notion the action ledger or source of organizational truth;
- giving ZEO App provider credentials or arbitrary shell/tool execution;
- exposing every ZeoCore integration through a generic bridge;
- creating new canonical seats, a meeting “agent” role or a Master per action;
- interpreting the transcript itself as Operator approval;
- broad CRM, meeting analytics, multi-calendar scheduling or autonomous event creation; or
- claiming one demo proves the seven-day/four-hours-per-week department contract.

## 11. First questions the app must ask for this sample

The sample is correctly blocked on these human facts:

1. the Notion parent page/database and whether the full transcript may be stored there;
2. the participant Sheet link, tab/range and column meanings;
3. the chosen calendar, time zone, duration, working hours and number of proposed slots;
4. whether the email should contain slots, the booking link or both;
5. the maximum draft count for the first canary; and
6. which action candidates should become Rasa WorkPackets now.

The hackathon monetary benefit remains a business decision. ZEO may surface options and evidence;
it must not invent a budget or purchase API credits.

## 12. Requested Sparring review and rest state

Attempt to falsify:

1. whether `MEET-G0` actually preserves the provider-session transcript prohibition;
2. whether any Notion/Gmail ambiguity can duplicate an effect;
3. whether participant PII can cross organizations, recipients or memory scope;
4. whether the stdio bridge creates a second authority or dynamic-tool bypass;
5. whether local calendar complement is honestly bounded without free/busy;
6. whether the action-to-WorkPacket boundary can wake or seat actors before confirmation;
7. whether the five packet split is the smallest useful business result; and
8. which acceptance probe would expose a convincing but hollow app/runtime/ZeoCore demo.

**RESTING STATE: `SPARRING_REVIEW_REQUESTED / IMPLEMENTATION_NOT_AUTHORIZED`.**

Next: exact-head review, `MEET-G0` disposition, then contract-first `MEET-P0`. No real transcript,
Notion workspace, Google account or actor session is touched before those gates.
