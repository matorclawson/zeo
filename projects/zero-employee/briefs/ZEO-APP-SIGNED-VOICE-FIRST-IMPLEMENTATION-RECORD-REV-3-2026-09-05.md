---
brief: zeo-app-signed-voice-first-implementation-record
rev: 3
project: zero-employee
genre: brief
created: '2026-09-05'
updated: '2026-09-05'
status: HELD
prepared_by: 'Principal zero-employee acting directly while Master and Sparring workflows are paused'
requested_by: 'Operator direction 2026-09-05: complete microphone repair, polished voice-first UI, local NeuTTS and llama.cpp, and a downloadable signed application'
provenance: 'rodriveracom/zero-employee PR #54 merged as a4870e3d83bd4f73001b04df1eeef0ff2abb01db; release zeo-app-v0.2.0-playtest.1; download-back verification recorded below'
authority: 'Operator-directed implementation and continuity record. It records executable evidence and remaining perceptual gates. It grants no ambient capture or external-effect authority.'
correlation_id: corr_zeo_app_signed_voice_first_20260905
supersedes: ZEO-APP-SIGNED-VOICE-FIRST-IMPLEMENTATION-RECORD-REV-2-2026-09-05.md
---

# ZEO App signed voice-first implementation record, Rev 3

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Delta from Rev 2

Rev 2 preserved the executable repair and notarized local artifact while integration
and publication remained open. Rev 3 closes both mechanical gates: exact-head PR #54
is on protected main and the published GitHub asset passed download-back verification.
The chain remains HELD only for the Operator's eyes and ears and for Neuphonic's
customer-distribution license decision.

## 1. Protected-main integration

Work PR #54 was approved by `rodriveracom` at exact head
`739854e2bb62f57a04da1b1c0c2388ab3a44994f` after five hosted checks passed. GitHub
merged it as `a4870e3d83bd4f73001b04df1eeef0ff2abb01db` on 2026-09-05. The packaged head is
therefore an ancestor of protected main; it is not an intermediate-only implementation.

## 2. Downloadable application

Release:
`https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.2.0-playtest.1`

The pre-release contains the signed and stapled DMG, `SHA256SUMS.txt`, and
`PROVENANCE.md`. It is explicitly described as a private playtest with a synthetic
Windsor quote fixture and no ambient capture, network inference, external effect,
Ollama, Python runtime, system-voice fallback or persisted capture audio.

## 3. Independent transport verification

The DMG was downloaded afresh through GitHub Releases into an ignored build directory;
the local packaging copy was not used for this check. The downloaded bytes produced:

```text
DMG SHA-256: f74874a7072a528a4583d2f1b81081385b9165526650c82c6fa14d09dfd6fc8f
mounted binary SHA-256: d5677224816d7632d157c1adcacd44bbb760368a2ea2855646a1961afd504c54
codesign --verify --deep --strict: PASS
DMG Gatekeeper assessment: accepted, source Notarized Developer ID
mounted app Gatekeeper assessment: accepted, source Notarized Developer ID
```

The mounted `llama-completion`, native `ZEOAudioDecoder`, ONNX Runtime dylib and
enclosing application all passed strict nested-code verification. This proves the
published bytes are the packaged bytes and that Apple accepts their signing chain. It
does not grade microphone hardware, visual craft, speech naturalness or task utility.

## 4. Product and execution state

The application now contains:

- stable `org.zeroemployee.zeo` privacy identity and explicit microphone and speech
  usage descriptions;
- permission-first capture with direct recovery links and imported-recording fallback;
- Zeo customer vocabulary, with Mator retained only as a separate universe character;
- a composed voice-first surface, constrained glass for transient presence, opaque
  porcelain for judgment and a paper-like Windsor quote artifact;
- pinned, embedded `llama-completion`, NeuTTS-2E Q4, NeuCodec ONNX int8 and native
  decoder, with exact model size and digest activation gates;
- a bounded, cancellable, non-interactive synthesis process with no user-speech preview
  retained in diagnostics; and
- a real production-runtime smoke proving local text to speech tokens to 24 kHz mono
  PCM WAV in 3.77 seconds for the Windsor sentence, at about 9.5 MB peak process
  footprint during the measured run.

The authored voice in this candidate is Neuphonic's `sophie` reference. “Female, warm,
adult and commercially trustworthy” remains an auditory target, not a mechanically
proven claim.

## 5. Remaining human gates

1. The Operator downloads and opens the release, then confirms the new consent flow
   appears under macOS Privacy and Security when used with a connected microphone.
2. The Operator judges the 1280 by 800 composition and whether Zeo remains subordinate
   to the decision and artifact.
3. The Operator listens to the bundled Sophie response and decides whether it meets the
   authored voice direction. A parseable WAV is not a voice-quality verdict.
4. Before customer or public distribution, settle Neuphonic model, voice, output,
   watermark and redistribution terms in writing. Friendship and private-playtest
   access do not substitute for that agreement.

No seat may close these perceptual or license gates by inference. Until they close,
the latest durable state is `HELD`, not `SHIPPED`.
