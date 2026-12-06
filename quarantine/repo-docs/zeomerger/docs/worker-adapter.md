# Signed VM worker adapter

`worker_adapter` is an absolute executable. Zeomerger calls it with exactly one
argument: `submit`, `status`, or `cancel`. It receives one strict Job JSON object
on stdin and returns one strict WorkerResult JSON object on stdout. Diagnostics
go to stderr. Calls time out after 30 seconds and output is bounded to 1 MiB.
The adapter runs with a minimal environment and must obtain its own broker auth.

The canonical structs and signing functions are `internal/workflow/worker.go`.
The job schema is `zeomerger.worker-job/v1`; result schema is
`zeomerger.worker-result/v1`. Use the Go JSON encoding of the structs for signatures;
do not sign arbitrary reserialized maps. Results use Ed25519, with the signature
field empty during signing. Keys/signatures use standard base64. The controller
pins the provider's public key.

The job binds item, generation, source/base/result commits, result tree, immutable
bundle SHA256, `make verify`, resource limits, `network: none`, issue and expiry.
Its ID hashes the job with ID and transport bundle path empty; job_digest hashes
the job with only transport bundle path empty. An adapter may relocate a bundle
into a VM, but must preserve its bytes and all other fields.

The provider must implement:

1. Idempotent submit keyed by job ID, durable status across adapter restarts.
2. A disposable Linux VM with CPU, memory and disk quotas from the job, and no
   repository-controlled access to broker credentials or signing keys.
3. Signed queued/running/absent/failed/passed results identifying the worker,
   allocation, VM isolation, exact limits and all job bindings.
4. Cancellation that stops the allocation and returns a signed cancelled receipt.
   Cancellation receipts may outlive job expiry, but expire within five minutes
   of signing. A changed generation cannot silently abandon running compute.
5. Retrieval and retention of gate logs addressed by their SHA256. A passed
   receipt requires exit 0, a clean checkout and a valid log digest.

## Reference executor

Inside the allocated VM, a privileged supervisor runs:

```sh
zeomerger worker-execute --job /input/job.json \
  --allocation /input/running.json --allocation-key BROKER_PUBLIC_BASE64 \
  --signing-key /private/worker.key --out /private/result --json
```

The allocation must already be signed and bound to this job. The private key is
base64 Ed25519 material in a private root-owned regular file. The executor checks
the bundle hash, constructs and validates the exact result head/tree, and runs
`make verify` as UID/GID 65534 in a fresh network namespace and process group.
It kills remaining gate processes and inspects final Git state as that same UID.
The gate cannot read the supervisor's signing key. No privileged fallback exists.
The VM image must supply Go 1.27, Git, make and a C compiler; dependencies are
vendored. The broker enforces VM resource limits, not this executable.

Use a provider-controlled signer, or validate the worker signature at the broker
and countersign the final result with the controller-pinned key. Never distribute
a fleet-wide signing key to the unprivileged gate account. Transporting results
and managing signer enrollment belong in the deployment adapter.

## Qualification required before live use

This council environment maps only UID/GID 0. It cannot run the unprivileged gate
or qualify the full VM execution boundary; the corresponding integration test
explicitly skips. All signature, binding, expiry, cancellation, controller and
fake-provider tests run. Qualify a real VM for UID isolation, disabled network,
resource exhaustion, timeout/process cleanup, dirty checkout, tampered bundle,
key isolation and broker restart recovery. Do not count mock receipts as evidence
that a real Pomar allocation enforced these properties.
