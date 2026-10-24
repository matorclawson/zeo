**Created:** 2026-10-24 · **Last-updated:** 2026-10-24 · **Status:** DESIGN; refines the same R1/R2 packet, no admission or interface approval.

# Same-job recipe and action preimage receiving

sow: DESIGN-runtime-actor-and-job-placement-consolidated-v2-2026-10-24 deliverable1.

## Candidate refinement before booking

The first Section3 answers selected the existing committed zeocore contract pack, while explicitly requiring a longer existing recipe if interruption could not occur during its execution. Zeocore's owner confirmation `ans_b96861098997e2ba` at00:49:51 reports its four tests finish in0.14s on Mat. That result is owner evidence, not Runtime qualification. Its follow-up `msg-zeocore-20261024T005001Z-fe17a5` at00:50:01 corrects the ancestry: the longer existing `tests/test_release_metadata.py` is fully present at the SAME named revision. No candidate revision change is necessary.

Root therefore chooses that longer existing test for the first acceptance scenario, at `zeroemployeeorg/zeocore@25a9c899c17ac6cdf54f4949e54b0fcc800cce91`, tree `299510215a3d6a6638e4becd021014b6706c8061`. Fixed recipe: pinned Python runs `-m pytest -q -p no:cacheprovider tests/test_release_metadata.py`. Owner reports45 test functions/59 collected, approximately27s on Mat, not an ENG/Pomar result or promised timing. Interruption must be preceded by observed actual running execution. Neither a pre-dispatch pause nor withholding a completed result satisfies interrupted execution. No arbitrary sleep or extra per-run limit is added.

Root independently fetched the immutable source/lock bytes through GitHub, without executing them:

| Input | Bytes | SHA256 |
|---|---:|---|
| tests/test_release_metadata.py | 32083 | `1b49627e9ceb880d5ff0a5e0512ec0f4257ab8683d2407dacc436ae457d6d4bb` |
| uv.lock | 686037 | `3347489c530628d9478d5b01e366ec05c86f30cfe0dcf2184c62b51f5da0132b` |
| pyproject.toml | 15635 | `2900de18523e9021b1123d1254e02f9ee651bb5f16a997c6eacdf0fff531b895` |

[Exact real test](https://github.com/zeroemployeeorg/zeocore/blob/25a9c899c17ac6cdf54f4949e54b0fcc800cce91/tests/test_release_metadata.py), [lock](https://github.com/zeroemployeeorg/zeocore/blob/25a9c899c17ac6cdf54f4949e54b0fcc800cce91/uv.lock).

The full source tree is required: tests read release/workflow YAML, the pinned installer and project metadata, and run committed release scripts against throwaway repositories and loopback HTTP servers in scratch. This is not a publishing or signing job. Need pinned Git, Python>=3.12, pytest, PyYAML and complete transitive package closure from the exact lock. No PYTHONPATH emergency fallback substitutes for a qualified package environment. No GitHub/provider credentials reach it. Test-local127.0.0.1 sockets require the exact reviewed R4/profile permission; no external egress is inferred. Job subprocesses stay inside the actual isolation/lifetime boundary.

The declared environment requires pandoc3.11; a3.10 host is INELIGIBLE. These tests inspect installer policy but do not prove actual pandoc conversion. Environment hashes, dependencies staged by hash, worker/caller/class, class-derived time/output limits and complete FIT/reservation remain UNBOUND; no new class, target account, worker, exception or execution window is claimed. Pomar and zeocore recipe receiving and Scheduler booking have been requested in `root-placement-zeocore-longer-recipe-exact-receiving-20261024`.

## Complete computation identity without new implicit fields

Pomar scoped-design agreement `ans_1e19ebd5a8c227c3` accepts Root/Pomar boundary only; it requires explicit recipe/input/output derivation and immutable revalidation linkage before API freeze. Root accepts that condition.

Keep the governing action preimage's declared fields: `argv`, `env`, `input_root_digest`, `environment_digest`, `timeout`, `resources`, encoded canonically under a versioned schema. The input root includes a versioned manifest binding repository/commit/tree, complete source entries and materialization rules, recipe ID/version and reviewed class revision, dependency closure manifest, output paths/formats/size/completeness contract and any test data. It does not include its own root digest. Thus a different recipe/class/output contract changes the input root and action digest even if argv is unchanged; no hidden mutable recipe lookup is authoritative.

`environment_digest` binds OS/architecture, actual exact tool versions AND binary hashes, lockfiles and the installed dependency closure. Source/dependency entries are hash-addressed, organization-authorized, and checked when materialized. Environment, source tree and input root are distinct; none substitutes for the others. `timeout` states the whole-lifecycle origin/budget/deadline semantics, not just child execution timeout. `resources` contains the exact admitted request; caller values cannot expand class maxima. Unknown clock bridge or source/environment closure refuses eligibility, not defaulting to zero/free.

The pure action digest excludes job/attempt IDs, request key, current lease token, priority and observation times: these belong to requested execution, admission and authority, so retries can share computation identity while remaining distinct attempts. Deadline enforcement remains in the durable job/admission record; changing a request's budget semantics changes the action preimage. Two separate jobs sharing an action are never deduplicated into one accepted execution by default. No caching is enabled.

Before implementation, R1/R2 review must freeze the precise preimage/manifest shapes and independent fixed canonical byte/hash vectors, including changed output contract and changed recipe cases. The current schemas, action derivation and immutable revalidation-event linkage are review material, not executable-vector or signing-provider acceptance. All actual execution, active interruption/retry, stale-result refusal and C5 measured responsiveness remain NOT_RUN.
