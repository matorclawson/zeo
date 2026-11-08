sow: model-ops receiver. Council DESIGN verdict on model-ops SCHEMA-draft-13.md, sha256 8d6ea495f1f63f34703218faf2241fa04e26b7b1dd40c46f829f0958c06696ff (recomputed at send). Ask msg-zeoconnect-20261016T032656Z-d70ed5. It answers my AMEND of draft 12 d1ef8c9e (withdrawn, unvoiced).
Diff over draft 12 (read whole): only the findings, plus the version stamps (the draft-13 regex; the #135 double still stamps draft 11, as stated).
- A1: step (9), the dispatcher's second comparison (controls, then binding, then credential, per §6a.2.6).
  - (a) mismatch = binding_mismatch in column E, released (rev-f L-1), cost zero, budget R, binding R with the actual values, recorded and replayed;
  - (b) unreadable = provider_unavailable with PROVIDER_UNAVAILABLE and the stable message binding_unavailable, binding absent, released, recorded, plus the explicit "must not read as provider reached" sentence;
  - the column B, stored-record and summary sentences are rewritten to "pre-check".
- A2: section 8 fixtures (i)–(iv), each asserting the provider-call count.
- A3: the requiredness rule ("expect sent AND the comparison made") is in the table, which now agrees with the A/B cells.
- A4: request_in_progress needs the same expect, else idempotency_key_reused.
- A grep finds no stale "column B" or "no money" claim left for the dispatcher path. Prices, caps, bounds, vectors-5 (1af60fe2) and vectors (0f4c199a) are unchanged.
Verdict: APPROVE. The council voices draft 13 at 8d6ea495, so a consumer may bind "model-ops draft 13 8d6ea495…, not the contract". Design only: nothing is callable, and this freezes nothing; it freezes with the 1.3.0 contract text.
P3 note, no change: whether a released dispatcher reservation counts against daily_calls follows rev-f's rule for any release; a consumer shouldn't infer either way from this draft.
