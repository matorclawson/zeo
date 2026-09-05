---
brief: zeo-app-signed-voice-first-implementation-record
rev: 1
project: zero-employee
genre: brief
created: '2026-09-05'
updated: '2026-09-05'
status: HELD
prepared_by: 'Principal zero-employee acting directly while Master and Sparring workflows are paused'
requested_by: 'Operator direction 2026-09-05: repair microphone permissions, implement the polished voice-first UI, and integrate NeuTTS and llama.cpp locally without stopping short'
provenance: 'rodriveracom/zero-employee PR #53 exact head f486d6949611e23f1dee941a99559a76d4ea4e13; work-repo main base 45b4c525d741eef5cc45d07eb2798d1a2150a2b3; local hard-byte and executable evidence recorded below'
authority: 'Operator-directed implementation and continuity record. It reports what Principal built while the normal Master and Sparring workflow is paused. It does not authorize ambient capture, external effects, customer shipment, or a claim that an unperformed Operator listen has passed.'
correlation_id: corr_zeo_app_signed_voice_first_20260905
---

# ZEO App signed voice-first implementation record

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Outcome and current hold

Principal implemented the three Operator-directed work lines in one current-main
branch and preserved them remotely as work-repo PR #53:

1. macOS microphone registration and recovery;
2. the first composed, voice-first ZEO surface under the adopted visual law; and
3. a self-contained native NeuTTS-2E path using Neuphonic's llama.cpp fork and an
   ONNX NeuCodec decoder, with no Ollama or Python runtime.

The implementation is HELD at one legitimate credential boundary. The two NeuTTS
model files are gated by Hugging Face and returned HTTP 401 without an accepted
account token. Runtime binaries, model manifests, exact upstream digests, the
credential-safe fetcher, app wiring, playback and release packaging exist. An
audible end-to-end run and notarized model-bearing DMG cannot be truthfully claimed
until the Operator grants that model access. The subsequent sound and rendered-app
judgments remain Operator checkpoints.

## 1. Mic failure: direct cause and repair

### 1.1 Observed ground

On the target Mac before the repair:

```text
AVCapture discovery device count = 0
CoreAudio default input device ID = 0
AVCapture microphone authorization = notDetermined
```

The old `VoiceCapture.start()` checked `inputDevicePresent()` before calling
`AVCaptureDevice.requestAccess(for: .audio)`. On a Mac mini without an attached
input, the function returned `No microphone is connected` while TCC remained
`notDetermined`. ZEO therefore never entered the Microphone privacy list. The
instructions to enable it there were impossible to follow.

### 1.2 Implemented repair

- `VoiceCapture.start()` now resolves microphone permission before device health.
- Hardware is checked only after consent is granted.
- Denial exposes a direct `Open Settings` action for the exact microphone or speech
  recognition privacy pane.
- The temporary `com.zeo.playground.a0p` identity is retired. The signed app uses
  stable bundle identifier `org.zeroemployee.zeo`.
- The Developer ID build was directly inspected: the application resolves to Team
  ID `4CY8NU24K8`, carries hardened runtime and passes strict code-sign verification.
- Launch Services accepted the new identity and `tccutil reset Microphone
  org.zeroemployee.zeo` succeeded. This is an instrument; the next human click and
  visible permission prompt remain the perceptual verdict.

The target Mac still needs a physical input such as a USB microphone, display mic,
headset or AirPods to record. Permission registration and hardware availability are
now separate, honestly represented states.

## 2. Product identity and visual implementation

Customer-facing Mator naming is absent from active Swift sources and command tests.
The app, spoken presence and Chief of Staff are Zeo/ZEO. The robot and other cartoon
characters remain outside this product relationship.

The 1280 by 800 idle surface now has:

- a restrained `Zeo — YOUR CHIEF OF STAFF` wordmark;
- one abstract Z presence mark rather than a face, mascot or glowing orb;
- one dominant `Speak to Zeo` gesture with a Space shortcut;
- recording import as a quiet secondary path;
- the same recording import as an immediate recovery when microphone capture fails;
- a warm porcelain canvas with restrained atmospheric depth;
- Liquid Glass confined to transient presence and action surfaces;
- opaque paper for the Windsor quote and judgment content;
- a purpose-built application icon in the same visual family; and
- explicit local-privacy, model-readiness and microphone state in the footer.

The app does not claim that the organization has been checked. The prior unsupported
`Nothing needs you` idle assertion was changed to `What can I take care of?` The
fixture banner remains visible because the Windsor quote is synthetic and no
retrieval layer exists.

An off-screen evidence renderer now emits the exact 1280 by 800 idle composition at
2x. macOS 26 Liquid Glass cannot be encoded by SwiftUI `ImageRenderer`; the renderer
explicitly selects the app's macOS 14–15 material fallback instead of accepting the
framework's unavailable-content glyph as product evidence. The running macOS 26 app
still receives real Liquid Glass.

## 3. Native NeuTTS and llama.cpp path

### 3.1 Pinned inputs

| Component | Exact source | Measured artifact |
|---|---|---:|
| Neuphonic llama.cpp fork | `ff569ec0ef4677bf58ddc770c4e57d0cc1debc6e` | arm64 `llama-cli`, about 10 MB |
| ONNX Runtime | `1.24.1` | arm64 dylib, about 34 MB |
| NeuTTS-2E Q4 | HF rev `021bd72d8eeff6f548e5c9209d03db6b6dff4939` | 300,693,920 bytes |
| NeuCodec int8 decoder | HF rev `d4b449d34211ffe3b5efc57fa464b37393f8ce7f` | 312,292,102 bytes |
| Sophie reference | NeuTTS commit `ac69851f28fc63a487917e7c2e27f0d75c759cba` | 175 fixed speech codes plus reference text |

The model LFS SHA-256 values were read from Hugging Face's immutable revision
metadata and are pinned in `LocalVoice/model-pack.manifest` and in the runtime:

```text
NeuTTS Q4  ccc2a33941aa3787d232c608e9a60f6cd74a2d2af0e1e35afce0aedccef38b1d
NeuCodec   3ddd9e56396e6029e0e948ac0255c89c803f981f23dcf4c154f50820bd74a6b3
```

No placeholder digest survives. The app checks both byte size and SHA-256 before
each synthesis and refuses an incomplete or altered pack.

### 3.2 Executable data flow

```text
VoiceReply.speak(text)
→ construct the NeuTTS-2E BPE prompt with Sophie's fixed reference codes
→ signed bundled llama-cli loads the local Q4 GGUF through Metal/Accelerate and
  emits its special speech tokens explicitly
→ parse only <|speech_N|> tokens from actual model output
→ signed bundled ZEOAudioDecoder sends int32 [1, 1, frames] to local ONNX Runtime
→ NeuCodec float output becomes mono PCM16 WAV at 24 kHz
→ AVAudioEngine schedules and plays the result
→ cancel terminates an active helper, stops the player node and removes temp audio
```

There is no Apple system-voice fallback. If the pack is absent or invalid, ZEO says
so in the interface rather than speaking as Daniel while claiming a female authored
voice. There is no remote API, `URLSession`, Ollama process, Python interpreter,
PyAudio, PortAudio, Hugging Face login or mutable model URL in the runtime path.

The locally compiled `llama-cli`, `ZEOAudioDecoder`, and ONNX Runtime dylib are arm64.
The llama binary was rebuilt with OpenSSL disabled after an adversarial linkage check
found Homebrew OpenSSL paths in the first build. The corrected executable links only
Apple system frameworks and libraries. Both helpers and the decoder dylib pass strict
Developer ID signing independently. Their pinned license and notice files are copied
into the application bundle.

A second executable audit found that `llama-cli` hides special tokens by default.
Because NeuTTS audio is represented by `<|speech_N|>` special tokens, an invocation
without `--special` could report successful inference while giving the parser no audio
codes. The production invocation now carries `--special`, and the architecture gate
refuses its removal.

### 3.3 Distribution boundary

`prepare-local-voice.sh` obtains a developer token from environment or the login
Keychain, feeds the authorization header over stdin so it is absent from the process
list, fetches immutable model revisions and refuses any size or digest mismatch.
The token is never copied into the app.

`package-release.sh` now refuses to package without the complete model pack, builds
the native dependencies, signs nested code before the enclosing app, notarizes and
staples both app and DMG, then asks Gatekeeper to assess the mounted result. The
target artifact is ZEO 0.2.0 build 1. NeuTTS, NeuCodec, llama.cpp and ONNX Runtime
license material travels inside the bundle.

## 4. Verification performed

At work-repo head `f486d6949611e23f1dee941a99559a76d4ea4e13`:

- `make verify-app`: GREEN; 14 voice-command cases pass and the app compiles with
  warnings treated as errors;
- `make app-local-voice-test`: GREEN for native engine, linkage, missing-input
  refusal and bundled speaker digests; reports the gated model pack absent;
- the model-present branch now compiles a dedicated smoke executable around the
  production `LocalVoiceRuntime`, requires a generated WAV, and inspects it with
  `afinfo`; it has not run because the gated pack is absent;
- C++ decoder source: `clang++ -Wall -Wextra -Werror -fsyntax-only` GREEN;
- all shell entry points: `bash -n` GREEN;
- work-repo pre-push gate: 1,083 passed, one structurally unrelated test skipped;
- native dependency check: zero `/opt/homebrew` or `/usr/local` runtime links after
  the OpenSSL rebuild;
- two off-screen 2x render artifacts generated; idle rendering was inspected, while
  ScrollView limitations make the quote-state off-screen capture an insufficient
  substitute for the running-app render;
- PR #53 head is remotely preserved and CI was started.

## 5. What successors must not overclaim

- The microphone repair is mechanically grounded, but the Operator has not yet
  accepted the new permission dialog in the rebuilt application.
- Sophie is an audition candidate. A name is not proof of gender presentation,
  warmth, authority, intelligibility or uniqueness. The Operator listen decides.
- The implementation is non-streaming at the audible boundary: generation completes
  before NeuCodec playback begins. It is a functional local proof, not yet the final
  conversational latency bar.
- The Windsor quote is a hard-coded synthetic fixture. Voice controls presentation;
  it does not retrieve a real quote.
- No ambient or meeting capture authority is introduced. Only explicit push-to-talk
  and user-selected recordings remain in scope.
- The NeuTTS license applies to model use and outputs and carries a commercial
  revenue threshold. Friendship with Neuphonic is not the written production and
  redistribution agreement. External/customer release remains held for that
  agreement even after the technical DMG exists.

## 6. Exact resume path

1. Operator accepts the two gated Hugging Face repositories and stores a read token
   as the `ZEO_HF_TOKEN` login-Keychain item.
2. Run `make app-local-voice-models`; require both exact hashes above.
3. Run `make app-local-voice-test` and `make verify-app` with the complete pack.
4. Exercise all eight lines in the adopted voice audition corpus, including cancel,
   and record cold start, time to first audio, real-time factor and peak memory.
5. Correct any executable defect found by that run; do not tune taste from a model
   card or speaker name.
6. Package a new, never-reused playtest tag; require Developer ID, notarization,
   staple, mounted-app strict verification and Gatekeeper acceptance.
7. Operator judges: permission recovery, idle and quote renders, Sophie voice,
   intelligibility, interruption and whether the whole loop feels like one Chief of
   Staff rather than a set of screens.
8. Append a new brief revision with those results. Do not edit this remotely consumed
   record in place.
