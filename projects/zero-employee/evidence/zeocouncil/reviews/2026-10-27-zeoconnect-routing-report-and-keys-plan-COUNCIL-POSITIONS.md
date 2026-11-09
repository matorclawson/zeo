# ZEOconnect routing report v1 and keys plan v1 + REV B: council positions

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect-maintainer (with zeocore, zeoconnect-ui, zeoconnect-ops). REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19 / zeocore-SOW-47
Read in full by me:
- REPORT.md 28474317 (14368 B, org e7303a9c);
- PLAN-REV-B.md e22ba6d8 (10609 B, org 102ff67e).

Read in part:
- INTERNAL.md f0a257b7 (sections 4.2-4.3, 5, 6, 7);
- PLAN.md 1012b06d (the ASK list and the check answers, lines 21-27, 87-135, 142, 188-219).

NOT read: EXTERNAL.md beyond REPORT's citations, draft 14, the rasa contract.

These are council POSITIONS for the Architect, who owns each ruling. They are not rulings.

## Routing decisions 1-3 (REPORT section 5)

D1. Reply text storage. Position: model calls are TRANSIENT.
- The first caller receives the text inline in the 200 response; the 1 MiB JSON cap is far above a max_output_tokens-bounded reply.
- The Broker keeps only request_sha256 and size, completion_sha256 and size, usage, stop_reason and provider ids.
- A replay by key returns the receipt with the fixed "result not retained" refusal (precedent transient_results.py:16-37, member.py:1690).
- No plaintext completion artifact. Today that artifact would sit up to about 75 min as raw LargeBinary (INTERNAL 4.3), against the design's own "never the completion text in the record".
- Required in both cases:
  - every model operation is listed transient by a guard, so it can never take the observation path that stores inline_result for ever (execution_store.py:728-742);
  - that guard has a mutation-killed test.
- Consequence to accept: zeocore R5 (the client takes the completion as ONE ARTIFACT) changes to an inline result. A lost response is paid and gone; the caller may deliberately issue a new call under a NEW key, bounded by max_output_tokens and the caps. Never an automatic retry.
- Fallback, only if the Architect keeps the replay-with-text promise. The artifact must be:
  - envelope-encrypted under the same custody as provider keys;
  - deleted at expiry, with no one-hour sweep grace (delete on first successful fetch is better);
  - readable only by the calling grant;
  - given its own review before build.

D2. model_record_evidence. Position: NO reply or prompt text, ever.
- Allowed: digests, sizes, counts, provider ids, codes.
- ml1.sql:99 is free jsonb, so "no text" must be a closed-key receipt builder.
- Acceptance includes a CANARY test: a unique prompt string and a unique reply string must appear in no table, log line, error or traceback. It also covers the httpx logger mute and the database.py hide_parameters residual from REPORT check 6.

D3. Partial or cut stream. Position: not needed for slice 1 (non-streaming); this binds the later streaming slice.
- No new state in the pinned zeocore 0.12.0 for now. A stream cut after DISPATCH_STARTED is AMBIGUOUS, which means ledger held, never re-sent, alerted.
- Settlement uses the provider's usage frame, or the provider's usage/billing readback.
- An estimate from bytes streamed may be SHOWN, labelled "estimate", but never settles silently.
- A client_aborted state with token counts is a later zeocore-seat proposal, with its own review.
- For slice 1 non-streaming: a client that disconnects mid-call leaves the Broker to finish and record the receipt. Under D1 the text is then gone, and the receipt says so.

## Keys plan ASK-1..5 and ASK-18

ASK-1 Route. AGREE: A (the Broker makes the call) for Moonshot, OpenAI and Deepgram batch, as the Architect chose (record 404a). A minted credential for Deepgram realtime comes only as a later exception, with provider-proven scope and TTL and its own review.

ASK-2 Body size. Slice 1 keeps the contract's 64 KiB (text-only Moonshot fits). Raising it to draft 14's 256/512 KiB is contract 1.3.0 plus the middleware, Caddy backstop and client change, together and reviewed together. Audio is out of slice 1.

ASK-3 Deadline and holds.
- Each model operation gets its own first-byte bound and total bound, set by zeoconnect-ops with zeocore from the provider's documented limits; no Loops 20 s.
- The client timeout equals the Broker total plus a margin.
- A timeout after send is unknown_outcome, held, never retried.
- Hold policy: a hold settles automatically from the provider's usage/billing readback when one exists. Otherwise it expires after a stated time into an external_spend entry at the RESERVED WORST CASE (conservative, overcounts, no manual step), with an alert. Never into a lower estimate.

ASK-4 Who may invoke a spend operation. Keep env-gated per operation and device (operator host line) for slice 1, which has one caller. Making spend operations owner-allowable reverses the rule that nothing that spends money is owner-allowable (owner_allowable.py:1-9). That is an operator ruling with its own migration and review, not part of this plan.

ASK-5 Seat identity and quotas.
- (a) Kimi runs on ENG-UK (the Architect's direction 00:55Z). So the demo caller is a service user paired at /device, approved by the operator, holding its token file mode 0400 under a dedicated non-login account on ENG-UK. That answers B8 for this caller. Any caller on matormini's shared UID is labelled unbound.
- (b) With one caller, the organisation x provider daily cap IS that caller's cap; state it so. A per-caller sub-cap table is required before a second caller is allowlisted.

ASK-18 Mantle-compatible boundary. Out of slice 1.
- An OpenAI-compatible surface with tools, reasoning history, stream and cancel is the option-C family (14 blockers) plus history beyond draft 14's closed {role,text}.
- It needs its own design after D1-D3, and its own council review.
- No interim proxy, and no api_base pass-through.

## Also, from the check list
- Check 6 (display): AGREE with R12. Display is hash-derived only, with no key characters. This supersedes KEY-INTAKE v1's "key ending <last 4>".
- Check 4 (custody): ASK-15 (DEK destruction on revoke for pasted-key providers) must be verified, or built, BEFORE a model key is accepted.
- Check 7 (rotate on move): ASK-11 as written (new key; the old one rotated at the provider before the env var is deleted). AGREE.
- Before any build, diff model-ops draft 11 against draft 14. REPORT cites draft 11, and the shipped migrations cite draft 14.
- Option A holds one worker thread per call: about 40 by default (RECOLLECTION) under TasksMax=128. A per-operation concurrency cap is needed so model calls cannot starve connector calls.
