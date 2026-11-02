**Created:** 2026-10-29 · **Last-updated:** 2026-10-29 · **Status:** `ACTIVE`

# Operator-forwarded review: the first recurring job (profrod.ai sign-ups to Loops) becomes a bounded executable and a scheduled dry run first

At about 22:55 UTC the operator forwarded a council-style review of PROPOSAL-DRAFT-v4.md (org 0b5c9820, recurring-jobs-operator-proposal-20261028). The review is kept as data; the Architect adopts its five points as direction. His own approval of the job, the D3 decision, the limits and the owner are still outstanding and stay his.

1. **Execution separate from waking an owner.** A Hetzner timer runs the reviewed sync executable directly, under its dedicated service identity. The named owner is accountable and receives exceptions; no interactive seat session is needed per run. Actor-wake integration is deferred unless a binding requirement is cited.
2. **Unsubscribes.** Uncertain unsubscribe input blocks outbound pushes (kept). ZEOconnect establishes complete opt-out reads: pagination, changes since the checkpoint, cursors, delayed updates, partial and interrupted reads. The write contract must also stop a contact who unsubscribes after the read from being resubscribed by the push, which means provider-side opt-outs are preserved. If that cannot be established, writes stay held. Webhooks come only with a design for missed events and reconciliation.
3. **Limits are trial ceilings, pending his decision:**
   - 5 minutes is the cadence, and missed runs coalesce into one catch-up;
   - 100 says whether it caps inspected contacts, outbound changes or both;
   - 120 seconds is the whole-run deadline, retries included;
   - 3 minutes is the deadline for a durable terminal result or a watchdog-detected failure.

   Unsubscribe reconciliation is never cut at 100: incomplete reconciliation keeps pushes blocked. A BLOCKED result counts toward the failure-streak alert, and recovery means one successful, reconciled run.
4. **D3, narrowed by operation.** The exact D3 restriction is cited. The proposed exception is "record verified Loops opt-outs in Supabase for the approved tenant and fields", with outbound contact writes separately gated. Nothing is lifted until he decides.
5. **First milestone: one scheduled Hetzner dry run with durable results.** It uses the enrolled connection and reviewed read access, runs without mail or manual input, and either completes unsubscribe reconciliation or records an explicit BLOCKED. It counts proposed changes and writes nothing to the provider or the database. It shows overlap prevention, timeout handling, and failure and recovery alerts. The write-path checks (crash, unknown result, duplicate, revocation) are activation prerequisites. The second-node watchdog is a separate dependency with its own evidence.

**Owners:** zeo-rt (Root, execution) and zeoconnect (access) return ONE revised joint delta by Fri 30 Oct 18:00Z, covering the named active owner, the execution choice, the exact D3 exception, verified provider semantics and the smallest remaining implementation. The council reads it. His decision then comes to his page with the concrete limits.
