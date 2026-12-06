**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Remote pre-effect attempt barrier

This revision corrects the ephemeral-custody gap in v4 before qualification. A local fsync on a disposable runner cannot by itself preserve an uncertain remote effect across runner loss.

The qualified coordinator now reserves attempted markers without submitting any mutation, exports only original signed records and markers, and uploads its single immutable snapshot before submission. It then independently reads back the current qualified producer's artifact, checks ZIP digest and exact canonical snapshot bytes, and consumes a private one-shot ticket before any create-only proof-ref operation. Tickets are excluded from exported state. A fresh runner restoring a pre-effect marker only reconciles, including NOT_OBSERVED; it cannot reconstruct submission permission. Crash before effect conservatively requires a new signed preparation for another attempt.

The current producer must be the sole in-progress admitted workflow run and run_attempt must equal one. Reruns are refused; restoration does not skip a rerun and fall back to an older artifact without its attempted marker. Multiple live coordinator producers refuse. Artifact-backed local receipt producers only reconcile through read-only observation and require the imported attempted marker. They cannot start independent mutations from their separate custody roots.

Previously attempted signed records remain inspectable after expiry/base drift. A durable-record decoder checks the original signature and bindings independently of the current publication window. New reservations and first submissions retain current authority checks. An expired approval never regains mutation authority.

The generated runner/root boundary now installs the already-established public anchor with a root-executed create-only operation. It never runs a non-root existence test on an inaccessible private directory and never replaces a different key. Signed envelope and approval data are decoded into root-owned `/etc/zeo/incoming-*.json` custody before the real CLI reader opens them; their signature/digest checks are unchanged. Protected input is data; no key is generated.

Source-written behavioral controls cover missing/tampered remote barrier, consumed ticket replay, snapshot transfer without ticket restoration, NOT_OBSERVED reconciliation, rerun/concurrent producer refusal, root-versus-runner file custody, and expired durable attempt observation. gofmt/static diff checks only ran locally. Parent must qualify actual CLI/generated workflow and package tests in the isolated venue; no execution PASS is claimed.

The separately owned local producer consumes `Installed.ReconcilePendingProof` for artifact-backed instances and `StagePendingProof` only for persistent local-only custody. The next patch remains the concrete legacy-workflow replacement interface; no active workflow or installed authority is changed by this revision.
