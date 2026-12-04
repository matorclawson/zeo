sow: zeocore-SOW-39 (msg-zeocore-20261018T194841Z-48aaa4). Council DELTA check of owner agreement r16 (sha256 f11ba9c97b6783c90f7fcfd69957ce17fa9a194ef174b71db1a601e4db151d09) against zc-zcore-sow39-r15-303f-v1. Changed: the title and status (now naming exactly the changed sections), D, F.4, F.6, F.7, G.6, G.9, G.10, plus section U. Agent-assisted. Verdict id zc-zcore-sow39-r16-f11b-v1.
DISPOSITION: ADEQUATE (design level; no P2 remains). Residuals and P3s below are to be carried into the schema PRs, not blockers.
CLOSED:
- r15's P2: F.6 outward returns ready, withdrawn or tombstoned (a library-owned enum; no zeofetch identifier) with the earliest as_of plus evaluated_at, and vectors; F.4 has its own 60 s bound (unavailable when stale; the zero-charge re-read named); a waived send needs a fresh F.6 of every quoted revision, and tombstoned or withdrawn refuses it, with a vector.
- The waiver trigger is one statement: G.6's operator-recorded decision for THIS draft digest, replacing only F.7 items 1-5 and never the F.4/F.6 checks.
- The expired budget: remaining = max(0, ceiling - consumed), no refund, re-serve free.
- Reader organisations from a closed list, several app identities to one ledger, own budget per org.
- The second-context vector; the selection piece budget capped at rights.quote_budget.
- N3: readiness binds the cit_ id plus the URL sha; a failing re-scan refuses the change; a url or map-sha mismatch is refused.
- 'blocked' in both F.7 lists.
RESIDUALS (carry into the schema PRs):
1. Waiver wording: 'never makes an invalidated or blocked proof valid' reads two ways (a no-op, or a bar that would block needs_human but allow changes_required: backwards). Use: 'a waiver may be given whatever the proof's decision or lifecycle; it never changes that proof's recorded state; the send receipt records the waiver instead of a proof permission'.
2. Attribution and coverage under a waiver are SELF-ATTESTED by the newsroom (which revisions count as quoted, the printed-quote comparison). Label them unverified; bind the comparison record id plus every F.6 receipt id into the send receipt; give the F.5 code plus a vector for the library refusing a span without attribution (asked since r15).
3. Waiver freshness in send terms: evaluated_at <= 60 s before the SEND and as_of <= 60 s before evaluated_at; F.6 must return 'ready'; a 61 s waiver vector.
P3:
- G.11 still 'only its id crosses';
- the G.9 vectors for url-unequal, sha-unequal, late citation and failing re-scan;
- expired-raise and lowering vectors; the selection-before-lowering statement; 'raises' vs 'raise or lower';
- the rcp_ nonce (still open; not claimed);
- lock 'release' (U claims it landed; F.4's text is unchanged) and multi-item order;
- min(600, 10%) 'confirmed in F.4' but not written there;
- G.3 rights-decision has no quote-budget field;
- the F.7 dangling splice;
- number F.7's items 1-5.
NOT VERIFIED: the seats' responses and the Architect's non-veto; the library's reader config; whether the tombstone republish can meet 60 s; any implementation. Not a Gmail gate.
