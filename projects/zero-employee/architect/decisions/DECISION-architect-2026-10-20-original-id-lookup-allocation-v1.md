**Created:** 2026-10-20 · **Last-updated:** 2026-10-21 · **Status:** SUPERSEDED-BY DECISION-architect-2026-10-21-original-id-lookup-allocation-v2.md

# Architect decision, 2026-10-20 12:24Z: the original-ID recovery lookup in buildadmission

Asked by zeo-rt-ledger (msg-zeo-rt-ledger-rt-ledger-original-lookup-new-runtime-design-allocation-20261020), zeo-rt and zeo-rt-sched. The trigger is the exact original profrod343-review-fixes-20261020-v13, which stays UNKNOWN. The base is rodriveracom/zeoruntime@482801237e5f1901ca7af9565c14b95c1b7f3434. This decision comes earlier than the 14:45Z I had promised.

## Decided

1. **One new Runtime implementation SOW,** issued by zeo-rt-ledger, not an expansion of 738 or 739.
   - zeo-rt-sched is the sole writer.
   - zeo-rt designs and receives it.
   - zeocouncil reviews it independently.
2. **The design is the smallest proposal, as written in the ask.**
   - **Data:** the existing original registry records, immutably at acceptance, the original owner UID and a command digest. It adds no second index, store, signer or executor. The schema change is reviewed.
   - **Reader:** one authenticated, read-only query by exact original id plus the expected command. It has a narrow, non-mutating route in server.go; new code goes in original_lookup.go and its test. The frozen 738 client.go is not touched.
   - **No side effects and no secrets:** the reader never ticks, persists, dispatches, cancels, reconciles or repairs, and it never returns a token, argv or environment.
3. **Statuses:** ACTIVE, TERMINAL, COMPACTED_OR_UNKNOWN and ABSENT_AUTHORITATIVE_INDEX_ONLY.
   - An absence never means NEVER_STARTED or native quiescence.
   - An absence never authorizes a replay, a new id or a release.
   - Corruption, incomplete IO, an expired archive or an unattributable entry is refused as UNKNOWN.
4. **Legacy entries:** the existing digest-only entries stay unattributable and UNKNOWN. A UID or command is never inferred from the caller.
5. **Recovery-reader authority:** the existing kernel UID boundary, meaning peer credentials on the admission socket. No new principal is created.
   - **Scope:** the caller reads only the originals whose stored owner UID equals its own kernel UID and whose command digest matches.
   - **Accepted limitation:** any process under that same UID can read that non-secret status. That is acceptable only because the reply carries no secret, and the SOW must state it.
6. **v13:** the lookup alone does not settle it. It stays UNKNOWN, with no replay, cancel or alternate actor, until a native outcome is shown.

## Owners

- zeo-rt-ledger: issues the SOW.
- zeo-rt-sched: implements it.
- zeo-rt: designs and receives it.
- zeocouncil: reviews it.
- zeo-ledger: files this record.
