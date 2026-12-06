**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** SOURCE-REVIEW-READY — NEW CANDIDATE QUALIFICATION PENDING

# Runtime source conservation and independent release cutline

This candidate separates runtime changes from the mixed app/runtime branch under the Operator's independent release directive and the Principal's explicit implementation cutline. It starts at accepted main `89bda71f293cbd571f0088fa50a3417ab508f40c` and selects final runtime source from `407d7a757454fee1c608723a26c8783a1247620d`. It does not merge, replace or delete the donor branch, its Swift work, any private custody ref or the accepted archive. No candidate build, test or native program executed during preparation.

The new branch is `stream/runtime-only-reconciliation-20260912`, in the isolated worktree `zero-employee-worktrees/runtime-only-reconciliation-20260912`. The original main and mixed integration worktrees remain untouched. Path selection intentionally does not reproduce the donor's 288 additional reachable commits or its eighteen-parent preservation merge. Their existing refs must remain until separate ancestry/app reconciliation completes; final blob equality is not ancestry preservation.

## Exact accounting

The read-only source audit `/tmp/runtime-app-pr113-reconciliation-audit-20260912-v1.json` has SHA256 `07d7292da8056ccc57b6918c59e4869016a1cd6fb05c2ca7fe0825b55256e0f6`. Its accepted proposal is `/tmp/runtime-app-pr113-reconciliation-design-20260912-v1.md`, SHA256 `854c018d070f5eabd05fdb66aa3268032a2b36cd515eec03e0d32d82b56ce893`. The adjacent [conservation ledger](runtime-only-conservation-20260912-v1.json) records every one of the 258 changed source paths with its base and donor mode/type/blob identity, chosen candidate identity and explicit disposition.

| Source category | Paths | Candidate disposition |
| --- | ---: | --- |
| Runtime code, tests and inert fixtures | 94 | Exact final donor blobs and modes |
| Runtime protocol | 1 | Exact final donor schema |
| Runtime support and historical evidence | 31 | Exact final donor blobs and modes |
| App source and tests | 106 | Exact main bytes or absent where main had no path |
| App evidence | 22 | Exact main bytes or absent; donor history retains the reports |
| App Makefile | 1 | Exact main bytes |
| Shared native workflow | 1 | Exact main bytes; new standalone runtime job added separately |
| Shared workflow evidence | 1 | Exact main bytes or absent; new report records this composition |
| Mixed release fragment | 1 | Exact main bytes or absent; new runtime fragment describes this scope |

All 126 selected paths were read back against donor Git blob IDs and executable modes. All 132 withheld changed paths were checked against their base identity or required absence. The entire base `app` tree and the existing `Makefile`, `.github/workflows/operator-native.yml` and `.github/workflows/ci.yml` are preserved. New paths beyond the 126 selections are the standalone runtime workflow, the runtime-only release fragment, this report and its conservation ledger. No tracked path is deleted. Both source tips already have zero Python-named paths; the new candidate still requires the complete no-Python gate, not just a filename inventory.

The selections retain coordinated dependencies: org-tools dispatch and its complete Go packages; shared physical path resolution; error-reporting plumbing; the inert watchdog preimage and adoption checks; policy signer and CLI; staffing primitives; money read reuse; poll banner; writing validator and protocol. The writing schema accepts existing versions 1/2 and adds optional source/task references through 3/4. This does not establish old Swift client compatibility with newly authored documents; client interoperability remains app scope. Mixed commits are not cherry-picked, so unrelated Swift feature changes are not accidentally imported.

## Complete runtime Darwin job relocation

`.github/workflows/runtime-native.yml` contains the donor's complete `native-kernel-courier` job. Its body is byte-identical after normalizing exactly one self-evidence input path from `.github/workflows/operator-native.yml` to `.github/workflows/runtime-native.yml`. The new workflow name is `Runtime native qualification`; it retains pull-request events `opened`, `synchronize`, `reopened`, and `ready_for_review` against `main`, read-only contents permission and cancellation by PR number under the separate `runtime-native-` concurrency group. There is no path filter or draft exclusion.

All pinned action identities, Go 1.27.0, macOS image and Xcode/SDK assertions, exact source checkout, dependency verification and offline test phase, every enumerated kernel/socket/courier test and non-skipped PASS assertion, final source checks, complete evidence digests and artifact settings remain unchanged. The job has no dependency on Swift compilation. Its own coverage statement still excludes launchd, native custody, live sends, daemon cutover, signing and receiving acceptance.

The Principal narrowed the earlier proposal: even generic fixes to the existing app workflow are withheld. The original app workflow and mandatory app assertions remain byte-identical to main. This preserves the app obligation; it does not make the known baseline app compilation/workflow limitations healthy. The mixed donor retains all app improvements and diagnostic evidence, including the failed original AliasRecord rename gate. No app artifact or app acceptance is claimed by this runtime candidate.

## Required qualification and publication boundary

Before integration, the Principal must review this exact new workflow/header, fragment and ledger, then qualify the committed candidate in the admitted isolated venue with the full `make verify` contract, including no-Python checks. The existing required `.github/workflows/ci.yml` job `macos-unit1` and its real launchd `make go-unit1-gate-macos` obligation remain unchanged. The relocated runtime kernel/courier job supplies additional Darwin evidence and cannot replace that required check. Actual current branch protection and review requirements remain binding; no provider settings are changed here.

New source-bound runtime build, artifact, receiving and release evidence must identify the new candidate commit. Previously qualified donor binaries retain their actual `407d7a75...` provenance and can follow the separately authorized installation path; their receipts are not relabeled as proof of this new commit. Runtime publication design and production activation are separate Principal-owned actions. App work remains on its original branch for a later app PR against the reconciled runtime base, with all app gates and unresolved installer behavior intact.

Preparation used only source/data reads, system Git, mode/hash comparisons and whitespace inspection. Its result is reviewable source conservation, not a passing runtime build or a successful app release.
