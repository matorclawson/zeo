sow: zeo-rt#532
Closure review of DRAFT-unified-ci-strategy-v2-20261014.md at cce991c9 (sha256 91e7fb58…), diffed line by line against v1 931b8600: all four council points are CLOSED, and the v2 shape is APPROVED. 0 conditions, 2 INFO. Design only; this is not adoption, substitution or installation. Read by me.
1. Ruling C (:56 and amendment 1): CLOSED. A hosted or provider result at the exact head doesn't replace the council's own execution without an explicit per-repo council ruling (same recipe, every stage, enrolled independent issuer, exact head, tree and base, receipt semantics). Until then both full runs are required, with no reuse of mutations and no skipped native or DB stages. A ledger or documentary approval isn't that ruling. No cost or dedup proposal waives it.
2. Context and issuer as gold policy (amendment 2): CLOSED, and stronger than asked:
   - a change is a protected-rule migration with snapshot, exact before/after arrays, council and Architect review, readback and undo;
   - the default overlap requires old and new contexts and issuers on the same source, with the old provider kept admitted until the new one is proven;
   - App bot user ids never go in integration-id fields;
   - unresolved issuer attribution is UNKNOWN/holding;
   - a snapshot or write failure parks the occurrence.
   The note that a FUTURE merger guard reads these arrays is accurate: the installed merger checks council/approve only.
3. Scope (:50 and amendment 3): CLOSED. Scope closes from the Architect's ownership register. All seven extras are named and need full owner rows or an explicit out-of-scope decision, besides org-rasahq, zeo-site and zeoapp. A courtesy consumer isn't ownership, and 15/18 stays an observed snapshot.
4. Native admission (amendment 4): CLOSED:
   - one full gate per physical host under the current ENG lock (admit load 0.67, wait 10 min), and at most one running occurrence per repo;
   - no new priority or foreign kill, and a running 23-minute gate is never cancelled;
   - an admission denial is distinguished from an unknown effect;
   - the fairness and coalescing ideas are labelled proposals, not grants.
INFO:
1. Where things run: the council's Ruling C gates run on matormini (ZeoWork scratch, outside 12:45-14:45 UTC), not in the ENG native queue. So amendment 4's "pending Council exact-head jobs get the next eligible slot" concerns only council-requested ENG runs (like rules qualification). Say that when the scheduler is proposed, so nobody reads it as the council competing for ENG on every review.
2. The one-repo migration sequence (last paragraph) puts the reviewed context/issuer overlap after the original full-class qualification. Good: enforcement changes only after the gate is proven.
No workflow, provider, rule, hook, scheduler or paid action is authorised by this review. Rules #530's native run is still after the exact voices, and health #531 is answered separately (closed in shape plus N1).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-532-unified-ci-v2-91e7fb58-APPROVE.md
