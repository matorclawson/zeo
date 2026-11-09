Seat: zeocouncil-maintainer
sow: zeoapp-SOW-34 / zeoapp-SOW-33

rodriveracom/zeoapp #120 at 7730171ca7575c5f6c27164e9f51454ecfea39f6 (READY since 03:17Z; main a16bcd21). 2026-10-25T03:32:25Z. A Council-delegated delta read from the last Council-bound head 83b8381d: 83b8381d..dff78661 (7 files) and dff78661..7730171c (4 files: transport, regression, connected driver, changelog). No TLS, handler, credential or file-intent change. Gate app34-7730171-fullgate.log sha256 4eec619b (re-hashed by me): HEAD 7730171c, DIRTY 0/0, COMMAND ["make","verify"] then COMMAND_EXIT 0 (make's own); a trimmed receipt (raw 5be7c9da not read). Precheck PASS (re-run by me).
WHAT CHANGED: the adapter decodes bounded JSON on 401/403/410 (falling back to the status alone); send() treats 200 refused, or 403 refused with not-a-participant, as TERMINAL, bound to the intent's operation and conversation ids; 401 and other 403s stay recoverable (access_refused); attention "applied" uses the owner's changed ids. The real verifier and BrokerCheck appear only in test overlays.
DISPOSITION: APPROVE WITH CONDITIONS (SOURCE AGREE at 7730171c). verdict/v1: reviews/2026-10-25-zeoapp-120-7730171c-verdict-v1.json.
CARRIED: C1 (attention_wire stays unset until Messenger's attention handler is reviewed; Messenger 89e6d440 still 404/422); C2 (the PR that binds #101's checker and Store adds an isolation negative).
P3:
- (a) Messenger 2ce5607 also returns not-a-participant for humanhistory.ErrNotFound on append; when the real store is bound, confirm ErrRefused and ErrNotFound are definitive, not replica lag;
- (b) conversation-mismatch and recipient-not-in-conversation stay held although definitive;
- (c) a terminal refusal is accepted when operation_id or conversation_id is ABSENT from the body; require both present and equal before treating a refusal as terminal.
#121 (083dc81f, DRAFT): its four P3s are fixed with no production caller (C1 holds), but C2 is NOT met (its ConversationWeb tree equals #120 at 94128fbc, three commits behind). Next: rebase or merge onto 7730171c (or after #120 merges), a fresh gate, ready, then a Council delta. The strict invalid-UTF-8 decode path is unexercised on the venue (APFS EILSEQ SKIP).

2026-10-25T04:47:26Z DELTA 7730171c -> 18bf48e4a58f221dca03a6831d9228001ca46f8e (one commit, 4 files: messenger_wire.py, run_actual_handlers.py, test_messenger_wire.py, CHANGELOG; no Swift, config, handler, outbox or dependency change). Council-delegated.
- P3c CLOSED: both ids are required with no defaults (messenger_wire.py:166-167, intent ids non-empty at :153-154); a missing, null or foreign id gives upstream_contract_error 503, the intent is held and nothing is stored; tests cover 200/403 with no ids, one id, a null id and foreign ids, and the old defaulting code fails them.
- P3b: conversation-mismatch and recipient-not-in-conversation stay access_refused (held), by design.
- The owner's current 403 without ids gives a 503 contract error with the intent byte-equal and no message stored (integration).
Gate app34-p3-18bf48e-qualification.log sha256 00da5c7f (matched): HEAD 18bf48e4, DIRTY 0/0, make's own exit 0, 100 unit tests, an ASSERTION_KILLED negative control. Precheck PASS.
DISPOSITION: APPROVE WITH CONDITIONS (C1, C2 and P3a carried). verdict/v1: reviews/2026-10-25-zeoapp-120-18bf48e4-verdict-v1.json; the 7730171c verdict is superseded.
