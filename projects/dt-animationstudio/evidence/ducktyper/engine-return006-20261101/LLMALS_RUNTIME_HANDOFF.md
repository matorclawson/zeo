# LLMaLS usage, receipt trust and Runtime supervision

The studio is a producer/consumer of durable reasoning jobs. It is not a model-session supervisor. The seat's three findings are correct for the earlier return: it had no provider token accounting, its local attribution was self-reported, and it depended on the host to keep workers alive.

## Usage: collected, not guessed

`HarnessReceipt.usage` is an optional array of provider-call events:

```json
{
  "eventId": "runtime-unique-provider-call-id",
  "source": "runtime",
  "provider": "provider-name",
  "model": "exact-model-id",
  "inputTokens": 120,
  "outputTokens": 30,
  "cachedInputTokens": 80,
  "reasoningOutputTokens": 10,
  "durationMs": 950,
  "cost": { "currency": "USD", "amount": 0.002, "kind": "estimated", "rateCard": "operator-supplied-version" }
}
```

This is synthetic shape documentation, not a price assertion. Runtime normalizes provider counters: cached input is a subset of total input, and reasoning output a subset of total output. Never add them again. Unknown input/output is `null`; omit unavailable subdivisions, latency or cost. Use `source: worker` for worker-reported figures. `source: runtime` alone confers no trust.

An event ID identifies one actual provider call, globally within the reporting directory. Replays reuse it. Distinct failed/retried calls have distinct IDs. A turn that performs several model calls supplies several events. Conflicting reuse is reported as invalid. Rejected attempt receipts are retained and included in accounting. Missing receipts for calls that crashed before reporting are outside these totals; Runtime must retain its own call ledger and reconcile it.

`dt llmals-usage --json` and `GET /api/llmals/usage` report known token subtotals, missing telemetry, unverified versus attested event counts, and actual/estimated costs separately per currency. No exchange rates, token estimates or subscription-derived dollar prices are invented. `partial`, `unknown` or `invalid` is not a complete bill. Historical records remain readable but have unknown usage. Studio displays these qualifications.

## Receipt integrity and external attestation

Changes to a response after a validation record exists now fail closed. Legitimate rejected-output repair archives the old attempt and resets only its old validation. Editing both local files could still evade an unsigned checksum. It is not a security boundary against a writer of the directory.

For stronger assurance, Runtime signs the receipt using **Ed25519**, with a private key outside worker/studio access. The signature covers the exact job (including prompt, schema, role and session policy), output, session/turn identity and usage. Runtime must capture the output and telemetry itself; signing an unverified worker assertion merely authenticates that assertion.

The host installs a trust policy outside worker control and points `DT_HARNESS_TRUST_FILE` to its absolute path:

```json
{
  "version": "harness-trust/1",
  "requireSigned": true,
  "keys": { "runtime-key-id": "-----BEGIN PUBLIC KEY-----\n...\n-----END PUBLIC KEY-----\n" }
}
```

No trust key is generated, auto-enrolled or taken from a response. Missing/invalid policy files fail. Missing signatures fail in strict mode. Unknown signers, wrong key types and modified signed bytes fail under a configured policy. Without a policy the compatibility lane labels records `unattested` or `unverified-signer`; it does not pretend those are verified.

The signer uses `harnessSigningPayload(job, receipt)` from `@sa/llm`. Sign its UTF-8 bytes before adding `attestation`, using Node `sign(null, bytes, privateKey)`, or equivalent Go Ed25519. The payload is canonical JSON: recursively lexicographically sorted object keys, array order preserved, standard JSON string encoding, no whitespace; numbers must follow JavaScript JSON serialization. The detached envelope is:

```json
{ "version": "harness-attestation/1", "keyId": "runtime-key-id", "signature": "base64-encoded-64-byte-Ed25519-signature" }
```

Use the TypeScript helper as the interoperability reference. Trust configuration and private-key isolation belong to Runtime deployment; a process allowed to rewrite both trust policy and receipts is outside this protection. Signatures attest the configured sender's bytes, not independent thought, truthful usage, complete historical logs, visual quality, or publication authority. Runtime's protected transcript/call ledger is the corroborating source. A removed signed receipt cannot be detected without that external ledger.

Submit output and evidence together:

```sh
dt llmals-submit --id=<request-id> --session=<session> --turn=<turn> --response=/absolute/output.json --evidence=/absolute/evidence.json --json
```

`evidence.json` contains `{ "usage": [...], "attestation": {...} }`. The existing web response route accepts the same top-level fields alongside `sessionId`, `turnId` and `output`. Verification runs on submission, consumption and reporting. A validated receipt cannot acquire different telemetry afterward; late accounting belongs in Runtime's ledger, not a silent edit to accepted evidence.

## Runtime handoff, not a studio supervisor

`dt llmals-runtime-handoff --json` and `GET /api/llmals/runtime-handoff` expose `llmals.runtime-handoff/1`: work IDs, exact request paths, roles, session policies and current status. `studioProvidesSupervisor` is explicitly false. Jobs carry the requested output-token limit when supplied, and that limit participates in their identity. It is a requested ceiling, not proof of enforcement.

Runtime must implement:

1. Durable scheduling and exclusive leases keyed by request ID, plus cancellation/retry policy.
2. Distinct writer/cast/critic/director sessions; never reuse a fresh-reader session. No prompt-history leakage into a blind reader.
3. Heartbeats, timeout detection, restart/recovery and budget enforcement. A submission lock in this repository is not a distributed lease.
4. Provider-counter capture, invocation IDs, protected transcripts and cost reconciliation.
5. Signing outside worker control and submission through the shared receipt boundary.
6. Resume of the originating authoring invocation after jobs are answered, continuing until accepted source or a typed hold. Runtime retains that invocation when it launches authoring; the studio does not guess it from a prompt.

This repository adds the handoff and verification side. It does not claim that Runtime has implemented or deployed this supervisor, that the current host supplies usage counters, or that existing records have been retroactively attested. Those are the remaining integration obligations.
