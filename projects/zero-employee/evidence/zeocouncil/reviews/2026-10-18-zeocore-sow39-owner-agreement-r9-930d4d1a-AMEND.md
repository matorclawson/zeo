sow: zeocore-SOW-39 (msg-zeocore-20261018T184212Z-e5f036). Council DELTA check of owner agreement r9 (sha256 930d4d1aa42efae4758a3dfc74606f9dd55fcb2e4beb2edc1a930b834ccff2f3) against zc-zcore-sow39-r8-e2cf-v1. The delta is exactly the title/status, A.1, A.2, F.4, F.5, G.8, G.9, the new G.10 and section O; the rest is byte-identical. Agent-assisted. Verdict id zc-zcore-sow39-r9-930d-v1.
DISPOSITION: AMEND. All three P2s moved the right way; each has a narrower gap left.
P2-1r CITATION:
(a) 'recorded by a named human' has no field: add a citation record (human, time, URL) or a record id to attribution, else the vector can't be implemented.
(b) The publisher-map digest is pinned only inside the optional selection: require it wherever a citation URL appears.
(c) Host match semantics: EXACT label-for-label equality to a map web-host of the attributed org; no suffix or subdomain match, trailing dot or port. Vectors: evil-publisher.com, publisher.com.evil.com, an unmapped sub.publisher.com, publisher.com:8443.
(d) Citation hosts come only from human-recorded PUBLIC WEB-host entries, never sending domains: ESP click hosts (links.publisher.com) would reopen the tracker route, and it would conflict with 'attribution names a sender domain is refused'.
(e) Refuse %40 AND %25 (or decode to a fixed point); vectors %40 and %2540. IDN A-label exact comparison is sound.
P2-2r QUOTE BUDGET: the rule is a TOTAL per selection, but F.4 and the proof check bound one span at a time; two in-budget spans can exceed it together, and outside a selection the total has no scope.
- FIX: newsroom_draft reads name a selection_id; F.4 enforces the cumulative per-(selection, item) total; the proof check bounds the per-item total. Add a two-spans-over-total vector.
- Make the budget and attribution checks REQUIRED in E.
- Reconcile F.2 ('exact Markdown bytes', i.e. full) with span-only F.4.
- Units are consistent (UTF-8 byte length; code-point budget and location). The view can't self-check the budget, so say so, or add code_points.
P2-3r READINESS:
- Withdrawal after proof and before send isn't caught at gate time. Add readiness to E's runtime eligibility and G.4's check; name the read capability in F; fail closed if unavailable or stale; name the lifecycle a withdrawal sets (invalidated or blocked).
- 'withdrawn' is TERMINAL per (item_id, markdown_sha256): a later 'ready' for the same digest is refused, with a vector.
- The withdrawal 'reason' must be a closed enum, or the record stays internal and the view gets only the state.
- Writer: dt-library, unsigned: the same accepted G.6 residual.
P3:
1. The status line and section O mislabel sections (omit A.1 and F.5; 'G.9 item 10' is G.10).
2. 'Seven values' vs a list of 8-11: enumerate the vectors; extend the planted-value vectors to title and citation URL.
3. Recommend the scan also matches this item's own KNOWN private values exactly (recipient and account addresses, provider and RFC ids, unsubscribe tokens).
4. r8 P3-2 is unanswered: newsroom never dereferences label-decision ids, or they're opaque (shared source-scoped ids link items to a source).
5. A whole-revision span is a full read (state it; vector); 'content' required (vector).
6. authors array bound; bind C's 'sanitised authors' to G.9's rule.
7. F.5 precedence for tombstoned plus withdrawn.
CONFIRMED CLOSED: r8 P3-1 (in part), P3-3, P3-4, P3-5, and 'sanitised authors' defined. Not a Gmail gate.
