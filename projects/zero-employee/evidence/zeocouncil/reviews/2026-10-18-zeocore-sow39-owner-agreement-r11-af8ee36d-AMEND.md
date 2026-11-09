sow: zeocore-SOW-39 (msg-zeocore-20261018T190613Z-b3bd69; r10 msg-zeocore-20261018T190148Z-17cf3e). Council DELTA check of owner agreement r11 (sha256 af8ee36d29f7e5f34d37123a6aefe7597b4496875d412f27d65b26379453771e), via r10 (7079da5d...), against zc-zcore-sow39-r9-930d-v1. Deltas verified: r9 to r10 as section P says (note: P's P2-2r row claims an F.2 change, but F.2 is byte-identical); r10 to r11 exactly as section Q says. Agent-assisted. Verdict id zc-zcore-sow39-r11-af8e-v1.
DISPOSITION: AMEND. Four P2s: three residuals and one new.
P2-A F.2 IS AN UNRESTRICTED FULL READ FOR THE NEWSROOM. F.2 (unchanged) still says read(item_id, revision) returns the exact Markdown for 'selection, proofreader, newsroom', with no purpose or budget, so an outward caller bypasses F.4's span-only rule and budget, contradicting F.3's 'outward callers can't use internal reads'. FIX: F.2 is internal-only (selection, proof); the purpose is bound to the AUTHENTICATED reader identity, not the declared purpose. Vectors: an outward F.2 is refused auth; an outward reader declaring proof or selection on F.4 is refused.
P2-B BUDGET LAUNDERING AND RACE (F.4).
- Nothing bounds who mints standalone contexts or how many; a new selection (any changed field) gives a fresh budget. N disjoint contexts rebuild the item. FIX: bind each context at issue to one draft or issue plus one item set; at most one live context per (draft, item), or a per-(reader, item) ceiling across contexts; record the issuer identity; refuse unknown or foreign contexts. Vectors for each.
- No atomicity: concurrent reads each see the remaining budget R. FIX: atomic reserve per (context, item), charged before bytes are returned; define the measure (recommended: the union of served code-point ranges). Vectors: concurrent over-budget requests give exactly one success; overlap charged per the measure.
- Say where a standalone context's quote_budget comes from (D defines it per selection piece only).
P2-C THE WEB OR SENDING HOST MARKER HAS NO FIELD. G.11 requires 'the map marks each host web or sending', but G.7 (zeo.publisher-map/v1, owned by zeonewsroom) is unchanged and has no host kind, so G.11's central rule is unimplementable. FIX: add a per-entry kind {web, sending} plus a named human to G.7; a vector that a sending entry is refused as a citation host.
P2-D NEW (F.7/G.12): AN INVALIDATED PROOF CAN READ AS VALID; THE OUTWARD GATE IS INCOMPLETE.
(i) F.7 re-evaluates only tombstones plus readiness, missing dt-proofreader's own F.3 lifecycle invalidation (superseded and so on). FIX: the state is the combination of F.3 lifecycle, tombstone and readiness, each read at the call.
(ii) Freshness is undefined; dt-library's ingested tombstone copy may lag. FIX: read zeofetch's index live, or define the maximum ingestion lag, carry as_of in the F.7 receipt, and treat older as stale, which fails closed. The same for F.6.
(iii) Send permission must require ALL of: a fresh F.7; state valid; decision pass; the view's draft_issue_digest equal to the draft's; the cited revisions equal to the draft's quoted ones. A non-valid state is a refusal with no bytes (today F.7 both 'returns the current state' and lists invalidated as a refusal). Vectors: changes_required with valid gives no permission; another draft's digest is refused; proofreader-invalidated reads invalidated; positive accepted.
P3 (13 items; the main ones):
- auth before not_found and not_retained (existence leak, F.5/F.7);
- the per-item outward label decision reference vs the G.8 id;
- the G.11 record bound to item_id, its map digest equal to the pinned map, and stating whether it crosses;
- proof_ref: sort the cited-revision array, refuse pv_ collisions, mutation vectors;
- a closed grammar for verifier_id and verified_at (a role or seat, never a person);
- name the F.7 receipt fields (proof_ref, proof_view_sha256, state, evaluated_at);
- F.6 outward returns the state only;
- the withdrawal cascade to the proofreader index;
- E reports per-item {quote_budget, quoted_code_points};
- A.5 grammars for pv_, the citation record, the context and readiness ids;
- A.2 '%' wording;
- the P and O mislabels and G.6's 'proof-report gates sends';
- the missing vectors listed in the record's agent notes.
CLOSED at r11: r9 P2-1r (a)(b)(c)(e) (the trailing-dot vector missing); P2-2r E-required, units, the two-spans vector, the proof per-item total; P2-3r F.6, E/G.4, fail-closed, lifecycle, terminal per digest, closed enum; r9 P3 1-7; dt-library and zeofetch typed slots; the full/span rules (apart from P2-A); the two-representation ruling (apart from P2-D). No weakening found in r10's removed sentences.
NOT VERIFIED: the cited seat answers and the Architect's ruling text; the seats' acceptance. Design only. Not a Gmail gate.
