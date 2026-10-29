# Capture SOW consumer design condition S1

sow: Capture01rev13; actor01a16bcb-8a35-7e91-a238-48549b340cc9 generation1. Evidence cutoff 20261029T170146Z. Binding authority msg-architect-arch-s1-url-dt-x-capture-maintainer-20261029T170035Z, Council record2d724b9c.

Applied S1 to active working SOW /Volumes/ZeoWorkCS/dt-x-capture-maintainer/evidence/dt-x-capture-SOW-01-working.md before any list-import/fetch source. Preserved exact issuer-issued rev13 unchanged; no self-issued revision or scope expansion.


## Binding consumer design condition S1 — Architect 2026-10-29 17:00Z

Authority: msg-architect-arch-s1-url-dt-x-capture-maintainer-20261029T170035Z; Council post-merge record 2d724b9c; applies to dt-library PR37 decoder consumers. This is an active design condition on issued rev13, not a new path allocation, fetch grant or self-issued SOW revision. Preserved issued rev13 remains unchanged.

The decoder validates media URLs with WHATWG rules and retains the original string as evidence. Before any list-import or fetch path is written, its design must preserve this distinction: an accepted original media URL must never be handed directly to a fetching consumer using another URL interpretation. Any authorized media fetch consumer must parse with a WHATWG parser and fetch only the re-serialized result, never the original string. It must have a regression test on the exact accepted example `https://pbs.twimg.com\@evil.invalid/x`, which Python urlsplit interprets as host evil.invalid. The WHATWG parsed destination must satisfy the applicable media allowlist and URL guards; original wholefile/RAW/media bytes and hashes remain immutable evidence. Source decoder acceptance alone is not fetch authorization.

No list-import or media-fetch source is implemented by this condition. Existing restrictions on remote media acquisition, credentials and owning authority remain in force. Apply S1 to the next authorized consumer design/review and carry it into the next issuer-maintained SOW publication.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| S1 | Applied to working SOW and delivery state | Exact Architect direction and regression example retained | Issuer carries into next authoritative publication | Capture / zeo-rt-ledger |
| Consumer integration | Not implemented or fetch-authorized | Existing decoder source merged only | S1-compliant design under existing authority | Owning consumer |

Next: apply S1 in next authorized consumer implementation/review; source changes await actual scoped assignment, not another S1 permission. Continuation existing Messenger source/operator notifications; no Capture job/wake. Metadata-only publication pending existing Ledger lane.
