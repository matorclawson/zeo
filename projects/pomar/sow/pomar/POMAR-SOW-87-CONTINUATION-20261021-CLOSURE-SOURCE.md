# SOW-87 continuation: original-bound closure implementation

sow: pomar-SOW-87

Recorded 21 October 2026, 12:30 UTC. This is an additions-only implementation checkpoint under Architect A4, not a new SOW issuance or service-adoption approval.

Implemented cleanup repair at `07ec506`, reconciled with actual merged main `66f218c7` at `19d94cd5`. The isolated closure successor is `23bb00b24240cbb6876927d9972f3bb82369c29d`, tree `b65ef6dba02c4e7a95d8530f6046ef97a3c6f50f`. Both worktrees are clean and committed locally with DCO and SOW references. No tests have run on these new candidates. Gofmt and diff checks passed; independent review, exact-head full gate and permanent adoption remain pending.

The source now separates VM cleanup from unresolved result evidence and live-only cache pinning; moves VM removal and Git mirror lookup out of the manager lock; restores legacy/result-log reader regressions; and adds a separate immutable closure intent/read endpoint using the original protected signer. The Swift helper reports successful stop and delete separately. No absence-only or retrospective legacy closure is manufactured. Unknown linkage, failed cleanup and missing original authority stay held. Closure publication rotates bounded work and backs off instead of starving new originals. Result/v1 successful wire remains separate and unchanged.

The complete local source patch, exact checkpoint and recovery manifest are filed in `projects/pomar/evidence/pomar/finalizer-closure-source-20261021/`. A standalone bundle clone failed because the source is shallow. Preservation therefore includes the available Git objects, refs and shallow boundary in an independently restored bare database; full fsck passed and its recovered tracked archive matches the original byte for byte. No caches, images or authentication stores were copied.

Scheduler actually allocated the older19d focused race run at12:13, but its required owner600s envelope starts before admission/control/preflight. The old launcher does not establish that envelope. No candidate job was submitted. A precise narrow amendment was sent to Scheduler; preparation of an anchored entry successor is not execution or renewed allocation. Do not repeat a submitted original or alter the recorded allocation silently.

Next: qualify the cleanup/closure successor through the supported finite route, address actual failures, complete the owning full Go/Swift gate, then update existing PR146 for fresh Architect and Council exact-head review. Matching helper/manager adoption, drain, unresolved-intent preservation, original signing-key custody and incompatible-downgrade refusal remain explicit. CC retirement, genuine715 qualification and AppPython follow the Architect's existing priority order; CoreRun2 remains closed. This record establishes no maintainer-absent worker or real VM-interruption acceptance.

Known CC147 test contribution reviewed at318c41d: public handler/broker wiring is useful, but native-probe and VM status are substituted. Required narrow owned-process identity/bounded-build correction sent via zmsg. Mailbox reads currently timeout; do not claim every newer inbox item was read or answered.
