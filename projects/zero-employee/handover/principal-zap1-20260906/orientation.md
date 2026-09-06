**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

# Principal SeatHandover orientation — ZEO App

This is the cognitive half of `zeo.seat-handover/v1` for outgoing binding
`principal-zeo-app-zap1-20260902-codex`. Reachable bytes prevail over every sentence below. The
incoming binding must verify the bundle digest, re-fetch every mutable observation, name every
discrepancy and file a ResumeReceipt before making a ZEO App decision.

## 1. Authority and occupancy

The Operator directed this handover on 2026-09-06. It does not release `zap1`, claim or provision a
successor, restart paused Master or Sparring workflows, merge a pull request, publish an app,
transfer authority to an unnamed runtime, or authorize cleanup.

Registry ground at cutoff:

- handle: `zap1`;
- seat/project: `principal` / `zeo-app`;
- binding: `principal-zeo-app-zap1-20260902-codex`;
- provider: OpenAI Codex;
- observed GitHub subject: `matorclawson/261499607`;
- claim: org issue 182 comment `5503735846`, server time `2026-09-02T03:09:31Z`;
- occupancy: ACTIVE, with no later matching `REGISTRY-RELEASE` found through the cutoff; and
- relay endpoint: UNREGISTERED. The inherited `ZEO_INSTANCE_ID` names an unrelated historical
  DuckTyper Master and resolves to no registered instance. Do not retire it as this seat.

The successor must not reuse `zap1`. It derives the next never-used `zapN` handle from the complete
registry journal immediately before claiming and only after explicit Operator seating authority.

The org remains Principal-only while the Master/Sparring workflow is refactored. Preserve that hold
until the Operator explicitly lifts it. Old Master or Sparring next-actions are context, not live
authority.

## 2. Exact repository and GitHub cutoff

At the server-anchored handover issue creation time `2026-09-06T00:55:28Z`:

- `rodriveracom/zero-employee` protected main was
  `55532422f66e5777e5fd78a33d233097ebf2e265`;
- `rodriveracom/org-zeroemployeeorg` protected main was
  `20fd80922ae33d91eba6c25ac9a9d7cc0d9c0c7a`;
- both repositories had zero open pull requests;
- work PR 72 was APPROVED and merged as
  `55532422f66e5777e5fd78a33d233097ebf2e265`;
- org PR 523 was APPROVED and merged as
  `a7d52356a4efe447d812a59b5c2d0924b6676d82`; and
- the newest application release remained
  `zeo-app-v0.3.0-playtest.5`, published 2026-09-05T21:05:02Z.

Every mutable observation must be re-fetched. In particular, do not infer that the next release
exists from the version bytes on main.

## 3. Product law inherited by the successor

ZEO is the product, the chief of staff and Zero Employee Organizations. The spoken presence is
Zeo. Mator, Prof Rod and Quackster are cartoon characters in the broader universe, not onboarding
concepts or the customer-facing assistant. The app has one authored feminine voice and no human
avatar, mascot or glowing AI orb.

Conversation is the default surface. Visual UI appears when understanding, evidence, artifact
handling or authority requires it. Zeo's presence and transient controls may use Liquid Glass;
judgments and reading remain opaque porcelain or paper. Things 3 is the craftsmanship benchmark,
Craft the artifact benchmark and Raycast the ephemeral-behavior benchmark. These are quality
references, not layouts to copy. No seat may claim Apple Design Award quality from code or an
offscreen render; the Operator's eyes and ears decide.

The standalone product wedge must provide value immediately after installation without zeo-runtime
or ZeoConnect. Lucy runs an ice-cream shop and David runs a family business; primary surfaces must
speak in outcomes, not model names, device identifiers, synthetic fixtures, journals, runtimes,
protocols or organizational-memory jargon.

The local wedge is:

- voice-native invocation and local spoken-note capture;
- local microphone plus system-audio meeting transcription without a joining bot;
- private local Markdown under `Documents/ZEO`;
- a delightful ephemeral recording presence; and
- explicit, reversible user control over capture, pause, stop, retention and later sharing.

ZeoConnect and zeo-runtime are paid expansion paths for governed organizational actions and remote
destinations such as Notion or Google Docs. Their absence must never make local capture, reading or
retrieval useless.

## 4. What is integrated in work main

### 4.1 Signed native application

The app is pure SwiftUI/AppKit and uses Apple Speech, AVFoundation and ScreenCaptureKit for local
capture. The signing path uses Developer ID Application identity Team `4CY8NU24K8`, hardened
runtime, secure timestamp, notarization and stapling. The login Keychain contains notarization
profile `ZEO_NOTARY`; no secret is present in the corpus. The DMG includes the classic Applications
symlink and authored install background.

### 4.2 Local voice and inference

The app embeds the pinned Neuphonic llama.cpp path, NeuTTS-2E Q4, NeuCodec ONNX decoder and ONNX
Runtime. Model size and SHA-256 are verified before synthesis. The model access token remains only
in the login Keychain item `ZEO_HF_TOKEN`; never print or copy it into a handover, log, shell trace
or repository.

The authored reference is Neuphonic `sophie`. This is a prototype voice, not proof of an exclusive
ZEO voice. The Neuphonic model/output/customer-distribution treatment remains unresolved in a
written agreement. The Operator has a relationship with the Neuphonic team, but friendship is not
a license. Do not distribute to customers or use generated output in an external demo until this is
settled explicitly.

### 4.3 Standalone voice notes and meetings

Unsupported but intelligible speech is saved as a private local Markdown voice note rather than
ending in a dead screen. Meeting capture receives microphone buffers and ScreenCaptureKit system
audio as separate channels, transcribes locally, persists crash-recoverable snapshots and writes a
final transcript under `Documents/ZEO/Meetings`. Existing sessions migrate without overwrite.

Capture lives at application scope rather than window scope. It survives main-window hiding or
closure. No screen frames are consumed, current-process reply audio is excluded, nothing is
uploaded and no bot joins the call.

### 4.4 Visual system and quote moment

The current UI uses real macOS 26 `glassEffect(.regular.interactive(), in:)` for transient Zeo
surfaces and a fallback material on older systems. Quote artifacts remain paper. The Windsor quote
is still a fixture rather than a real retrieval integration. Its Held state has persistent top and
bottom escape routes; the quote itself scrolls rather than pushing navigation offscreen.

PR 72 replaced the oversized horizontal recorder with a draggable `66 × 194` point vertical pill.
It contains only the Zeo mark, one real level-driven wave, pause or resume, and stop. Mark or wave
click hides the pill and foregrounds the main app. The pill returns when ZEO is hidden, minimized,
closed or loses focus back to a meeting. Pause gates both audio sources and stops the microphone
engine and ScreenCaptureKit stream; it is not decorative.

## 5. Latest verification and durable evidence

PR 72 exact implementation head is `d350e2eaddda7e74a6fa9939442789dd14fd6856`. At that head:

- `make verify-app` passed;
- 18 voice-command cases passed;
- MeetingStore tests passed;
- recording-companion and paused-state tests passed;
- Swift 6.3.3 warnings-as-errors build passed;
- deep/strict code-sign verification passed;
- `git diff --check` passed; and
- the repository pre-push gate reported `1092 passed, 1 skipped`, where the skip is the documented
  optional sibling-org digest test.

Brief 105 is the exact implementation record:

`projects/zero-employee/briefs/105-principal-zeo-app-vertical-recording-presence-implementation-and-evidence-2026-09-05.md`

Canonical evidence is issue 190 comment `5554966186`. Its offscreen image proves composition and
absence of recorder-dashboard language under the fallback material. It cannot prove live Liquid
Glass, animation, drag feel, pause timing, real call continuity or delight.

The previous downloadable artifact is:

`https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.3.0-playtest.5`

Brief 104 records its Apple receipts and GitHub download-back verification. It predates PR 72 and
therefore does not contain the new vertical pill.

## 6. Open obligation — first substantive act

The vertical-pill work is merged but not delivered. The successor's first product act is to publish
`zeo-app-v0.3.1-playtest.6` from a fresh detached worktree at the then-current protected work main.
The current source already declares application version `0.3.1`, build `2`.

Required release sequence:

1. Re-fetch protected work main and verify PR 72's implementation head is an ancestor.
2. Confirm there are no unexpected commits affecting app or packaging after this cutoff.
3. Run the full app gate and build the pinned local voice assets.
4. Sign every helper, framework and outer app with the Developer ID identity.
5. Notarize and staple the app and DMG; require Gatekeeper acceptance.
6. Publish only through a GitHub prerelease with checksums and provenance.
7. Download all assets from GitHub into a fresh directory and verify digest, mount, deep/strict
   signatures, Gatekeeper, exact protected-main provenance, Applications symlink and installer
   metadata.
8. File an append-only release record as the next free numbered brief and evidence on issue 190.
9. Give the Operator only the GitHub release URL for the live test.

No host-local build is delivery. Do not relabel playtest.5 or upload feature-branch bytes.

## 7. Operator checkpoint after playtest.6

The Operator judges, in a real Zoom or Google Meet call:

- whether the pill is actually small, vertical, coherent with the rest of ZEO and aesthetically
  delightful;
- whether the live Liquid Glass material looks native rather than gray plastic;
- whether the wave responds truthfully to speaking and call audio;
- whether pause stops capture and resume restarts it without losing the session;
- whether stop saves a usable transcript under Documents;
- whether clicking the Zeo mark or wave foregrounds the app and hides the pill;
- whether the pill returns after switching back to the call; and
- whether the NeuTTS response is complete, pleasant and not clipped.

Mechanical green cannot close any of these perceptual or real-device questions.

## 8. Runtime and connector boundary

The app remains self-contained. It does not need zeo-runtime to capture or store notes. The runtime
has separately advanced transcript admission, grounded interpretation, decision, capability,
replay-protection and snapshot mechanisms. The intended later sequence is MEET-H1 integrity-
preserving app artifact handoff, MEET-I1 production interpretation and MEET-N1 idempotent ZeoCore
Notion upsert. Do not embed runtime or connector code inside the app merely to shorten that path.

The first connected meeting workflow creates governed artifacts or drafts; it does not infer
permission to send messages, publish notes or take irreversible external action.

## 9. Workspaces and preservation boundary

All enumerated `principal/zap1/*` worktrees in both the org and work repositories were clean at the
cutoff. Their heads were either ancestors of current main or present on named origin branches. One
historical org branch, `principal/zap1/zeo-app-playtest-recon-20260902`, contains remote-preserved
commits not merged into current main. It is historical product-doctrine evidence, not pending app
code. Do not delete or rewrite it during boot.

The shared org checkout is dirty with untracked work owned by other actors. This handover was made
in an isolated worktree rooted at current origin/main. Do not clean, stage, relocate or infer
ownership of shared-checkout residue. Age is not ownership.

No branch or worktree cleanup is authorized by this handover. The successor should use fresh
isolated worktrees and leave historical convergence to the separately governed workspace lifecycle.

## 10. Must not restart

- PR 72 vertical-pill implementation or PR 523 evidence integration;
- playtest.5 signing, notarization, publication or round-trip verification;
- the microphone-permission repair;
- the bounded NeuTTS/llama.cpp and NeuCodec integration;
- the local meeting-capture, long-form recovery and Documents migration work;
- the Liquid Glass VQ2 composition pass;
- the drag-to-Applications DMG repair;
- the Held quote navigation repair;
- any Master/Sparring workflow while the Operator pause remains active; or
- ambient/always-on capture as an extension of push-to-talk. Any capture without an explicit user
  start requires its own future charter and Operator record.

## 11. Honest limitations

- No Operator has yet judged the merged vertical pill because no signed GitHub release contains it.
- The current quote content is a fixture, not retrieval from a business system.
- Meeting ASR works in the Operator's initial test, but no durable benchmark establishes broad
  language, accent, call-platform or multi-hour reliability.
- The local NeuTTS path has known latency and previously produced clipped phrasing; the next listen
  remains required.
- A 613 MB model payload makes ZEO a model-distribution product, not merely a small native app.
- Neuphonic customer/public-distribution terms and an exclusive ZEO voice remain unresolved.
- Offscreen renders cannot encode or grade live Liquid Glass.
- The app-to-runtime-to-ZeoCore/Notion path is designed and partially implemented across projects,
  but the app does not yet execute it end to end.

## 12. First three acts for the successor

1. Read `handover.yaml`, `manifest.sha256` and this orientation to EOF; reproduce all hashes from
   remote bytes, then re-fetch registry occupancy, both repository heads and open PRs, PR 72/523
   merge facts, latest release/tag and issue 190 tail. File every discrepancy in a ResumeReceipt.
2. After explicit Operator seating, derive the next free `zapN` handle, claim it under a fresh
   binding and preserve the Principal-only operating restriction.
3. Publish and round-trip-verify `zeo-app-v0.3.1-playtest.6` through the sequence in section 6,
   unless live bytes show a newer release already completed it. Then ask the Operator for the
   bounded live-call and visual verdict in section 7.

Do not turn a completed mechanism into new work merely to appear active. The missing signed release
is the actual first obligation; after it is closed, new scope requires fresh Operator direction or
an already-governed open packet proven from current bytes.
