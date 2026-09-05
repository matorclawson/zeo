---
brief: zeo-app-local-inference-and-neutts-architecture
rev: 1
project: zero-employee
genre: brief
created: '2026-09-03'
updated: '2026-09-03'
status: ACTIVE
prepared_by: 'Codex from Operator direction and hard-byte recon'
requested_by: 'Operator direction 2026-09-03: adopt embedded llama.cpp and evaluate Neuphonic local TTS as the ZEO voice path'
provenance: 'rodriveracom/zero-employee PR #45 head d306efa1edd7050847ceb684ea9d8ef6d2247314; org identity and visual-quality recon at commit 353c701b8044b09d7bcc263779d261d7b208c22f; Neuphonic primary sources linked below'
authority: 'Operator-directed product architecture brief. It binds the intended local inference and voice evaluation direction, but authorizes no dependency installation, model redistribution, app mutation, release, ambient capture, or external effect. Those require separately reviewed implementation and release packets.'
correlation_id: corr_zeo_app_local_inference_neutts
---

# ZEO App local inference and NeuTTS architecture brief

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `ACTIVE`

## 0. Outcome

ZEO should replace its provisional Apple system voice with a locally generated,
authored female voice and should embed `llama.cpp` as a shared inference substrate.
This is not a one-off text-to-speech integration. The same local engine should be
capable of serving speech-token generation and future small reasoning, extraction,
classification, and offline fallback models without requiring Ollama or another
user-managed daemon.

The adopted product shape is:

```text
ZEO.app
├── SwiftUI voice-first experience
├── signed local inference helper
│   ├── llama.cpp
│   │   ├── NeuTTS speech-token model
│   │   └── future approved local GGUF models
│   ├── ONNX NeuCodec decoder
│   └── AVAudioEngine playback
└── model-pack manager
    ├── signed manifest and digest verification
    ├── compatibility and version policy
    ├── install, update, remove, and rollback
    └── local-only model storage
```

The customer downloads one ZEO application. Lucy and David do not install Ollama,
manage model servers, select providers, or understand GGUF, ONNX, codecs, or model
paths. Local inference is an implementation detail of a trustworthy Chief of Staff.

## 1. Ground

### 1.1 Current shipped-path implementation

The exact reviewed voice slice at `d306efa1edd7050847ceb684ea9d8ef6d2247314`
uses `AVSpeechSynthesizer`. `VoiceReply.swift` constructs an utterance, sets rate
`0.5` and pitch `0.96`, then asks only for
`AVSpeechSynthesisVoice(language: "en-GB")`.

On the target Mac, that request resolves to Daniel, a male system voice. No stable
voice identifier is selected, and the app therefore has neither the required female
voice nor an authored ZEO voice identity. Apple speech remains useful as a development
instrument, but it is not the production voice contract.

PR #45 is closed and merged into its stacked base at merge commit
`1b2a17b813d74a6b538724c2bb5c409eaab3ef33`. It is not on work-repo `main`, whose
head was independently observed as `c0732cea5ade754fe7abc07e604cedd185503c1d`
at filing time. This brief does not mistake a successful stacked merge for trunk
delivery and does not move either ref.

### 1.2 NeuTTS facts

NeuTTS-2E is an early-alpha, English-only, local text-to-speech model with four
fixed public speakers: `emily`, `paul`, `sophie`, and `steven`. It supports six
named emotions plus neutral, uses a NeuCodec audio decoder, emits watermarked audio
by default, and publishes CPU-first GGUF variants intended to run at real time or
better on laptop-class hardware.

Primary sources:

- [NeuTTS-2E model card](https://huggingface.co/neuphonic/neutts-2e)
- [NeuTTS-2E Q4 GGUF model card](https://huggingface.co/neuphonic/neutts-2e-q4-gguf)
- [Neuphonic NeuTTS repository](https://github.com/neuphonic/neutts)
- [NeuCodec int8 ONNX decoder](https://huggingface.co/neuphonic/neucodec-onnx-decoder-int8)
- [NeuTTS Open License v1.0](https://github.com/neuphonic/neutts/blob/main/LICENSE)

The Q4 backbone is approximately 301 MB. The int8 ONNX decoder is approximately
312 MB. The minimum model payload is therefore about 613 MB before the inference
runtime, tokenizer, manifests, symbols, and app code. “Small” is relative to model
inference; it does not mean a small application download.

The official integration path is Python-first and names `llama-cpp-python`,
ONNX Runtime, and PyAudio/PortAudio for its streaming example. It documents Apple
Silicon acceleration through Accelerate, but it does not provide a complete native
Swift application integration. That gap is implementation work, not evidence that
the model cannot run locally.

### 1.3 What is not established

- The model cards name Emily and Sophie but do not provide a contractual gender
  label. Operator listening, not name inference, decides whether either is an
  acceptable female-presenting candidate.
- Neither fixed speaker is exclusive. Public model size does not imply that nobody
  has heard or used the voice.
- Naturalness, authority, pronunciation, latency, interruption quality, peak memory,
  and sustained thermal behavior on the target Mac remain unmeasured.
- A friendship with the Neuphonic team makes a bespoke agreement plausible; it is
  not itself redistribution permission or a voice-rights grant.
- The current public license allows limited commercial use below its stated revenue
  threshold and imposes redistribution duties. ZEO requires a written agreement
  suitable for its intended distribution and growth before production shipment.

## 2. Product and identity contract

ZEO is the application, Zero Employee Organizations, and the user's Chief of Staff.
The local inference engine is not another persona and does not introduce another
customer-facing name.

The voice target remains:

- female-presenting, adult, warm, composed, and commercially competent;
- concise and interruptible;
- clear around money, dates, commitments, uncertainty, and consequences;
- synthetic and truthfully represented as such;
- distinct from a cartoon, virtual secretary, romantic companion, or named performer.

NeuTTS-2E's `emily` and `sophie` are audition voices for the POC, not automatically
ZEO's permanent identity. Start with `neutral`. Emotion switching must not turn
ordinary operational speech into theatrical performance or infer a user's emotional
state without an explicit future contract.

The permanent signature voice should be one of:

1. a Neuphonic speaker made exclusive to ZEO under a written agreement; or
2. a commissioned performance with explicit synthetic-generation, adaptation,
   distribution, territory, duration, revocation, and successor-model rights.

No implementation may clone a friend, employee, public figure, actor, customer, or
unlicensed reference voice to make the POC feel unique.

## 3. Architecture contract

### 3.1 Embedded engine, not Ollama

The product embeds `llama.cpp` behind an internal inference interface. Ollama may
remain a developer experiment adapter, but it is not a runtime dependency, onboarding
step, background service, or customer support assumption.

The application must not expose model-server vocabulary to ordinary users. A model
failure is expressed as an honest capability state, not as instructions to run a
terminal command or repair a daemon.

### 3.2 Signed local helper

The preferred macOS shape is a signed XPC helper or equivalently isolated local
service contained within the notarized application distribution. Isolation must:

- keep inference crashes and model memory pressure away from the SwiftUI process;
- keep text, speech tokens, and generated audio on-device;
- accept only local authenticated requests from ZEO;
- expose cancellation and bounded queues;
- release model sessions and memory deterministically;
- survive app updates without orphaned processes;
- participate in signing, hardened-runtime, notarization, and uninstall verification.

“Frontend-only” means no remote service is required for the demonstrated loop. It
does not require that all inference execute on SwiftUI's main process.

### 3.3 Separate workloads on one substrate

TTS and reasoning models may share the `llama.cpp` library and model-pack machinery,
but they do not share mutable sessions, context windows, priority queues, or memory
budgets. Voice playback has latency priority. Background reasoning may not make ZEO
miss an interruption, strand the microphone, or begin speaking stale text.

The first implementation interface should distinguish at least:

```text
synthesize(text, voice, style, request_id) -> audio stream
cancel(request_id)
load(model_pack_id)
unload(model_pack_id)
health() -> exact loaded versions and capability state
```

This is a behavioral contract, not prescribed public API syntax.

### 3.4 Model packs

The signed application ships the inference runtime. A controlled playtest may bundle
one model pack. Production should support first-run or on-demand installation so a
routine app update does not repeatedly redistribute hundreds of megabytes.

Every model pack must bind:

- model and codec identifiers, immutable source revisions, and exact digests;
- byte size before download and required free space;
- compatible app/runtime versions and target architectures;
- license and attribution material;
- voice-rights provenance and approved use;
- watermark configuration and a probe that proves it remains active;
- rollback target and deletion behavior.

Downloads use ZEO-controlled signed manifests. A Hugging Face token, license-acceptance
screen, mutable `latest` ref, or unauthenticated model URL is not a customer runtime
contract. The app verifies bytes before activation and retains the previous known-good
pack until the new pack passes a local health check.

## 4. NeuTTS POC packet

### 4.1 Bounded scope

Evaluate, without yet shipping to customers:

- NeuTTS-2E Q4 GGUF backbone;
- int8 ONNX NeuCodec decoder;
- the `emily` and `sophie` fixed speakers;
- neutral delivery only;
- `llama.cpp` using the appropriate Apple Silicon acceleration path;
- AVAudioEngine playback and immediate cancellation;
- one signed local helper boundary.

Do not add model selection UI, voice cloning, ambient capture, cloud fallback, an
Ollama dependency, or a general local-model marketplace to this packet.

### 4.2 Standard audition corpus

Both candidate voices synthesize identical text with recorded seed and configuration:

1. “I found today's Windsor quote.”
2. “The margin is eighteen percent, below your usual floor of twenty-five percent.”
3. “Nothing has been sent.”
4. “The quote totals twelve thousand four hundred and eighty pounds, including VAT.”
5. “Delivery is scheduled for Thursday, the seventeenth of September.”
6. “I couldn't access the microphone. You can try again.”
7. One interruption while ZEO is mid-sentence.
8. One corrected answer that cancels stale audio before replacement speech begins.

The corpus uses synthetic organizations and people only. No private customer or
family-business text enters the model evaluation.

### 4.3 Mechanical acceptance

- cold-start time, time to first playable audio, real-time factor, peak resident
  memory, CPU, package bytes, and ten-minute thermal behavior are recorded on the
  target Mac;
- streaming begins before full synthesis completes;
- cancellation stops audible output promptly and prevents queued stale chunks;
- concurrent background local inference cannot starve the voice path;
- dates, currency, percentages, company names, and consequence language remain
  intelligible;
- the same seed and configuration reproduce the same output where the upstream
  implementation promises reproducibility;
- generated audio remains watermarked under the packaged dependency path;
- the helper and embedded libraries pass strict code-sign verification inside the
  mounted downloadable artifact;
- the app launches and the voice loop works without Python, Homebrew, PortAudio,
  Ollama, a Hugging Face login, or a network connection on the test Mac;
- a missing, corrupt, incompatible, or removed model pack produces one honest repair
  state and never silently falls back to Daniel while claiming to be the approved
  ZEO voice.

### 4.4 Perceptual acceptance

Only the Operator and representative users can decide the listen. For each candidate:

1. Does the voice read as female, adult, warm, and capable?
2. Does it sound trustworthy when speaking about money and consequences?
3. Is it natural at the short response lengths of a voice-first Chief of Staff?
4. Can the listener interrupt without feeling that the product is fighting them?
5. Does either voice resemble a recognizable performer or familiar system assistant?
6. Does repeated listening become tiring, theatrical, patronizing, or uncanny?
7. Does voice timing support the ephemeral visual choreography rather than compete
   with the quote or decision artifact?

The output is a recorded preference or rejection with the exact configuration and
audio artifacts. A green benchmark cannot substitute for this listen.

## 5. Neuphonic agreement docket

Before any public or customer distribution, obtain written answers covering:

1. commercial rights beyond the public-license revenue threshold;
2. redistribution of backbone, decoder, speaker references, tokenizer, and required
   runtime assets through ZEO-controlled model packs;
3. rights and restrictions attached to Emily and Sophie;
4. whether Neuphonic can provide an exclusive or commissioned ZEO voice;
5. permitted quantization, conversion, native integration, and model modification;
6. attribution, NOTICE, watermark, telemetry, revocation, and update obligations;
7. security-fix and compatibility expectations for an early-alpha dependency; and
8. whether Neuphonic can support or review a native C++ `llama.cpp` plus ONNX decoder
   path that avoids the Python/PyAudio reference stack.

The friendly relationship should be used to obtain a better product and cleaner
contract, not to replace the contract.

## 6. Relationship to visual-quality and privacy law

This brief preserves the existing direction:

- conversation is the default surface;
- visual UI materializes only for understanding, evidence, artifacts, or authority;
- Liquid Glass belongs to ZEO's transient presence and controls, not money, long-form
  text, consequence, or the quote artifact;
- the quote remains the focal object and ZEO recedes after speaking;
- Things 3 remains the craft benchmark, not the product structure;
- Mator remains a cartoon-universe character and is not the app's Chief of Staff;
- explicit push-to-talk and imported recordings remain the only capture modes in the
  current slice;
- ambient or meeting listening still requires its own charter and privacy gates.

The local inference helper receives no new capture authority. TTS receives only the
text ZEO has already decided to speak. Embedding a model does not authorize recording,
retention, voice cloning, background listening, external sending, or autonomous action.

This brief supersedes only the Apple-installed-voice implementation recommendation in
the identity recon preserved at org commit
`353c701b8044b09d7bcc263779d261d7b208c22f`. Apple speech becomes a labeled development
or accessibility fallback. All identity, visual-quality, ephemeral-surface, artifact,
authority, and privacy holdings from that recon remain in force.

## 7. Sequence

1. Secure the Neuphonic evaluation and intended-distribution terms.
2. Charter the dependency and native-integration spike; new packages do not enter the
   app merely because this architecture is adopted.
3. Build the standalone local helper and measure both candidate voices.
4. Obtain the Operator listen and select, reject, or request a bespoke voice.
5. Connect the selected engine behind the existing `VoiceReply` boundary without
   weakening the real microphone, denial, retry, and negation behavior.
6. Build and verify a signed/notarized downloadable artifact on a clean Mac.
7. Only after voice and visual playtests pass may the model pack become a default.

## 8. Governing test

> ZEO speaks in an approved, locally generated female voice from a downloadable Mac
> app that needs no cloud service, Ollama, Python installation, terminal work, or
> model expertise; the user can interrupt it, the application remains truthful when
> the model is unavailable, and the same embedded inference substrate can safely host
> future approved local models without turning the product into a model manager.
