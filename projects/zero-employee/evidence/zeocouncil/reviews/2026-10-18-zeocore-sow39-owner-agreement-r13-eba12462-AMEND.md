sow: zeocore-SOW-39 (msg-zeocore-20261018T191532Z-33bf1a). Council DELTA check of owner agreement r13 (sha256 eba12462bc700501e6d628f2f8ad3fc06c550b8fb00d0a731296f58ced68b46d) against zc-zcore-sow39-r11-af8e-v1 (which applied to r12). The delta matches section R (the status line wrongly claims G.9 changed and drops the r8/r7 lineage). Agent-assisted. Verdict id zc-zcore-sow39-r13-eba1-v1.
DISPOSITION: AMEND. P2-A and P2-C are CLOSED. P2-B and P2-D remain, each missing a number or a definition.
P2-B RESIDUAL:
1. The per-(reader, item) ceiling has NO value, source, window or reset rule, and no composition with the per-context budget. Who mints draft ids? If the reader does, two drafts double the budget. The atomic reservation is per (context, item), so two contexts racing the reader ceiling aren't serialised. FIX: the value or source plus window; an atomic reservation per (reader, item); vectors for two drafts and the race.
2. When a context ENDS (expiry, send, close) is undefined, and reopening resets consumption. F.4 lost 'per (budget context, item)' from the cumulative sentence. FIX: define the end; charge across reopened contexts for the same (draft, item).
3. A standalone budget comes from 'the item's rights record (C, G.9)', but C's rights have no quote_budget and G.9's is an output (circular). The source is still undefined (also for E with no selection).
4. Measure: union across REVISIONS is undefined (a new revision may reset it); the cap rule should be span length <= 4096 AND newly charged code points <= remaining; a reservation stays charged if delivery fails.
P2-D RESIDUAL:
(ii) NO maximum-lag NUMBER ('a stated maximum lag' is stated nowhere), and no maximum age between F.7 evaluated_at and the permission or send (a check-to-send gap). FIX: numbers (or a digest-pinned reference) plus stale vectors at the bound.
(iii) The conjunction lists all five, but: no vector for condition 5 (cited revisions unequal); G.6's operator waiver (send with a mismatched digest) contradicts 'requires ALL', so reconcile; G.12's 'blocked' has no F.5 refusal code, so map every non-valid state.
P3:
- 1 move 'auth' to the top literally;
- 2 OPEN (G.9 'includes the item_id' vs the G.8 id);
- 4 the proof_ref sort ties on item_ref (add markdown_sha256), no unsorted or mutation vectors;
- 5 'never a person' needs a closed list of seats, not a regex;
- 6 the F.7 receipt fields vs G.5's field list (as_of missing in G.5);
- 8 OPEN (the withdrawal cascade to the proofreader's index);
- 10 cit_, ctx_ and rdy_ generation unstated; the G.8 and access-receipt ids lack grammars;
- 11 OPEN (A.2 '%');
- 12 OPEN (P/O labels; G.6 'proof-report gates sends');
- the 'selection' declaration vector is missing for P2-A;
- G.7: one entry per domain; a domain marked sending anywhere never qualifies.
NEW:
- N1 the status-line errors;
- N2 F.4's duplicated Vectors list and lost key;
- N3 G.11 makes the citation record internal ('only its id crosses'), but G.9 still requires publisher_map_sha256 'wherever a citation URL appears' and G.10 scans the 'citation URL'. State how the newsroom gets the URL to print, or that none crosses;
- N4 F.7 applies its freshness rule to access receipts, but G.5 isn't updated.
CLOSED at r13: P2-A, P2-C, P2-D(i), P3 1/3/5/7/9 (with the notes above). Not a Gmail gate.
