---
brief: zeo-app-signed-voice-first-implementation-record
rev: 2
project: zero-employee
genre: brief
created: '2026-09-05'
updated: '2026-09-05'
status: HELD
prepared_by: 'Principal zero-employee acting directly while Master and Sparring workflows are paused'
requested_by: 'Operator direction 2026-09-05: complete microphone repair, polished voice-first UI, local NeuTTS and llama.cpp, and a downloadable signed application'
provenance: 'rodriveracom/zero-employee PR #53 merged as 3195bd57405ad1d21715c43d614e701f86578e87; executable repair PR #54 head 739854e2bb62f57a04da1b1c0c2388ab3a44994f; Apple submissions and artifact digests below'
authority: 'Operator-directed implementation and continuity record. It records executable evidence and remaining perceptual gates. It grants no ambient capture or external-effect authority.'
correlation_id: corr_zeo_app_signed_voice_first_20260905
supersedes: ZEO-APP-SIGNED-VOICE-FIRST-IMPLEMENTATION-RECORD-2026-09-05.md
---

# ZEO App signed voice-first implementation record, Rev 2

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Delta from Rev 1

Rev 1 stopped honestly at the gated-model credential boundary. The Operator supplied
and stored a Hugging Face read token without exposing it, then accepted both gated
Neuphonic repositories. Rev 2 records the model-backed execution, the defects it
found, the repairs, and the signed/notarized artifact. It remains HELD only for PR
#54 integration, GitHub release publication, and the Operator's listen/render check.

## 1. Model pack admitted

Both immutable assets downloaded and passed exact byte-count and SHA-256 checks:

| Asset | Bytes | SHA-256 |
|---|---:|---|
| NeuTTS-2E Q4 GGUF | 300,693,920 | `ccc2a33941aa3787d232c608e9a60f6cd74a2d2af0e1e35afce0aedccef38b1d` |
| NeuCodec ONNX int8 | 312,292,102 | `3ddd9e56396e6029e0e948ac0255c89c803f981f23dcf4c154f50820bd74a6b3` |

The token remains only in the login Keychain item `ZEO_HF_TOKEN`. It is not in the
application, a process argument, a committed file, or release metadata.

## 2. Executable descent and paid failures

The first model-backed run falsified the static-green implementation twice.

### 2.1 Interactive executable caused unbounded output

`llama-cli` entered its terminal command loop despite an explicit prompt. The Swift
parent buffered that output with `readDataToEndOfFile()`: resident memory reached
4,922,130,432 bytes. Replacing the pipe with a file exposed the deeper ground: the
child produced a 6.5 GB diagnostic file in 123 seconds. That temporary file was
explicitly removed after measurement.

Repair:

- use the same pinned llama.cpp source's non-interactive `llama-completion` target;
- monitor process output while it runs and terminate it at 16 MB;
- retain no diagnostic preview that could echo user speech;
- bound generated speech tokens to response length rather than granting every short
  UI response the full 30-second context budget; and
- terminate the current native process immediately on cancellation.

### 2.2 Special-token and logging flags

NeuTTS audio is emitted as `<|speech_N|>` special tokens. llama.cpp hides them unless
`--special` is supplied; the architecture gate now refuses removal of that flag.
Conversely, `llama-completion --log-disable` suppressed the completion itself. It was
removed after an empty-output falsifier. The final non-interactive invocation produces
parseable speech codes without a terminal flood.

### 2.3 Integrity scan retained model-sized buffers

The two SHA-256 scans initially left roughly the combined 613 MB model payload in the
Swift process footprint. Each chunk is now read and hashed inside its own autorelease
pool. The measured peak memory footprint fell from about 619 MB to about 9.5 MB.
Mapped/shared resident accounting remains near the model size and is not the process
pressure measure.

## 3. Real local output

The production `LocalVoiceRuntime`, not a duplicate test implementation, generated:

```text
input: The Windsor quote is ready for your review.
container: WAVE
format: mono PCM Int16
sample rate: 24,000 Hz
duration: 3.40 seconds
audio bytes: 163,200
end-to-end smoke wall time: 3.77 seconds
peak memory footprint: 9,454,048 bytes
```

The measurement includes two full model-integrity scans, native-process startup,
llama.cpp inference, ONNX decode and WAV creation. A prior run completed in 1.98
seconds; stochastic generation means one take is not a latency distribution.

The smoke gate compiles around the production runtime, points it at the finished app
bundle, requires a non-empty WAV, and asks `afinfo` to parse the result. The app has no
Apple system-voice fallback, Ollama, Python, PortAudio, Homebrew runtime linkage,
network request, or persisted capture audio.

The authored voice bundled in this candidate is Neuphonic's `sophie` reference. That
is an audition choice, not a completed perceptual claim: the Operator's listen remains
the authority on whether it is recognizably female, warm and commercially trustworthy.

## 4. Verification state

At repair head `739854e2bb62f57a04da1b1c0c2388ab3a44994f`:

- complete model SHA-256 and size verification: GREEN;
- real llama.cpp to NeuCodec to WAV smoke: GREEN;
- `make app-local-voice-test`: GREEN;
- `make verify-app`: GREEN;
- work-repo pre-push gate: 1,083 passed, one unrelated structural skip;
- PR #54 hosted checks: five required checks GREEN, deep-governance deliberately
  skipped;
- worktree: clean after commit and rebase onto merged main.

## 5. Signed candidate

Candidate tag name: `zeo-app-v0.2.0-playtest.1`.

```text
DMG bytes: approximately 496 MB
application binary SHA-256: d5677224816d7632d157c1adcacd44bbb760368a2ea2855646a1961afd504c54
DMG SHA-256: f74874a7072a528a4583d2f1b81081385b9165526650c82c6fa14d09dfd6fc8f
app notarization submission: 1799190f-fbb7-455f-9b13-eecb718a0aee — Accepted
DMG notarization submission: 5a044db4-ac21-493e-b8e6-e6f8be8bb4c5 — Accepted
```

The application and DMG are Developer ID signed, hardened-runtime enabled, Apple
notarized and stapled. The mounted application, `llama-completion`,
`ZEOAudioDecoder`, and ONNX Runtime dylib pass strict signature verification.
Gatekeeper reports `accepted` with source `Notarized Developer ID` for both the DMG
and mounted app.

## 6. Product state preserved

The microphone permission repair, stable `org.zeroemployee.zeo` identity, direct
settings recovery, imported-recording path, composed voice-first surface, constrained
Liquid Glass, opaque judgment plane, real-paper quote treatment, Zeo identity, and
absence of customer-facing Mator naming remain as recorded in Rev 1.

The target Mac has no physical microphone. After consent, live capture therefore
correctly transitions to `No microphone is connected`; an external microphone,
display microphone, headset or AirPods is required for the final spoken-command test.
Imported recordings remain usable without live capture hardware.

## 7. Remaining bars

1. Integrate exact-head PR #54; its approval does not travel from prior heads.
2. Publish the notarized candidate and verify the downloaded bytes against the local
   DMG digest.
3. Operator listens to the bundled Sophie take and decides whether it reads as female,
   adult, warm, capable, commercially trustworthy and not recognizably synthetic.
4. Operator opens the downloaded build, grants microphone and speech permission, and
   judges the live 1280 by 800 composition. No instrument substitutes for those ears
   and eyes.
5. Before customer or public distribution, settle Neuphonic voice, model, output,
   watermark and redistribution terms in writing. A private playtest is not that
   agreement.

No ambient or meeting capture authority is introduced. The Windsor quote remains a
clearly labelled synthetic fixture rather than a retrieval claim.
