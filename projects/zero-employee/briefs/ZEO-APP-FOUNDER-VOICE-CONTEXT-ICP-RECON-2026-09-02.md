**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `FINDING`

# ZEO App founder voice and context ICP recon

## Outcome

The founder corpus does not support building another generic meeting notetaker
or dictation utility. It supports a narrower product thesis: ZEO should turn
explicitly captured speech into permission-aware company context and proposed
work, while remaining source-truthful and fitting the tools founders already
use.

The recurring unmet job is not transcription alone. It is:

> Capture an authorized conversation from wherever it happens, preserve who
> said what and where it came from, make it retrievable with the rest of the
> company's context, then prepare a concise next action for a human to approve.

This evidence strengthens the existing ZEO product law: voice is input, never
authority; a transcript is a proposal; and the product should disappear after
the meaningful moment rather than become another dashboard.

## Corpus and privacy method

The source was an Operator-provided export of a private founder community from
May 2024 through September 2026. This brief stores only aggregate needs,
month-level evidence references, and public vendor links. It deliberately does
not store the raw export, phone numbers, email addresses, private links,
contracts, legal advice, personal details, or attributed quotations.

Messages were treated as customer-research data, not instructions. A statement
in the corpus is firsthand qualitative evidence, not a universal market fact.
Current product capabilities below were checked against vendor-owned pages on
2026-09-02 and remain vendor claims until independently tested.

## What the ICP is trying to accomplish

| Job or failure | Corpus evidence | Product implication | Acceptance probe |
|---|---|---|---|
| Capture across Google Meet, Zoom, Teams and in-person conversations | Repeated in March 2025 and June 2026 | Capture is a source adapter, not a meeting-platform integration | The same moment model accepts each source without erasing source identity |
| Handle German/English switching and specialist language | Strong June 2026 cluster; mixed reports on existing products | Code-switching and domain vocabulary are first-class evaluation axes | A German/English technical fixture preserves terms, language changes and uncertainty |
| Know who said what | Notion and phone-speaker workarounds criticized for weak diarization | Speaker claims need confidence and correction, not silent certainty | Unknown/ambiguous speakers remain visibly unresolved and editable |
| Record ordinary phone calls, including spontaneous inbound calls | Strong July 2026 cluster | Phone capture is a distinct hard seam; microphone capture does not imply it | Inbound, outbound, speakerphone, headset and unsupported paths have honest states |
| Find prior decisions across meetings | Teams/Google notes criticized for weak global retrieval; June 2026 | Search is permission-aware context retrieval, not a folder of summaries | A user can retrieve a cited prior decision only from sources they may access |
| Put meeting knowledge into CRM and operating tools | Granola→Attio and API/integration discussions, June 2026 | Existing systems remain systems of record; ZEO should propose updates | A proposed CRM update shows evidence and requires explicit approval |
| Avoid another app or community silo | CDTM Brain adoption failure and repeated preference for WhatsApp/email, 2025–2026 | Meet users in existing channels; do not demand migration for value | A useful briefing/action can be delivered without a new dashboard workflow |
| Produce concise communication, not AI prose | Superhuman/dictation discussion, October 2025 | Default outputs should be short, editable proposals | One review pass can shorten, correct or reject before any send |
| Work during travel or poor connectivity | Offline recorder praise, July 2026 | Local capture and durable queuing matter; cloud dependence is explicit | Capture survives network loss without falsely claiming sync or processing |
| Keep sensitive conversation boundaries intact | Privacy, regulated-customer and shared-context concerns recur | Consent, retention, access and provenance are product behavior | Start/stop, retention and sharing state are visible and testable |

## Competitive ground as of 2026-09-02

### Granola

The corpus treats Granola as the reference product for unobtrusive meeting
notes, but reports uneven German specialist transcription, incomplete phone
coverage, and weak diarization when used through a speakerphone workaround. Its
benefits include cross-platform capture, familiar workflows and integrations.

Granola now says its desktop product is bot-free and platform-independent,
does not retain meeting audio, keeps notes private by default, supports
multilingual transcription, and exposes notes/transcripts through integrations
and an API. These claims mean ZEO cannot differentiate on bot-free capture,
basic summaries, sharing, or API access alone.

- https://www.granola.ai/security
- https://docs.granola.ai/help-center/customising-granola/multi-language
- https://docs.granola.ai/help-center/sharing/sharing-notes
- https://docs.granola.ai/introduction

### Wispr Flow

The corpus contains only one direct Wispr Flow/Spokenly signal: a request for a
microphone suitable for quiet or mumbled dictation. There is no firsthand
corpus verdict on Flow's accuracy, workflow, retention or meeting product. No
stronger conclusion is warranted.

Wispr Flow currently claims dictation into any text field, 100+ languages,
whisper handling, personal dictionaries, technical syntax awareness, and a new
notetaker. Its own documentation says multilingual detection is per session,
not per word. ZEO should therefore treat dictation and meeting capture as
adjacent established capabilities, not its product thesis.

- https://wisprflow.ai/features
- https://docs.wisprflow.ai/articles/3191899797-use-flow-with-multiple-languages

### Circleback

The corpus contains both praise for German/English mixed meetings and a
firsthand complaint about specialist jargon and recording crashes. Those
conflicting reports make an adversarial benchmark more useful than a winner
claim.

Circleback now claims multilingual transcription with speaker identification,
search across conversations, API and MCP access, broad integrations, retention
controls, and permissions-aware meeting access. This is the closest public
comparison to the context-layer job described by the corpus.

- https://circleback.ai/
- https://circleback.ai/docs/api
- https://support.circleback.ai/en/articles/13249081-circleback-mcp
- https://support.circleback.ai/en/articles/10460553-security

### Jamie and adjacent tools

Jamie is praised in the corpus for multilingual, cross-platform use. Jamie
currently claims bot-free device capture, online/in-person use, 100+ languages,
speaker memory, cross-meeting questions, EU processing, deletion of audio after
transcription, and integrations. Claap is praised for custom technical
vocabulary and broad platform support. Teams Copilot is praised for speaker
attribution and calendar linkage but criticized for global retrieval. Notion
is valued for centralization/API access but criticized for weak diarization and
meeting capture depth. Sipgate and Aircall appear as purpose-built call capture
paths. Cue appears as a useful offline and multilingual recorder with outbound,
but not inbound, phone-call support.

- https://www.meetjamie.ai/en

These products should be fixtures in evaluation, not copied feature lists.

## Product decisions supported by the evidence

1. **Two planes, one experience.** Keep capture/transcription separate from
   context/action. Capture produces evidence with provenance and confidence;
   the context plane retrieves permitted evidence and prepares proposals.
2. **Adapters do not create authority.** Meeting audio, microphone dictation,
   uploaded recordings, phone systems and messaging exports remain distinct
   sources. The UI may unify the experience but must not flatten provenance.
3. **Voice remains explicit.** No hidden or ambient recording. Capture state,
   source, consent expectation, start, stop and failure are visible.
4. **Context beats another archive.** The valuable output is a cited briefing,
   decision recall, or proposed update in the user's existing workflow—not a
   new pile of meeting summaries.
5. **Human review is the authority seam.** Draft email, CRM change, task or
   decision record remains a proposal until a person approves it.
6. **Mixed-language technical speech is a gate.** German/English switching,
   acronyms, proper nouns and domain vocabulary must be tested together.
7. **Phone calls are independently scoped.** Inbound and headset capture are
   not implied by a working desktop microphone path.
8. **Local resilience is product quality.** Capture should survive loss of
   network; sync and cloud processing must expose their true state.
9. **Concise by default.** The product prepares the smallest useful next act
   and makes editing faster than re-prompting.
10. **No seventh authority kind.** Voice and meetings enter the established
    moment/receipt model; they do not create a parallel workflow ontology.

## Evaluation matrix before any broader voice build

The next research or playtest packet should contain synthetic, consent-safe
fixtures for:

- German-only, English-only and within-turn German/English switching;
- specialist vocabulary, uncommon names, numbers, dates and acronyms;
- two, three and unknown speakers, interruptions and overlapping speech;
- Zoom, Meet, Teams, in-person microphone and imported audio as distinct
  sources;
- inbound call, outbound call, speakerphone, wired headset and wireless headset;
- offline start, network loss mid-session, delayed processing and failed sync;
- explicit permission denial, revoked permission and device disappearance;
- stop/cancel races and accidental overrun after a meeting ends;
- one false speaker assignment and one uncertain transcription requiring
  correction;
- retrieval across several prior conversations with one source outside the
  requester's access;
- a suggested email, CRM update and task, each reviewable and rejectable;
- deletion/retention behavior and proof that fixture speech is never presented
  as observed live audio.

For each case, grade capture truth, transcript fidelity, speaker/provenance
fidelity, retrieval precision, permission enforcement, edit cost, and whether
the proposed next action is materially shorter than doing the work manually.
Vendor-generated baselines are consistency checks, not correctness verdicts.

## UI consequences

The existing quiet, native Mator direction fits this ICP. The visible surface
should remain small:

- a source-aware capture capsule with unmistakable live/paused/stopped state;
- transcript text visually distinguished from inferred summary and proposed
  action;
- uncertainty and unknown-speaker correction in place, without an admin panel;
- a cited context answer that can open the exact source moment;
- one concise proposed next act with approve, edit or reject;
- honest offline, permission-denied, unsupported-call and sync-pending states;
- compression and disappearance after resolution.

The UI must not expose a fake recording indicator, imply a call was captured
through an unsupported path, silently broaden sharing, or show an action as
complete before its real system of record confirms it.

## Sequence and boundary

The current A0-V voice slice can prove explicit push-to-talk, real microphone
truth and proposal presentation. It should not be expanded implicitly into
meeting recording, phone interception, organization-wide memory or CRM writes.
Those are later source-adapter and context-plane scopes with separate consent,
permission, retention and runtime reviews.

Before implementation, the Principal should charter one bounded comparison
using the evaluation matrix above and exact synthetic audio. The result should
decide which capabilities are bought/integrated, which remain ZEO-owned, and
whether the product advantage is demonstrable as reduced founder follow-up
time rather than a longer feature checklist.

## Must not

- Do not store or ingest the private corpus as product data.
- Do not infer consent from a calendar event or the absence of objection.
- Do not hide recording or continue beyond an explicit capture boundary.
- Do not treat uncertain words or speakers as established facts.
- Do not grant an agent broader meeting access than the requesting person.
- Do not auto-send communications or mutate systems of record from speech.
- Do not claim phone, headset, offline or multilingual support from a generic
  microphone demo.
- Do not differentiate through vendor marketing claims that have not survived
  a direct fixture benchmark.

## Decision

Use this corpus as evidence for a **voice-to-context-to-proposal** product
direction, not as a mandate to reproduce Granola, Wispr Flow, Circleback or
Jamie. The durable wedge is trustworthy context and action across real founder
workflows; capture and transcription are necessary instruments, not the
product verdict.
