# Tuesday 2026-10-27 (zbs-SOW-140): "What may a helper remember?" (Ch 18, bounded delegation) DRAFT

Class 07:00 Mexico City (13:00 UTC), operator look Mon 26 Oct 18:00 UTC. Brief v3 e52c9911. 70-76 planned minutes (+ an unannounced 10-minute break by the host). Same shape and gates as Monday 26: motivation first, replay-only, offline, standard library only.

THE ONE IDEA: when Lucy hires helpers, "memory" splits in three: what a helper may READ (a projected view), what it may WRITE or FORGET (its own private notes only; the shared rule is the owner's), and what LEAVES the machine (a copy with another custodian that forgetting does not recall). Three different questions again: who gets the task (a probability), what may that helper do (a permission), how many helpers may run (a bound).

REAL DATA (recorded-mon27/): 16 real Jev Choice calls (route among quote / count / ask), receipts per call (jev-latest, reported jev-1.13.0), tasks authored by us, labels ours. Findings: 8 of 8 clear quote and count tasks route to the right helper at p >= 0.92. Of 8 tasks that should go to Lucy ("ask"), 7 got a helper as the top choice (count 0.45-0.85): at the 0.8 bar, ask-4 "refund her" (count 0.84), vague-1 (count 0.80) and vague-3 (count 0.85) still pass as a confident count route; only vague-2 names ask. n=16, authored, so this is not a rate. The lesson: a route probability picks a helper; it does not know "no helper fits". The permission check (the helper's allowed actions) must refuse "refund her" whatever the probability, which is Monday's second question again.
CONSTRUCTED (say "our construction"): the MemoryPolicy store (ProfRod's, rewritten here as plain sqlite3 code), the request body for a hosted session (BUILT and printed, NEVER SENT: no OpenAI call, no key), the session counter (cents are planning metadata, NOT a dollar cap), the role allowlist.
NOT run: any hosted Agents API session (ProfRod's fixtures are constructed HTTP, not provider behaviour: do not present any of it as a result), Colab, repeated Jev calls.

| Beat | Title | Min | Content |
|---|---|---|---|
| 0 | What may a helper remember? | 6.5 | morning: Lucy hires two helpers; the quote helper's draft quotes her private note; the table row (delegation) |
| 1 | Shared and private | 12 | MemoryPolicy: view(actor), write refused on shared, forget own draft; break: helper edits purchasing rule |
| 2 | What leaves the machine | 11 | build (not send) the hosted request: projected snapshot, base64, sha256; break: whole DB sent; forgetting locally does not recall a sent copy; "network disabled" is a field, not proof |
| 3 | Who gets the task | 12 | replay 16 real Jev Choice calls; rebuild question byte for byte; table by kind; the confident wrong routes |
| 4 | A probability is not a permission | 11 | role allowlist of actions; all 16 through route + allowlist; refund/delete/change-rule refused whatever p |
| 5 | A bound for the helpers | 11 | session admission counter reserved before create; unknown outcome not refunded; cents not a cap; candidate is not authority; predict exercise |
| 6 | The map again | 7 | table row filled; homework; honest list |
