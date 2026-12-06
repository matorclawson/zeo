**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Native qualification route — revision 2: hosted mechanical proof

This revision materially narrows revision 1's route: completing the Tart
controller is necessary for that worker's custody and service proof, but is
**not a prerequisite for the existing hosted Operator mechanical workflow**.
Revision 1 remains the record of the separate Tart findings. This is a read-only
review of the complete `.github/workflows/operator-native.yml` at runtime source
`19735784266123682c2da7b4023bd7e6cdfaabe4`, plus RULING-435 and RULING-437.
No publication, workflow execution, VM operation or credential inspection occurred.

## Conclusion

**A trusted publisher can publish the already qualified exact source to a review
branch, and a draft PR targeting main can obtain additional native mechanical
proof through GitHub-hosted macOS without waiting for Tart RPC custody.** The
prepublication signed receipt must already satisfy the required full `make verify`
plan. The hosted native job cannot bootstrap permission to publish unvalidated
code, replace that receipt or confer native custody acceptance.

## Why this workflow is an independent route

The reviewed workflow subscribes to `pull_request` targeting `main`, with
`opened`, `synchronize`, `reopened` and `ready_for_review` activity types. There
is no draft exclusion, and the job explicitly documents that draft PRs qualify.
Publishing a branch alone is insufficient: the matching PR event is required.
GitHub documents these PR activity triggers and the distinction between PR head
and merge references in its [workflow event reference](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows).

The job selects GitHub-hosted `macos-15`, not the Operator's host, a self-hosted
runner or a Tart guest. GitHub's [hosted runner reference](https://docs.github.com/en/actions/reference/runners/github-hosted-runners)
lists the standard macOS arm64 venue. The workflow additionally refuses unless
the actual machine reports all of these reviewed values:

| Input | Required value |
| --- | --- |
| Architecture | `arm64` |
| Hosted image version | `20260907.0337.1` |
| Developer directory | `/Applications/Xcode_26.3.app/Contents/Developer` |
| Xcode identity | `Xcode 26.3`, build `17C529` |
| macOS SDK | `26.2` |

These checks pin admission, not scheduling: the moving `macos-15` label does
not request an immutable historical image. If GitHub supplies another image,
the workflow records the actual versions and refuses before candidate checkout.
Present availability of that exact image was not established by this review.
An observed drift failure calls for review of the actual image/toolchain and a
new qualified source revision, not silently removing the check.

The workflow uses commit-pinned checkout and artifact actions. Checkout selects
the exact PR head SHA, not an implicit merge checkout, with
`persist-credentials: false`. Before execution it verifies HEAD and source
cleanliness and hashes the workflow, lockfile and selected build inputs.
It records executing workflow SHA/ref separately. Review both the actual
executing workflow and checked-out source; hashing a candidate workflow file
does not by itself prove those were the workflow bytes GitHub executed.

## Exact coverage and limits

| Hosted command | Mechanical evidence when the actual run passes |
| --- | --- |
| `make verify-operator-shell` | Seven existing Swift suites and the complete unified Operator compile, including OperatorWorkViews; strict ad hoc signature verification. |
| Explicit `swiftc` and execution of `team-tests` | Operator team configuration compile and tests. |
| `xcrun swiftc app/Support/InstallerLayout.swift` | Native Finder metadata writer compiles against the admitted SDK; output digest recorded. The writer is not exercised against an installer image. |
| `swift test --package-path app/ConsoleRenderer -c release --disable-automatic-resolution` | Retained renderer package tests using locked dependency resolution. |

`NO_LAUNCH=1` and the inspected build scripts keep this a build/test route.
They use ad hoc signing, requiring no Developer ID identity. The workflow does
not invoke `make go-unit1-gate-macos`, `make verify-console`,
`make verify-operator-window`, the cutover rehearsal or the protected native
runner. It provides no real launchd service proof, rendered window verdict,
Tart transport/UID custody proof, notarization, signed installer qualification
or receiving-machine acceptance. macOS 15 hosted evidence also does not prove
behavior on the previously pinned macOS 14.8.7 Tart guest.

The job saves command and log-pipeline exit codes, whole logs, before/after
source identity/status, lockfile and output digests. It attempts evidence
capture even on failure and uploads a SHA/run-ID/attempt-labelled artifact
retained for 14 days. Concurrent updates cancel older runs. A cancelled run,
qualification refusal or missing artifact is not a native PASS. Preserve the
accepted run's evidence before expiry.

These files are ordinary GitHub job artifacts, not a ZEO controller-signed
custody receipt: the workflow has no separated protected outcome producer.
Candidate processes share the job's execution environment with subsequent
evidence steps. The resulting evidence supports the reviewed hosted mechanical
checks under GitHub's CI trust model; do not relabel it RULING-436 custody proof.

## Publication and credential boundary

RULING-437 §§1–3 still requires a signed PASSED/exit-0 receipt for the **exact**
source and required full `make verify` plan, a clean allowed repository/ref and
a normal fast-forward by trusted publication code. Stream pushes, candidate
hooks/builds/tests on the credentialed publisher and bypass flags remain
forbidden. The draft label does not exempt publication from this contract.
RULING-435's local-host prohibition remains intact because these mechanical
checks execute on the hosted worker, not on the Operator's credentialed machine.

The workflow declares only `contents: read`, passes no repository secrets or
signing identities and does not persist checkout credentials. This is a
limited-permission hosted CI job, **not proof of an environment with zero
credentials**: GitHub still provisions its job token and artifact service
capabilities. GitHub's [workflow permissions reference](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#permissions)
describes the token's permissions. The workflow is therefore additional
mechanical CI evidence, not a replacement for RULING-437's credential-free
worker/signed-receipt publication boundary. In particular, a hosted green
cannot retroactively validate an otherwise unauthorized push.

## Smallest next sequence

1. Finish and freeze the intended product review source. Obtain and verify the
   existing isolated full-gate receipt for that exact SHA. If the required
   publication plan itself names additional unmet native gates, satisfy that
   plan or obtain its explicit disposition; do not substitute a narrower plan.
2. Use the trusted publisher to publish that immutable SHA to its allowed review
   ref, then create or update the draft PR against `main` through the authorized
   publication path. No merge or release is needed to trigger this workflow.
3. Observe the matching run's head/workflow SHA, image-admission result and job
   conclusion. Retrieve the whole evidence artifact, inspect every command and
   logging exit, source status and digest, and retain the exact run URL/attempt.
   Report its measured mechanical coverage only.
4. Continue the bounded Tart controller work from revision 1 for the distinct
   service/custody proofs; continue actual window and distribution acceptance
   through their own qualified venues. Do not make those missing receipts a
   prerequisite for this independent hosted mechanical run unless the required
   publication plan explicitly says so.

Actual repository Actions disablement, permission approval, quota/availability or
image-admission failures are possible external conditions, not established
blockers here. If publication uses a workflow's `GITHUB_TOKEN`, inspect the
resulting trigger/approval state rather than assuming it ran; GitHub documents
the relevant event behavior in [Triggering a workflow](https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/trigger-a-workflow).
No extra Operator permission request is justified merely by the draft state or
the absence of an earlier hosted native receipt.

Validation: complete workflow and relevant authority read; official GitHub
references checked; whitespace diff check only. No successful hosted run is
claimed by this report.
