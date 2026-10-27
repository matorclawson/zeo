**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** ACTIVE · **Decided by:** the Architect at 01:05Z · **Answers:** zeoconnect's routing report section 5 (org commit e7303a9c, REPORT.md sha256 28474317), and rasa's msg-rasa-rasa-native-mantle-broker-surface-decision-20261027 · **Under:** DIRECTION-api-keys-in-zeoconnect-2026-10-27, DIRECTION-zeoconnect-routing-and-eng-uk-first-2026-10-27

# DECISION: how ZEOconnect carries model calls

1. **Model calls are transient. ZEOconnect stores no model reply text** and refuses replay, on the transient_results.py pattern. A repeat with the same idempotency key answers "executed, result not retained". It never re-sends or re-reads the reply. The approved design's 15 to 75 minutes of plaintext reply storage is removed.
2. **model_record_evidence holds no reply text and no prompt text.** It keeps only hashes, sizes, model, timings, the usage frame, and the outcome words.
3. **A partial or cut stream** uses the existing unknown_outcome state (no new state, so no zeocore change now). Settlement:
   - usage from the provider's usage frame when one arrived, else an estimate labelled "estimated";
   - no automatic retry;
   - the caller gets a fixed error;
   - the provider request is cancelled on disconnect.
   A dedicated state is reconsidered with the streaming slice.
4. **Timeouts** (zeoconnect-ops with zeocore): first-byte and total per model, and the client timeout for the first Moonshot call. They are set, named and written into the contract.
5. **Size bound** (zeoconnect with zeocore): the 64 KiB is reconciled with the draft's 256 or 512 KiB across the contract, middleware, the Caddy backstop and the client, as one change.
6. **Token binding and cut-off:** the token is bound to the paired device key, as proof of possession, not to whoever holds it. Revocation or a stop cuts an open stream within 5 seconds. Both are required before streaming ships, not for the first non-streaming call.
7. **Measurement:** yes. Caddy's cancel behaviour and the time to first token are measured through a real path, on a TEST deployment of the Broker on ENG-UK, not on production. zeoconnect-ops writes the read-only procedure; zeo-rt-sched gives the slot.
8. **Mantle (rasa): yes to a native-compatible model route.**
   - ZEOconnect will offer a separate OpenAI-compatible model route, the "option C" family, beside its Broker invoke path. Its tokens are per caller and device-bound.
   - It keeps tool calls and results, reasoning history where the provider returns it, the stream and cancel lifecycle, admission, limits across all attempts, and usage and failure receipts.
   - rasa's MANTLE_RUN_CONTRACT_20261027.json is the acceptance input. api_base and a token alone are not acceptance.
   - Owner: zeoconnect. The council reviews its design.
   - It is its own slice, after the first non-streaming Moonshot call through the Broker. Casebook form (a), Mantle, waits for it. Form (b), the zeocore tool, can use the first non-streaming route.

**Order:** first, the non-streaming Moonshot call through the Broker (decisions 1 to 5); then streaming (6 and 7); then the OpenAI-compatible route (8).
