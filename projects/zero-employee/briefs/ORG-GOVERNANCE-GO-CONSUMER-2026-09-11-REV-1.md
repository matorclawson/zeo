**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD — implementation prepared; artifact pin and hosted activation unqualified

# Hosted org governance consumer in Go

The replacement keeps the required `zeo` job and GitHub Actions publisher identity. It preserves the current provider-absent hosted selection, ready-PR and main-push triggers, concurrency cancellation, and 15-minute timeout. No ruleset or repository-variable change is part of this consumer migration.

The current active `.github/workflows/zeo.yml` still runs the qualified historical Python wheel and helper. This packet does **not** claim final cutover or interpreter-free org CI. Its concrete replacement is [zeo-go-workflow-v3.yml](../../../tools/corpus-verify/zeo-go-workflow-v3.yml), deliberately outside `.github/workflows` until a qualified Go artifact is supplied. The pending [provenance record](../../../.github/ci-toolchain/zeo-go-governance-v1/provenance-v1.json) has null identities and a held state; the replacement workflow refuses it. There is no invented release URL, digest, or successful qualification receipt.

## Source and consumer mapping

Product implementation commit `a02ec9b` adds `cmd/zeo-org-governance` and `internal/orggovernance` in the existing runtime Go module. It imports and invokes `internal/corpus.Run`, so the hosted adapter shares the actual runtime validator. It does not shell out to an installed legacy CLI or maintain another schema implementation.

| Historical required behavior | Go replacement |
| --- | --- |
| `ci_changed_governance_v2.py`: full base/head IDs, ancestor proof, exact checked-out head | `orggovernance.Check` performs the same Git assertions |
| NUL-delimited diff parsing, destination paths for copies, type changes, spaces, deduplication and sorting | `orggovernance.ChangedPaths`; no fixture/testdata exemption is added |
| Refusal of governance deletion or rename, including renames into/out of governed paths | Same classifier refusal before exemptions or lint |
| Known debt from integration base only; missing/unreadable base file grants no exemption | Read only `BASE:.github/zeo-ci-known-debt-ruling366.txt`; candidate additions cannot exempt their own changed documents |
| Unconditional `check_brief_numbers.py` invocation, including zero changed governance files | `orggovernance.BriefFindings` validates numeric prefix collisions, exact registered path sets, disposition existence, invalid/stale entries and arbitrary-length numeric prefixes |
| Batch-capable CLI or bounded per-file legacy fallback | One in-process `corpus.Run` commit-check batch; all selected paths are passed explicitly as argument values |
| Nonzero linter or brief-gate result refuses the required job | Go companion exits nonzero and the workflow stops |

The brief collision registry remains candidate-owned as in the historical helper. Governance known-debt exemptions remain integration-base-owned. This distinction is preserved deliberately. Existing shared-corpus malformed-metadata corrections and other approved Go validation contracts continue to apply; this adapter creates no new exemptions.

The generic product `check changed-governance` command is not an equivalent replacement for this org helper: it lists paths but does not perform the base-debt or brief-registry gates, and its path classification differs. The dedicated adapter closes those consumer-specific responsibilities while sharing corpus grading.

The new product tests carry the frozen org path cases and brief-number scenarios, plus real temporary Git repositories for exact-head/ancestry, candidate exemption tampering, batch coverage, empty-governance brief failure, and actual shared-corpus success/refusal. They await the parent's isolated execution at the final source. No candidate test/build was run on the host.

## Artifact qualification and activation

1. Integrate the product companion and run its isolated package tests plus the full required product gate. The packaged companion must be built from that exact clean source with Go VCS metadata. The release owner adds it to the same-source artifact inventory; a source checkout or local host build is not a distribution substitute.
2. Obtain the actual versioned Linux amd64 distribution through the reviewed artifact route in a separate approved recipient, verify the distribution manifest and per-binary SHA256, inspect `vcs.revision` and clean build identity, and run the companion without Python or a product source checkout. Record the source-gate and receiving receipts. This hosted consumer needs linux/amd64 even where the existing Colima recipient is arm64.
3. Qualify this received binary against an isolated exact org checkout: ordinary changed SOW/ruling success and failure, candidate-added exemption refusal, base exemption retention, append-only rename/delete refusal, no-governance brief collision refusal, and exact registered collision success. Run the real changed range for the proposed consumer PR, preserving the base/head and whole log. Do not waive discovered governance failures to activate it.
4. Vendor only the qualified `zeo-org-governance-linux-amd64` artifact into the recorded `.github/ci-toolchain/zeo-go-governance-v1/` path, as the historical workflow already vendors its frozen wheel. File the actual source, binary, distribution manifest and receipt digests in a **new revision** of this pin packet; this held consumed record is historical. Review those bytes and update the workflow's pin path to that new revision. The pin's qualified state is a review result, not a claim the binary can issue about itself.
5. Promote the reviewed Go workflow bytes to the fixed-name `.github/workflows/zeo.yml` in the activation commit. Validate the actual hosted `zeo` check on that commit with Actions identity 15368 and provider still absent. Checkout remains the event checkout, and the helper receives its actual HEAD, preserving the previous PR-merge-checkout behavior.

The proposed workflow pins checkout by action commit, does not persist Git credentials, checks the received artifact digest before any execution, installs it into a fresh runner-temporary directory and checks the installed bytes again. The runtime executes only on the isolated hosted worker. No package manager, Python installer, runtime download, or product source build is in this workflow. `contents: read` is its only permission; it is not a privileged publisher workflow.

After successful consumer activation the old wheel and helper are no longer this required job's dependencies. Their archive/removal disposition must follow existing ownership and history policy; this task does not delete unrelated org Python or weaken other hooks that still consume those historical tools.

## Remaining acceptance

Qualified artifact identity, received linux/amd64 proof, org range/counterexample proof, the final active workflow commit, and actual hosted check readback remain outstanding. Current source preparation is reviewable and does not itself satisfy G06/G12/G18/G20. The Principal retains continuation under the original implementation directive; no additional Operator permission is inferred merely because those artifacts must still be produced.
