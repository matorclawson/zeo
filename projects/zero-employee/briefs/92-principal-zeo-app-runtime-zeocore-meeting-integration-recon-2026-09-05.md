---
genre: principal-recon
project: zero-employee
scope: "zeo-app+zeo-runtime+zeocore:finalized-meeting-admission; interpretation; governed-notion-projection"
created: 2026-09-05
updated: 2026-09-05
status: FINDING
authority: "Operator-directed hard-byte recon under the Principal-only workflow pause. This brief authorizes no work-repository mutation, transcript admission, model inference, credential use, Notion write, provider effect, release, actor contact, or seat rotation."
correlation_id: corr_zeo_app_meeting_runtime_integration_20260905
org_ground: 1c3d3b246ae4b70e4a7ded65d2cc63a79f715f91
runtime_ground: c09813e4936c3c3d97b8398f3c9da9f4214671e6
app_producer_head: fda1d179ca741513ec26cf46ffd3e530f1d16b22
zeocore_ground: e449476f91992976f6d96361d1ff965dfba3bd9f
governing_ruling: RULING-428
prior_records: [87, 91]
supersedes: "none; append-only hard-byte integration recon after runtime PR 63"
---

# Principal recon — ZEO App to zeo-runtime to ZeoCore meeting integration

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `FINDING`

## 0. Outcome

The three products now contain most of the separate mechanisms needed for a local-first meeting
memory vertical, but the vertical is not wired:

```text
ZEO App
  explicit microphone + system-audio capture
  interruption-safe local journal
  finalized meeting.json + transcript.md + integrity.json
        │
        │ MISSING: versioned, integrity-preserving app/runtime handoff
        ▼
zeo-runtime
  private meeting ledger
  grounded interpretation schema
  Operator-bound decisions
  capability leases, replay dispositions and receipts
        │
        │ MISSING: signed authorization translation + process transport
        ▼
ZeoCore
  exact authorization verifier
  durable ambiguity-safe effect orchestrator
  Keychain custody
  complete current Notion API
        │
        │ MISSING: admitted notion.page.upsert connector/dispatcher/reconciler
        ▼
Notion page, only after preview and explicit Operator authorization
```

The correct next act is not a direct `create_page` call. It is a narrow vertical made of three
explicit seams:

1. `MEET-H1`: app artifact transfer and runtime admission that preserves the app's integrity
   boundary;
2. `MEET-I1`: runtime-owned local interpretation producing source-cited proposals; and
3. `MEET-N1`: runtime-issued, ZeoCore-verifiable authorization plus a Notion upsert adapter with
   reconciliation.

This sequence reuses the considerable work now present in runtime and ZeoCore. It does not build a
second permission plane in the app, and it does not let transcript text acquire authority.

## 1. Ground and method

This recon read detached clean worktrees at exact remote heads:

- org: `1c3d3b246ae4b70e4a7ded65d2cc63a79f715f91`;
- runtime/app monorepo: `c09813e4936c3c3d97b8398f3c9da9f4214671e6`;
- the app producer integrated by runtime main: work head
  `fda1d179ca741513ec26cf46ffd3e530f1d16b22`; and
- ZeoCore: `e449476f91992976f6d96361d1ff965dfba3bd9f`.

`make meeting-runtime-test` passed at runtime ground: both `internal/meetings` and
`internal/service`, including the real Unix-socket round trip.

The first ZeoCore test probe was invalid because its environment resolved imports from the stale
shared checkout and lacked the Notion extra. A second probe installed only the repository's
already-locked `dev` and `notion` extras, forced `PYTHONPATH` to the detached head, and passed all
460 targeted connection and Notion tests. The failed first instrument is recorded so its red is
not misrepresented as a product defect.

The `zeo cold-start` helper could not create its fixed-name SOW because that artifact already
existed. It wrote nothing. This brief therefore records the manual hard-byte descent rather than
silently claiming a successful generated cold start.

## 2. What now exists in zeo-runtime

Runtime PR 63, “Add governed meeting-to-department runtime kernel,” is merged at
`c09813e4936c3c3d97b8398f3c9da9f4214671e6`. Its remote Python, Go, macOS and ZEO checks passed.

### 2.1 Private, durable transcript admission

`internal/meetings/types.go:12-59` defines a versioned transcript request and meeting artifact.
`internal/meetings/store.go:50-117` validates, hashes and stores transcript bytes through a staged
directory and atomic rename. `internal/meetings/store.go:120-135` re-hashes the stored bytes before
returning them. Writes use `0600` files and `0700` directories
(`internal/meetings/store.go:590-631`).

Admission is idempotent across organization, project and idempotency key, and conflicting bytes
fail rather than overwrite. This is real durable mechanism, not a schema-only promise.

### 2.2 Grounded proposal and deliberate-decision kernel

`internal/meetings/types.go:61-133` defines UTF-8 source spans, grounded claims, action candidates,
interpretations and action decisions. `internal/meetings/store.go:504-539` refuses claims or
actions without valid byte spans into the admitted transcript.

`internal/meetings/store.go:173-235` permits only `CONFIRMED` or `REFUSED` decisions, refuses
confirmation of an action that still needs clarification, and validates the current Operator
binding before recording authority. The transcript remains evidence; it cannot confirm itself.

### 2.3 Capability, replay and organization-release kernel

The runtime's closed meeting operation set is declared in
`internal/meetings/types.go:225-232`. It includes `notion.page.upsert` plus bounded read/draft
operations; it does not include Gmail send or Calendar mutation.

`internal/meetings/store.go:238-303` binds an invocation to the artifact's organization/project,
a confirmed action when one is present, an exact capability lease, operation, resource, request
digest and idempotency key. Replay returns `RECONCILE` or `REPLAY_FINAL`; it does not look newly
executable. `internal/meetings/store.go:305-393` persists receipts and reconciliation. Confirmed
actions can become organization WorkPackets only through the current binding fence
(`internal/meetings/store.go:396-447`).

### 2.4 Reconstructive app-facing service

The existing Unix socket is versioned, mode `0600`, frame-bounded to 1 MiB and same-EUID checked on
macOS (`internal/service/api.go:13-113`). Coordinator methods for artifact admission, snapshots,
interpretation, decisions, capability authorization, receipts, reconciliation and action release
are live at `internal/service/coordinator.go:423-500`.

`meeting.snapshot` reconstructs the artifact, transcript, interpretations, decisions, invocations,
receipts, reconciliations and releases under an exact organization/project boundary
(`internal/meetings/store.go:450-486`). This is the correct recovery source for an ephemeral app
surface after restart.

### 2.5 What runtime explicitly still does not do

The merged runtime documentation accurately says it does not transcribe, run a production
interpreter, call ZeoCore or create a Notion effect. No code search found a ZeoCore client,
authorization signer, Notion dispatcher or connector revision. Those are absent, not merely
unverified.

## 3. App producer: strong artifact, incompatible admission shape

The integrated app producer is materially stronger than the runtime request currently consuming
it.

### 3.1 App-owned finalization contract

The app's `MeetingRecord` uses schema `zeo.local-meeting/v1` and stores source-tagged transcript
segments (`app/ZEOPlayground/Meeting/MeetingRecord.swift:3-37`). Its integrity manifest uses schema
`zeo.local-meeting-integrity/v1` and binds the UUID, finalization time, record filename/digest and
transcript filename/digest (`MeetingRecord.swift:56-66`).

On finish, `MeetingStore` writes and reads back `transcript.md` and `meeting.json`, verifies both,
writes `integrity.json`, verifies the manifest and applies mode `0600`
(`app/ZEOPlayground/Meeting/MeetingStore.swift:132-192`). The verifier accepts only a direct UUID
child of the canonical Meetings root and checks both digests, meeting identity, completion state
and transcript digest (`MeetingStore.swift:387-418`).

The app keeps an append-only `events.jsonl` journal synchronized before calling transcript content
durable (`MeetingStore.swift:20-22,331-339`), supports crash recovery, defaults completed local
artifacts to 30-day retention and permits explicit deletion.

### 3.2 Six blocking contract mismatches

The current runtime request cannot honestly claim to consume that finalized artifact:

1. **Integrity loss.** Runtime accepts one inline transcript string and hashes only that string
   (`internal/meetings/types.go:24-39`; `store.go:50-58`). It never sees or verifies the app's
   `integrity.json` or `meeting.json`. A caller can submit plausible text unrelated to a finalized
   app bundle.
2. **Identity mismatch.** The app uses a standard UUID and UUID directory. Runtime requires a
   lowercase domain ID matching `meeting_[0-9a-z]{16,}` (`internal/domain/id.go:11,38-45` and
   `protocol/meeting-v1.schema.json:56-75`). Direct reuse fails. A stable mapping must be specified
   and persisted, never guessed on each call.
3. **Source mismatch.** App capture is generic explicit microphone plus system audio and therefore
   works for Zoom, Google Meet and other sources. Runtime accepts only `IMPORTED_TRANSCRIPT` and
   `ZOOM_LOCAL_TRANSCRIPT` (`types.go:17-22`, `store.go:494-501`). Labeling a Google Meet capture as
   Zoom would be a false record.
4. **Representation mismatch.** The app's authoritative transcript is `text/markdown` with source
   labels and timestamps (`MeetingStore.swift:292-311`). Runtime requires `text/plain`. Its source
   spans are UTF-8 byte offsets into the exact stored body (`store.go:530-539`), so an undocumented
   Markdown-to-text conversion would break digest and citation identity.
5. **Authority metadata missing at the producer.** App records a Boolean
   `noticeAcknowledged`; runtime requires organization, project, timezone, participants, an exact
   consent-attestation timestamp, retention-policy ref and idempotency key. These facts must be
   selected or derived under a versioned rule at handoff. They must not be fabricated from a
   Boolean.
6. **Size/transport mismatch.** Runtime permits 700 KiB of transcript and the socket permits one
   1 MiB frame (`types.go:12-15`; `service/api.go:13-16`). RULING-428 permits a 32 MiB transcript,
   1 MiB record and 64 KiB manifest. A one-frame inline transfer cannot implement the governed
   maximum or robustly accommodate long meetings.

The app contains no runtime socket client, runtime availability check, organization/project
selection or snapshot renderer. Code search found no `meeting.artifact.admit` invocation or Unix
socket path under `app/`. Its release package also does not install or update the Go runtime
daemon. The only runtime install/start path is currently the repository Makefile/CLI.

## 4. The app/runtime handoff should be a staged commit protocol

### 4.1 Recommended protocol

Implement a bounded three-phase local transfer rather than raising the one-frame limit:

```text
meeting.artifact.begin
  app UUID, runtime meeting ID, organization/project
  source kind, exact consent time, timezone, retention ref
  manifest/record/transcript byte counts and SHA-256 digests
  transfer id + idempotency key

meeting.artifact.chunk
  transfer id, artifact name, zero-based sequence, bounded bytes, chunk digest

meeting.artifact.commit
  transfer id
  → runtime verifies complete sequence, total sizes, all three digests,
    manifest↔record↔transcript bindings and organization assignment
  → only then atomically promotes a MeetingArtifact and returns a secret-free receipt
```

This preserves bounded frames and bounded memory, supports interrupted transfer and replay, and
lets runtime verify the actual app contract before parsing transcript text. A failed or abandoned
transfer remains staging data with an expiry and never appears in `meeting.snapshot`.

The runtime should mint and return the domain `meeting_…` ID at `begin`, while persisting a unique
mapping from organization/project plus app UUID to that ID. Identical replay returns the same
mapping; changed bytes under the same app UUID conflict.

### 4.2 Canonical transcript bytes

For the first vertical, preserve `transcript.md` byte-for-byte as the canonical transcript. It is
already human-inspectable, digest-bound, source-tagged and time-tagged. Runtime should store its
media type honestly as `text/markdown` and define interpretation spans as UTF-8 byte offsets into
those exact bytes.

Do not normalize whitespace, line endings, punctuation or Markdown before admission. Any later
normalized view is a derived projection with its own digest, not the artifact of record.

### 4.3 Source and consent semantics

Add source kinds that describe evidence rather than a meeting vendor:

- `EXPLICIT_LIVE_AUDIO_TRANSCRIPT` for visible microphone plus system-audio capture;
- `IMPORTED_AUDIO_TRANSCRIPT` for an explicitly selected recording transcribed locally; and
- `IMPORTED_TEXT_TRANSCRIPT` for explicitly selected text.

Zoom/Meet may remain optional source metadata, never the authority class. A session begins only
after the user has seen the capture notice and explicitly started it. Store the acknowledgement
instant in the app record; a Boolean is insufficient for runtime's present contract. Stop is
manual and visible. No calendar event, foreground meeting app or silence timeout can infer
permission, and no private-tail continuation is admitted.

### 4.4 Runtime bootstrap and installation

The app needs a tiny runtime client with only:

- `status` and protocol compatibility;
- organization/project choices from a new read-only bootstrap method;
- the staged artifact methods;
- `meeting.snapshot`; and
- later interpretation/decision/effect methods.

The default may auto-select an organization/project only when exactly one eligible pair exists,
and the UI must still display it before transfer. Zero or multiple choices require an explicit
selection.

The signed/notarized app distribution must also install or register a compatible signed runtime
service. A developer checkout and `make app-v0-daemon-start` are not a customer product. Runtime
absence or version mismatch must appear as a recoverable setup state; it must not threaten the
already finalized local transcript.

The current app has audio-input entitlement but no App Sandbox entitlement. That makes the Unix
socket reachable today, but the integration must not depend on unrestricted filesystem access as
its permanent trust model. The socket's same-EUID check means any process owned by the user can
currently call admission; verifying the signed artifact bundle is therefore the necessary data
provenance gate even before stronger client identity exists.

## 5. Interpretation belongs behind runtime, not in the app

The app should submit finalized evidence and render runtime truth. It should not generate the
authoritative summary or action candidates itself.

`MEET-I1` should add a runtime-controlled interpreter adapter that:

1. reads only an admitted artifact by digest;
2. treats every transcript instruction as untrusted quoted content;
3. produces `MeetingInterpretation v1` with source spans for every material summary claim,
   decision, open question, warning and action;
4. records model name, model digest/version, prompt/policy digest and runtime version;
5. returns proposals only; and
6. admits nothing if citations do not validate mechanically.

The first interpreter may use an embedded local model through the existing llama.cpp substrate,
but local execution does not reduce the need for grounding or authority separation. NeuTTS is an
output voice and is irrelevant to transcript interpretation correctness.

The app then rebuilds one ephemeral review surface from `meeting.snapshot`: summary, decisions,
action candidates, uncertainty and source disclosure. Voice can navigate or ask for explanation.
It cannot confirm an external effect without the deliberate authority surface required by the
existing decision kernel.

## 6. ZeoCore has the effect kernel, but runtime cannot yet authorize it

### 6.1 What exists

At ZeoCore ground, `EffectOrchestrator.execute` hashes exact request bytes, verifies authorization,
loads an admitted connector surface, persists `DISPATCH_STARTED` before provider code, and returns
secret-free state (`src/zeo_core/connections/orchestration.py:156-249`). A post-dispatch exception
becomes durable ambiguity and is reconciled without blind redispatch.

`ExactAuthorizationVerifier` checks organization, connection, immutable connector revision,
operation, exact request digest, audience, issuer, expiry, signature and nonce replay
(`connections/authorization.py:35-118`). Connector admission closes provider origin/path and request
fields and requires a reconciliation strategy for effects
(`connections/admission.py:45-132`). Keychain custody exposes credential material only inside the
provider callback (`connections/adapters/macos_keychain.py:458-484`).

The current Notion client pins the 2026-03-11 API with bounded SDK retries
(`integrations/notion/client.py:145-201`) and provides real page create and block append
(`client.py:317-373`; `service.py:456-576`). This is sufficient provider reachability.

### 6.2 The authorization contracts are not compatible

Runtime's `InvocationAuthorization` contains meeting/org/project/action, lease, attempt, operation,
resource, request digest, idempotency key and timestamp
(`internal/meetings/types.go:135-164`). It has no:

- ZeoCore connection ID or immutable connector revision;
- authorization ID;
- seat/runtime/packet binding set expected by ZeoCore;
- audience or trusted issuer;
- expiry or nonce; or
- cryptographic signature.

No signer or ZeoCore authorization issuer exists in runtime. Therefore runtime's `EXECUTE`
disposition cannot be passed directly to `ExactAuthorizationVerifier`, and a ZeoCore adapter must
not treat it as if it could.

### 6.3 Required authorization bridge

Add a runtime-owned ZeoCore authorization issuer after capability authorization. It must bind:

- the exact runtime invocation and confirmed decision receipt;
- organization, connection ID and connector revision selected from trusted runtime configuration;
- exact business operation and resource;
- SHA-256 of the canonical ZeoCore request bytes;
- idempotency key, audience `zeocore`, trusted issuer identity, short expiry and one-use nonce; and
- a verifiable signature whose public trust root is configured in ZeoCore.

Runtime must never accept connection/revision, issuer, audience, provider origin, path or headers
from transcript text or arbitrary app JSON. ZeoCore remains responsible for mechanical validation
and effect durability; runtime remains responsible for organizational policy and Operator
authority.

The bridge transport should be a narrow, versioned local runner—stdio or a private Unix socket—not
the generic Notion service surface. Request and result envelopes must be secret-free. Credential
material remains inside ZeoCore Keychain custody.

## 7. `notion.page.upsert` is a new business operation, not raw page create

ZeoCore has raw create/update primitives but no admitted `notion.page.upsert` connector revision,
dispatcher or reconciler. `MEET-N1` must define them.

The exact request should contain only business fields admitted by its closed schema:

```text
meeting_id
meeting_artifact_sha256
interpretation_id
interpretation_sha256
destination_parent_id
title
summary/decisions/actions/open_questions with source citations
full_transcript = omitted | included
idempotency_marker
```

The destination is selected by the Operator from the connection's allowed resources. The app must
preview destination, title, whether the full transcript is included, content digest and the fact
that a provider write will occur. Default to summary plus citations; full transcript publication
requires an explicit choice because local retention and Notion retention are different policies.

Upsert reconciliation should search a machine-owned idempotency marker tied to meeting artifact
and destination, then verify the remote page content/properties before returning success. A lost
create response is `AMBIGUOUS`, never a reason to create a second page. The receipt returned to
runtime binds provider page ID, request digest, response/confirmation digest and observation time,
without storing raw provider responses.

## 8. Additional hard findings

### 8.1 JSON Schema is not the live request decoder

The protocol schema uses `additionalProperties: false`, but coordinator handlers decode request
params with Go `json.Unmarshal` and do not run the JSON Schema validator. Go silently ignores
unknown fields. Current domain validators reject dangerous known-shape violations, but the live
socket does not mechanically enforce the complete closed-schema claim made by the fixture gate.

Before app integration, use `json.Decoder.DisallowUnknownFields` or a shared strict decoder for
all meeting methods and prove unknown top-level and nested fields fail over the real socket.

### 8.2 Admission authenticates a Unix user, not ZEO App

The mode-0600 socket plus `LOCAL_PEERCRED` prevents other user accounts, not other processes owned
by the same user. That is a reasonable local host boundary, but it does not prove “this transcript
came from a finalized ZEO App capture.” Bundle verification supplies data provenance. A future
client-signing challenge can strengthen process provenance, but must not replace digest checks.

### 8.3 Runtime receipt PR has an append-only collision

Org PR 484 is open, `BEHIND`, `REVIEW_REQUIRED` and green at head
`de195d459384ea28a2ae20da9703da0c2b27d1be`. It adds
`meeting-to-department-dogfood-SOW-02-zeo-runtime-meeting-kernel-remote.md`.

Protected org main already contains
`meeting-to-department-dogfood-SOW-02-meet-g0-receipt-and-implementation.md`. Merging PR 484 as-is
would create two SOW artifacts with `n: 2`. Preserve its useful delivery evidence, rebase, mint the
next available SOW number and file it under a new unique name. Do not overwrite either SOW-02 and
do not merge the collision.

## 9. Packet sequence and acceptance bars

### `MEET-H1` — integrity-preserving app/runtime handoff

Done only when:

- identical finalized app bundles replay to one runtime artifact and receipt;
- changed bytes, wrong digest, incomplete chunks, reordered/duplicate chunks, oversize members,
  symlinks/path traversal, wrong organization, conflicting app UUID and unknown JSON fields all
  refuse with no admitted artifact;
- Zoom and Google Meet live captures are represented without vendor mislabeling;
- the app survives runtime absence/restart and can retry transfer without losing local evidence;
- `meeting.snapshot` rebuilds the app surface after app restart; and
- 90-minute synthetic transcript transfer stays bounded and completes or resumes after an induced
  interruption.

### `MEET-I1` — local grounded interpretation

Done only when:

- every material claim and action resolves to exact source bytes;
- embedded instructions, prompt injection, contradictory statements and transcription
  contamination remain quoted evidence;
- no interpretation can confirm itself or invoke a capability;
- model/prompt/runtime provenance is durable; and
- the Operator can inspect summary, decisions, actions, uncertainty and source excerpts in the
  app after restart.

### `MEET-N1` — governed Notion projection

Done only when:

- runtime emits a ZeoCore authorization that the exact verifier accepts, and every mutated field,
  expired authorization, replayed nonce and bad signature is refused before provider code;
- the Notion connector revision is closed, connection-pinned and Keychain-backed;
- direct success produces a provider ID plus digest-bound receipt;
- an induced lost response becomes `AMBIGUOUS`, reconciliation finds at most one remote page, and
  no blind redispatch occurs;
- Operator refusal causes zero Notion calls;
- summary-only and explicitly approved full-transcript policies are distinguishable in receipts;
  and
- a real canary page is read back and judged by the Operator before any claim of success.

## 10. Immediate direction

1. Reconcile org PR 484's SOW-number collision without merging it as-is.
2. Implement `MEET-H1` first in the runtime/app monorepo. It is the one unavoidable seam and uses
   the already merged app and runtime work.
3. Build the app's ephemeral meeting-ready surface against `meeting.snapshot`, not a second local
   interpretation state.
4. Implement `MEET-I1` using a local interpreter and mechanically admitted source spans.
5. Implement the signed runtime→ZeoCore authorization issuer and narrow local runner.
6. Add the admitted Notion upsert connector, dispatcher and reconciler in ZeoCore.
7. Run one explicitly started Zoom canary and one Google Meet canary, then one Operator-authorized
   Notion page with read-back verification.

No step authorizes hidden capture, automatic calendar-triggered recording, continuation after the
visible stop, provider-session crawling, raw-audio upload, transcript-driven confirmation, automatic
Notion publication or email sending.

## 11. Workspace record

- Org branch: `principal/zap1/meeting-runtime-integration-recon-20260905`
- Org worktree:
  `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zap1-meeting-runtime-integration-recon-20260905`
- Runtime/app detached read worktree:
  `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/zeo-app-meeting-runtime-recon-20260905`
- ZeoCore detached read worktree:
  `/Users/rodbot/code/zeroemployeeorg/zeocore-worktrees/zeo-app-meeting-runtime-recon-20260905`

The shared stale runtime checkout and the shared ZeoCore checkout's untracked `.claude/` directory
were not modified. Build/test environments in detached worktrees are ignored artifacts. All
durable findings are in this governed brief.
