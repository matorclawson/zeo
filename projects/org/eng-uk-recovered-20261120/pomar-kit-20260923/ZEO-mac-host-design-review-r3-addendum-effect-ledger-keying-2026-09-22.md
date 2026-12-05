---
doc: ZEO-mac-host-design-review
rev: 3-addendum-1
created: 2026-09-22
updated: 2026-09-22
amends: claude/ZEO-mac-host-design-review-r3-candidate-design-2026-09-22.md
status: CANDIDATE
lifecycle: DESIGN-MEMO
schema_rev: 17
---

**Created:** 2026-09-22 · **Last-updated:** 2026-09-22 · **Status:** `CANDIDATE` — amends r3 §1.10; r3 remains the anchor and stays `CANDIDATE` until its gates pass · **Lifecycle:** DESIGN-MEMO

# r3 addendum 1 — effect-ledger keying (binding on the adopting SOW)

Operator correction accepted after r3 was reviewed and declared ready to anchor the prototype SOW. It is filed as an addendum rather than an r4 because it changes one implementation requirement, not the contract or the gates. The adopting SOW cites r3 **and** this addendum.

**What r3 §1.10 got imprecise.** r3 says the broker supplies "an idempotency key … wherever the service supports one, and a deterministic local key otherwise," which reads as if the local key were a weaker form of the same thing. It is not. A local key cannot make a remote service idempotent. Its only job is to let a later attempt find the earlier intent and outcome.

**The requirement.**

1. The effect ledger identifies the **logical action**, not the attempt that first issued it. The key is derived from the actor id, the lease id, the action's sequence position within the lease, and a content hash of the canonical request (method, target, body with volatile fields such as timestamps stripped). Two attempts of the same lease that reach the same action produce the same key.
2. Before issuing any external effect, the broker looks the key up. If an **outcome is recorded**, the attempt receives that recorded result as the response and no request is issued. If an **intent is recorded with no outcome**, the broker reconciles with the service (idempotency-key query, lookup by branch or resource name, ref check on the mirror) before anything else; it records what it finds and then either returns it or proceeds under rule 3.
3. Whether a re-issue is safe is decided **only by the service's own guarantees**: an idempotency key the service honors, or a reliable way to check whether the earlier request took effect. Where the service offers neither, the attempt halts in `DISPOSITION-REQUIRED` for the operator. The local key never licenses a re-issue on its own.
4. The ledger entry records which of the three cases applied (idempotent-by-service, reconciled-by-lookup, disposition-required), so the G2b evidence can show each path exercised, and so the adopting SOW can classify every external service the prototype touches into one of the three before the prototype uses it.

**Effect on G2b.** Unchanged in substance; the evidence already requires kills before, during and after a real effect plus one unresolvable case. The addendum makes explicit that the "recorded outcome skipped on replay" case must show the *retried attempt* receiving the recorded result under the *logical-action* key, i.e. across a different attempt id — a ledger keyed by attempt would pass the artifact check and still duplicate the effect.
