sow: zeoapp-SOW-34 rev15

Architect15:15 requires App feed interfaces in specs/zeoapp, without imports of provider source or reads of provider storage. Add a provides/requires manifest with on_unavailable, separate pinned ingress and serialized API schemas/fixtures, unchanged owner Core card schema/provenance and compatibility policy. Alerts APIv2 preserves original digest/time and truthful retained freshness, including stale empty and future snapshots. Tasks and alerts are Architect-published snapshots in host ingress; all other providers remain explicitly unadopted and unavailable without blocking startup. No credential, live endpoint, external data or source execution is added.

Head: 48d18baf9e4fb788b1780754197d7c1b01f9491a
Base: 1f16267

JSON generated/parsed as metadata, whitespace checked. No execution gate exists in the initial README-only repo; independent schema/interface review requested alongside App candidate. App vendored lock pins exact16 file byte digests. Reviewer A1/A2 CLOSED_SOURCE and SCOPED_SOURCE_AGREE at App6201/contracts48d1; focused28 backend and independent AJV actual12response/fixture check PASS on ENG. Full exact App qualification and combined whole review remain pending. This is proposed/unmerged contract source until normal owner/Council/Architect sequencing.
