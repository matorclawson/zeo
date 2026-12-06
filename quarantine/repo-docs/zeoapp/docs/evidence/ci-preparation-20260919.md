# CI preparation evidence, 2026-09-19

Executed on the development host: source-only `bash -n` checks of tracked shell
scripts, jq parsing of JSON, `git diff --check`, and Ruby Psych parsing of the
Woodpecker YAML. These do not execute the app, mock service, compiler, controller,
signer, publisher or candidate tests. Shellcheck is unavailable. No Woodpecker
pipeline execution or signed native receipt is claimed from YAML parsing.

Preparation adds `.woodpecker/app-static.yml`, the protected nativeci recipe,
artifact-only release helpers and exact ownership/enrollment instructions.
Newsroom PR #2 adds scoped denial, expected-base edit/conflict, paginated snapshot
isolation, durable service restart/replay, real mock cursor410/resnapshot and
proposed receipt-state fixture tests. All executable native suites remain pending.
The sealed mock source must include its frozen `.venv`; the harness uses offline
`uv --frozen --no-sync` and refuses a different or dirty pinned source.

Each final published head's source check is logged in the commission evidence
folder `zeoapp-extraction-artifacts-20260918/ci-release-20260919/` alongside a git
bundle checkpoint and exact GitHub head/base readback. Publication does not change
the disposition: native compilation, native execution, GUI acceptance, connected
editorial acceptance, signing/notarization and external release have NOT RUN.
No fabricated GitHub status replaces the pending controller receipt.

For the recovered responsibility mapping, actual server, expired diagnostic
boundary, branch-validator blocker, signing dependencies and cutover/rollback,
see [the CI handoff](../ci/recovery-and-enrollment-20260919.md). Keep this record
separate from source Runtime qualification evidence owned by its active session.

Woodpecker check publication was subsequently observed on both pushed revisions (repository20, pipelines1–3, PENDING). This establishes webhook/status integration, not worker execution. See the CI handoff and external exact-head readback for the latest state.
