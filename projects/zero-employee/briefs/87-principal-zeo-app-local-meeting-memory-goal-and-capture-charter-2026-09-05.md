---
genre: brief
project: zero-employee
scope: "zeo-app:explicit-meeting-capture; local-transcript-store; zeo-runtime:handoff; zeocore:notion-publication"
created: 2026-09-05
updated: 2026-09-05
status: ACTIVE
authority: "Operator product-goal direction on 2026-09-05. This charter admits explicit user-started microphone and system-audio meeting capture. It authorizes no hidden or ambient capture, consent inference, automatic memory admission, automatic Notion publication, or external effect."
correlation_id: corr_zeo_app_local_meeting_memory_20260905
org_ground: 55e7ba9b2843e9cd05d70afda0e6598986cfc491
work_ground: 36ce1dd9289e6d7329b08d861f90f672542420b9
zeocore_ground: 5d9182c0c320c459102c937d3d25c445a8d97cd0
supersedes: "Narrowly supersedes the statements in ZEO-APP-VOICE-NATIVE-ZERO-UI-OPERATING-RELATIONSHIP-ICP-RECON-REV-3-2026-09-02.md that ZEO is not a meeting recorder and that system audio or meeting listening are out of scope. It preserves that brief's ten capture gates, prohibition on ambient or hidden capture, private-tail boundary, recipient and retention controls, and authority model."
---

# Principal product charter — local meeting memory for ZEO

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `ACTIVE`

## 0. Outcome

ZEO's next product goal is to replace the useful core of Notion AI Meeting Notes with a
local-first, voice-native workflow:

> The user explicitly starts a meeting, ZEO captures microphone and system audio from
> desktop calls such as Zoom or Google Meet, produces a reliable transcript locally, and
> stores a recoverable local meeting record. Only after that foundation proves itself may
> zeo-runtime ask ZeoCore to derive governed notes or publish an explicitly approved result
> to Notion.

This is not a request to copy Notion's interface or turn ZEO into a meeting-notes dashboard.
Meeting capture is an input surface. ZEO remains the chief of staff: the product value begins
when a trustworthy transcript becomes evidence that ZEO can use to prepare decisions and
work. The transcript is not itself authority to act.

The first acceptance boundary is deliberately earlier than summary generation or Notion:
**reliably capture both sides of a desktop meeting, transcribe locally and leave a durable,
inspectable local record.**

## 1. Hard-byte ground at charter time

### 1.1 ZEO app

At work head `36ce1dd9289e6d7329b08d861f90f672542420b9`:

- the macOS app has a working, explicit microphone voice-command loop;
- its entitlement surface contains microphone input only;
- it has no ScreenCaptureKit system-audio path, meeting session model or local transcript
  repository;
- the app declares no persistence, network call or external effect in the current quote
  slice; and
- current repository checks deliberately reject captured-audio persistence and network
  effects in that slice.

This goal is therefore a new governed vertical, not a small extension of push-to-talk.

### 1.2 ZeoCore and runtime seam

At ZeoCore head `5d9182c0c320c459102c937d3d25c445a8d97cd0`, the Notion integration exposes real read and
write operations including page creation and block appends. It requires a Notion internal
integration token and page access. The documented `auth_provider` argument is currently
accepted but not used by the service; configuration plus `NOTION_TOKEN` remains the actual
path. The app-to-runtime-to-ZeoCore handoff and user-safe credential flow do not exist.

Consequently, “ZeoCore has a Notion integration” is evidence of a downstream capability,
not evidence that ZEO can publish meeting notes today.

### 1.3 External benchmark and platform surface

Notion currently presents AI Meeting Notes as a product that identifies speakers,
transcribes and summarizes in real time, works across video tools, supports consent,
produces recaps and action items, and makes notes searchable context. Those claims form a
parity checklist, not proof and not an instruction to imitate its UI:
<https://www.notion.com/en-gb/product/ai-meeting-notes>.

Apple's native macOS capture surface is ScreenCaptureKit:
<https://developer.apple.com/documentation/screencapturekit/capturing-screen-content-in-macos>.
The implementation must verify the exact installed-SDK API and TCC behavior before choosing
an architecture; the existence of the framework is not proof that a signed build can capture
the required sources correctly.

## 2. Product contract

### 2.1 Sources

The first complete vertical supports:

1. **Microphone input** selected by the user.
2. **System audio** from an explicitly selected display/application capture source, so calls
   in Zoom, Google Meet and comparable desktop software can be captured without a meeting
   bot joining.
3. **Imported voice recordings** selected through the native file picker and processed
   locally. There is no “upload” vocabulary or remote transfer in this path.

“Phone call” support means audio routed through the Mac and exposed by the operating system.
It does not authorize interception of another device or any hidden telephony integration.
Camera pixels, screen pixels and keystrokes are out of scope unless a later charter names
and justifies them.

### 2.2 Capture experience

Starting a meeting is an explicit user act. While capture is active, ZEO must continuously
show:

- that recording is active;
- elapsed time;
- the selected microphone and system-audio source;
- separate truthful live energy for microphone and system audio;
- transcript progress and any degraded state; and
- an always-available Stop action.

The small active-capture surface may use Liquid Glass because it is a transient control
plane. The transcript and completed meeting record use an opaque, readable artifact plane.
The capture surface must remain visible and useful without becoming a permanent dashboard.
After Stop, the meeting artifact becomes primary and ZEO recedes.

### 2.3 Local meeting record

Each session receives an opaque local identifier and is stored under the application's
Application Support directory, never in `/tmp` or a cloud service. The durable record must
contain at least:

- session identifier and schema version;
- start, stop and last-durable-write timestamps;
- selected source descriptors without unnecessary device identifiers;
- consent/notice acknowledgement state;
- timestamped transcript segments with source channel, finality and available confidence;
- capture, transcription and finalization state;
- errors and recovery markers without transcript text in diagnostic logs; and
- cryptographic digests for finalized transcript artifacts.

During capture, segments are appended atomically to an interruption-safe journal. On a clean
stop, ZEO materializes a canonical JSON record and a readable Markdown transcript, then
verifies both by reading them back. A crash must leave enough journal state to recover the
transcript already committed; a green shutdown path alone is insufficient.

Raw audio may exist only as a bounded local working buffer needed to transcribe or recover an
active session. It is deleted after successful finalization by default. The transcript is
retained locally for 30 days by default, with visible Delete now and retention controls. No
transcript enters company memory merely because it exists on disk.

## 3. Architecture boundaries

### 3.1 Capture plane

- Use `AVAudioEngine` or the verified native equivalent for microphone capture.
- Use ScreenCaptureKit or another first-party macOS surface for explicit system-audio
  capture.
- Keep microphone and system audio as separate timestamped channels before transcription.
- Use monotonic clocks and measured alignment; do not acoustically mix speakers and then
  pretend source attribution survived.
- Bound buffers and define backpressure. A slow transcription model must never cause silent
  unbounded memory growth or an unexplained gap.
- Keep a session alive independently of the transient summoned window; closing a visual
  surface must not accidentally stop or orphan capture.

### 3.2 Local transcription plane

The present `SFSpeechRecognizer` command path is evidence for short utterances, not evidence
for reliable continuous meetings. The meeting path requires a local-ASR evaluation at the
embedded implementation boundary. Candidate engines must be measured on long recordings,
overlap, accents, English and German, recovery, thermals, memory and real-time factor.

No new ASR package is selected by this charter. A candidate not already locked in the
repository crosses the new-dependency gate and needs a separately evidenced choice. The
choice must not require Ollama or a local server managed by the user.

NeuTTS and llama.cpp remain the local **reply-generation** substrate. They do not transcribe
meetings and must not be described as the ASR solution. Their work stays connected to ZEO's
spoken responses after the transcript has been understood.

### 3.3 Runtime and Notion plane

The macOS app owns capture UX and the local artifact. It does not embed Notion business
logic. The intended seam is:

```text
explicit meeting capture
→ finalized local transcript artifact + digest
→ explicit handoff to zeo-runtime
→ governed interpretation through ZeoCore
→ user preview and authority check
→ optional Notion page creation through ZeoCore
```

The runtime handoff must carry a reference to the local artifact and its digest, not silently
copy raw audio into organizational memory. Notion credentials belong in a user-safe secret
store and must not be placed in a transcript, config committed to Git or diagnostic log.
ZeoCore's unused `auth_provider` seam must be repaired or explicitly replaced before app
credentials are wired.

## 4. Ten capture gates as numbered refusals

These gates carry forward Rev 3 §5 and are now binding acceptance checks:

1. **R1 — initiation and purpose:** refuse capture unless the user explicitly starts a named
   meeting or recording purpose. Calendar presence is never consent or initiation.
2. **R2 — perceptibility:** refuse invisible capture. ZEO and macOS must expose persistent,
   truthful recording state. The user must acknowledge responsibility for participant notice;
   ZEO provides a clear disclosure cue but does not manufacture consent.
3. **R3 — included sources:** refuse undeclared sources. Microphone and system source are
   named and independently controllable; camera and screen pixels remain excluded.
4. **R4 — stopping boundary:** refuse inferred endings. Only explicit Stop or a declared
   capture failure ends the session; audio after Stop is excluded, including private tails.
5. **R5 — retained forms:** refuse silent raw-audio retention. The local transcript and
   minimal metadata persist; bounded working audio is deleted after successful finalization.
6. **R6 — duration and deletion:** refuse indefinite default retention. Transcript retention
   defaults to 30 days and exposes immediate deletion and a visible policy.
7. **R7 — access:** refuse broad access. The initial artifact is local to the signed-in macOS
   account; later sharing names its destination and access boundary.
8. **R8 — organizational memory:** refuse automatic admission. A transcript is evidence input;
   zeo-runtime must propose any durable organizational-memory artifact explicitly.
9. **R9 — recipients:** refuse inferred recipients and auto-send. A Notion destination or any
   recap recipient is explicit and previewed before publication.
10. **R10 — downstream authority:** refuse action from speech alone. Action items, commitments
    and decisions extracted from a transcript remain claims until cited, reviewed and granted
    the authority required for their effect.

The app must never train on captured content, include transcript text in telemetry, claim
“local” as a substitute for permission, or imply that speaker labels establish identity.

## 5. Implementation sequence

### M0 — native capture and permission truth

- Prove the installed ScreenCaptureKit API and required TCC flows in a signed app.
- Capture microphone and system audio as separate measured channels.
- Make start, active, degraded and stop states perceptually legible.
- Detect silence, denied permission, source disappearance and zero-energy capture as distinct
  states with recovery actions.

### M1 — interruption-safe local transcript

- Define the versioned meeting-record schema and append-only session journal.
- Evaluate and select an embedded local ASR behind an engine-neutral interface.
- Stream committed transcript segments to disk and finalize JSON plus Markdown atomically.
- Support native-file-picker imports without remote upload.
- Recover a killed session and expose deletion and retention controls.

### M2 — quality and artifact experience

- Add source-channel or defensible speaker attribution; do not label unknown people by name.
- Render the transcript as a polished, opaque artifact while the glass capture surface recedes.
- Add correction, search and export without turning the application into a document dashboard.
- Measure continuous duration, transcription completeness, latency, thermals and memory.

### M3 — ZEO handling and Notion publication

- Connect the finalized transcript reference to zeo-runtime.
- Have ZeoCore derive a cited meeting brief, decisions and proposed actions.
- Repair or replace the current Notion credential seam.
- Preview the exact Notion destination and content, then publish only after explicit authority.
- Preserve the source transcript citation and digest in the resulting record.

Calendar synchronization, automatic meeting detection, automatic recap delivery and automatic
task execution are not first-milestone shortcuts. Each reopens a privacy or authority gate and
requires its own evidence.

## 6. First-goal acceptance

M0 and M1 are complete only when all of the following hold at one exact signed head:

1. A 90-minute controlled desktop call captures microphone and system audio without an
   unexplained source gap or unbounded resource growth.
2. Ten repeated 30-minute replay fixtures produce ten recoverable finalized transcripts; each
   contains every seeded anchor phrase in order and records any recognized gap explicitly.
3. A two-source fixture proves microphone and system segments remain distinguishable and
   monotonically timestamped.
4. Denied microphone permission, denied screen/audio permission, disconnected input, silent
   source, source disappearance and disk-full each produce a truthful state and usable recovery
   path rather than a generic failure.
5. Killing the app mid-session and relaunching recovers all segments acknowledged as durable.
6. After successful finalization, the session contains no retained raw-audio working file; the
   finalized JSON and Markdown read back and match their recorded digests.
7. A network-denial test proves capture, transcription, finalization, review and deletion work
   without network access.
8. An Operator records one Zoom meeting and one Google Meet meeting, can tell continuously that
   both sides are registering, and judges the resulting transcript usable. Instruments cannot
   substitute for this listen-and-read checkpoint.

Word-error rate must be reported against privacy-approved hand-corrected fixtures before the ASR
choice is accepted. The first evaluation establishes per-language baselines; it may not convert
a favorable synthetic score into a reliability claim about live meetings.

## 7. Notion replacement scorecard

ZEO may claim that it replaces Notion AI Meeting Notes only after an exact-head scorecard proves:

| Capability | First required evidence |
|---|---|
| Works across desktop meeting tools | Operator Zoom and Meet captures through the OS-level path |
| Speaker/source understanding | Controlled two-source and overlap fixtures, labels bounded to evidence |
| Reliable transcript | Long-run, replay, failure and measured WER evidence |
| Summary and action extraction | ZeoCore output with citations back to transcript segments |
| Consent handling | R1–R4 behaviors visible in the signed app |
| Searchable local context | Local index over finalized records with retention and deletion honored |
| Notion output | Explicit destination preview and a user-authorized ZeoCore write |
| Privacy claim | Offline proof, no content telemetry, raw-audio deletion and access-boundary tests |

Until every applicable row is proved, the honest description is “local meeting capture and
transcription in progress,” not “Notion replacement.”

## 8. Immediate next act

The next implementation charter is M0 only: a signed native system-audio capture spike that
proves permission behavior, separate live energy and durable session lifecycle without storing
screen pixels. It must inspect the installed SDK and the merged app head before choosing API
calls. It must not add Notion, summarization or background meeting detection to make the demo
look broader.

The current quote-loop work remains a preserved, independently useful voice-native vertical.
This charter begins after its merged head is confirmed on protected work-repository `main`; it
does not rewrite or discard that work.
