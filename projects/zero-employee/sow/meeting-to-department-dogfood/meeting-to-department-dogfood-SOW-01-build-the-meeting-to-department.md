---
sow: meeting-to-department-dogfood
n: 1
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: MEET-G0 is independently reviewed and integrated, and its bytes preserve
  provider-session rejection while admitting only explicit organization-scoped business
  meeting artifacts.; `cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make
  verify` → exit 0 with the meeting contract, runtime, app, authority, idempotency,
  lifecycle, and known-bad refusal probes included; `cd /Users/rodbot/code/zeroemployeeorg/zeocore
  && make verify` → exit 0 with closed capability-runner, Notion ambiguity, Gmail
  draft-only, Calendar freshness, data-minimization, and recipient-isolation probes
  included; A sanitized end-to-end fixture is reconstructed in ZEO App from runtime
  records and proves one Notion projection, separately reviewable Gmail drafts, zero
  sent emails, only confirmed WorkPackets, and no credential or private data in the
  app or git.; One private Rasa meeting completes the same path from import through
  Notion, Sheet, Calendar, Gmail drafts, and work routing with explicit Operator confirmation,
  durable receipts, zero terminal copy/paste, zero direct GitHub interaction, and
  a single app answer to what happened because of this meeting.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: intake:2026-09-05-build-the-first-cross-product-meeting-to-department
---

# SOW-01: Build the meeting-to-department dogfood vertical

_Promoted from intake `intake/2026-09-05-build-the-first-cross-product-meeting-to-department.md` (grounded proposal)._

## Problem

A real Zoom meeting currently ends in transcript text and manual Operator relay. ZEO App cannot admit it to zeo-runtime, zeo-runtime cannot represent or ground the meeting and its action candidates, and ZeoCore cannot yet create reconciled Gmail drafts through a closed runtime capability boundary. Important Rasa actions therefore remain copied between Notion, Sheets, Calendar, Gmail, GitHub, terminals, and actor sessions by the Operator.

## Desired invariant

One explicitly imported, organization-scoped meeting produces a digest-bound transcript and source-cited summary in the selected Notion destination, minimally reads the selected participant Sheet and Calendar, creates separately inspectable personalized Gmail drafts without sending them, and releases only Operator-confirmed action candidates as governed WorkPackets; every provider and organizational transition is receipt-backed, idempotent, reconstructable in ZEO App, and isolated from other organizations.

## Approach

- Obtain MEET-G0: admit bounded Operator-supplied business meeting artifacts while preserving the categorical ban on provider-session transcript ingestion.
- Define MeetingArtifact, MeetingInterpretation, ActionCandidate, ExternalProjectionReceipt, and CommunicationDraftSet v1 in zeo-runtime with sanitized fixtures and known-bad refusal controls.
- Add a narrow versioned ZeoCore capability runner exposing only the governed Notion, Sheets, Calendar, and Gmail operations; discovery never grants authority.
- Add idempotent Notion projection plus Gmail draft create, read, and reconcile in ZeoCore; sending remains absent from the MEET-0 capability set.
- Implement runtime artifact admission, source-span interpretation, clarification state, scoped capability execution, ambiguity reconciliation, and durable receipts over the existing Unix socket and lifecycle/capability mechanisms.
- Implement ZEO App import, BRIEF, FILL_GAP, REVIEW, and execution-outcome moments as a disposable projection of runtime-owned state with no provider credentials.
- Convert only confirmed action candidates into bounded Rasa WorkPackets routed through the existing Principal, Master, Sparring, and lifecycle state machines.
- Prove the entire path with a sanitized fixture first, then the private Rasa meeting under explicit Operator choices, with no real transcript or participant PII entering git.

## Files expected to change

- `zero-employee/protocol/**`
- `zero-employee/internal/service/**`
- `zero-employee/internal/artifacts/**`
- `zero-employee/internal/meetings/**`
- `zero-employee/internal/capabilities/**`
- `zero-employee/internal/organization/**`
- `zero-employee/app/**`
- `zeocore/src/zeo_core/integrations/notion/**`
- `zeocore/src/zeo_core/integrations/google/sheets/**`
- `zeocore/src/zeo_core/integrations/google/calendar/**`
- `zeocore/src/zeo_core/integrations/google/mail/**`
- `zeocore/src/zeo_core/capability_runner/**`

## Non-goals

- ambient Zoom recording, meeting-bot attendance, hidden system-audio capture, or provider-session transcript crawling
- email sending, calendar event creation, broad CRM, multi-calendar free-busy, or autonomous purchasing in MEET-0
- placing raw Rasa transcripts, participant rows, credentials, or provider payloads in the Zero Employee corpus
- making Notion or GitHub the source of organizational truth
- giving ZEO App provider credentials, arbitrary shell access, or dynamic tool authority
- creating a new seat kind, meeting agent, rival scheduler, actor manager, message gateway, or lifecycle controller

## Grounded observations

- The existing app doctrine makes conversation durable, presentation ephemeral, and zeo-runtime the owner of organizational truth and effects rather than the Swift app. (`projects/zero-employee/briefs/66-principal-zeo-app-terminal-unplug-and-governed-conversation-recon-2026-09-04.md:36-60`)
- The current app is an honest local frontend POC with no runtime protocol adapter, persistence, provider credentials, or external effect. (`projects/zero-employee/briefs/87-principal-meeting-to-department-cross-product-dogfood-recon-2026-09-05.md:55-77`)
- zeo-runtime already has a bounded Unix-socket service and scoped capability leases, but no meeting, artifact, application conversation, Notion, Sheets, Calendar, or Gmail domain API. (`projects/zero-employee/briefs/87-principal-meeting-to-department-cross-product-dogfood-recon-2026-09-05.md:78-102`)
- ZeoCore already provides Notion create/append, Sheets read, and Calendar event read primitives, while Gmail draft creation, Calendar free-busy, and a runtime-consumable closed capability bridge do not exist. (`projects/zero-employee/briefs/87-principal-meeting-to-department-cross-product-dogfood-recon-2026-09-05.md:103-139`)
- The first app journey requires explicit import, source-cited interpretation, one clarification surface, bounded plan review, and receipt-backed outcomes rather than terminal or GitHub relay. (`projects/zero-employee/briefs/87-principal-meeting-to-department-cross-product-dogfood-recon-2026-09-05.md:219-281`)
- The program is already decomposed into one ruling and seven ordered cross-repository packets with no hidden parallel executor. (`projects/zero-employee/briefs/87-principal-meeting-to-department-cross-product-dogfood-recon-2026-09-05.md:305-319`)
- The acceptance floor covers artifact and organization isolation, source-grounded interpretation, idempotent provider effects, recipient separation, deliberate authority, seat lifecycle safety, durable receipts, and a zero-terminal dogfood run. (`projects/zero-employee/briefs/87-principal-meeting-to-department-cross-product-dogfood-recon-2026-09-05.md:321-363`)

## Interpretations

- The smallest robust vertical consumes the existing app conversation contract, runtime lifecycle and capability planes, and ZeoCore provider services; it does not introduce a meeting agent, rival scheduler, or generic dynamic tool authority.
- A narrow ruling must distinguish an explicitly imported business meeting artifact from prohibited provider-session transcript ingestion before implementation starts.
- The first real value proof ends with reviewable Gmail drafts and governed WorkPackets, not sent mail or autonomous calendar mutation.

## Done when

- inspection: MEET-G0 is independently reviewed and integrated, and its bytes preserve provider-session rejection while admitting only explicit organization-scoped business meeting artifacts.
- command: `cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify` expect exit 0 with the meeting contract, runtime, app, authority, idempotency, lifecycle, and known-bad refusal probes included
- command: `cd /Users/rodbot/code/zeroemployeeorg/zeocore && make verify` expect exit 0 with closed capability-runner, Notion ambiguity, Gmail draft-only, Calendar freshness, data-minimization, and recipient-isolation probes included
- inspection: A sanitized end-to-end fixture is reconstructed in ZEO App from runtime records and proves one Notion projection, separately reviewable Gmail drafts, zero sent emails, only confirmed WorkPackets, and no credential or private data in the app or git.
- inspection: One private Rasa meeting completes the same path from import through Notion, Sheet, Calendar, Gmail drafts, and work routing with explicit Operator confirmation, durable receipts, zero terminal copy/paste, zero direct GitHub interaction, and a single app answer to what happened because of this meeting.
