---
design: native-provider-v2-addendum
project: pomar
genre: design
created: 2026-10-13
status: OPEN
requested_by: "interim zeocouncil ans_30f1c01d57e77977 N1/LOW; Runtime ans_de07c3bc13b4f07e"
---

# Per-slot reuse and accounting clarifications before source

Amends proposed provider v2 without altering its frozen record. The reviews at
472b3ea7, f6b55041 and fddebc74 are INTERIM ZEOCOUNCIL STATIC REVIEWS, not elder
or Council rulings. They approve truthful records and designs/plans in principle;
they do not approve source, host receiving adoption or static-signer custody.

## UID reuse requires state isolation as well as empty process custody

Before freeing a native slot, preserve its unique generated source/dirty files,
outputs, logs, request/admission/terminal/accounting evidence through the owned
bounded retention/export path. An unfinished or unpreserved workspace retains
the slot; it is never wiped just to free capacity. Credential state is not copied
into evidence or another attempt; revoke scoped handles through their owner.

Reuse requires proved owned termination/quiescence, direct-child reaping and a
clean state receipt for that exact UID/attempt/generation. Wipe ONLY its adopted
attempt scratch/HOME after required preservation, confirm no state outside the
attempt root, and reject/quarantine residual per-user /var/folders TMPDIR, caches,
crontab/at jobs, launchd user-domain jobs or LaunchAgents. These persistence surfaces
must be denied by the sandbox and independently checked at receiving/admission
and reuse. The fixed custodian never cleans another UID, shared cache, global
launchd state or another seat's directory. Unknown state/persistence refuses reuse.

Receiving tests deliberately try to poison each surface and leave setsid/double-
fork descendants, then prove the next attempt cannot inherit it. Preserve failure
evidence before owned cleanup; no host-wide cleanup is inferred. Actual account,
sandbox and custodian adoption remain prerequisites, not installed capabilities.

## Durable launch proof, result fields and replay retention

The runner custodian fsyncs its bound launch/fence record and parent directory
BEFORE exec. A NEVER-LAUNCHED acknowledgment requires the durable atomically
closed launch gate, not merely absence of a RUNNING record. Exact token/generation/
digest/attempt/incarnation binding and no re-exec on matching retries remain.

Add exact class name, requested resources and actually reserved resources to
the signed result, alongside v2's consolidated fields. Do not substitute request
digest alone. CPU measurement completeness is separate from custody: when actual
owned termination/quiescence/reaping AND state cleanup are proved, resources and
the slot can be released while preserving actual command exit with CPU:null and
a named reason/partial usage. That is not live/unknown execution. Ledger cost
settlement remains explicitly incomplete; never invent zero CPU. Unknown execution
or residual state still retains resources/slot, independently of CPU availability.

At the64MiB provider replay limit, evict oldest completed-attempt windows first,
then oldest acknowledged frames; bound remaining active windows fairly per attempt.
If pressure still requires dropping retained frames, emit explicit LOG-GAP with
earliest available sequence/offset; never hide loss or evict original signed final
logs/results/artifacts as a stream cache policy. Replay expiry is1h after completion;
final evidence follows its separate controlled retention, not that cache TTL.

## Policy domain separation

Protected-window envelopes bind schema`pomar.protected-window-policy/v1` and
purpose`protected-window-admission`; signer-policy envelopes bind
schema`pomar.result-signer-policy/v1` and purpose`result-signing-rotation-revocation`.
The owner independently registers DIFFERENT verification key IDs for these roles.
Verify original signed bytes, expected schema/purpose/owner/key/host-or-site scope
and independent per-purpose generation high-water before acceptance. A valid
signature in one domain is refused in the other. These are unfilled owner pins,
not the existing result key or code-signing certificate.


## Schema completion appended 2026-10-13

The original draft body and timestamps above are retained. This comparison is
a proposal only; it changes no implementation, owner binding or adoption.

QUESTION: How should reusable native slots preserve state isolation without confusing missing CPU with unknown execution?

APPROACHES:
- name: Reuse UID slots only after preserved unique work, proved custody and clean-state receipt
  evidence: Interim review ans_f58fd947 closes the cleanup/persistence corrections; Runtime ans_de07 explicitly separates CPU-null costing from proved quiescence
  tradeoff: Requires bounded preservation and poison/reuse tests; permits resources to be freed while complete costing remains unavailable
- name: Use a fresh separately qualified VM identity for each compatible attempt
  evidence: Pomar already has disposable VM execution, while UID state persistence is the specific native risk raised by interim review
  tradeoff: Avoids native UID reuse state for compatible workloads, but needs VM profile/enrollment and does not replace native Mac execution or full accounting proofs

NOT DECIDING HERE: privileged provisioning, actual source approval or receiving adoption, changes to existing keys/services/callers, paid or live jobs, and production deployment/rendering.
