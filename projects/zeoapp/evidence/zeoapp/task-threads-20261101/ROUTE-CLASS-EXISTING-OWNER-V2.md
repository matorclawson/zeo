# Human conversation routes v2 — existing owner surface first

sow: zeoapp-SOW-34 rev15. Supersedes six-route draft. Actual Architect ans_71501ef7221c9c2a21:06:56Z: existing owner routes, operator own mailbox as delegated principal; all classes ADD to existing node admission. Messenger agreement on this concrete mapping requested before App adapter edit/activation.

| Owner route | Method | Delegation class | Current state / requirements |
| --- | --- | --- | --- |
| /v1/inbox (existing supported bounded flags) | GET | conversation.read | Existing; caller operator mailbox derived server-side from verified grant, never browser seat header; receipt list bounded, missing older messages unknown |
| /v1/messages/{id}?format=json | GET | conversation.read | Existing own inbox show only, no ACK; foreign/notparticipant refused; no arbitrary sent-body read inferred |
| /v1/sent?ids=... | GET | conversation.read | Proposed own sent IDs max50; not yet implemented/adopted; principal ownmailbox and exactoriginal correlation, no ACK/no body |
| /v1/send | POST | conversation.write | Existing; verified principal/owner routing, frozen request_id/body/recipient; no arbitrary operator identity from X-Zmail-Instance |
| /v1/reply/{id} | POST | conversation.write | Existing; target must be visible to current principal and original request ID/payload stable; need owner confirm same-key retry shape before App composition |
| /v1/ack/{id} | POST | attention.write | Existing mailbox acknowledgement only; explicit ack does not imply acceptance/completion, no auto-ACK on fetch; owner must bind target to same current principal |

No six new history/chunks/operations/attention routes requested. No legacy fixture contract transferred to real service. No claim of complete history from inbox200, and no invented pagination or message read surface. First bounded journey can show discovered task/reply IDs with explicit incomplete-history status; service owns metadata and content. Unknown original send reconciles owner-supported exact id/key semantics, no retry under a newly generated request ID. If those semantics cannot be satisfied, name the one missing operation and specific reason before adding surface.

Current identity-only delegation is insufficient. Architect ans_55eeb83065d60532 amends it to exactly conversation.read, conversation.write, attention.write; only conversation authority, adds node checks; Connect Council read still required. Verified current issuer/audience/principal/grant/check per action; timeout/refusal/unparseable check fails closed. Owner mailbox must be explicitly registered and granted; App never substitutes zeoapp service mailbox as human. GET/POST class names grant no signature/install/spend/credential/production permission. Existing App139 unverified service-seat feedback remains separate and unchanged.

Limit: ACK is mailbox read, not revisioned per-human mark-unread. App must not advertise revisioned shared attention from ACK. Paging/history completeness and mark-unread CAS remain named unavailable capabilities, outside this first minimal verifier mapping; request one concrete addition only when required by an accepted workflow.

Connect date correction:2Nov18Z means PR2 authored/gated, not a check credential. Actual credential follows merge, operator migration yes, reviewed ops line; activation ETA unknown. Messenger source/gates/verifier and principal mapping must be independently proven; no activation or install by this table.
