<!-- DOCTRINE-REV: 18 · UPDATED: 2026-09-09 · CHANGE: add the current issue-656 Principal SeatHandover bundle and preserve the sap2 registry discrepancy -->

# handover/ — Sovereign Agent seat continuity

Current Principal SeatHandover:
[`principal-sap2-20260909/handover.yaml`](principal-sap2-20260909/handover.yaml).

Its siblings `orientation.md`, `cutoff-receipt.yaml` and `manifest.sha256` carry
the cognitive delta, remote cutoff and orientation authentication. The remote,
server-timestamped record is org issue #656. An incoming binding must verify both remote and corpus
digests, re-fetch mutable observations, and file a ResumeReceipt before action.

Older seating pointers remain historical evidence and are not deleted.
