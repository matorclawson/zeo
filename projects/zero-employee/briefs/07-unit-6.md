---
brief: zero-employee-go-remaining-program
n: 07
slug: unit-6
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Unit 6 — vendor-neutral provider-runtime adapters

Authority: **PROPOSED**; provider runtimes are workhorses, never organizational actors.

## Outcome

ZEO starts, observes, interrupts, resumes, replaces and terminates bounded attempts across coding-agent vendors without changing organizational identity or truth.

## Adapter contract

`DescribeCapabilities`, `Start`, `Deliver`, `Resume`, `Observe`, `Interrupt`, `Terminate`, `CollectUsage`.

Inputs are an attempt envelope, context manifest, read/write capability references, depth/count/resource limits and required output contract. Outputs are observations, artifacts, usage and provider-native session references. Provider session IDs are observations only.

## Laws

- ZEO owns execution topology, depth and width.
- Delegation depth defaults to zero; helpers require explicit allowance.
- Children never acquire seat identity or authority and cannot spawn unless depth permits.
- Provider-native messages never bypass the 2D-III ledger.
- Provider replacement creates a new attempt under the same packet.
- Same-context helpers cannot satisfy separation of duty.
- An adapter exposes capabilities, never authority.
- Credentials are capability-brokered by Unit 7 and never serialized into prompts or receipts.

## Minimum kernel slice

Codex and Claude Code adapters execute the same bounded packet contract. Kill the first provider after a durable checkpoint, reconstruct under the second, deliver to independent review, and complete one real integration without Operator relay.

## Acceptance probes

Provider session disappears; resume token invalid; output before checkpoint; helper spawned at depth zero; child attempts authority claim; unsupported interrupt; terminate acknowledged but process alive; usage missing; provider clock wrong; duplicate output; artifact outside writable scope; model requests credential; provider state claims completion without delivery; adapter replacement changes seat; same provider context reviews itself.

## Go-primary dependency

Passing this unit’s minimum slice, plus the Unit 3–5 and Unit 7 kernel slices, is necessary for the Go-primary flip. It is not sufficient without parity, rollback and no-relay evidence.

## Closure gate

At least two independently implemented adapters pass the shared conformance suite; one mid-packet replacement succeeds; no provider-specific field enters organizational schemas; unsupported features fail closed.

## Non-goals

No provider marketplace, remote hosted control plane, model router optimized by leaderboard score or provider-owned hierarchy.

## Attempt envelope

```yaml
schema: zeo.provider-attempt/v1
attempt_id: attempt_<uuid>
packet_id: packet_<uuid>
seat_id: seat_<uuid>
runtime_binding_id: binding_<uuid>
provider_adapter: <name+version>
provider_profile: <local profile id>
context_manifest: <digest+artifact refs>
expected_output_contract: <schema ref>
capability_leases: [<Unit 7 refs>]
ownership_lease: <Unit 4 ref>
budgets: {depth, children, tokens, money, elapsed}
checkpoint_policy: <policy ref>
resume_from: <checkpoint ref|null>
```

Adapter implementations translate this envelope into provider-specific invocation without exposing organizational schema to provider control. Provider output is first stored as untrusted observation, validated against output contract, scanned for secrets/path escapes, then admitted as a delivery candidate.

## Adapter behavioral contract

- `Start` is idempotent on attempt ID and returns provider-session observation.
- `Deliver` sends bounded context/instructions; it cannot alter authority or budgets.
- `Observe` is read-only and labels incomplete/unknown provider states.
- `Resume` requires a ZEO checkpoint plus provider capability; provider conversation memory alone is insufficient.
- `Interrupt` requests bounded pause and records whether confirmed.
- `Terminate` verifies process/session cessation where observable.
- `CollectUsage` returns measured, estimated or undeclared usage with provenance.
- `DescribeCapabilities` is versioned and cached only within a freshness policy.

## Process isolation

Every attempt gets a process group, explicit working directory, sanitized environment, dedicated provider config root, stdout/stderr capture with size limits and cancellation context. Provider CLIs may not inherit the Operator shell’s GitHub/account state. Unit 7 injects only capability endpoints/opaque handles, not secrets.

## Codes and commands

```text
zeo provider list|describe
zeo attempt start --envelope FILE
zeo attempt observe --attempt ID
zeo attempt checkpoint --attempt ID
zeo attempt interrupt|terminate --attempt ID
zeo attempt resume --attempt ID --checkpoint ID --provider PROFILE
zeo attempt collect --attempt ID
```

Codes: `PROVIDER_CAPABILITY_MISSING`, `PROVIDER_SESSION_UNKNOWN`, `PROVIDER_OUTPUT_INVALID`, `PROVIDER_DELEGATION_DEPTH_REFUSED`, `PROVIDER_CHILD_LIMIT_REFUSED`, `PROVIDER_CONTEXT_SECRET_DETECTED`, `PROVIDER_WORKSPACE_ESCAPE`, `PROVIDER_INTERRUPT_UNCONFIRMED`, `PROVIDER_TERMINATION_UNCONFIRMED`, `PROVIDER_USAGE_UNDECLARED`, `PROVIDER_REVIEW_INDEPENDENCE_FAILED`.

## Packetization

- **6A kernel**: adapter interface, process supervisor, Codex adapter.
- **6B**: Claude Code adapter and shared conformance suite.
- **6C**: checkpoint/resume and cross-provider replacement.
- **6D**: remaining vendor capability profiles and degradation semantics; no provider required for closure beyond the two reference adapters.

## Expanded conformance suite

Same attempt ID start twice; provider CLI missing; login invalid; config-root collision; wrong cwd; depth-zero helper request; provider writes outside workspace; output schema violation; secret canary echo; process dies before checkpoint; checkpoint stored before provider acknowledgment; provider memory exists but ZEO checkpoint absent; interrupt ignored; orphan process after terminate; usage unavailable; identical packet resumed with second vendor; same-context review submission; provider reports done without delivery receipt.
