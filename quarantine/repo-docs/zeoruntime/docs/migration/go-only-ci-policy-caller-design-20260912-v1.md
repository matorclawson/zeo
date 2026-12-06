**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DESIGN

# Permanent policy caller implementation design

Scope: H1 caller integration under Principal SOW-33, from runtime
`c1c1ec1f2475a6a005e6ff5376be429e3ef5705c`. The approved policy-generation design
is `ca15e6fbc2ee43bd32bbe7c814e89bbb9e12f41b`. Tooling owns the policy engine and
administrative CLI; this contribution owns consumer evaluation, publication and
workflow wiring. This design grants no installed execution, keys or activation.

## Fixed trust and data flow

The production consumer uses a separately admitted root-owned registry, outside
candidate source, with fixed repository identity/ref/genesis, permanent outer
contexts/publishers, native floors, admitted inner workflow identities and exact
local execution plan/receipt-signer bindings. The established system Operator
anchor verifies policy; the receipt signer is a distinct controller key. Neither
key, verifier path nor trust registry comes from a candidate policy or checkout.
Production startup accepts no environment override for these trust sources.

New `internal/cipolicygate` is the shared evaluation layer. It calls tooling's
`CIPolicyEngine.ValidateCIPolicyAcceptance` for an exact source OID. A distinct
preparation route validates exact-target approval and
`PreparationRequirements`, including the union of prior/new inner contracts.
Preparation does not require a published approval tag that only becomes reachable
in the atomic source/tag activation. Acceptance does require admitted lineage and
the approval tag. Missing accepted policy never selects the legacy provider variable.

The evaluator verifies every inner contract against the same source OID. A local
contract requires the signed local receipt, its independently admitted signer and
exact plan digest, successful exit, and source identity. A hosted contract requires
an independently fetched completed/successful check with exact source, context and
publisher; workflow identity must match the admitted producer where available.
Skipped, neutral, cancelled, stale or wrong-publisher checks are failures. Output
records repository, source, policy digest, generation, provider, outer publisher
and all proof identities. Candidate output is never a success authority.

## Production callers

The runtime App outer gate is published by the existing trusted delivery App client.
A policy-aware coordinator must run for exact-source candidates independently of
local receipts, so hosted selection can finish without first running local CI.
It invokes the evaluator before publishing `ci/zeo/runtime` under App4796237.
Existing generic local/fleet publication cannot bypass this route for an admitted
outer context. Existing native floors stay separate and keep their publisher.

The product workflows replace job-level `ZEO_CI_PROVIDER` selection with an
admitted resolver and explicit execution children. The `zeo` outer and
`macos-unit1` floor run regardless of provider or inner-job skip/failure. Their
authoritative resolver/verifier is an installed/pinned qualified executable, not
`go build` from candidate source. Candidate builds remain permissible only as
isolated verification work whose result is consumed by the trusted gate.

There is a bootstrap boundary before installing these callers: hosted runner
placement of the qualified executable/registry, actual unchanged required-context
and App bindings, inner execution plan/workflow qualification, and independently
admitted workflow definitions. No fake binary digest, placeholder release pin,
candidate-selected download or unchecked fallback will stand in for that boundary.

## Workflow authority limitation

A required Actions context plus App15368 does not by itself identify the trusted
workflow implementation. A candidate could otherwise replace its YAML step and
emit the same name. Reusable workflow pinning alone also does not prevent replacing
the caller. Existing independent workflow admission/protection must therefore bind
the actual authoritative caller before activation. Provider check-run/workflow-run
identity checks can bind hosted inner producers; they cannot make a mutable outer
workflow authenticate itself. The Principal must qualify this boundary, retaining
the existing stronger gates until it is established. Repository YAML alone is not
proof of a permanent trusted outer gate.

## Required tests and completion evidence

Use independent signed policy chains and receipts, exact-source local/hosted cases,
old-policy copies, wrong publishers, missing inner proof, skipped outer prevention,
native floor retention and preparation union requirements. Exercise actual consumer
entrypoints and publication requests; library-only success is insufficient. Tests
and all candidate execution belong in the Principal's isolated venue. Installed
caller/runner admission, actual provider CAS, protected-ref bootstrap and effective
apply/rollback remain separate H1 completion evidence.
