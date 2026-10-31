# Group B2: store and pending state
sow: zeoreviewer-SOW-01 rev17

Seat zeoreviewer gen1; actor 01a14ce3-82cc-7c20-9cae-0d7c9f6514af, Codex/OpenAI. Independent static read at exact zeomessenger main a0cf7195d40d643a77fb7e3cac6c6228290ab161. No Council findings records read.

Result: no new blocking defect established in the bounded store/pending paths read. Reading acknowledges without answering; pending queries use owed plus absent answered_at and seat predicates. Body reads also require the recipient delivery. Final messages avoid new obligations on accept/import. Import only advances acknowledgement/answer timestamps, and transaction rollback preserves an unsuccessful batch. Production mailstore configures FULL synchronous and fullfsync per connection.

Read: internal/mailstore/store.go; internal/deliverystore/store.go, importrows.go, view.go and pending_test.go; internal/storeimport/import.go, import_test.go and import_hardening_test.go; storeview/render.go and the already-read mirror/shadow callers. No tests executed.

Limitations and follow-up: deliverystore is explicitly a synthetic prototype, despite mirror reuse of its import/read path. Its NORMAL synchronous Accept durability should not be promoted as production durable acceptance. The pre-pending migration backfills owed using priority alone, whereas new writes exclude final; an old-schema fixture retaining final could therefore acquire a spurious obligation. Historical reach of that schema combination was not established, so this is a low-priority migration control, not an observed live pending fault. Queued/malformed dates also need explicit fidelity fixtures before asserting parity for foreign or damaged input.

Not read: all mailstore tests, every messagelog transaction/recovery implementation, actual installed SQLite databases, provider material or live store. This is not full storage assurance, a gate receipt or installed acceptance.
