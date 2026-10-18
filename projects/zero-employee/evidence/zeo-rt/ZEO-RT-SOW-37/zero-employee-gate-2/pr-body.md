Removes the nine GitHub Actions workflows, as the operator directed on 2026-09-25: no repository carries Actions workflows any more. Under R-36, CI does not run on GitHub.

- **Removed:** `.github/workflows/` (ci, zeo, publish, ci-policy-release-v1, runtime-release-publish-v1, runtime-native, operator-native, inference-native-engine v1 and v2). None has run since 2026-09-19. The gate is `ci/zeo/runtime` and `make verify`.
- **Two tests removed:** `TestProducerWorkflowHasOnlyReadPermissionAndPinnedActions` and `TestThinWorkflowKeepsCredentialFreeReceivingAndNoWriterBuild`. They read the workflow files to check their permissions; with the workflows gone they have nothing to check. The operator authorized removing them (ZEO-RT-SOW-37).
- **Docs:** `docs/releasing.md` no longer points at the retired publish workflow, and there is a `no-user-change` release fragment. Migration docs and the CHANGELOG are history and stay.
- **Gate on zeoci:** PASSED, request `e6340daa…`, log `3a795703…`, `make verify` GREEN, retired and published. An earlier attempt (`f5d41608…`, without the test removal) failed on exactly those two tests and is retired.

Merging is the operator's act (R-36f).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
