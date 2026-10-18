zero-employee is private gold, so R-36a (amendment 3) says a test that read workflow files is **replaced, not deleted**. #160 removed two such tests along with the workflows, before that ruling. This puts a guard in their place.

- `internal/runtimepublication`: `TestPrivateGoldCarriesNoWorkflowFiles` replaces `TestThinWorkflowKeepsCredentialFreeReceivingAndNoWriterBuild`.
- `internal/cipolicyrelease`: `TestPrivateGoldCarriesNoProducerWorkflow` replaces `TestProducerWorkflowHasOnlyReadPermissionAndPinnedActions`.
- Each first checks it found the repository root (`go.mod`), then fails if `.github/workflows` exists. Checked both ways locally: both pass on this tree and both fail once a workflow file is added.
- `no-user-change` release fragment.

**Gate on zeoci:** PASSED, request `52edcfea…`, log `7d9b0e5f…`, `make verify` GREEN, retired and published.

Merging is the operator's act (auto-merge welcome).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
