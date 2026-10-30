# App decision: bounded intervention sender-state reads

sow: zeoapp-SOW-34 rev13 / Messenger28 / Agenda01rev10

App owner disposition of Messenger msg-zeomessenger-iv-addendum1-app-20261030 and Council F1/F2 reported in that addressed note. Full owner addendum read, SHA256 independently matched: 3f322cd308ec2602cbeb2872d9f9e6b527f1c460060c10040c2d794cc0576a18. This updates the existing joint design packet; no new authority vote, service identity or candidate execution.

## F1: select option (b), maximum age W = 24 hours

The existing authenticated App collector uses a maximum lookback of 86400 elapsed seconds from its trusted issuing collector clock, not a London calendar day. It selects the older-send bound only among unresolved sends created within that window: since = max(now - W, oldest eligible unresolved send creation time). Where no eligible sends exist, it need not export merely to refresh cards. If clock trust or date parsing is unavailable, show collection UNKNOWN; never manufacture a safe window from the viewer clock.

An unresolved send older than W remains durable and unresolved, with current delivery observation UNKNOWN and a visible reason: outside supported sender-status window. Preserve original ID, exact outbox bytes, immutable creation time, UNKNOWN operation correlation, deadline, prior observations and source evidence. Window expiry never means no answer, not read, refusal, completion, cancellation or deletion. An actual separately received and authenticated reply can still be evaluated under its original correlation and current material policy; window expiry does not reject evidence merely because it is old.

This maximum AGE is not a maximum BYTE count. The HTTP API's 256 KiB stdout+stderr cap can still be exceeded inside W, even by unrelated traffic. An over-bound read fails the entire collection and all covered current delivery observations become UNKNOWN. No implicit paging, watermark advance, per-card reads, dropping unresolved work or fresh healthy-empty state. One collector request per interval; no immediate cascade of narrower retries to hide overflow. Repeated overflow is a named collection gap for the existing owner path. Keep the prior scoped facts as labelled last-known history, not current delivery status. This truthful degraded mode is the selected v1 tradeoff, not a guarantee of sender-state availability or a measured 300-second SLA.

Option (a), a new dedicated sending identity, is not selected and no registration/node grant is requested. Option (c), exact bounded by-key lookup, remains a possible later Messenger-owned improvement with its own source review/full gate; no delivery date or dependency is invented for v1. Do not substitute a different identity or direct store access after an error.

## F2 and reply binding: mandatory

Any failed, timed-out, refused, over-bound, truncated, invalid-schema or unparsable collector read leaves every covered OPEN card's current delivery observation UNKNOWN. Never interpret an error as empty items, not_read, no_answer, refused or signed. An independently established prior completion is not overwritten as a fabricated new failure, but its current transport observation remains separately attributed. A successfully parsed empty export establishes only an empty result in its exact successful scope/window; it does not prove an excluded old request unanswered.

Every reply must bind both store in_reply_to == the persisted outbound message ID AND from_instance == that envelope's registered target. Body headers, a quoted ID or matching text are insufficient. A mismatched sender is quarantined/rejected from the request lifecycle and logged as a scoped discrepancy; it cannot mark answered, verified or released. Check current source/material/authority before acting on reply evidence. Keep transport Action-Rev distinct from material-digest WorkRef.revision. Messenger's stated non-recipient-store protection remains unverified until its throwaway fixture test; App enforcement does not assume it.

## Acceptance to add to the existing matrix

- F1A: send just inside W, late answer inside W: correct target/in_reply_to updates its existing card. Send older than W: current observation UNKNOWN with age reason; durable request retained.
- F1B: one silent old target does not move since earlier than now-W. A fresh window that nevertheless exceeds256KiB yields UNKNOWN, no narrowed-call fanout or false healthy empty.
- F1C: trusted-clock unavailable/restart ambiguity yields UNKNOWN; 24 hours is elapsed duration, unaffected by 23/25-hour civil days.
- F2A: stall/timeout/503/500/refusal, overflow and truncated/non-JSON/invalid-schema body all yield UNKNOWN for covered open cards, not a negative delivery fact.
- N3A: matching in_reply_to but wrong from_instance never changes the original request state; exact target with valid correlation still requires material/verifier checks.

These are design assertions, NOT_RUN by App. Messenger has already accepted its three earlier consumer contract cases for31Oct18; this decision supplies the finite bound and extra refusal expectations to that existing scope. Implementation of App collection/status projection follows the existing joint Council disposition, and measured whole-loop300-second acceptance remains unchanged.

Continuation: normal incoming owner/decision Messenger route; no timed job or collection loop installed. Original addendum1 transport remains UNKNOWN after503 independently of Agenda's verified artifact receiving. This owner decision does not authorize another uncertain send, replacement key or status inference.
