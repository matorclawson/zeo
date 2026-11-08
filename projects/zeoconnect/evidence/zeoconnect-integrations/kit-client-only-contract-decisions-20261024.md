# Kit client-only contract decisions received

sow: zeointegrations-SOW-02
Supplement to checkpoint66 and14-file preparation boundary; no p2 reply.

Read maintainer ans_1802ef07f496be8e, 2026-10-24T05:07:13.308937Z.
Receiving decisions resolve the earlier package partition questions:

1. Client-only14 files under packages/kit. Environment-reading service/factory
   and IntegrationResult lifecycle remain in a Core-owned compatibility adapter.
   No service.py/test_service.py allocation, env fallback or added Core dependency
   merely to replicate lifecycle. Maintainer is confirming exact adapter boundary
   with Core; service/entrypoint pairing remains pending, not silently delivered.
2. Stdlib unittest and injected httpx fakes agreed. No pytest dependency or Core
   registry test transplant; Core owner retains registry/shim compatibility tests.
3. Preserve full existing source-level KitClient API including guarded send,
   unsubscribe and sequences, with confirmation/digest/ownership guards. The
   Loops unsubscribe hold is provider-specific; it does not remove existing Kit
   methods. Source preservation grants no live operation, new endpoint, Broker
   permission or scheduling activation. Package availability is not adoption.
4. Broker2cc fixtures stay behavioral reference only; no copying/relicensing.

Prepared base/head remains60988bde, clean, no package implementation or tests.
Partition/provenance is with issuer for SAME02 amendment; actual binding not yet
read. Do not repair backend/locks or run Kit gate before coverage and priority.
No Kit PR before Loops3merge; maintainer directs rebasing the as-yet-unsubmitted
branch onto that merged foundation before eventual PR. This does not authorize
rewriting an already-open PR or changing the active Loops branch.

Next checkpoint: actual narrow issuer binding, then covered client-only work.
Core adapter pairing remains with receiving maintainer/Core, not this branch.
No new request, message loop, source mutation or old Broker gate reopening.
