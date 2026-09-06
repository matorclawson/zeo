**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `ACTIVE`

# Principal brief: Sovereign Agent to ZEO Creator resources integration

## Operator direction and temporary authority shape

The Operator seated `sap2`, then directed this Principal to understand ZEO
Creator, determine how Sovereign Agent works with it, and create documented
examples in `profrodai/sovereign-agent-resources`. The Operator stated that the
Sovereign Agent Master and Sparring seats are offline and directed the Principal
to perform the work alone.

For this packet only, the Principal therefore performs scope, implementation,
verification, and adversarial review. This is an explicit Operator-directed
deviation from the normal separation of duties; it does not reactivate, replace,
or impersonate Master or Sparring, and it creates no standing precedent for
self-acceptance. Every claim must remain reproducible from commits and commands
so returning seats can review it independently.

## Ground verified before scope

### ZEO Creator

- Repository: `profrodai/zeocreator`.
- Inspected main: `4d807f68c330a075e27c7b4714ca0ebf2e88f948`.
- Package metadata: `zeo-creator 0.2.0.dev0`, Python 3.14+, exact
  `zeocore==0.9.0`.
- PyPI JSON returns HTTP 404. ZEO Creator is not a released registry package.
- The repository was created at `2026-09-05T02:22:03Z`; no age or download
  evidence exists at a package registry.
- `make verify` passes: Ruff, strict mypy, 58 tests, regenerated-reference
  identity, strict docs, three cross-language digest vectors, wheel and sdist
  inspection.
- `make doctor` reports Python 3.14.3, Zeocore 0.9.0, 20 manifests and 20 OpenAI
  projections.
- Every public example runs without credentials. The reference portfolio
  produces eight assignments, eight briefs, eight validated manifests, sixteen
  proposals, two assessments, and zero executed operations.

ZEO Creator owns typed creator-domain transformations: research synthesis,
editorial planning, producer-neutral briefs, delivery validation, write-free
distribution proposals, and performance assessment. It must not own workflow
state, credentials, scheduling, approvals, renderer internals, or provider
writes.

### Sovereign Agent

- Inspected released main:
  `3ad8e52788b9c10902e166cf3ddc6fa108e22a12`, package 1.4.0.
- Sovereign Agent is the executable textbook and bounded builder-facing
  governance implementation. It creates outcomes, SOWs, assignments, receipts,
  verification, review, and acceptance for its own execution model.
- Version 1.4 has no public adapter for registering an arbitrary Python
  capability as an intelligence provider and no generic API for importing an
  external capability result as a completed assignment receipt.

### Resources catalog

- Inspected main:
  `79ad97f1282e0d072a574c0e9b1b31c072ecf852`, zero open PRs at intake.
- Root pins remain Sovereign Agent 1.4.0 and Zeocore 0.6.0.
- One resource per PR is binding. A resource carries README, pyproject, locked
  dependencies, runnable material, a smoke command, offline execution, real
  output, and explicit non-claims.

## Architectural decision

Build one isolated resource, `examples/sovereign-agent-zeocreator-handoff`,
containing several runnable stages and negative controls.

The truthful connection is an application-owned, digest-bound handoff:

```text
Sovereign Agent outcome
  -> ready SOW
  -> exact assignment id
  -> application adapter maps the assignment into ZEO Creator contracts
  -> ZEO Creator ContentBrief carrying that exact assignment id
  -> deterministic local producer bytes
  -> byte-derived ArtifactManifest
  -> ZEO Creator delivery validation
  -> write-free publication proposals
  -> zero provider operations executed
```

The example must not claim that ZEO Creator executed inside Sovereign Agent's
provider registry or that Sovereign Agent accepted the external result. Those
integration points do not exist in the released APIs. The handoff artifact must
name this limitation and make the missing generic receipt bridge observable.

## Dependency decision

The resource contract normally says to consume frameworks from PyPI. That is
impossible for ZEO Creator today because PyPI returns 404 and upstream's own
installation contract is Git-based. Under the Operator's direct request and
explicit offline-Master condition, this packet permits exactly one temporary
exception:

```text
zeo-creator @ git+https://github.com/profrodai/zeocreator.git@4d807f68c330a075e27c7b4714ca0ebf2e88f948
```

The dependency must be immutable in both `pyproject.toml` and `uv.lock`.
Sovereign Agent remains exactly `1.4.0`. The resource must not directly pin
Zeocore, alter `ZEOCORE_VERSION`, edit catalog tooling, imply PyPI release, or
generalize this exception to another resource. A future released ZeoCreator
version requires a separate catalog migration.

## Deliverables

One resource directory plus one row in `examples/README.md`:

1. A runnable end-to-end demonstration using only temporary local state and
   deterministic content bytes.
2. An application-owned adapter that binds the Sovereign Agent assignment ID
   to the ZEO Creator editorial assignment and verifies the binding before
   continuing.
3. A byte-derived artifact manifest, successful ZEO Creator delivery review,
   and write-free distribution proposal.
4. Negative controls that prove an assignment-identity mismatch and post-
   manifest byte tampering are refused.
5. A smoke checker that validates observable behavior, not strings alone.
6. README metadata, exact run commands, captured real output, architecture,
   boundaries, break-it exercises, and explicit non-claims.
7. Committed `uv.lock` and no secrets, network calls, accounts, or persistent
   state in the core path.

## Definition of done

- `uv sync --frozen` succeeds from the new resource.
- The example emits a Sovereign Agent outcome/SOW/assignment, a matching
  ZeoCreator brief, a ready delivery review, at least one proposed operation,
  and `executed_operations: 0`.
- Identity mismatch and byte tamper controls both exit through named refusal
  paths.
- The smoke checker fails if the happy path never ran or either negative control
  stops refusing.
- `make validate` and `make check-all KEEP_GOING=1` pass at repository depth.
- The resources diff contains only the new resource and its category-index row.
- An append-only closeout brief records exact commits, commands, outputs,
  limitations, and the review debt returning Master/Sparring inherit.

## Must not

- No publication, connector write, credential use, OAuth, provider SDK, model
  call, network call in the example, or side effect outside a temporary root.
- No changes to Sovereign Agent, ZeoCreator, resources tooling, shared version
  pins, or another resource.
- No claim of production readiness, package release, human editorial approval,
  or full Sovereign Agent acceptance integration.
- No restart of completed Sovereign Agent 1.4, Unit 12, book, publisher-quality,
  or resources-migration work.

## Returning-seat review map

Master should reconstruct the exact dependency lock, repository diff, and full
gate. Sparring should attack identity continuity, digest validity, negative
control sensitivity, executed-operation count, and every non-claim. Neither
seat should trust this Principal's closeout merely because the Principal also
implemented it.
