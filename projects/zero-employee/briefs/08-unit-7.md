---
brief: zero-employee-go-remaining-program
n: 08
slug: unit-7
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Unit 7 — local capability broker, repositories and workspaces

Authority: **PROPOSED**, carrying repository-topology and credential-isolation decisions.

## Outcome

Models perform bounded external effects without receiving reusable credentials, while ZEO provisions exact repository/workspace state and proves which bytes an effect or gate used.

## Objects

`CapabilityDefinition`, `CapabilityLease`, `CredentialBinding`, `RepositoryRegistryEntry`, `WorkspaceLease`, `SandboxBootReceipt`, `EffectRequest`, `EffectReceipt`, `RevocationReceipt`.

Repository registry records stable ID, provider URL, local canonical path, protected base, topology profile, allowed effects and verification policy. Credentials bind local Keychain/provider subjects to capabilities, not seats by ambient shell environment.

## Minimum kernel capability broker

Grant one attempt a one-effect lease for a GitHub operation through a local broker. The model receives only bounded request/result data. Revoke the lease and prove the next request refuses. No token appears in environment, prompt, log, journal, receipt or provider trace.

## Repository topology

Default: real clean canonical protected-base worktree plus managed linked worktrees. Canonical never switches off its registered base. Hybrid bare is fatal. Advanced true bare hubs are deferred and must be storage-only with explicit object typing.

Exact pushed-SHA verification uses a scrubbed leased sandbox or detached worktree at every live-code SHA. Transitional hooks are local feedback only and must prove real-worktree context, repository identity, sole live SHA and governed cleanliness.

## GitHub account isolation

Every seat/provider effect selects an explicit credential binding and isolated GitHub configuration directory/process environment. `eval` in a parent shell is not identity. Before effect, ZEO proves organization seat, provider numeric subject, expected account and capability lease agree. Wrong or invalid account refuses before network mutation.

## Acceptance probes

Fresh tmux inherits wrong account; `codex resume` loses shell exports; invalid token; two seats share config dir; model reads token; repo target differs from cwd; canonical off base; hybrid bare; dirty lease expiry; pushed SHA differs from gated SHA; multi-SHA push; revocation race; effect succeeds but receipt lost; duplicate effect request; workspace symlink escape; dependency boot drift; interrupted cleanup.

## Closure gate

Cross-vendor attempts operate one repository with distinct seat-bound provider subjects and no Operator credential handling. Every gate names exact repository, workspace and SHA. Revocation and crash replay are proven.

## Non-goals

No secrets vault service, VPN product, enterprise IAM, general container platform or Git server.

## Capability model

CapabilityDefinition fields: stable kind/version, allowed operations, resource selector grammar, argument schema, result schema, risk class, idempotency support and required decision authority. CapabilityLease fields: subject attempt/packet, exact operations/resources, issue/expiry/revocation, maximum effects, idempotency namespace, local credential binding, authority source and fencing token.

Effect path:

1. Provider emits an `EffectRequest` conforming to a leased capability.
2. Broker authenticates local attempt channel and lease fence.
3. Validate operation/resource/arguments and risk policy.
4. Re-observe exact external preconditions.
5. If effect key already completed, return prior receipt.
6. Execute locally with seat-bound credential profile.
7. Persist effect observation and receipt before returning sanitized result.
8. Ambiguous network outcome remains unresolved and blocks retry until reconciled.

## Credential binding

```yaml
credential_binding_id: credbind_<uuid>
organization_id: org_<uuid>
seat_id: seat_<uuid>
provider: github
expected_login: profrod-ai
expected_numeric_subject: "210677307"
config_root: <managed local path ref>
keychain_item_ref: <opaque local ref>
allowed_capabilities: [github.review, github.comment]
validity: <event stream>
```

The broker probes the active numeric subject immediately before an authority-sensitive effect. Shell `GH_CONFIG_DIR`, `eval`, tmux inheritance or provider resume state are never accepted as proof. Invalid/mismatched account refuses before mutation.

## Workspace lifecycle

`WorkspaceLease`: repository ID, canonical base commit, branch/ref, absolute managed path, owning packet/attempt, ownership fence, boot receipt, dependency digest, dirty policy, checkpoint state, expiry and collection disposition. Creation uses the registry, fetches exact base, creates linked worktree/sandbox, verifies head/cleanliness, installs hooks/dependencies through bounded boot and receipts exact environment.

Exact-SHA gate receives pushed local SHA(s), classifies ref-only operations, creates/scrubs a leased sandbox per distinct live-code SHA, provisions dependencies, runs governed commands and records command/log digest. Caller `HEAD` never substitutes.

## Commands/codes

```text
zeo capability grant|revoke|inspect
zeo effect request|reconcile
zeo credential enroll|verify|revoke
zeo workspace create|checkpoint|inspect|release
zeo gate pushed-sha --stdin
```

Codes: `CAPABILITY_LEASE_MISSING`, `CAPABILITY_SCOPE_REFUSED`, `CAPABILITY_REVOKED`, `EFFECT_KEY_CONFLICT`, `EFFECT_OUTCOME_AMBIGUOUS`, `CREDENTIAL_SUBJECT_MISMATCH`, `CREDENTIAL_INVALID`, `CREDENTIAL_SECRET_EXPOSURE`, `WORKSPACE_BASE_MISMATCH`, `WORKSPACE_DIRTY_UNDECLARED`, `WORKSPACE_FENCE_STALE`, `PUSH_SHA_NOT_GATED`, `SANDBOX_BOOT_FAILED`.

## Packetization

- **7A kernel**: local capability broker, one GitHub read/effect capability, revoke proof.
- **7B**: credential enrollment/subject verification and isolated config roots.
- **7C**: repository registry + workspace leases + bounded boot.
- **7D**: exact pushed-SHA gate and conservative workspace retirement integration.

## Expanded closure evidence

Fresh tmux and resumed provider with wrong account; two seats concurrently using distinct accounts; token invalidation; prompt/log/journal secret canaries; revoke-before-effect and revoke-race; effect success/receipt crash; repeated key; canonical worktree protected; hybrid bare refusal; multi-SHA push; exact sandbox command/log proof; dependency boot failure; dirty expiry; symlink escape; complete cleanup receipt.
