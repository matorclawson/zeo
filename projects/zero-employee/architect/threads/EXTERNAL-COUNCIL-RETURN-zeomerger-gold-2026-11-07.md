# External council return: zeomerger gold reconcile, 7 Nov 2026 (stored verbatim)

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

Received from the operator in the Architect terminal, about 18:04Z 7 Nov, with the archive ~/Downloads/zeomerger-council-return-20261107.zip (sha256 4fe9f947af4541c7bec2be187e93c54a70c881e038e071ffcff1e171439a41b9, copy in external-council-zeomerger-return-20261107/). Operator's words: "We have to urgently integrate it and start using it". The text below is the council's cover message as pasted, unchanged.

---

Architect / zeomerger maintainer,

Absorb and independently review the attached cumulative external-council return. Its scope covers all work since the operator's original request to improve rescue-branch reconciliation, safe cleanup, mechanical PR progression and agent experience.

Treat the implementation claims below as claims to verify against source and tests. Do not equate delivery with deployment or production acceptance.

**1. Source and delta provenance**

The archive contains:

- `zeomerger-src/`: complete resulting source.
- `changes.patch`: cumulative delta against the originally supplied source.
- `round2.patch`: incremental delta against the first council return.
- `source-history.bundle`: original source and local review checkpoints.
- `ORIGINAL-BRIEF.md`, `ORIGINAL-VERSION.txt`, `context/` and `unmerged/`: preserved input material.
- `COUNCIL-RETURN.md`, `START-HERE.md`, `ARCHITECT-HANDOFF.md`: current handoff.
- `history-round1/`: historical first-round handoff documents.
- `evidence/`: test logs, structured results and qualification summaries.
- `SHA256SUMS`: packaged-file checksums.

Local original-source baseline: `9c6ad19c09d5f10295d26c7fb8a1405880a1f2fb`.

First council checkpoint: `dfdca015d559454a66dda3e694020e5bb44a048d`.

Final council checkpoint: `ee9e4f4e039cd5e6666ef44a8e59fc376e506896`.

These are local review commits, not claims of upstream merges. Apply the cumulative patch if starting from the original source, or the incremental patch if round one is already absorbed. Do not apply both.

**2. Rescue-branch reconciliation**

Added `reconcile`, which refetches into a private Git store, pins the observed refs and compares rescue branches against main and other fetched branches.

It produces the requested classification groups: already merged, equivalent commits, content already present on main, duplicate, empty and residual work. Reports include comparison evidence, deterministic report identity, JSON/TSV output and review packets.

Deletion eligibility is conservative. Historical similarity alone does not establish that current main contains the work. Content checks account for object identity, file mode and type; uncertain rewritten history remains reviewable rather than becoming deletion authority.

Residual packets omit covered changes at hunk level when a clean integration can be constructed. Conflicting integrations retain a conservative path-level fallback. Packet applicability is distinct from a successful build or gate.

Added cached ancestry computation from one graph traversal, with bounded memory, to reduce repeated Git subprocess work. Pairwise report size remains quadratic in branch count.

**3. Archive, covered-only deletion and restoration**

Added `archive`, which preserves fetched refs and reachable history in a Git bundle. Verification includes importing into a fresh store, comparing heads, checking repository integrity and recording SHA256 evidence.

Added `drop-plan` and `drop`:

- Plans contain covered work only.
- Optional selection restricts a plan to an explicit subset of eligible refs.
- Empty, duplicate or ineligible selections are refused.
- Execution requires approval of the exact plan-file SHA256.
- The tool refetches and revalidates the report, archive and plan.
- It persists intent before the remote effect.
- It uses an atomic push with exact ref leases.
- It checks the resulting remote state.
- An uncertain operation is not automatically replayed.

Duplicate cleanup now creates dedicated history refs for retained witnesses in the same atomic push as deletion. This protects against a concurrent change or deletion of the original keeper branch.

Added `inspect-drop` for read-only outcome inspection, and `restore-plan` / `restore` for exact-hash-approved restoration from verified history. Restoration creates an absent target using a lease, refuses an existing different hash, and does not merge the restored work.

Cleanup requires a separately provisioned credential. The implementation does not itself prove that deployment credentials have the intended distinct identities and scopes; verify that operationally.

**4. Mechanical preparation and PR publication**

Added local residual review preparation and ordinary-PR integration preparation.

For ordinary PRs, the tool constructs the integration tree for testing without rewriting the PR's source head.

For rescued work, it constructs a review commit on pinned main, attributes that commit to the configured preparation role, exports the worker bundle and publishes through a leased review-branch push and an ordinary PR.

Preparation and merging use separate roles. When connected to merger configuration, the preparer must be an approved role App distinct from approver and merger, and repository identities/register configuration must agree.

Managed PR updates preserve text outside zeomerger's evidence block. The controller recognizes rescue PRs it has already created and avoids independently scheduling them again.

Lost PR-creation replies are handled through inspection and managed-PR discovery, not blind repeated creation. Absence after an uncertain POST is not treated as proof that the POST never happened.

**5. Complete PR inventory and durable progression**

Added:

- `workflow-inventory`
- `workflow-tick`
- `workflow-status`
- `workflow-inspect`
- `workflow-ack`

Inventory covers all open PRs in configured repositories, including work absent from the council register. It uses pagination, numeric repository identity and two complete scans that must agree. Disappearing PRs are individually inspected before being marked closed or merged. Failed inventory does not erase previously observed work.

Added private, locked, atomic, fsynced and checksummed workflow state, with revisions, operation intents and an outbox.

Bounded ticks advance work through preparation, testing, council waiting and merger invocation. They support restart recovery, retry delays, fair ordering and explicit blockers/next actions. An old blocked item should not monopolize the queue.

Head or base movement invalidates prior evidence, advances the item generation and queues cancellation of outstanding worker work. Gate failures require changed inputs; expired evidence requires renewed testing.

Notices deduplicate stable blockers and resolve when blockers change. Acknowledgement does not approve work or clear a blocker. The outbox is local; delivery into zeoapp, zeoagenda or messaging was not installed.

With `live: false`, the controller inventories and plans without worker submission, PR publication or merging.

**6. Signed worker contract and VM executor**

Added a strict executable worker-adapter protocol with `submit`, `status` and `cancel`, plus `worker-execute` for use inside a provisioned Linux VM.

Jobs and signed results bind:

- Item identity and generation.
- Exact source, base and result commits.
- Result tree.
- Immutable bundle SHA256.
- Gate command.
- Resource limits and network policy.
- Worker/allocation identity.
- Issue/expiry times.
- Exit status, checkout cleanliness and log digest.

Results use Ed25519 signatures. The controller rejects invalid signatures, mismatched bindings and expired evidence. Bundle transport paths may change during transfer without permitting changes to the bound bundle content.

The reference executor keeps signing in a privileged supervisor and runs repository gates as UID/GID 65534, with a separate network namespace and process group. It has no privileged fallback. Final repository inspection also runs under the unprivileged identity.

The broker must provision the VM and enforce CPU, memory and disk limits.

Crucial limitation: the actual Pomar deployment adapter was not implemented against a real service API in this return. The contract and in-VM executor exist; real service binding, signer enrollment and operational qualification remain required.

**7. Merger guarantees**

The controller invokes the existing merger after normal council approval. Classification, a successful worker gate or notice acknowledgement never grants approval.

The merger retains its existing register, approval, provenance, veto and GitHub checks. Added a final worker-evidence fence against the current PR head, base and repository identity before merge intent.

A filtered controller pass does not overwrite the complete published merge observation.

Review this boundary especially carefully: fresh evidence adds a condition; it must never replace an existing approval condition.

**8. Agent experience and supporting fixes**

Updated README and AGENTS guidance around concrete tasks, command selection, next actions and deployment boundaries.

Added controller and worker runbooks, configuration examples and recovery instructions. Updated the machine-readable CLI catalogue.

Added strict JSON handling that rejects duplicate keys, unknown fields, incorrectly cased typed fields and trailing JSON. Rescue/workflow runtime errors have structured JSON output; legacy merger error behavior remains documented separately.

Applied the supplied TMPDIR correction and made platform-dependent release tests explicitly skip where their required platform is unavailable. These skips are qualification limitations, not evidence that release behavior works.

The implementation remains Go-based and adds no external dependencies.

**9. Verification actually performed**

The final source passed:

- `make verify`, including formatting, vet and race-detector tests.
- A separate clean-checkout `make verify`.
- Structured `go test -json -count=1 -race ./...`.
- Darwin/arm64 cross-compilation.

Results: 213 top-level tests passed, zero failures. Eleven top-level tests and two subtests were skipped.

The skipped coverage includes nine macOS release tests, the real-register test, the full unprivileged worker-execution test and two root-dependent subtests. Exact entries and reasons are included in the evidence.

Tests exercise local Git repositories and mock providers, including classification, archive/drop/restore, keeper races, pagination, role separation, uncertain creation recovery, fairness, changed inputs, cancellation, signatures and merger fencing.

No live repository was changed. No production credential, timer, daemon or deployment was installed. The macOS binary was not executed or signed.

**10. Acceptance that remains open**

The architect's eight actual already-merged production branches were not available in the supplied local history. A synthetic eight-branch ancestry fixture passes. This does not satisfy acceptance against the architect's real branches.

Run fresh read-only reconciliation against the real rescue refs and report each of those eight exact hashes with its classification and evidence.

The council environment maps only UID/GID 0, so the unprivileged VM execution test could not run. Qualify a real Pomar VM for resource limits, signing-key isolation, disabled network, timeouts, process cleanup, dirty checkout detection, bundle tampering, cancellation and broker restart recovery.

Also qualify real GitHub credentials and the signed macOS release on the intended host.

Remaining documented limitations include quadratic pairwise output size, bounded Git output, evidence-expiry retesting costs, non-atomic GitHub read/write sequences and races with simultaneous human PR-body edits.

**11. Required maintainer response**

Return an evidence-backed absorption report containing:

1. The absorbed upstream commit and any deviations from this implementation.
2. Independent test results, with skips explicitly listed.
3. A requirement-by-requirement verdict on the original operator brief.
4. Exact results for the architect's eight production branch hashes.
5. The real Pomar adapter implementation and VM qualification evidence.
6. Verified identity and permission separation for preparation, approval, merging and cleanup.
7. Remaining defects or unsupported claims found in this council return.
8. Separate statuses for code landed, software installed and behavior operationally verified.

Do not mark the entire task complete merely because the patch applies or the synthetic tests pass. Preserve normal council approval for residual PRs, and obtain explicit approval of exact cleanup-plan hashes before any deletion.
