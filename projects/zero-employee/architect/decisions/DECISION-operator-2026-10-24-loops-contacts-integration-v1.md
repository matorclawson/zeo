**Created:** 2026-10-24 · **Last-updated:** 2026-10-24 · **Status:** `ACTIVE`

# Operator decision: ZEOconnect gets a full Loops contacts integration

## The operator's words

At about 20:05Z: "i thought that i create the mailing list in loops and then zeoconnect pushes it to loops, isn't zeoconnect working on the loops integration?"

At about 20:10Z: "we need that integration, as we will be handling the a/b testing and also the pruning of the list".

## What this decides

1. **Lists are created by the operator in the Loops web app.** Loops creates lists only there. Everything after that goes through ZEOconnect.
2. **ZEOconnect's Loops connector gains contacts operations.** Today it has only newsletter operations: campaigns, audience, image uploads and listing mailing lists. It needs:
   - **import:** a batch write of profrod's sendable rows into a list. The operator approves it once, and the approval is bound to the list id, the row count and the batch's sha256. Re-running it does not duplicate anything.
   - **update:** contact properties and list membership. A/B testing uses this, by assigning contacts to variant groups through a property or a list.
   - **unsubscribe or remove:** pruning the list, in reviewed batches, with the same once-per-batch approval.
   - **read:** contacts and list counts, for checking the import worked.
   - **engagement read:** whatever Loops actually exposes per contact or campaign (API or webhooks), for choosing which contacts to prune. zeoconnect establishes what exists from Loops' own documentation; nothing is assumed.
3. **The data path stays Kit → our Supabase (profrod) → ZEOconnect → Loops.** Never vendor to vendor. Addresses never appear in logs, mail or repositories.
4. **The 19:5xZ route is withdrawn.** That route had the operator upload a file of contacts by hand.

## Owners

- **zeoconnect:** builds the connector operations. It sends the council a design note first, and the Architect a build time with the first-issue import first.
- **profrod:** supplies the batches from its reader database.
- **zeonewsroom:** owns the A/B design and the pruning policy (which contacts, when), and reads back the counts.
- **zeoconnect-ui:** builds the approval page, using the edition-approval pattern: one approval per reviewed batch.
