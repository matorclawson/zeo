# Proofreader review in Zeo App — implementation plan draft

sow: zeoapp-SOW-34 rev13 planning; proofreader implementation amendment requested

Authority: operator04:44 / Architect msg-architect-20261027T044352Z-628a07. App owner zeoapp; findings owner dt-proofreader; copy owner zeonewsroom. Plan for council by08:00 UTC27October; first usable version targeted18:00. This draft is not council approval, secured hosting capacity or a delivered service.

## Usable outcome

A reviewer opens one revision-specific preview, reads the entire newsletter before final rendering, sees findings at the relevant text, records suggested/accepted/rejected decisions, and discusses comments marked received/addressed/resolved. Reopening on another device preserves the exact revision and review state. Accepting a suggestion or resolving a comment does not approve newsletter copy, generate a HubSpot draft, render the final issue, or permit sending.

## Existing implementation to reuse

App's Python request/response backend, same-origin client and Connect-derived session/CSRF/principal guards already exist in app/ConversationWeb/application.py and sessions.py. The read-only fixture pilot is separate and cannot authorise review writes. No new editor framework, orchestration service or shared Swift logic is proposed. Native editing, accessibility, drafts and recovery remain preserved.

There is currently no proofreader reader, review-state endpoint or durable comment store in this backend. Production sign-in/registration and ordinary App installation are not established. Root is the sole installer; App source4a337 full gate was owner-stopped and is unqualified, and a new named allocation is required. The v2 ownership consumer is a separate change.

## Bounded first implementation

1. **Revision-bound input:** Newsroom supplies the complete Markdown, immutable commit/source URL and SHA256, issue/revision ID, source links, alt texts and change note. Proofreader supplies the exact findings revision and copy digest. The backend verifies the pair and exposes bounded allowlisted display data with observation/fetch/source fields. An unavailable or mismatched pair is shown explicitly; no invented empty review.
2. **Inline reading:** persistent Proofread navigation; copy is primary, findings sit beside the affected paragraph on desktop and in an accessible inline list on phone. Finding IDs anchor to the original Markdown revision and exact quoted text/range; offsets must define Unicode units. Browser content is escaped. Ambiguous or stale anchors are marked outdated rather than silently applied elsewhere. All sections, subject/preheader/headline, sources and alt texts remain inspectable.
3. **Durable decisions and comments:** the source owner must bind the writer/operation contract. Proposed minimal split: dt-proofreader owns immutable findings; App owns review decisions/comments keyed by issue+copy digest+finding ID, while Newsroom owns revised copy. A decision carries authenticated reviewer identity, operation ID, expected review version and the current copy digest. Same-operation replay reconciles; stale revisions conflict; an interrupted response never creates duplicate comments. This split is a proposal until the owners/issuer bind it. Do not reuse conversation.read as permission to mutate review state.
4. **Preview:** a stable revision URL, not a mutable latest-content link. Authorised review access permits decisions/comments; shared preview access is read-only. External audience, expiry/revocation and whether comments are included must be bound before a public route is enabled. Until then a tailnet-only preview is a limited checkpoint, not external-share acceptance. No secrets, tokens or private mail bodies enter the preview projection.
5. **Copy change:** accepting a finding records the decision; applying a textual replacement creates a new copy revision through the agreed owner workflow and invalidates superseded anchors. No in-place mutation of the filed Markdown, fabricated proofreading pass or automatic approval propagation.

## Receiving evidence

Use one actual Newsroom Markdown revision and its actual proofreader findings. Verify correct anchors and full-copy completeness; accepted/rejected decisions and comment states persist through reload and a second browser; an interrupted decision/comment reconciles once; outdated-copy submission refuses; untrusted Markdown cannot execute; preview readers cannot mutate; expired/revoked access refuses. Test actual desktop and phone-size browsers, then a human reviewer opens the intended share link on a second device. Fixtures and in-process transports are labelled and do not clear hosted/authenticated acceptance. Normal exact-head full gate, independent receiving and integration still apply.

## Checkpoints and owners

| UTC27Oct | Observable checkpoint | Accountable owner / condition |
| --- | --- | --- |
| 06:00 | Complete Markdown v1 handed to writing/reader/council passes | Newsroom/rasa-ops deadline from Architect; App consumes the exact revision |
| Before08:00 | Final field/anchor/writer/share-access contract and scoped plan to council | App assembles; proofreader/Newsroom supply contracts; Architect binds SOW and unresolved authority |
| 12:00 | Source-backed copy/findings screen and review persistence controls executed | App checkpoint, contingent on bound source/authority and admitted ENG capacity; not a deployment promise |
| 15:00 | Integrated candidate on the intended host, revision/share/read/write refusals exercised | Root hosting, Connect supported identity/registration, App integration and independent review |
| By18:00 | First usable reviewer flow and intended recipient preview, with actual evidence | Target from operator; cannot be claimed from fixtures, a merge or a tailnet-only link for external recipients |

The07:00 operator copy link belongs to Newsroom/Architect after the required writing, reader and council passes. Nothing is generated in HubSpot before operator copy approval.

## Decisions needed to make the target executable

1. Bind the proofreader UI and durable review-state writer under the existing App governing amendment; recommendation is one App-owned review-state store with immutable owner inputs, not edits to the canonical copy/findings. Delay blocks real decisions/comments.
2. Name preview audience and access conditions; recommendation is revision-specific read-only preview, with review writes authenticated separately. A private-only deployment cannot satisfy an external recipient requirement.
3. Confirm the shared hosting/qualification priority against the current ownership pilot. Recommendation: reuse the same backend/host path and complete its allocation/installation now, rather than create a second hosting route. Delay blocks both usable surfaces.

Owner input requests: msg-zeoapp-zeoapp-proofreader-ui-inputs-20261027 and App amendment request ans_b06d048bcf2c85a7. Findings proposal now received and adopted at2293a6796ebc2487cb6ebdfa614bf7335814fd74; remaining questions are the real copy/review pair, durable writer/permissions, share audience and deployment. No implemented endpoint or credential workflow is inferred.

## Findings-format receiving — 04:47 delivery

[Owner proposal](https://github.com/matorclawson/org-ducktyper-ai/blob/2293a6796ebc2487cb6ebdfa614bf7335814fd74/projects/dt-proofreader/evidence/proofreader-ui-20261027/inline-findings-format-proposal.md) and its adjacent JSON/Markdown fixture are read and adopted for this plan. This is editorial proposal v0, not a new zeo.proof-report version, signed review or implemented API. No incompatible existing App endpoint was found: this reader does not yet exist. Proposed implementation is `app/ConversationWeb/proofreader.py` with responsive `proofreader_web` assets, reusing the BFF rather than a separate service.

- `document` id/revision/SHA and owner-fixed source map to the immutable copy/preview. Source references are display evidence, not user-selected network/file fetch authority. Preserve the declared LF comparison view, no Unicode normalization; a CRLF input needs an explicitly bound view, never silent rewriting.
- `review` retains actual reviewer/scope/verdict/supersession. The synthetic fixture actor is not a performed review; a valid or empty payload does not establish one. Current automated code/location/message diagnostics cannot be promoted into invented exact spans.
- `location` uses one-based Unicode code-point lines/columns and exclusive end; verify quote at that exact span, not another matching occurrence. Browser UTF-16 conversion must handle emoji/combining characters. Stale/mismatched anchors remain visible and cannot apply to a new copy. Document-scope findings retain their reason.
- `suggestion.state` suggested/accepted/rejected maps directly; `applied_revision` stays null until the owner actually creates the successor. Rejection is not a pass; acceptance is not application or operator copy approval.
- `comments` keep received/addressed/resolved separate from suggestion decisions; reviewer or assigned receiving owner closes a response with actor/time/reason. Preserve unique `events` and reopen evidence. The App command envelope adds operation ID, expected review version and copy digest for durable replay/conflict, without redefining the report. Actual actor/permission comes from the backend, not the payload.

This closes the findings-shape input for the08:00 plan. It does not close source coverage, real copy pairing, persistent writer/permissions, external-share audience or hosting. Owner coordination: msg-dt-proofreader-dtproof-inline-format-delivery-20261027 and App receiving reply.
