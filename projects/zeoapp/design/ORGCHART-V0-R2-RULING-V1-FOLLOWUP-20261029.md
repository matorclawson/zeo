# Org-chart R2: v0 acceptance and open v1 cadence requirement

sow: zeoapp-SOW-34 rev13. Authority: Architect ans_10f57663cc269335, 2026-10-29T04:47:47Z. This is a design addendum to the receiver short-read case, not a source change or gate receipt.

Frozen91626589c3b739f48b993af670b9e333c1dcf336, with a maximum sequence step of four, satisfies R2 for the v0 gate. Source remains frozen until the gate ends. Root's epoch-time/cadence bound is accepted as an OPEN v1 requirement, not a v0 gate blocker. Root's first sequence1 may be supplied as minimum_sequence configuration without editing source or inventing an epoch.

Residual: an authorised host can still forge its own chart or repeatedly advance within the cap. Tailscale node identity proves a host, not the collector process, ownership or useful execution. The producer retains one exact in-flight envelope until matching acknowledgment; policy changes still require explicit owner-controlled recovery, not receiver auto-reset.

Open v1 design item: Root/App agree an actual owner-issued epoch-time/cadence policy and recovery behavior, then implement and qualify it under the existing commissions. No cadence formula, epoch value or implementation acceptance is invented here. A later source edit must retain this decision in the source design once the freeze permits it.

Separate finding WHOIS-ZERO-KEY-EXPIRY-1 remains recorded with an unapplied corrective patch and three authored tests; the R2 ruling does not resolve that finding or authorise changing frozen916. Runtime R1 actual ingress/daemon/other-interface proof and admitted whole-head qualification remain required. No tests, installation, publication or deployment are inferred.
