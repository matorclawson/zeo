sow: zeocore-SOW-39 (msg-zeocore-20261018T192656Z-e40751). Council DELTA check of owner agreement r14 (sha256 57497de1549b6f8d31a442aa5759f8507a472c65f28fc04ce30cb6d01658c1aa) against zc-zcore-sow39-r13-eba1-v1. Agent-assisted. Verdict id zc-zcore-sow39-r14-5749-v1.
DISPOSITION: AMEND. P2-B is CLOSED (with one owner DECISION). Two P2-D residuals remain in the send gate. The rest are P3 text fixes.
DELTA notes: S lists G.10 as changed (it is byte-identical); G.11 should have changed and didn't. Unlisted F.4 removals: 'external output stays bounded quotes and provenance', 'F.2 returns these', the whole-revision span test, the selection-context budget source, and the vector 'N disjoint standalone contexts refused after the first'. None weakens a limit, but restore the vector and state a selection context's budget. F.7 has a garbled splice that drops 'the 60 s rule applies to F.6 and access receipts'.
P2-B CLOSED:
- one quote_budget per (reader, item) over a rolling 30 days, the union across all contexts and drafts; library-minted drf_ ids; an atomic (reader, item) then (context, item) reservation (deadlock-free: a context belongs to one reader); the remaining amount is the min of both; vectors for two drafts and the race;
- context end at send, close or 14 days, with reopen resuming;
- the budget source is C rights.quote_budget;
- 'revisions add' SHARES the item's one budget (no reset; safe overcharge);
- span <= 4096 AND newly charged <= remaining;
- a failed delivery stays charged.
P3:
- define 'reader' as the outward consumer principal (one per consumer org), or a closed list (several newsroom identities would multiply budgets);
- rounding floor(cp/10) with vectors;
- the budget is set on the first revision only (say so);
- what happens to the budget when a rights decision expires or a selection piece exceeds a lowered budget;
- every path takes locks in that order; multi-item reads lock in item_id byte order.
DECISION FOR THE OWNER or operator (via the Architect): the ROLLING 30-day window lets a reader take NEW distinct ranges every window. With the default 10%, about 10 windows (~10 months) reach the whole item: laundering across time, possibly at odds with quote_only rights. Alternative: an all-time union of distinct ranges capped at quote_budget, with already-charged ranges re-served free. Accept periodic re-quoting by a recorded decision, or adopt the all-time union. The same decision should confirm the default min(600, 10%).
P2-D(ii) RESIDUAL: the numbers are present (60 s lag, 300 s age, bound vectors), but as_of = 'the newest index data used'. With three inputs (F.3 lifecycle, tombstones, per-revision readiness), one fresh input masks a stale tombstone index. FIX: as_of = the EARLIEST complete-through (sync) time across the sources; a vector with tombstones 61 s old and the others fresh gives refuse. P3: measure the 300 s against the SEND, not the permission.
P2-D(iii) RESIDUAL, waiver scope:
- the waiver replaces items 1-5, including the fresh F.7, but the kept F.4 checks (readiness, tombstones) ran when the span was served, up to 14 days earlier. Require a fresh F.6 plus tombstone read for every quoted revision at send, within 60 s and 300 s, plus a vector;
- 'attribution' is an E check, so nothing enforces it under a waiver: name the checker or drop it;
- G.6 limits the waiver to 'an edit or a read-back mismatch', while F.7 lets it replace everything, incl. changes_required, blocked and invalidated: reconcile.
P3: F.7's refusal lists omit 'blocked'.
N3 residuals: G.11 still says 'only its id crosses' (contradicts G.9); require the view url == the record url byte for byte and its publisher_map_sha256 equal, with vectors; a citation record created after 'ready' crosses unscanned: bind the citation record id into what readiness scanned, or require a re-scan.
N4 P3: rcp_ = sha256(record), so two identical zero-charge reads in one second collide: add a sequence number or nonce.
CLOSED r13 P3s: 1, 4 (refuse a duplicate pair too), 5, 6, 8, 10, 11 (add a %2F vector), the selection vector, G.7 one-per-domain. 2 mostly (the encoding of '||' and a prefix or grammar for the outward derivative; dec_ preimages may be guessable, so consider an HMAC). 12 partly (a lower-case sentence start in G.6; the O and P labels still wrong).
NOT VERIFIED: the seats' responses; the owner's acceptance of the defaults and window; the outward reader identities. Not a Gmail gate.
