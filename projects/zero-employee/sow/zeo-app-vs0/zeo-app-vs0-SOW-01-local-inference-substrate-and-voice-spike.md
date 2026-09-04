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
done_when: 'A local-inference substrate exists in the ZEO app, signed with the
  real Developer ID Application identity (Team ID 4CY8NU24K8) rather than
  adhoc, with hardened runtime enabled, the XPC helper validated through its
  signed designated requirement, and the app notarized and Gatekeeper-clean
  on a clean Mac install; embedded llama.cpp backbone, ONNX NeuCodec decoder,
  AVAudioEngine playback, XPC-isolated from the SwiftUI process; a model-pack
  manager that shows size and verifies digest BEFORE parsing or loading any
  model bytes, not merely before activation, and never loads an unverified
  model; the NeuTTS-2E backbone speaks the four Operator-specified test lines
  plus one resolver-refusal line in both emily and sophie, streamed rather
  than generated-then-played, measured on the packaged native llama.cpp +
  ONNX + AVAudioEngine path only (any Python-path measurement is exploratory,
  never acceptance evidence); the license gate (Outputs-clause exposure,
  commercial-agreement and termination/deletion treatment as separate
  release gates), the Apache-2.0 decoder distinction, and the native
  watermarking gap (unresolved pending Neuphonic) are disclosed in the record
  rather than discovered later; and the Operator has heard the output inside
  the actual running ZEO voice loop - not a standalone script, and not
  infrastructure completion alone - and rendered a listen verdict. No seat
  may substitute for that verdict (refusals 30/50/63).'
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
  AMENDMENTS, all five amendments accepted into this charter per the
  Operator''s explicit confirmation 2026-09-03. That confirmation also
  refined the signing gate from an open question into a requirement: the
  Developer ID Application identity for Team ID 4CY8NU24K8 is confirmed
  available (verified by this seat via `security find-identity`, not merely
  cited), so this SOW requires migrating from adhoc to that identity rather
  than treating signing as a possible halt condition. PR #414
  (codex/zeo-app-local-inference-neutts-brief-20260903) remains the
  historical architecture proposal and is preserved unedited; these
  amendments land here, in the charter, not by rewriting the reviewed brief.'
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
    └── local-only storage; size shown and digest verified BEFORE parsing or
        loading model bytes, never merely before activation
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
  zas3, not estimated). **That is ~1097x the current app bundle and ~3976x the
  current published DMG** — zas3's own corrected figure, filed as a
  self-correction of an earlier "~40x" estimate, and reconfirmed by the
  Operator as a category change, not a large-but-ordinary increase. **The
  model-pack manager is therefore mandatory, not optional polish** — this SOW
  is not accepted without it, and no implementation may treat it as a
  deferrable nice-to-have.
- **CORRECTED, 2026-09-03, after this charter briefly asserted the opposite
  for about two minutes of wall-clock time — the record is left visible
  rather than smoothed over.** This section originally read: *"Signing
  identity confirmed available... this SOW requires closing that gap, not
  merely checking whether it's possible."* That was wrong in a specific,
  diagnosable way, not just optimistic. `security find-identity -v
  -p codesigning` does list exactly one valid identity —
  `18518F308DBD22D522C9E89E627278C81D5BC754 "Developer ID Application:
  Rodrigo Rivera (4CY8NU24K8)"` — but `find-identity` only confirms a
  certificate and *some* key object pair by Subject Key Identifier; it
  never attempts an actual signature. **This seat treated "identity
  present" as "identity usable" without checking the stronger claim, and
  that was the same shape of error zam2 made with playtest.2's digest
  match versus a full Gatekeeper check** — a real, correctly-run probe
  answering a narrower question than the one that mattered.
  The stronger check was run independently, three separate times, by two
  different streams: `zeo-app-vq1` SOW-03/SOW-04 (`0e7e8a9b`, filed 105
  seconds after this charter's own now-corrected claim) and `zeo-app-vs0`
  SOW-02, all three reproducing the identical `errSecInternalComponent`
  failure attempting to actually sign with this identity from a
  non-interactive session. `zeo-app-vs0` SOW-02 sharpened the diagnosis
  further: `security find-key -t private -s` lists the matching private key
  object as genuinely present, but its `application label` attribute is
  `NULL` rather than the certificate's name, and
  `security set-key-partition-list` — the standard fix — itself fails for
  lack of the login keychain's interactive password, which no seat has and
  must not attempt to obtain. **The fix is confirmed, by three independent
  reproductions, to require the Operator's own interactive session and
  credential — not a stream-executable migration.** See §3, corrected back
  to a real halt condition rather than a required migration.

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
  parsing or loading the model bytes — not merely before "activation."**
  zas3 named this the strongest line in the original proposal, and the
  Operator sharpened it further: activation is not the earliest point of
  risk. A malformed or maliciously crafted file can exploit a parser before
  any activation step runs at all, so the digest check must gate the very
  first read of the bytes into any parsing/loading code path, not a later
  "turn this on" step.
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

## 3. THE SIGNING GATE — a confirmed Operator-only halt, more precisely diagnosed than either prior version of this section

**Correction history, left visible rather than smoothed over.** This section
originally (SOW-01, first filing) treated signing as a possible blocker to
investigate and report. It was then revised (amendment `ee3c8c07`) to a
required migration, on the strength of `security find-identity` showing a
valid Developer ID Application identity present. **That revision was itself
wrong, and the record shows it was wrong within about two minutes of its own
filing** — see §1's corrected ground note. `find-identity` confirms a
certificate and *some* key object pair by Subject Key Identifier; it never
attempts an actual signature, so "present" is a necessary but not sufficient
claim. Three independent reproductions (`zeo-app-vq1` SOW-03, `zeo-app-vq1`
SOW-04, and `zeo-app-vs0` SOW-02) all attempted an actual signature with
this exact identity from a non-interactive session and all failed identically
with `errSecInternalComponent`. `zeo-app-vs0` SOW-02 diagnosed the specific
mechanism: the matching private key object exists but its `application
label` attribute is `NULL` rather than the certificate's name, and the
standard non-destructive fix (`security set-key-partition-list`) itself
requires the login keychain's interactive password, which no seat has and
must not attempt to obtain.

**This is now a confirmed Operator-only halt, not a migration a stream can
perform, and not merely a possible blocker to go investigate.** The
required Operator act, run interactively with the Operator's own credential:

```
security set-key-partition-list -S apple-tool:,apple:,codesign: \
  -s "Developer ID Application: Rodrigo Rivera (4CY8NU24K8)"
```

**Until that grant lands, item 1 below cannot succeed from any seat or
automated build, confirmed three separate times.** The six items remain the
correct target shape for when it does — they are not being narrowed in
scope, only correctly marked as gated on the Operator's act rather than
open to a stream attempting them directly:

1. **Migrate app and helper signing from adhoc to the Developer ID
   Application identity** (Team ID `4CY8NU24K8`), updating
   `package-release.sh` / `build-playground.sh` (or their successors) to sign
   with that identity rather than `codesign --sign -`.
2. **Enable hardened runtime** on both the main app and the XPC helper —
   required for notarization and for `llama.cpp`'s JIT/executable-memory
   operations to be correctly entitled rather than silently working by
   accident in a debug-only configuration.
3. **Validate the XPC helper through its signed designated requirement** —
   not just "it has a signature," but a `SecRequirement`/designated-requirement
   check on the connecting peer that actually asserts the Team ID and would
   reject an impostor helper. Demonstrate this rejects a deliberately
   mis-signed or unsigned helper binary, not merely that it accepts the real
   one — the same "show it refusing something" standard that governs the
   model-pack digest gate below.
4. **`codesign --verify --deep --strict` must pass** on the packaged app —
   this is the exact check that caught the playtest.2 resource-seal defect;
   it applies here with the same weight.
5. **Notarize and staple.** If Apple's notarization access is not yet
   available in this environment (API key, App Store Connect access, etc.),
   the implementing stream must **label this clearly as the specific missing
   credential** rather than skip the step silently or substitute adhoc
   signing and describe it as equivalent. This is the one sub-step that may
   still legitimately halt and report, because notarization requires an
   external credential this SOW cannot itself provision.
6. **Verify Gatekeeper acceptance on a clean-Mac-equivalent install path** —
   download the packaged artifact fresh (not run in place from the build
   directory) and confirm it does not return the "damaged" verdict
   (playtest.2's defect) and, once notarized, does not require the
   right-click-Open workaround either.

**These six items — Developer ID signing, hardened runtime, helper
authentication via designated requirement, `--verify --deep --strict`,
notarization/stapling, and clean-install Gatekeeper verification — are now
explicitly ON THE CRITICAL PATH for this SOW.** They are not a follow-on and
not optional polish. The three underlying reasons this matters are unchanged
from the original finding and remain true:

1. **XPC helpers require a real signing identity to be validated across the
   process boundary** — this is precisely what item 3 above now requires
   demonstrating, not merely asserting.
2. **Embedding `llama.cpp` interacts with the hardened runtime** — item 2
   above requires this be enabled and correctly entitled from the start.
3. **Downloading model packs needs a network entitlement**, which changes the
   no-network property the existing test suite enforces as a guard — that
   guard must be updated deliberately (§6) once sandboxing/entitlements are
   in place, not left asserting a claim that stopped being true.

**Confirmed halt conditions, both Operator-only, neither a stream's to
resolve or route around:**
1. **The partition-list ACL grant above** — blocks item 1 (Developer ID
   signing itself). Confirmed three independent ways; not to be re-litigated
   by a fourth attempt without new evidence.
2. **Notarization credentials** (API key / App Store Connect access) — blocks
   item 5, independent of whether item 1 is resolved.

A stream that reaches either wall should stop, report it plainly (citing
this section's prior reproductions rather than re-deriving them from
scratch every time), and fall back to shipping adhoc-signed with an honest
label — exactly as `zeo-app-vq1` SOW-04 already did for its own release.
**Do not attempt the partition-list command from a seat session** — it
requires the interactive password no seat has, and repeated failed attempts
against a private key's ACL are not free of risk.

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
- Model-pack manager shows size and verifies digest **before any byte of the
  model is parsed or loaded**, on every path — verified by attempting to load
  a deliberately corrupted or mismatched-digest pack and confirming it
  refuses before any parsing occurs, not merely before a later activation
  toggle. A verification gate that has never been shown to refuse is a
  permanent success report — the same standard zem6's fleet-wide finding on
  brief 48 applied to CI, applied here to model integrity.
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

**The substrate is accepted only through the working ZEO voice loop —
infrastructure completion alone is not product completion.** A stream that
reports "the XPC helper is signed and validated, the model-pack manager
verifies digests correctly, notarization passes" has reported real,
necessary, and verifiable progress — but has not reported an accepted SOW.
This is the same lesson this program already paid for once, in a different
layer: a rigorously verified prototype that does not do the thing a person
actually wants is not the goal, however sound its mechanics. This SOW closes
only when the Operator has heard NeuTTS speak, inside the running app,
through the real substrate — not when every mechanical gate in §6 is green
and the substrate merely stands ready to be heard.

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
