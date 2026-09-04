---
genre: operator-feedback-recon
project: zero-employee
scope: "zeo-app:vq1.3; microphone:TCC-and-hardened-runtime; experience:voice-first; inference:neutts-and-llama-cpp"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Records the Operator's 2026-09-04 perceptual verdict and a hard-byte diagnosis. It authorizes review and sequencing; code integration, release publication, model licensing, capture expansion, and external effects retain their existing gates."
correlation_id: corr_zeo_app_vq13_microphone_repair
org_provider_main: 82e3768f3d8d0e17768aa91bd6d522e900dd600d
work_provider_main: df65d83fce9963d8e9d32fb9e6f77a3a569ef74e
work_candidate: a9f30c144f1f4f552caec6aa0a4b767129f2dfca
related_prs: [50]
supersedes: "none; records a new Operator render-and-use finding after vq1.3"
---

# Operator brief — repair voice capture first, then finish the Zeo experience

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The first notarized release closed the distribution failure but exposed a new runtime
failure: ZEO opens normally, yet it cannot become a functioning voice-native app because
its hardened executable was not entitled to access audio input.

The immediate sequence is binding as product priority:

1. land and independently review the microphone-entitlement repair;
2. publish a newly notarized build and have the Operator prove the permission prompt,
   Privacy & Security entry, live energy, transcription, and quote command with ears and
   eyes;
3. upgrade the single end-to-end moment to the adopted ephemeral, voice-first visual bar;
4. replace the placeholder system voice with a real local NeuTTS voice through an embedded
   llama.cpp substrate, without Ollama; and
5. add explicit recording import only after live microphone capture works end to end.

Design polish and local inference do not excuse a broken microphone. Conversely, the
microphone repair does not make the current app desirable or complete.

## 1. Operator verdict

The Operator tested the published `zeo-app-v0.1.0-vq1.3` release and reported:

- the app opens through a normal launch;
- macOS no longer presents malware or damaged-application warnings;
- the app reports that the microphone is unavailable;
- following its recovery instructions does not reveal ZEO under System Settings › Privacy
  & Security › Microphone;
- therefore the voice loop and the rest of the experience cannot be exercised; and
- the next focus is functional voice capture, visual quality, NeuTTS, and llama.cpp.

The signing and notarization checkpoint is therefore closed. The voice-use checkpoint is
failed, not pending.

## 2. Hard-byte diagnosis

At reviewed release source `f8f5dc8b0d1fe79e5124c0f8aa50b729007e7e8d`:

- `build-playground.sh` adds `NSMicrophoneUsageDescription` and
  `NSSpeechRecognitionUsageDescription` to the app's `Info.plist`;
- `VoiceCapture.swift` calls `AVCaptureDevice.requestAccess(for: .audio)` and separately
  requests `SFSpeechRecognizer` authorization;
- the Developer ID release enables Hardened Runtime; and
- `codesign -d --entitlements :- ZEO.app` returns no entitlement payload.

Apple's hardened-runtime contract requires
`com.apple.security.device.audio-input = true` for recording with the built-in microphone
or Core Audio. A usage string describes the prompt; it does not grant hardened-runtime
resource access. The shipped app therefore had the request code and explanatory copy but
lacked the executable capability needed to reach the normal permission path.

Primary sources:

- <https://developer.apple.com/documentation/BundleResources/Entitlements/com.apple.security.device.audio-input>
- <https://developer.apple.com/documentation/xcode/configuring-the-hardened-runtime>

## 3. Repair already prepared

Work commit `a9f30c144f1f4f552caec6aa0a4b767129f2dfca`, exposed as work PR #50,
does exactly four things:

1. adds one entitlement file containing only `com.apple.security.device.audio-input=true`;
2. embeds it in both ad-hoc development and Developer ID release signatures;
3. makes both build and release packaging refuse an app whose resulting signature lacks
   that entitlement; and
4. adds a regression check to the app gate.

Verification at that commit:

- `make verify-app` — green, including 14 voice-command cases;
- `make verify` — green, 1,078 Python tests passed, one structurally documented skip, all
  Go packages green;
- a fresh Developer ID build exposes the audio-input entitlement as `true`; and
- `codesign --verify --deep --strict` succeeds.

These checks prove packaging and signature state. They do not prove TCC behavior, a visible
System Settings row, captured audio, transcription, or comprehension. Those remain an
Operator ears-and-eyes gate on a newly notarized download.

## 4. Acceptance for the next downloadable build

The next release is not accepted until all of these hold on the downloaded GitHub asset:

1. ordinary double-click launch produces no Gatekeeper warning;
2. the first explicit microphone invocation produces the native macOS permission prompt;
3. after granting access, ZEO is visible and enabled under Privacy & Security › Microphone;
4. the listening surface reacts only to measured microphone input;
5. speaking “Zeo, show me the quote of the day” yields a real transcript and materializes
   the Windsor quote surface;
6. denying access produces an honest retry path rather than instructions toward a missing
   settings row; and
7. the app remains silent when capture has not been explicitly opened.

If the host retains a stale denial from an earlier build, the diagnostic reset is
`tccutil reset Microphone com.zeo.playground.a0p`; this is a test-environment reset, not a
customer onboarding step and not an acceptable product dependency.

## 5. Visual experience after capture works

The adopted direction remains voice-first ephemeral software, not a collection of screens:

- the product, app, and spoken chief-of-staff presence are all **ZEO/Zeo**;
- Mator, Prof Rod, and Quackster remain universe characters and never greet a new user as
  the product's unexplained operating presence;
- Liquid Glass belongs to the summoned Zeo capsule and transient controls;
- judgment and long-form reading use calm opaque porcelain;
- the quote is a physically convincing paper artifact and the visual protagonist;
- Things 3 sets the craft bar, Craft the artifact bar, Raycast the summoned/disappearing
  behavior bar, and Moonlitt the contemporary SwiftUI bar; and
- motion expresses the work changing state: request → understanding → missing fact →
  artifact → exception → decision → disappearance.

The next visual packet is one hero flow in a 13-inch MacBook-sized window, not another broad
design system. It is accepted only when Lucy or David can identify within five seconds what
needs attention, what Zeo recommends, and whether anything has been sent.

## 6. NeuTTS and llama.cpp ground

The existing VS0 branch is a partial substrate, not working NeuTTS:

- `VoiceReply` attempts the local client and then falls back to Apple's installed system
  voice on every real invocation;
- no NeuTTS model weights were obtained or exercised;
- `InferenceEngine.synthesizeStreaming` refuses because the weights are absent;
- the helper is not yet a bundled, authenticated XPC service; and
- llama.cpp was not compiled and linked into the app.

The intended production direction is unchanged:

- embed llama.cpp rather than depend on an Ollama installation;
- use a small local NeuTTS model pack managed outside the base app payload;
- verify every downloaded pack by signed manifest and digest before activation;
- isolate inference from the responsive UI process;
- surface the actual active voice path instead of presenting a system fallback as NeuTTS;
  and
- ship one authored adult feminine voice whose character comes from attention, language,
  timing, and memory—not an avatar.

Before any customer or external-demo output is generated, the Neuphonic relationship must
resolve model distribution, the license's treatment of generated outputs, commercial terms,
termination handling, and the missing native Perth-watermark path. The Operator has stated
that the Neuphonic team are friends and a direct arrangement is feasible; that relationship
is the shortest path, not permission to infer answers that have not been obtained.

## 7. Explicit refusals

- No ambient or meeting listening is smuggled in through the microphone repair.
- No automatic sending, purchasing, quoting, or external effect is added.
- No downloaded model is loaded before digest and manifest verification.
- No Apple fallback is described as the NeuTTS voice.
- No Mator label or unexplained cartoon presence returns to customer-facing copy.
- No design work may obscure whether the microphone is live or whether an effect occurred.

## 8. Immediate ownership and sequence

1. **Sparring:** review PR #50 at exact head `a9f30c1` and attack the entitlement assertion
   as well as the denial/retry behavior.
2. **Eligible publisher:** after integration, build, notarize, staple, publish, and verify a
   new release from downloaded bytes.
3. **Operator:** perform the seven checks in §4 and issue the perceptual verdict.
4. **Experience stream:** only after live capture passes, implement the one-frame hero flow
   in §5.
5. **Inference stream:** obtain the direct Neuphonic answers and real model access, then
   replace the current refusal/fallback path with measured native llama.cpp inference.

The work is not complete when PR #50 is green. It is complete when the Operator speaks to
the downloaded app, the transcript is real, the quote appears, and the OS shows ZEO as an
authorized microphone user.

