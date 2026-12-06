> 2026-09-19: Historical design/evidence below. Its runtime Actions gate and automatic hosted-trigger instructions are superseded by [the Woodpecker CI policy](../ci-gate.md). Historical results and unrelated repository policies are unchanged.

**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD — corrected workflow awaits a real hosted run

# Native workflow rejected before runner allocation

Read-only GitHub metadata on 2026-09-12 establishes that workflow ID `356479053`, path `.github/workflows/operator-native.yml`, is registered and active. It is not disabled or awaiting first registration. Its two recorded runs both completed with failure immediately, with zero jobs and zero check runs in their suites:

| Run | Source | Event | Check suite |
| --- | --- | --- | --- |
| [34691911035](https://github.com/rodriveracom/zero-employee/actions/runs/34691911035) | `96d73694907de9c06a8b7461b33792f0eb1c6406` | push, 2026-09-12 11:46:17 UTC | `93972295218` |
| [34693208348](https://github.com/rodriveracom/zero-employee/actions/runs/34693208348) | merged main `89bda71f293cbd571f0088fa50a3417ab508f40c` | push, 2026-09-12 12:16:03 UTC | `93975610370` |

The CLI's run view identifies a likely workflow-file issue. The API did not expose a detailed validation diagnostic. The exact workflow blob at both sources is `c58c4b478421cf4a651041f0143705e9764c715e`. Its job-level `env` references `runner.temp`, which is a concrete invalid context at that location: GitHub's [context availability reference](https://docs.github.com/en/actions/reference/workflows-and-actions/contexts#context-availability) permits `runner` in step environments and inputs, but excludes it from job-level environments. This source defect is consistent with the immediate validation failure; the exact server diagnostic was not independently retrieved.

PR 112's metadata records only the legacy CI/zeo runs and the isolated runtime receipt. It merged at 12:15:56 UTC. The workflow definition admits pull-request opened, synchronize, reopened and ready-for-review events, including drafts; it has no push execution trigger. The failed push records therefore do not demonstrate that a native job began. Successful legacy job `103549483953`, named `macos-unit1`, used a GitHub-hosted `macos-14` runner and ran Go/launchd checks. It does not qualify this separate native workflow's macOS image or Swift gates.

## Bounded correction

Remove the invalid job-level evidence-path expression. The first qualification shell exports the path from `RUNNER_TEMP` and records it in `GITHUB_ENV` before creating its log. Normal subsequent steps therefore receive the established value. The final source-evidence step and unconditional digest step derive the same fixed path directly from `RUNNER_TEMP`, so failure before environment initialization does not produce an unbound-variable failure in evidence handling.

If qualification never records its exit status, the digest step writes an explicit incomplete-qualification marker, hashes it with the available evidence and exits nonzero. The unconditional artifact step uses the valid step-input `runner.temp` context to preserve the failure evidence. It does not turn a missing qualification into a successful run. If the runner cannot create or write its temporary directory, evidence creation and upload may both fail visibly; no workflow can guarantee an artifact after runner loss or filesystem failure.

No image, Xcode, SDK, architecture, action, source or dependency pin is relaxed. Read-only upstream API queries resolved the configured checkout commit `11bd71901bbe5b1630ceea73d27597364c9af683`, upload-artifact commit `ea165f8d65b6e75b540449e92b4886f43607fa02`, argument-parser commit `6a52f3251125d74daf04fcbd5e6f08a75d074382` and SwiftTerm commit `5d14406844143538cd8f8851d2d8a67c1fe443e5`. That proves object availability, not build compatibility. No recorded native job establishes the proposed image `20260907.0337.1`, Xcode 26.3 build `17C529`, SDK 26.2 or arm64 admission.

## Verification and next action

Host checks parsed the YAML as data, inspected job-level contexts and syntax-checked all four shell blocks with `bash -n`; no candidate workflow step or native binary ran. The static commit hook remains enabled. GitHub's full workflow validation, actual image admission, locked renderer build and native tests remain pending.

The Principal can publish the reviewed combined branch through the existing trusted publication path and open or synchronize its PR. No workflow enabling, runner invention or manual dispatch is needed. Inspect the resulting qualification artifact before executing or accepting any later native gates; image drift remains a refusal requiring evidence-based review. Hosted mechanical proof remains separate from signed receiving-machine, real-window and native custody acceptance.
