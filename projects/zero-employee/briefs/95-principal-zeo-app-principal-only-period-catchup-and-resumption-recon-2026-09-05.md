---
genre: principal-recon
project: zero-employee
scope: "zeo-app:principal-only-period; source-release-proof; meeting-capture; runtime-integration; resumption"
created: 2026-09-05
updated: 2026-09-05
status: FINDING
authority: "Operator-directed hard-byte recon and durable catch-up record during the Master/Sparring workflow pause. This brief authorizes no work-repository mutation, release, external demo, transcript admission, provider effect, credential use, actor contact, seat claim, seat rotation, or merge."
correlation_id: corr_zeo_app_principal_only_catchup_20260905
org_ground: c4522a077842da0f2fe1ab2a0ff9c20baec41da6
work_ground: ac8c72aab33cc507008cb11e70658f4d466fd6e4
app_producer_head: fda1d179ca741513ec26cf46ffd3e530f1d16b22
runtime_meeting_head: 38f18e18a4617e2a993df0b516f56d13b2f7f4dd
current_release_source: f4a1fef1fb582a450c95ac8eec2dcaef260df3f8
prior_records: [82, 83, 87, 88, 89, 90, 91, "92-zeo-app-runtime-integration", "ZEO-APP-SIGNED-VOICE-FIRST-IMPLEMENTATION-RECORD-REV-5"]
supersedes: "none; append-only current-state index for returning Master and Sparring"
---

# Principal recon — ZEO App principal-only period catch-up and resumption

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `FINDING`

## 0. Outcome

The Principal-only period did not lose its ZEO App work. All seven ZEO App implementation heads
owned during this period are contained in protected work main, the work repository has no open
pull requests, and the current app/runtime monorepo head is
`ac8c72aab33cc507008cb11e70658f4d466fd6e4`.

What exists in source is materially ahead of what an Operator can download:

| Plane | Hard-byte state | Honest conclusion |
|---|---|---|
| Protected work main | App through meeting capture PR 62; runtime through meeting kernel PR 63; cold-start repair PR 64 | Durable and integrated |
| Latest downloadable DMG | `zeo-app-v0.2.0-playtest.3`, built from PR 58 head | Signed/notarized, but it predates the repaired spoken loop and all meeting capture |
| Automated app proof | App build/tests, dual-source synthetic transcription and imported-recording smoke pass at current main | Mechanisms work under controlled inputs |
| Human proof | Signature accepted; Operator previously confirmed live ASR began working | Current voice quality, current UI craft and real Zoom/Meet capture remain ungraded |
| App-to-runtime vertical | Separate producer and consumer mechanisms exist | Not wired; Brief 92 defines the missing seams |

The immediate product goal remains Brief 87: reliably transcribe explicit online meetings and
selected recordings locally, retain a recoverable local transcript, and only then pass a
finalized, integrity-bound artifact into runtime for grounded follow-up. The correct next
implementation act remains `MEET-H1`, not another capture subsystem and not a direct Notion call.

This brief is the resumption index. Historical HELD or pending-review labels in earlier records
describe their state when filed; they do not override the merged bytes enumerated here.

## 1. Ground, method and limits

The recon used two isolated clean worktrees:

- org at `c4522a077842da0f2fe1ab2a0ff9c20baec41da6`; and
- app/runtime monorepo at `ac8c72aab33cc507008cb11e70658f4d466fd6e4`.

For every implementation pull request listed below, GitHub supplied its exact head and merge
commit, and `git merge-base --is-ancestor <exact-head> <work-main>` returned success. GitHub
reported zero open work-repository pull requests. The latest release metadata and asset digest
were read from the release API rather than inferred from a filename.

At current work main, this recon ran:

```text
make verify-app app-live-speech-test app-recording-transcriber-test
```

The command passed the 18 voice-command cases, meeting-store tests, local-voice POC checks,
Swift build/signature checks, two-source live-transcription smoke and selected-recording smoke.
The live smoke feeds controlled audio into both channels; it is not evidence of a real Zoom or
Google Meet call. The clean-source build also reported that gated NeuTTS weights were absent and
therefore the built app would report local voice unavailable. That is an environment/package
fact, not a contradiction of the source path.

The `zeo cold-start` helper was invoked because its skill applies to bounded work-repository
recon. Its `--sows-root` handling produced a doubly-prefixed path under `sow/`, a known failure
family now described in Brief 93. The inadmissibly located generated file was read, then removed;
it was never committed or treated as evidence. This brief is the manually verified durable
record. No work-repository bytes were mutated during this recon.

## 2. Principal-only implementation ledger

The following rows are ordered by integration time. “Contained” means the exact PR head, not
merely its merge commit or title, is an ancestor of current protected main.

| PR | Exact reviewed/merged head | Merge commit | Delivered result | Current disposition |
|---|---|---|---|---|
| 52 | `90c4eff86073082075044be25f7d84054b7e04d7` | `45b4c525d741eef5cc45d07eb2798d1a2150a2b3` | Consolidated the ZEO App stack onto main | Contained |
| 53 | `f486d6949611e23f1dee941a99559a76d4ea4e13` | `3195bd57405ad1d21715c43d614e701f86578e87` | ZEO identity, voice-first surface, native NeuTTS/llama.cpp/NeuCodec path, signed packaging | Contained |
| 54 | `739854e2bb62f57a04da1b1c0c2388ab3a44994f` | `a4870e3d83bd4f73001b04df1eeef0ff2abb01db` | Repaired bounded native NeuTTS inference | Contained |
| 56 | `1890fa61f0d8a207948f030d975a67e5c5836bac` | `521fd31754b83a0a7f1aa619cfa0588bf6ff8d75` | Repaired live microphone transcription and permission path | Contained |
| 58 | `f4a1fef1fb582a450c95ac8eec2dcaef260df3f8` | `d12f15f3ed41dcd2876a317db78661b3ff27221b` | Made capture visible, cancellable and recoverable | Contained; latest release source |
| 61 | `36ce1dd9289e6d7329b08d861f90f672542420b9` | `1671a28723667f586cbd5dbfd967930a1a4941a9` | Repaired spoken quote loop/output trimming and polished the voice surface | Contained; not released |
| 62 | `fda1d179ca741513ec26cf46ffd3e530f1d16b22` | `f19850bd6b288cc6b74928b0deeb91952ef47913` | Added explicit local microphone/system-audio meeting capture, imported audio and durable local artifacts | Contained; not released |

Adjacent work now on the same protected main matters to the vertical:

- runtime PR 63 head `38f18e18a4617e2a993df0b516f56d13b2f7f4dd`, merge
  `c09813e4936c3c3d97b8398f3c9da9f4214671e6`, adds the governed
  meeting-to-department kernel; and
- PR 64 head `26b6bb298355d5a798313129776e75b601044e4c`, merge
  `ac8c72aab33cc507008cb11e70658f4d466fd6e4`, repairs cold-start admission.

The implementation ledger proves containment, not perceptual quality and not end-to-end
integration.

## 3. What the current ZEO App source actually does

### 3.1 Voice-to-quote slice

The app captures live microphone buffers, transcribes them, resolves a deliberately narrow local
command vocabulary and presents the synthetic Windsor quote. Negated or ambiguous quote commands
fail closed. `VoiceReply` invokes the local NeuTTS runtime; `LocalVoiceRuntime` invokes the pinned
`llama-completion` binary and native audio decoder, verifies the complete model pack before use,
and uses Sophie's fixed reference assets as the first female casting.

The quote remains a fixture (`app/ZEOPlayground/WindsorQuote.swift`), not a retrieved business
artifact. Therefore “show me the quote of the day” proves voice-to-presentation plumbing only.
It does not prove retrieval, real organizational context or an external effect.

The latest Operator feedback predating PR 61 was: live ASR recognized speech, but an unsupported
reply followed; synthesized speech was chopped and laggy. PR 61 changed command handling,
preparation and output trimming after that observation. No later Operator listen is preserved,
so the repair is mechanically present but perceptually unclosed.

### 3.2 Local meeting capture

PR 62 adds an explicit meeting surface that:

- captures microphone audio through `AVAudioEngine` and system audio through
  `ScreenCaptureKit`, with separate activity meters and transcripts
  (`Meeting/MeetingCapture.swift` and `Meeting/MeetingView.swift`);
- transcribes live sources locally with macOS `SpeechAnalyzer`/`SpeechTranscriber`, retaining a
  bounded fallback path where needed (`Meeting/LiveSpeechTranscriber.swift`);
- transcribes an explicitly selected local recording without upload
  (`Meeting/LocalRecordingTranscriber.swift`);
- appends acknowledged transcript events to `events.jsonl` before treating them as durable;
- recovers interrupted sessions and preserves completed artifacts for 30 days by default;
- writes `meeting.json`, human-readable `transcript.md` and `integrity.json`; and
- re-reads and verifies record/transcript digests, meeting identity and canonical location before
  reporting completion (`Meeting/MeetingStore.swift`).

The source records microphone and system audio separately and stores transcript artifacts, not
raw captured audio. Capture must be visibly and explicitly started. Nothing in this record grants
ambient listening, calendar-inferred consent, hidden capture, private-tail continuation or
automatic sending.

### 3.3 Visual direction

The source contains the adopted ZEO identity, artifact-first quote composition, restrained glass
for transient controls, opaque reading surfaces, responsive capture feedback and an attached
margin-decision shelf. This is implementation evidence, not proof that the screen reaches the
Things 3 / Craft / contemporary macOS craftsmanship bar. The Operator has not supplied the
post-PR-61 visual verdict. A screenshot test cannot close a taste gate, and a source grep cannot
close a render gate.

## 4. Release truth: signed does not mean current

The latest downloadable app is:

```text
tag:       zeo-app-v0.2.0-playtest.3
name:      ZEO App v0.2.0-playtest.3 — visible conversation
source:    f4a1fef1fb582a450c95ac8eec2dcaef260df3f8
published: 2026-09-05T03:34:40Z
DMG size:  520572706 bytes
DMG SHA:   56193661cf1c6075edb23d2a351fba79826b24ab0028db88f5114499cf03e6c1
URL:       https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.2.0-playtest.3
```

The Operator confirmed this signing/notarization line removed the macOS malware warning. That
success must be preserved. It does not make the payload current: the release target is PR 58,
while PR 61 and PR 62 merged later. Consequently the available DMG contains neither the latest
spoken-loop repair nor meeting capture.

The checked-in gated model assets are not ordinary source dependencies. A clean build at current
main deliberately completes without them and reports voice unavailable. A public/customer build
must use the digest-verified model-pack preparation path and must not claim a NeuTTS voice merely
because `VoiceReply.swift` compiles.

Neuphonic license treatment remains unresolved for customer/public distribution. The Operator
has stated that the Neuphonic founders are friends and commercial terms can be addressed, but no
durable resolution is present. The earlier review found that the license covers generated audio,
contains a revenue gate, and ties watermark behavior to the upstream path. Internal local testing
may continue under the existing direction; external demo/customer distribution remains held
until the Operator records the resolved treatment.

## 5. What is proven, what is absent and what only the Operator can close

### Proven by current bytes and automated gates

- every ZEO App implementation head in the ledger is contained in protected main;
- the work repository has no open pull requests;
- the native app builds and its deterministic command, meeting-store and architecture tests pass;
- controlled audio traverses both microphone and system transcription channels;
- selected local audio traverses the recording-transcription path;
- local meeting finalization produces digest-bound, recoverable artifacts; and
- the released PR-58 DMG has a durable digest and previously passed signing/notarization checks.

### Present but behaviorally or perceptually unverified

- post-PR-61 NeuTTS reply completeness, latency and pleasantness;
- the current female voice casting as heard by the Operator;
- post-PR-61 visual polish and the intended Liquid Glass choreography;
- capture from a real Zoom call and a real Google Meet call;
- long-call stability, thermal behavior and recognition degradation; and
- recovery after a real process crash or permission interruption during a live meeting.

### Absent

- a current signed/notarized downloadable build containing PR 61 and PR 62;
- the app/runtime artifact handoff;
- production interpretation of meeting content;
- runtime-issued ZeoCore authorization transport;
- a ZeoCore Notion upsert dispatcher/reconciler for the meeting path; and
- an end-to-end, Operator-approved Notion AI Meeting Notes replacement.

## 6. The acceptance debt from Brief 87 remains open

Synthetic smokes are intentionally narrower than the product claim. Before anyone says ZEO
reliably replaces meeting notes, the record still needs:

1. one controlled 90-minute call;
2. ten repeated 30-minute fixtures;
3. a two-source fixture with overlapping microphone and system speech;
4. microphone denial, screen/system-audio denial, recognizer unavailability, source loss,
   interruption, storage exhaustion and corrupted-artifact cases;
5. force-quit and recovery proof;
6. English and German quality measurements against a fixed corpus;
7. CPU, memory and thermal measurements;
8. confirmation that no raw audio or network transcript path was introduced; and
9. the Operator's eyes/ears verdict on real Zoom and Google Meet sessions.

Brief 87's capture refusals remain binding. A visible start gesture is a primitive. Anything that
listens when nobody is explicitly holding or starting the capture boundary is a different product
decision and needs its own future charter.

## 7. Integration status and next sequence

Brief 92 traced the exact gap between the app artifact, runtime and ZeoCore. Its three seams remain
the recommended sequence:

1. **MEET-H1 — integrity-preserving app/runtime handoff.** Transfer the finalized manifest,
   record and transcript with bounded staged frames; preserve exact bytes and digests; mint one
   stable runtime meeting identity; admit atomically only after complete verification.
2. **MEET-I1 — runtime-owned local interpretation.** Produce source-span-grounded summaries and
   action proposals against the admitted transcript. Inference creates proposals, never
   authority.
3. **MEET-N1 — governed Notion projection.** Translate one confirmed runtime decision into an
   exact ZeoCore authorization, execute one idempotent Notion upsert and reconcile ambiguity
   before retry.

Do not skip directly from the app's `transcript.md` to Notion. That would discard the integrity,
organization, confirmation, capability, replay and reconciliation mechanisms that now exist in
runtime and ZeoCore.

## 8. Documentation and corpus hazards discovered

### 8.1 The app README is stale

`app/README.md` still says the app has no persistence and describes only the frontend quote POC.
Current source has durable local meeting artifacts and recovery. This does not make the mechanism
false, but it makes the discoverable product boundary false. Correct it in the next scoped app
documentation change; do not use the README as present-state evidence meanwhile.

### 8.2 The meeting SOW chain has two SOW-02 artifacts

Current org main contains both:

- `meeting-to-department-dogfood-SOW-02-meet-g0-receipt-and-implementation.md`; and
- `meeting-to-department-dogfood-SOW-02-zeo-runtime-meeting-kernel-remote.md`.

Both declare `sow: meeting-to-department-dogfood`, `n: 2`, and `status: HELD`. Each passes
`sow-lint` individually. The collision was predicted in Brief 92, but org PR 484 subsequently
merged the second artifact. Therefore individual-file green does not prove chain uniqueness.

This recon does not delete, rename or overwrite either landed record. Returning Master and
Sparring must reconcile them additively: preserve both as historical evidence, determine the next
free ordinal against the whole chain, file a correction that names which status is current, and
decide whether chain-identity linting needs a mechanical repair. Until then, neither SOW-02 is a
safe single resumption pointer.

### 8.3 Numbered briefs also have collisions

The directory already contains two Brief 87 files and two Brief 92 files. Brief numbers are
therefore navigation aids, not unique identifiers. This file uses 95 because 94 already exists,
but returning seats should cite its full filename and digest/commit, not “Brief 95” alone.

## 9. How returning seats should resume

### Returning Master

1. Re-fetch both protected mains and verify the exact grounds above; do not inherit this brief's
   SHAs after either head moves.
2. Read this brief as an index, then descend into Briefs 87 and 92 plus the exact work bytes for
   the next decision.
3. Reconcile the duplicate meeting SOW-02 chain additively before treating either tail as current.
4. Charter `MEET-H1` at the then-current exact work head. Reuse the existing app artifact and
   runtime ledger; do not commission a second capture or permission plane.
5. Do not publish a new DMG merely to make source and release equal. First close the relevant
   automated gates, license gate and Operator render/listen, then use the already-proven
   Developer ID/notarization path.

### Returning Sparring

1. Sample this brief's claims from exact remote bytes: one PR containment row, the release target,
   the clean-build model-pack state, one dual-source data path and the two SOW-02 headers.
2. Treat the synthetic transcription smokes as controlled mechanism proof only; withhold any
   real-meeting reliability claim until the Brief 87 matrix is run.
3. Trace `MEET-H1` goal-backward from a runtime-reconstructed snapshot to the app's verified
   `integrity.json`; reject an inline transcript shortcut.
4. Keep visual and voice judgments with the Operator. Source presence and screenshot generation
   cannot establish polish or audio quality.

### Shared guard

Neither returning seat should re-open the ZEO/Mator naming decision, rebuild the local voice
substrate, replace explicit capture with ambient listening, or infer that a signed older release
contains later main. Those questions are already decided or mechanically answerable.

## 10. Resting disposition

`FINDING`. The Principal-only ZEO App work is durable on protected main and indexed here. No app
implementation or release is authorized by this record. The next product act remains `MEET-H1`,
after the duplicate meeting SOW chain is reconciled and against a freshly verified exact head.

