---
ruling: 428
title: "Explicit business meeting artifact admission"
authority: operator
scope: "program:meeting-to-department-dogfood"
status: ACTIVE
landing_commit: self
binds: [meeting-to-department-dogfood]
binds-class: stream
genre: ruling
created: 2026-09-05
updated: 2026-09-05
requested_by: meeting-to-department-dogfood#1
conformance: "The meeting-to-department stream admits only a complete digest-verified zeo.local-meeting-integrity/v1 artifact created by an explicit user capture or import, rejects every provider-session source and hidden or inferred capture, and grants no downstream effect without a separate scoped approval and receipt."
---

# RULING-428 — MEET-G0 explicit business meeting artifact admission

## 0. Disposition

**APPROVED WITH A CLOSED ADMISSION BOUNDARY.** The meeting-to-department program may admit a
finalized business-meeting transcript that a user explicitly recorded or imported through ZEO
App. This permission does not extend to provider-agent session transcripts, hidden recording,
ambient listening, calendar-inferred capture, or crawling any provider-owned session store.

Admission makes the meeting artifact available for governed interpretation. It does not itself
authorize Notion publication, message sending, calendar mutation, work dispatch, or any other
external effect.

## 1. Ground

- **[BYTES-READ]** `rodriveracom/zero-employee@9053a19:docs/non-goals/R4-no-session-ingest.md`
  rejects copying Codex, Claude or Sandcastle session directories into the governed corpus and
  rejects crawling provider session storage. It identifies mutable, provider-shaped,
  secret-bearing session data as the threat and preserves only opaque runtime references and
  receipt hashes at that seam.
- **[BYTES-READ]**
  `rodriveracom/zero-employee@9053a19:docs/rulings/go-organizational-coordinator.md` preserves
  the transcript-ingestion rejection while permitting a resident organizational coordinator.
  In context, “transcript” means the provider-session material named by R4; it does not define
  or adjudicate a user-created business-meeting record.
- **[BYTES-READ]** Work PR 62 at
  `fda1d179ca741513ec26cf46ffd3e530f1d16b22` implements explicit microphone and system-audio
  capture plus explicit recording import. It finalizes `meeting.json`, `transcript.md` and
  `integrity.json`, with schema `zeo.local-meeting-integrity/v1` and SHA-256 bindings for both
  finalized artifacts. Its verifier fails closed on a changed transcript.
- **[OPERATOR-DIRECTED]** On 2026-09-05 the Operator made reliable, local-first microphone,
  system-audio and imported-recording transcription the next product goal, followed by governed
  zeo-runtime and ZeoCore processing and optional user-authorized Notion publication. The same
  direction forbids treating capture as invisible infrastructure: the user starts it, sees it,
  stops it and retains the local transcript.
- **[INFERRED]** A business meeting deliberately supplied by the user and bound to an
  organization is different in provenance, authority and threat model from a model provider's
  internal execution transcript. Preserving that distinction admits the requested product
  without reopening R4.

## 2. Closed admission predicate

zeo-runtime may admit the artifact only when all of these are true:

1. The user explicitly initiated the ZEO App capture or selected an imported recording. A
   calendar event, foreground application, detected voice or prior consent never starts capture.
2. The capture surface remained visible, supplied independent microphone and system-audio
   truth, exposed Stop, and recorded the user's participant-notice confirmation.
3. The local session is finalized as complete. Interrupted or still-recording directories are
   recoverable app state, not admissible runtime artifacts.
4. The target is a direct UUID-named child of the canonical local meeting root. Symlink,
   traversal, indirect and provider-session paths are rejected.
5. `integrity.json` has schema `zeo.local-meeting-integrity/v1`; its meeting identifier,
   canonical finalization timestamp, filenames and SHA-256 digests reproduce against
   `meeting.json` and `transcript.md` before any content is parsed or stored by the runtime.
6. The artifact is assigned to one explicit organization at handoff. Missing, unknown or
   conflicting organization identity fails closed; no default organization is inferred.
7. Admission accepts only the manifest, meeting metadata and finalized transcript. The original
   imported recording, raw audio, model-provider logs, credentials and unrelated local files do
   not cross the boundary.
8. The bounded v1 envelope permits at most 64 KiB for `integrity.json`, 1 MiB for
   `meeting.json`, and 32 MiB for `transcript.md`. Oversize input is refused before allocation or
   content interpretation. A future larger format requires a new version and ruling.
9. One organization plus meeting identifier plus manifest digest is the idempotency identity.
   Replaying identical bytes returns the prior receipt; conflicting bytes under the same
   identity are quarantined and never overwrite the admitted record.
10. Successful admission emits a durable receipt containing organization, meeting identifier,
    schema version, manifest digest, source artifact digests, admitted byte counts and runtime
    record identity. The receipt contains no transcript text or credentials.

## 3. Preserved prohibitions

R4 and the Go coordinator ruling remain fully in force. No component may:

- enumerate, read, import, summarize or persist Claude, Codex, Cursor, Sandcastle or other
  intelligence-provider session directories, transcripts, traces or private logs;
- relabel a provider-session export as a business meeting;
- copy a meeting transcript into git or the Zero Employee governance corpus;
- start or continue capture invisibly, from calendar presence, from detected speech or after the
  user stops it;
- record a private post-meeting tail after explicit Stop;
- treat participant notice as permission inferred from an invite;
- accept a manifest merely because the filenames exist, or parse transcript content before
  digest verification;
- send raw audio or transcript content to a network service as part of admission; or
- let discovery of a ZeoCore capability grant authority to invoke it.

The local app can retain and recover its artifact under its declared retention controls. The
runtime may store the admitted, organization-scoped record in its own protected data root. That
record is organizational product state, not governance-repository content and not a provider
resume substrate.

## 4. Downstream authority

Interpretation is proposal-producing work. Each summary claim and action candidate must cite
source spans in the admitted transcript. Unresolved ambiguity enters an explicit clarification
state; it is not guessed away.

Notion projection requires a separately visible preview, an explicit user authorization naming
the destination, a scoped capability lease and an idempotent external-effect receipt. Admission
never implies publication. Gmail remains draft-only under the MEET-0 capability set, and no
message may be sent. Only separately confirmed action candidates may become governed
WorkPackets.

## 5. Review and execution order

This Operator-authority ruling is binding during the declared Principal-only workflow pause.
When Master and Sparring return, they must review the implemented predicate and evidence at the
then-current exact heads; that review may sharpen the mechanism but cannot retroactively widen
the source classes admitted here.

The cleared order is:

1. merge the exact-head app implementation after its required repository approval;
2. implement the versioned meeting contract and known-bad admission probes in zeo-runtime;
3. implement the narrow ZeoCore capability runner and idempotent Notion projection;
4. expose interpretation, clarification, preview and receipts as ephemeral ZEO App surfaces;
5. prove a sanitized fixture; and
6. run a private Operator-controlled meeting only after the signed app passes live capture.

## 6. Minting-tool limitation disclosed

`zeo mint ruling` reserved the unique RULING-428 path and generated its canonical stub, but the
installed tool hardcodes `authority: master`, `scope: org`, empty `binds` and empty
`requested_by`. It exposes no ruling-specific setter; `zeo artifact set` delegates to SOW
validation and cannot safely populate ruling frontmatter. After reserving the number, the full
17-line stub was read and the smallest full-file replacement supplied the Operator-authority,
program-scoped fields and grounded body above. The ruling is subject to its own linter and corpus
commit gate; this disclosure prevents the tooling gap from masquerading as a clean set-verb
authoring path.

— OPERATOR direction recorded by Principal `zap1`, 2026-09-05.
