**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

# Principal handover: Sovereign Agent to ZEO Creator resources integration

## Outcome

The requested integration example is implemented, committed, pushed, and open
for protected-trunk review in `profrodai/sovereign-agent-resources` PR #15:

- PR: `https://github.com/profrodai/sovereign-agent-resources/pull/15`
- head: `bf6c4cefee505fcbce50fda979974ef780db25fd`
- branch: `principal/sap2/zeocreator-examples-20260906`
- state at filing: `OPEN`, all applicable checks green, `REVIEW_REQUIRED`

The implementation is intentionally not merged. The Operator directed Principal
`sap2` to understand ZEO Creator and perform the normally separated scope,
implementation, and review preparation because Master and Sparring are offline.
That explicit temporary authority made the work possible; it did not erase the
protected-trunk independent-review boundary or authorize a self-approval.

The active scope brief is the preceding append-only document:
`PRINCIPAL-SOVEREIGN-AGENT-ZEOCREATOR-RESOURCES-INTEGRATION-2026-09-06.md`.
After rebasing on org `origin/main` at `9673b140`, it is remote-contained at
`9a7a9214aac7dd39097a98274162f00d0e243045`.

## What was built

One maintained resource was added:

```text
examples/sovereign-agent-zeocreator-handoff/
  README.md
  check_examples.py
  pyproject.toml
  src/handoff.py
  src/run_demo.py
  uv.lock
```

The only file outside that directory is its single catalog row in
`examples/README.md`. No Sovereign Agent, ZEO Creator, catalog-tooling, shared
version-pin, or unrelated resource file changed.

The example creates a real temporary Sovereign Agent organization, active
outcome, assigned SOW, and assignment. An application-owned adapter maps the
exact Sovereign Agent assignment ID into a ZEO Creator `EditorialAssignment`,
then invokes the public capabilities:

```text
creator.create_content_brief@1.0.0
  -> deterministic local producer bytes
  -> byte-derived ArtifactManifest
  -> creator.validate_delivery@1.0.0
  -> creator.prepare_distribution@1.0.0
  -> one proposal and zero executed operations
```

The adapter refuses before creator invocation if the identity differs. It also
re-reads the produced bytes immediately before delivery validation and refuses
if byte length or SHA-256 no longer matches the manifest. These are behavioral
controls, not presence checks.

## The truthful connection boundary

Sovereign Agent governs the work envelope. ZEO Creator performs typed,
creator-domain transformations. The application owns the mapping between them.
ZEO Creator does not become a Sovereign Agent intelligence provider merely by
being imported.

Sovereign Agent 1.4.0 exposes neither a public arbitrary-Python capability
provider nor a generic API for importing an external capability result as a
completed assignment receipt. The example therefore does not call
`Organization.run_assignment`, does not synthesize a Sovereign Agent receipt,
and reports `acceptance_recorded: False`. The generated `handoff.json` is
application evidence linking IDs and digests; it is not mislabeled as a
Sovereign Agent receipt.

The final ZEO Creator result is `ready_for_approval`, not human-approved. Its
publication operation is proposed, never executed. No connector, credential,
OAuth flow, provider SDK, model, scheduler, retry loop, or persistent state is
in the core path.

## Exact dependency decision

Ground inspection used:

- ZEO Creator main
  `4d807f68c330a075e27c7b4714ca0ebf2e88f948`, package
  `zeo-creator 0.2.0.dev0`, exact `zeocore==0.9.0`;
- Sovereign Agent main
  `3ad8e52788b9c10902e166cf3ddc6fa108e22a12`, release `1.4.0`;
- resources main
  `79ad97f1282e0d072a574c0e9b1b31c072ecf852` at intake.

PyPI returned HTTP 404 for ZEO Creator. Its own installation contract uses Git.
The resource therefore records the narrow Operator-authorized exception as an
immutable direct reference in both dependency declaration and lock:

```text
zeo-creator @ git+https://github.com/profrodai/zeocreator.git@4d807f68c330a075e27c7b4714ca0ebf2e88f948
```

`uv.lock` resolves that exact commit, Sovereign Agent 1.4.0, and transitive
Zeocore 0.9.0. The repository's shared direct pins remain Sovereign Agent 1.4.0
and Zeocore 0.6.0. This exception is not precedent for an unpinned branch or a
second resource. Migration to a registry release is separate reviewed work.

## Reproducible evidence

From the resource directory, `uv sync --frozen` installed the locked graph.
`uv run python src/run_demo.py` returned:

```text
=== governed handoff ===
outcome: ACTIVE
sow: ASSIGNED
assignment: CREATED
origin: manual
assignment binding: MATCH
delivery ready: True
proposed operations: 1
executed operations: 0
sovereign acceptance recorded: False
=== refusal controls ===
identity mismatch: REFUSED (assignment_identity_mismatch)
byte tamper: REFUSED (artifact_bytes_changed)
```

`uv run python check_examples.py` returned:

```text
PASS governed handoff: assignment-bound brief and one write-free proposal
PASS refusal: assignment_identity_mismatch
PASS refusal: artifact_bytes_changed
```

The following all passed from the resources repository root:

```text
python scripts/check_project.py examples/sovereign-agent-zeocreator-handoff
make check-all KEEP_GOING=1
make validate
git diff --check
```

The full local result was seven projects scanned, eleven catalog-tooling tests
passed, zero errors, and zero warnings. After push, GitHub reported these
applicable checks successful:

```text
offline gate          pass
install every project pass
zeo                   pass
```

`upstream release check` and `zeo-certify` were skipped by workflow routing;
they are not represented as passes. Remote containment was proven by
`git branch -r --contains bf6c4ce`, which returned
`origin/principal/sap2/zeocreator-examples-20260906`.

## Adversarial review performed by Principal

Because the independent seats are offline, Principal performed a FORCE-style
self-review while preserving the fact that it is self-review:

- enumerated the complete diff and confirmed one resource plus one index row;
- inspected all authored source and documentation after mutation;
- ran line-count and placeholder-elision guards;
- inspected the lock source and confirmed the requested and resolved Git hashes
  are the same immutable ZEO Creator commit;
- searched the core path for network, environment-secret, subprocess, and
  execution-shaped calls;
- executed the happy path and both failure paths;
- ran the individual project gate, the full catalog gate, and remote CI;
- refused to infer Sovereign Agent receipt acceptance or publication execution
  from ZEO Creator's successful contract validation.

Blind spot: the same seat specified, implemented, and adversarially reviewed the
change. Green behavioral and repository gates do not substitute for an
independent reader attacking the architectural claims.

## Cold-start instrument finding

During orientation, `zeo-cold-start` was invoked with a repository-root value
where its `--sows-root` interface expected the SOW corpus. It generated a
misrouted duplicate SOW outside the canonical stream chain. Principal read that
file in full, confirmed it was uncommitted and duplicative, and removed only
that generated file. The existing committed canonical Sovereign Agent
cold-start SOW was untouched.

This is an instrument/usability finding, not evidence against the repository:
the argument name does not itself prevent a caller from supplying the broader
repo root. A future tool improvement could validate that the resolved root is a
SOW corpus before writing. No tool change is included in this packet.

## Returning-seat review debt

Master should:

1. fetch PR #15 and verify its head is exactly `bf6c4cefee505fcbce50fda979974ef780db25fd`;
2. reconstruct the one-resource diff and the immutable dependency resolution;
3. rerun `make check-all KEEP_GOING=1` and `make validate`;
4. decide whether the documented non-PyPI source-pin exception is acceptable;
5. merge only through the protected-trunk process if satisfied.

Sparring should attack:

1. whether Sovereign Agent identity survives the application mapping;
2. whether current bytes, rather than a self-consistent stale manifest, are
   actually checked;
3. whether either negative control can silently stop exercising its refusal;
4. whether `ready_for_approval`, proposal creation, or `handoff.json` is
   overstated as approval, execution, or a Sovereign Agent receipt;
5. whether any secret, network, provider-write, or persistent-state path escaped
   the stated boundary.

Until that review occurs, the correct status is HANDOVER: implementation and
evidence are complete, CI is green, and merge is intentionally blocked on
independent review.
