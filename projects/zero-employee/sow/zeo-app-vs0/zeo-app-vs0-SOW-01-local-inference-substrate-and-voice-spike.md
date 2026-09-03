---
sow: zeo-app-vs0
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: 'A signed, out-of-process local-inference substrate exists in the
  ZEO app (embedded llama.cpp backbone, ONNX NeuCodec decoder, AVAudioEngine
  playback, XPC-isolated from the SwiftUI process) with a model-pack manager
  that shows size and verifies digest before any model activation and never
  activates an unverified model; the NeuTTS-2E backbone speaks the four
  Operator-specified test lines plus one resolver-refusal line in both emily
  and sophie, streamed rather than generated-then-played, with the license
  gate, watermark state, and Outputs-clause exposure disclosed in the record
  rather than discovered later; and the Operator has heard the output inside
  the actual running app - not a standalone script - and rendered a listen
  verdict. No seat may substitute for that verdict (refusals 30/50/63).
  Real Developer ID signing and the entitlement decisions the XPC helper
  requires are named as a blocking internal gate this SOW must clear and
  report on, not a discovered surprise to route around.'
restaufwand: 8
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: 'Operator directive 2026-09-03: NeuTTS-2E as the local voice-spike
  engine (Q4 backbone + int8 ONNX NeuCodec decoder, audition emily and sophie,
  neutral emotion only, on-device only), architected as a shared local-inference
  substrate (embedded llama.cpp for TTS and future reasoning models, ONNX
  NeuCodec decoder, AVAudioEngine playback, out-of-process signed XPC helper,
  model-pack manager with signed manifests/hashes/versioning), scoped as the
  full substrate per Operator choice (AskUserQuestion 2026-09-03: "Charter the
  full substrate architecture now") with the license question resolved as a
  bounded spike pending Neuphonic terms (AskUserQuestion 2026-09-03: "Proceed
  as a bounded spike, revisit before any real ship"). Reviewed and amended by
  Sparring zas3 at org 190#5530557471 (NeuTTS proposal, 3 amendments) and
  190#5530574305 (substrate design, 2 amendments), both CO-SIGNED WITH
  AMENDMENTS, all five amendments adopted as binding constraints below.'
---

# SOW-01: ZEO local-inference substrate + NeuTTS-2E voice spike

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `DESIGN`

## 0. What this charters, and what it does not

This charters the **full substrate architecture**, by the Operator's explicit
choice, accepting that signing/entitlement work is discovered as a
prerequisite mid-build rather than sequenced ahead of it. It does **not**
charter a production voice decision, a Neuphonic commercial agreement, or a
permanent ZEO voice identity — those are separately gated (§4) and are the
Operator's own acts, not a stream's.

```text
ZEO.app
├── SwiftUI experience                         (existing, unmodified by this SOW
│                                                except the playback call site)
├── Local inference service (NEW, this SOW)
│   ├── llama.cpp, embedded — not a dependency on Ollama
│   │   ├── NeuTTS-2E speech-token backbone (Q4, license-gated, see §4)
│   │   └── slot reserved for future local reasoning models — do not build
│   │       a reasoning path in this SOW; reserve the session/queue shape
│   │       only, per §2.3
│   ├── ONNX NeuCodec decoder (int8, Apache-2.0 — NOT license-gated, see §4)
│   └── AVAudioEngine playback, streaming before full generation completes
└── Model-pack manager (NEW, this SOW)
    ├── signed manifests and hashes
    ├── versioning and compatibility
    ├── download / install / remove
    └── local-only storage; size shown and digest verified BEFORE activation,
        never after
```

The inference service runs **out-of-process as a signed XPC helper**,
isolating model memory pressure and crashes from the SwiftUI process.

## 1. Ground, verified before this charter was written

- PR #45 (voice-to-presentation slice) is **merged** at
  `1b2a17b813d74a6b538724c2bb5c409eaab3ef33` — reviewed PASS by zas3, verified
  independently before this SOW cites it.
- VQ-1 (org PR #413, `zeo-app-vq1` SOW-01/SOW-02) is implemented at work head
  `28d2e2334e3aaad61b5da82cec268a38a569bfe0` — mechanical gates green, Operator
  render/listen verdict still outstanding. **This SOW does not depend on VQ-1
  closing first** and should proceed in parallel; the two touch different
  layers (VQ-1: visual/motion; this SOW: audio engine/playback substrate) but
  **both will eventually touch `Summoned.swift`'s spoken-acknowledgement call
  site** — whichever lands second must rebase onto the first, not silently
  overwrite it. Check before starting implementation which is current.
- Current app bundle: **572 KB**. Published DMG: **161,663 bytes (0.15 MB)**.
  Proposed model payload: **613.0 MB exactly** (300.7 MB Q4 backbone +
  312.3 MB int8 decoder, both figures verified against the HuggingFace API by
  zas3, not estimated). **That is ~1097x the current app bundle and ~4000x the
  current published download** — zas3's own corrected figure, filed as a
  self-correction of an earlier "~40x" estimate. This ratio is the reason the
  model-pack manager exists in this design rather than bundling the models
  into the app itself; state that reasoning in any implementation report
  rather than treating the manager as ceremony.
- Current app has **zero entitlements, no sandbox, `TeamIdentifier=not set`,
  adhoc signature only**. The XPC helper this SOW charters cannot be
  authenticated across the process boundary under that signature — see §3.
- A real Developer ID signing identity now exists outside this app's own
  history: `Developer ID Application: Rodrigo Rivera (4CY8NU24K8)`,
  fingerprint `18518F308DBD22D522C9E89E627278C81D5BC754`, confirmed installed
  and resolvable to one valid code-signing identity (org PR #408 context,
  2026-09-03). **This does not mean the app is already using it** — verify at
  implementation time whether this app's build/package scripts have been
  updated to sign with it, or whether that remains a separate, unstarted step.

## 2. Scope

### 2.1 The voice spike (the near-term, falsifiable half)

Embed the NeuTTS-2E Q4 backbone + int8 ONNX NeuCodec decoder through the
target architecture, wired into the **actual running app** — not a standalone
Python script — so the Operator hears output in situ: real window, real
timing, real interruption/routing behavior, per the Operator's explicit
choice of "go straight to the embedded architecture" over an isolated
standalone audition.

**Both `emily` and `sophie`** speak, in **neutral emotion only**:
1. "I found today's Windsor quote."
2. "The margin is below your usual floor. Nothing has been sent."
3. "I couldn't access the microphone. You can try again."
4. A line containing dates, currency, quantities, and a customer name.
5. **Added per zas3's amendment**: one line the resolver would REFUSE — e.g.
   the app's actual `.unsupported` response — so the Operator hears the
   refusal voice too. Refusals are most of what a cautious assistant says;
   they must not be an afterthought in casting.

All generation and playback **on-device only**. Text and any recordings never
leave the device. No emotional mode switching — one composed neutral
delivery, per the Operator's own scoping.

### 2.2 The substrate (the architecture the spike proves out)

- **XPC helper**, out-of-process, isolating model memory/crashes from the
  SwiftUI process. See §3 for the signing prerequisite this requires before
  the helper can make its intended security claims.
- **Model-pack manager**: signed manifests, hashes, versioning/compatibility,
  download/install/remove, local-only storage. **Digest verified BEFORE
  activation, never after** — zas3 named this the strongest line in the
  original proposal and it is binding, not aspirational: a corrupted or
  substituted model that has already loaded has already run.
- **Separate sessions, queues, memory budgets, and cancellation for TTS vs.
  reasoning** — reserve this shape in the session-management code even though
  no reasoning model is implemented in this SOW. Do not let TTS and a future
  reasoning call share a queue; that is how a long reasoning call makes the
  voice stutter, per zas3's finding.
- **Streaming playback** — voice output begins before the full response is
  generated.
- Embed `llama.cpp` directly. **Ollama is not a customer prerequisite** and is
  explicitly refused as an architecture choice — a daemon the user must
  install and understand is a different product, the same instinct as
  "delivery is a URL."

### 2.3 What is reserved, not built

The "future local reasoning models" slot in the tree above is a **shape
reservation only**. Do not implement a reasoning path, a model beyond
NeuTTS-2E, or any capability beyond speech synthesis in this SOW. Building it
now would be exactly the infrastructure-before-product pattern this program
has already paid for once (the full playtest cycle spent proving packaging
and governance around a hollow voice loop). The substrate is justified by
what it lets ZEO speak; do not let it become interesting to build for its own
sake.

## 3. THE SIGNING GATE — an expected internal blocker, not a discovered one

Per the Operator's explicit choice to charter the full substrate now rather
than sequence signing ahead of it, this section names what that choice
actually costs, so the implementing stream halts and reports rather than
either stalling silently or shipping something that only looks signed.

zas3's finding, binding: **"the Apple Developer activation that doctrine
correctly says does not block build-and-test DOES block this architecture."**
The prior standing law — ad-hoc signing is sufficient, notarization is not on
the critical path — was true for a local voice-presentation POC and **stops
being true for this SOW**, for three concrete reasons:

1. **XPC helpers require a real signing identity to be validated across the
   process boundary.** Ad-hoc signing has no Team ID to pin; `SecCode`
   requirement checks on the connecting peer have nothing durable to assert.
   A "signed XPC helper" under ad-hoc signing is a helper that cannot
   actually be authenticated — the word "signed" would be doing no real work.
2. **Embedding `llama.cpp` interacts with the hardened runtime.** If the app
   hardens for notarization, JIT-capable code may need
   `com.apple.security.cs.allow-jit` or related memory entitlements. This
   must be settled before the helper is written, not discovered at
   notarization time.
3. **Downloading model packs from a sandboxed app needs a network
   entitlement**, and adding network egress capability changes the
   no-network property the existing test suite currently enforces as a
   guard. That guard's meaning changes the day this ships; the test suite
   must be updated deliberately, not left asserting a claim that stopped
   being true.

**The Developer ID identity named in §1 may resolve some of this** — verify
at implementation start whether it is sufficient for XPC helper signing and
the entitlements above, or whether it only covers Developer ID Application
signing for direct distribution and a separate step is still needed for XPC
trust. Do not assume; check.

**Required halt condition:** if the implementing stream reaches a point where
XPC helper signing, hardened-runtime entitlements, or model-pack network
entitlements cannot be resolved with what's currently available, it must
**stop and report the specific blocker** rather than building an
unauthenticated substitute and calling it done. A substrate whose "signed"
claims don't hold is worse than no substrate — it is a false security
property that a future seat may trust.

## 4. THE LICENSE GATE — bounded spike now, hard gate before production

Binding per the Operator's explicit choice (2026-09-03): **proceed with the
spike now under the current license terms; treat any real shipping decision
as separately and completely blocked on Neuphonic commercial terms.**

Facts on the record, verified by zas3 against primary sources, not to be
re-litigated casually:

- **NeuTTS Open License §5(a)**: the license conditions Commercial Use of the
  Work, Derivative Works, **or Outputs** on not exceeding $5,000,000 annual
  revenue. **"Outputs" includes the generated speech itself** — every line
  ZEO speaks with this engine while under this license is a licensed
  artifact, not just the model file.
- **§11 Termination**: automatic and immediate on any non-compliance, **no
  cure period**, with a requirement to delete all copies in possession. For a
  dependency inside a signed distributed app, this is a supply-chain risk,
  not a compliance checkbox to file away.
- **The int8 ONNX NeuCodec decoder is Apache-2.0 — permissive, NOT covered by
  the restrictive license.** Only the Q4 backbone carries the NeuTTS Open
  License. This narrows exposure materially and should not be lost in a
  blanket "the models are license-gated" summary.
- Both HuggingFace repos are `gated: auto` — access conditions must be
  accepted before download, separate from the license terms themselves.

**Binding scope limit:** this SOW authorizes generation and use of NeuTTS-2E
output **for internal spike/audition purposes only** — the Operator's own
listen test and this SOW's implementation/verification. It does **not**
authorize shipping NeuTTS-2E-generated speech to any customer, in any demo
recorded for external use, or in any build distributed beyond the Operator
and the seats working this SOW. **Any move beyond that requires the four
Neuphonic questions below to be resolved first, in writing, by the
Operator personally — not by any seat.**

The four questions, as directed, plus a fifth zas3 added:
1. A commercial redistribution agreement that survives ZEO's growth past the
   $5M threshold.
2. Permission to distribute the required model files through ZEO's own
   signed model-pack channel.
3. Neuphonic's preferred native C++ path for `llama.cpp` plus the ONNX
   decoder — this may materially change or simplify the embedding work in
   §2.2.
4. Either exclusive rights to an appropriate voice, or support creating a
   commissioned ZEO voice with explicit synthetic-use rights.
5. **(zas3's addition)** Native watermarking. Perth watermarking lives in the
   Python reference package and is applied there; the target architecture
   removes Python entirely, which routes around the component that applies
   it. There is no vendor-provided native implementation to carry over. This
   is a real engineering item with no upstream currently, not an assumed
   carry-over — ask Neuphonic directly whether a native watermarking path
   exists or is planned.

**These four (now five) items are the Operator's own conversation to have.**
No stream or seat should attempt to contact Neuphonic, negotiate terms, or
treat any of this as resolved without an explicit Operator record saying so.

## 5. Watermark disclosure — required, not optional

Every audio file NeuTTS generates by default carries a Perth watermark. One
documented install path (`uv sync`) **silently disables watermarking** with
only a log warning when the Perth dependency fails to install — the failure
mode is invisible unless specifically checked for.

**Required:** the implementing stream must explicitly verify and record which
state applies to the spike's actual build — watermark present or absent —
rather than allowing it to be discovered later. Both states are a real
decision:
- **Present**: an external, third-party mark is embedded in every utterance
  ZEO makes. That should be a deliberate choice, stated in the SOW's ledger,
  not an inherited default.
- **Absent**: the app would ship synthetic speech with the vendor's own
  responsibility mechanism silently stripped, via a documented but
  easy-to-miss install path. This is adjacent to the standing product rule
  that ZEO's speech must never hide that it is synthetic (§3.2 of the
  identity/visual-quality brief) — an accidentally-stripped watermark does
  not violate that rule directly, but it removes one mechanism that would
  have helped enforce it, and that gap should be visible in the record.

## 6. Acceptance — indicative, not conclusive; the Operator's listen is final

**Binding framing, per zas3's third amendment:** the supported Neuphonic
reference path is Python + `llama-cpp-python` + `onnxruntime` + PortAudio.
This SOW targets the **embedded** path (llama.cpp compiled in, no Python).
Those have different cold-start, real-time-factor, memory, and interruption
characteristics. **If the implementing stream measures the Python reference
path at any point for comparison or learning purposes, that measurement is
explicitly indicative only and is not acceptance evidence for the embedded
architecture.** A green Python-path RTF must never be reported as if it
validates the embedded build — that is the same predicate/goal gap this
program has already paid for twice (BUILD-1's hollow microphone predicates;
the near-miss on PR #45's retrieval-vs-presentation framing).

**Mechanical gates** (any seat may verify):
- The XPC helper is genuinely out-of-process and isolates the main app from
  model crashes/OOM — demonstrated, not asserted (e.g. kill the helper
  process and confirm the SwiftUI app survives).
- Model-pack manager shows size and verifies digest before activation on
  every path — verified by attempting activation of a deliberately corrupted
  or mismatched-digest pack and confirming it refuses. A verification gate
  that has never been shown to refuse is a permanent success report — the
  same standard zem6's fleet-wide finding on brief 48 applied to CI, applied
  here to model integrity.
- No network call occurs except the explicit, disclosed model-pack download
  path — the existing no-network test guard must be updated to assert this
  precisely (network permitted ONLY for that path, still refused everywhere
  else) rather than either left stale or deleted.
- Streaming playback genuinely begins before full generation completes —
  measured, not asserted from the architecture diagram.
- Watermark state (§5) explicitly recorded for the actual build produced.

**Perceptual acceptance — the Operator alone, no seat may substitute
(refusals 30/50/63):**
- Heard inside the actual running app, not a standalone script.
- Warmth, clarity, pace, authority, non-imitation — for both `emily` and
  `sophie`, across all five test lines including the refusal line.
- Whether either voice "serves ZEO for now" — explicitly **not** "is this
  ZEO's voice," per zas3's framing: both are public fixed speakers other
  products can also ship, and neither should become a permanent identity
  from this spike alone (§4, and the Operator's own stated destination is a
  commissioned actor).

## 7. Non-goals, named so this SOW's PASS cannot be over-read later

- No production voice decision. No permanent ZEO voice identity.
- No Neuphonic commercial agreement — that is the Operator's own act, not
  chartered here.
- No reasoning model implementation — shape reserved only, per §2.3.
- No customer-facing shipment of NeuTTS-generated audio in any form.
- Does not resolve VQ-1's Operator render/listen checkpoint — separate SOW,
  separate acceptance.
- Does not itself authorize App Store or notarized public distribution —
  even if the signing gate (§3) is cleared for XPC purposes, that is a
  narrower claim than full notarized distribution readiness.
