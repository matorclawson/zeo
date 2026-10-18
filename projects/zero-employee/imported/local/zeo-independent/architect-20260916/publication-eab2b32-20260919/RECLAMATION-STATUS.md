> UPDATE: shared workload ended; confinement refusal cleared. One job 052b4e15... retired through supported controller/helper after verified archival. Staging free 1336392 KiB; cleanup stopped. Exact-source gate now running as cade32e5... . Earlier observations below are historical.

# Publication recovery: supported retirement refusal

DuckTyper's v3 archive SHA256 was independently verified. Live inventory confirms
239 terminal jobs have no source.bundle; no repeat source deletion was performed.
Its cleanup log is aggregate, not a signed per-job retirement manifest. This
commission did not infer eligibility from that log or archive alone.

Four old PASSED receipts were verified by the qualified existing controller.
Their source bundles, plans, receipts and logs were archived on AIPEMedia1 and
re-read against SHA256 manifests; no disposable work trees were copied.
First selected job 0935bb321b64ffbf259a32e86aa644bedbad03ba66b81bb12c0a5751eb2ee512
had no process match or active container use. Its missing source input was
restored byte-for-byte from the signed host custody bundle under run.lock, so
the existing helper could perform its own evidence checks. No marker was forged.
Supported retirement refused with ci.guest_retirement_refused. Reconciliation
found work present and no retirement marker. The pinned helper, invoked under
the same host lock for bounded error diagnosis, refused guest confinement as
unavailable or ambiguous. No job was deleted; further jobs were not attempted.

Staging available: 832488 KiB. Target: 1280 MiB (256 MiB own staging/build/log,
512 MiB concurrent growth allowance, 512 MiB reserve). Shortfall: 489709568 bytes.
Reference measured successful Runtime job footprint: 100780 KiB; candidate
tracked source: 18891166 bytes. Build/module caches use separate Docker storage.
DuckTyper release-qualification-v2 remains active; its workload was not stopped.

Existing trusted route established: go-only-migration-20260911 receipt store;
qualified-source-bound/zeo-darwin-arm64 controller with digest
aa0c83df0b13fb323b84bd91f604989088a6171d17cf3d43ab1e52ec4c0d02eb is bound to
DuckTyper's verified runtime full-gate log. Existing image ba9cbfa... is installed.
Prepared exact-source-gate-plan.ducktyper-route.prepared.json retains our exact
c2 source and RELEASE_BASE, using that established image. Not installed while
shared work is active. No signing key was copied or directly read.

Next action: resolve the pinned helper's concrete confinement refusal through
its supported lifecycle, or admit execution once measured capacity independently
meets the target. No generic cleanup approval, adapter, force removal, relocation
or v8 script rerun is requested. Gate not executed; no exact-c2 receipt; publication
pending. Original snapshot and PR132 fix remain unchanged.

Follow-up AFTER publication: automatic retention with per-job verified evidence,
ownership locks and recovery holds, plus source-staging capacity admission that
accounts for temporary copies and concurrent jobs. Not a prerequisite framework
for this recovery.

Evidence: /Volumes/AIPEMedia1/zeo-independent/architect-native-20260917/publication-retirement-20260919/
