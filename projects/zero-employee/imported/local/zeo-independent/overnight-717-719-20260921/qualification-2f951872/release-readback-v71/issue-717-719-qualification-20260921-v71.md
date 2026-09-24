# #717/#719 exact-head provider result and qualification correction

Published head: 2f95187291bf7d191b77efeb37276a41efa3af80. Its isolated signed qualification and receipt-bound publication were retained in v70. Authenticated Woodpecker pipeline93 has now completed SUCCESS in 549 seconds: clone1029 and runtime-full-go-gate1030 both exit0. Exact commit matches; GitHub ci/woodpecker/pr/runtime-go-v1 reports success. Full provider log is retained below. No provider retry or administration was performed.

Pipeline: https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/93/1
PR: https://github.com/rodriveracom/zero-employee/pull/138

Subsequent source ff05b4b6c816c00360f8dd38c99f7aabf5de92f0 adds private ownership/binding history readers. Its isolated gate FAILED at the new positive organization fixtures with seatprofile.file_type_or_mode_unsafe. It was not published. Signed failed receipt, full output, original source and guest archive are retained; archived source digest and exact worker log interval match the signed evidence. Guest outcome is1. Post-run clock synchronized; clock-agent capability masks exclude CAP_SYS_TIME. Qualified retirement completed.

Correction e6781b6ecc1b4ff48f2e0214059622850438dd51 changes test fixtures only: explicitly private0700 canonical roots and a0755-root refusal test for both readers. The runtime guard is unchanged. Fresh full qualification is running under request e35984717f228695e94659c55e714a9da81b29f7e390bd80d899a34b44f509aa. Fresh capacity/clock/pin checks passed. No passing outcome or publication is claimed for this corrected head yet.

Both issues remain incomplete. These receipts do not establish current-head runtime App attestation, native execution, production activation, full blocked/project actor-policy integration, or reserved operator acceptance.

## woodpecker93-pipeline.json

```text
{"id":1039,"number":93,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"success","errors":null,"created":1790078967,"updated":1790079519,"started":1790078970,"finished":1790079519,"deploy_to":"","deploy_task":"","commit":"2f95187291bf7d191b77efeb37276a41efa3af80","branch":"main","rerun_count":0,"ref":"refs/pull/138/merge","refspec":"principal/ci-review-reliability-20260921:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/138","reviewed_by":"","reviewed":0,"workflows":[{"id":214,"pipeline_id":1039,"pid":1,"name":"runtime-go-v1","state":"success","started":1790078970,"finished":1790079519,"agent_id":4,"children":[{"id":1029,"uuid":"01M34GARE0JJZV87VMV8EAG031","pipeline_id":1039,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1790078971,"finished":1790078979,"type":"clone"},{"id":1030,"uuid":"01M34GARE0JJZV87VMV98VM9ZB","pipeline_id":1039,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"success","exit_code":0,"started":1790078979,"finished":1790079519,"type":"commands"}]}],"changed_files":[".release/ci-review-reliability-717-719.md","Makefile","app/Operator/OperatorRuntimeObservation.swift","app/Operator/OperatorRuntimeStatusView.swift","app/Operator/OperatorWorkspaceViews.swift","app/OperatorTests/OperatorClientTests.swift","cmd/zeo/ci_local.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","cmd/zeo/delivery_policy.go","cmd/zeo/main.go","cmd/zeo/review_settlement_flags_test.go","cmd/zeo/work_ledger_flags_test.go","contracts/organization_attempt.schema.json","contracts/organization_review_test.go","contracts/organization_work_packet.schema.json","contracts/ruling_admission_test.go","contracts/work_ledger_test.go","docs/ci-review-reliability-20260921.md","docs/operator-review-reconciliation-719.md","docs/review-token-settlement.md","docs/work-ledger-distillation.md","docs/work-ledger-lane-query.md","docs/work-ledger-runtime.md","docs/worker-custody-recovery-717.md","internal/authorityjson/decode.go","internal/authorityjson/decode_test.go","internal/contextledger/integrity_test.go","internal/contextledger/ledger.go","internal/contextledger/storage.go","internal/corpus/lint.go","internal/corpus/relations.go","internal/corpus/relations_revision_test.go","internal/delivery/authority_store.go","internal/delivery/authority_store_test.go","internal/delivery/github_client.go","internal/delivery/lifecycle_diagnostic.go","internal/delivery/local_ci.go","internal/delivery/local_ci_test.go","internal/delivery/provider_diagnostic_test.go","internal/delivery/review_budget_directory_test.go","internal/delivery/review_github.go","internal/delivery/review_github_comment.go","internal/delivery/review_github_comment_test.go","internal/delivery/review_github_credentials.go","internal/delivery/review_github_credentials_test.go","internal/delivery/review_github_lazy_test.go","internal/delivery/review_github_pagination.go","internal/delivery/review_github_pagination_test.go","internal/delivery/review_github_source.go","internal/delivery/review_github_source_test.go","internal/delivery/review_github_test.go","internal/delivery/review_github_transport.go","internal/delivery/review_github_transport_test.go","internal/delivery/review_publication.go","internal/delivery/review_publication_adapter_integration_test.go","internal/delivery/review_publication_budget.go","internal/delivery/review_publication_budget_inspect.go","internal/delivery/review_publication_budget_test.go","internal/delivery/review_publication_execution.go","internal/delivery/review_publication_execution_test.go","internal/delivery/review_publication_inspect.go","internal/delivery/review_publication_inspect_test.go","internal/delivery/review_publication_policy.go","internal/delivery/review_publication_policy_test.go","internal/delivery/review_publication_reconcile_test.go","internal/delivery/review_publication_render.go","internal/delivery/review_publication_render_test.go","internal/delivery/review_publication_test.go","internal/delivery/review_publisher_selection_test.go","internal/delivery/server_discovery_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_projection.go","internal/delivery/server_projection_pinned.go","internal/delivery/server_projection_test.go","internal/delivery/server_source.go","internal/delivery/server_source_report_test.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/response.go","internal/inferenceadapter/response_test.go","internal/inferenceadapter/review.go","internal/inferenceadapter/review_test.go","internal/lifecycle/admission_lock_context.go","internal/lifecycle/claude.go","internal/lifecycle/claude_test.go","internal/lifecycle/codex.go","internal/lifecycle/codex_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_state_fence_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_capability_test.go","internal/lifecycle/evidence_delivery.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_admission_test.go","internal/lifecycle/evidence_map.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_request.go","internal/lifecycle/evidence_request_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_transaction_test.go","internal/lifecycle/evidence_usage.go","internal/lifecycle/evidence_usage_test.go","internal/lifecycle/evidence_work.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/peer_admission.go","internal/lifecycle/peer_admission_test.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_peer.go","internal/lifecycle/provider_peer_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/provider_transition_poll_test.go","internal/lifecycle/review_admission.go","internal/lifecycle/review_admission_test.go","internal/lifecycle/review_assignment.go","internal/lifecycle/review_assignment_test.go","internal/lifecycle/review_budget.go","internal/lifecycle/review_budget_test.go","internal/lifecycle/review_delivery.go","internal/lifecycle/review_delivery_test.go","internal/lifecycle/review_execution_binding.go","internal/lifecycle/review_execution_binding_test.go","internal/lifecycle/review_generation.go","internal/lifecycle/review_generation_admission.go","internal/lifecycle/review_generation_admission_test.go","internal/lifecycle/review_generation_test.go","internal/lifecycle/review_input.go","internal/lifecycle/review_input_test.go","internal/lifecycle/review_launch_test.go","internal/lifecycle/review_profile.go","internal/lifecycle/review_profile_test.go","internal/lifecycle/review_publication_material.go","internal/lifecycle/review_publication_source.go","internal/lifecycle/review_recovery_test.go","internal/lifecycle/review_result.go","internal/lifecycle/review_result_test.go","internal/lifecycle/review_selection.go","internal/lifecycle/review_selection_integration_test.go","internal/lifecycle/review_selection_test.go","internal/lifecycle/review_settlement.go","internal/lifecycle/review_settlement_context_test.go","internal/lifecycle/review_settlement_process_test.go","internal/lifecycle/review_settlement_runner.go","internal/lifecycle/review_settlement_runner_test.go","internal/lifecycle/review_settlement_test.go","internal/lifecycle/review_source_admission.go","internal/lifecycle/review_transaction_fence.go","internal/lifecycle/review_transaction_fence_test.go","internal/lifecycle/review_usage.go","internal/lifecycle/review_usage_test.go","internal/lifecycle/ruling_completion.go","internal/lifecycle/ruling_completion_test.go","internal/lifecycle/ruling_delivery.go","internal/lifecycle/ruling_delivery_test.go","internal/lifecycle/store.go","internal/localci/authority_decode_test.go","internal/localci/external_storage.go","internal/localci/model.go","internal/localci/runner.go","internal/localci/server_policy.go","internal/localci/server_range_test.go","internal/localci/storage_observation.go","internal/localci/storage_observation_test.go","internal/localci/store.go","internal/localci/worker_admission.go","internal/localci/worker_admission_custody.go","internal/localci/worker_admission_custody_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_control_root_test.go","internal/localci/worker_custodian.go","internal/localci/worker_custodian_test.go","internal/localci/worker_custody_identity.go","internal/localci/worker_custody_identity_test.go","internal/localci/worker_custody_lifetime_test.go","internal/localci/worker_custody_observation.go","internal/localci/worker_custody_observation_test.go","internal/localci/worker_custody_reservation_test.go","internal/localci/worker_drain_active.go","internal/localci/worker_drain_active_test.go","internal/localci/worker_drain_episode.go","internal/localci/worker_drain_episode_test.go","internal/localci/worker_drain_observation.go","internal/localci/worker_drain_observation_test.go","internal/localci/worker_hold_connections_test.go","internal/localci/worker_install_test.go","internal/localci/worker_inventory.go","internal/localci/worker_inventory_test.go","internal/localci/worker_launchd.go","internal/localci/worker_launchd_test.go","internal/localci/worker_live_preconditions_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_owner_ambiguity_test.go","internal/localci/worker_owner_release.go","internal/localci/worker_owner_release_inspect.go","internal/localci/worker_owner_release_inspect_test.go","internal/localci/worker_owner_release_test.go","internal/localci/worker_owner_rename_darwin.go","internal/localci/worker_owner_rename_linux.go","internal/localci/worker_owner_rename_other.go","internal/localci/worker_owner_retirement_test.go","internal/localci/worker_park_drained.go","internal/localci/worker_park_drained_test.go","internal/localci/worker_reconcile_next.go","internal/localci/worker_reconcile_next_host_test.go","internal/localci/worker_reconcile_next_test.go","internal/localci/worker_reconciliation_completion.go","internal/localci/worker_reconciliation_completion_test.go","internal/localci/worker_scheduling_hold.go","internal/localci/worker_scheduling_hold_test.go","internal/localci/worker_ssh_diagnostic.go","internal/localci/worker_ssh_diagnostic_test.go","internal/localci/worker_supervisor_client.go","internal/localci/worker_supervisor_client_test.go","internal/localci/worker_supervisor_control.go","internal/localci/worker_supervisor_control_test.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transport_child.go","internal/localci/worker_transport_child_test.go","internal/localci/worker_transport_gate.go","internal/localci/worker_transport_gate_integration_test.go","internal/localci/worker_transport_gate_test.go","internal/localci/worker_transport_recovery.go","internal/localci/worker_transport_recovery_test.go","internal/localci/worker_transport_session.go","internal/localci/worker_transport_session_test.go","internal/operator/review_reconcile_test.go","internal/operator/store.go","internal/organization/analysis_work.go","internal/organization/inspect_review.go","internal/organization/inspect_review_test.go","internal/organization/occupancy_fence_test.go","internal/organization/ownership.go","internal/organization/ownership_inspection_test.go","internal/organization/review_attempt.go","internal/organization/review_attempt_test.go","internal/organization/review_call_intent.go","internal/organization/review_call_intent_test.go","internal/organization/review_disposition.go","internal/organization/review_disposition_test.go","internal/organization/review_execution.go","internal/organization/review_execution_test.go","internal/organization/review_findings.go","internal/organization/review_findings_test.go","internal/organization/review_observation.go","internal/organization/review_observation_result.go","internal/organization/review_observation_result_test.go","internal/organization/review_observation_test.go","internal/organization/review_observed_call.go","internal/organization/review_observed_call_test.go","internal/organization/review_occupancy.go","internal/organization/review_occupancy_test.go","internal/organization/review_queue.go","internal/organization/review_queue_claim.go","internal/organization/review_queue_claim_test.go","internal/organization/review_queue_supersession.go","internal/organization/review_queue_supersession_test.go","internal/organization/review_queue_test.go","internal/organization/review_request.go","internal/organization/review_request_test.go","internal/organization/review_runtime_admission_test.go","internal/organization/review_writer_custody_test.go","internal/organization/ruling_delivery.go","internal/organization/ruling_delivery_inventory.go","internal/organization/ruling_delivery_inventory_test.go","internal/organization/ruling_delivery_test.go","internal/organization/ruling_finalization.go","internal/organization/ruling_finalization_process_test.go","internal/organization/ruling_finalization_test.go","internal/organization/ruling_inventory.go","internal/organization/ruling_inventory_test.go","internal/organization/ruling_observation.go","internal/organization/ruling_observation_process_test.go","internal/organization/ruling_observation_test.go","internal/organization/ruling_request_authorization.go","internal/organization/ruling_request_authorization_test.go","internal/organization/work.go","internal/organization/work_ledger.go","internal/organization/work_ledger_git_test.go","internal/organization/work_ledger_read.go","internal/organization/work_ledger_read_test.go","internal/organization/work_ledger_ruling.go","internal/organization/work_ledger_ruling_test.go","internal/organization/work_ledger_test.go","internal/processidentity/identity_test.go","internal/processidentity/tree.go","internal/processidentity/tree_test.go","internal/reviewartifact/admission.go","internal/reviewartifact/findings.go","internal/reviewartifact/findings_test.go","internal/reviewartifact/git_source.go","internal/reviewartifact/git_source_test.go","internal/reviewartifact/request.go","internal/reviewartifact/request_test.go","internal/reviewartifact/scheduling.go","internal/reviewartifact/scheduling_test.go","internal/reviewartifact/source.go","internal/reviewartifact/source_test.go","internal/reviewartifact/synthesis.go","internal/reviewartifact/synthesis_test.go","internal/service/api.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/ci_observation.go","internal/service/ci_observation_test.go","internal/service/coordinator.go","internal/service/operator.go","internal/service/operator_review_reconcile.go","internal/service/operator_review_reconcile_test.go","internal/service/operator_review_socket_test.go","internal/service/operator_runtime_observation.go","internal/service/operator_runtime_observation_test.go","internal/service/review_disposition_visibility_test.go","internal/service/review_publication.go","internal/service/review_publication_integration_test.go","internal/service/review_publication_sweep.go","internal/service/review_publication_sweep_test.go","internal/service/review_publication_test.go","internal/service/review_publication_visibility.go","internal/service/review_settlement.go","internal/service/review_settlement_test.go","internal/service/review_source.go","internal/service/review_source_test.go","internal/service/ruling_completion.go","internal/service/ruling_delivery.go","internal/service/ruling_delivery_test.go","internal/service/ruling_observation.go","internal/service/ruling_sources.go","internal/service/ruling_sources_test.go","internal/service/standing_recovery.go","internal/service/supervisor_isolation.go","internal/service/work_ledger.go","internal/service/work_ledger_config.go","internal/service/work_ledger_config_test.go","internal/service/work_ledger_read.go","internal/service/work_ledger_rule.go","internal/service/work_ledger_socket_test.go","internal/workledger/admission.go","internal/workledger/admission_test.go","internal/workledger/command.go","internal/workledger/command_guard_test.go","internal/workledger/command_test.go","internal/workledger/git_store.go","internal/workledger/git_store_files.go","internal/workledger/git_store_files_other.go","internal/workledger/git_store_test.go","internal/workledger/git_transaction_test.go","internal/workledger/history_preservation.go","internal/workledger/history_preservation_test.go","internal/workledger/lane_inventory.go","internal/workledger/lane_inventory_test.go","internal/workledger/lane_query.go","internal/workledger/lane_query_test.go","internal/workledger/learning_append.go","internal/workledger/learning_process_test.go","internal/workledger/learning_record.go","internal/workledger/learning_test.go","internal/workledger/message_process_test.go","internal/workledger/message_record.go","internal/workledger/message_record_test.go","internal/workledger/message_replay_test.go","internal/workledger/mixed_append.go","internal/workledger/mixed_append_test.go","internal/workledger/mixed_history_test.go","internal/workledger/query.go","internal/workledger/query_test.go","internal/workledger/read_audit.go","internal/workledger/read_audit_test.go","internal/workledger/read_set_audit.go","internal/workledger/read_set_audit_test.go","internal/workledger/record.go","internal/workledger/record_reader.go","internal/workledger/record_reader_test.go","internal/workledger/record_test.go","internal/workledger/reference_closure.go","internal/workledger/reference_closure_test.go","internal/workledger/ruling_admission.go","internal/workledger/ruling_answer_origin.go","internal/workledger/ruling_answer_origin_test.go","internal/workledger/ruling_append.go","internal/workledger/ruling_append_test.go","internal/workledger/ruling_closure.go","internal/workledger/ruling_closure_test.go","internal/workledger/ruling_history.go","internal/workledger/ruling_history_test.go","internal/workledger/ruling_intent.go","internal/workledger/ruling_intent_test.go","internal/workledger/ruling_number.go","internal/workledger/ruling_number_test.go","internal/workledger/ruling_origin.go","internal/workledger/ruling_origin_test.go","internal/workledger/ruling_pending.go","internal/workledger/ruling_pending_test.go","internal/workledger/ruling_process_test.go","internal/workledger/ruling_record.go","internal/workledger/ruling_record_test.go","internal/workledger/ruling_request.go","internal/workledger/ruling_request_identity.go","internal/workledger/ruling_request_test.go","internal/workledger/say_command.go","internal/workledger/say_command_test.go","internal/workledger/state_observation.go","internal/workledger/state_observation_test.go","internal/workledger/transaction_identity.go","internal/workledger/transaction_identity_test.go","internal/workledger/wire_query.go","internal/workledger/wire_query_test.go"],"pr_draft":true,"version":"3.18.1","title":"Prepare durable worker custody, reviews, and work history (#717/#719)","message":"Prepare durable worker custody, reviews, and work history (#717/#719)","timestamp":0,"sender":"matorclawson","author_email":""}
```

## github-status-terminal.json

```text
{"state":"success","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/2f95187291bf7d191b77efeb37276a41efa3af80","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54662358621,"node_id":"SC_kwDOTyiKvc8AAAAMuiFmXQ","state":"success","description":"Pipeline was successful","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/93/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T12:18:40Z","updated_at":"2026-09-22T12:18:40Z"}],"sha":"2f95187291bf7d191b77efeb37276a41efa3af80","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/2f95187291bf7d191b77efeb37276a41efa3af80","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/2f95187291bf7d191b77efeb37276a41efa3af80/status"}
```

## woodpecker93-log.txt

```text
+ test "$(git rev-parse HEAD)" = "$CI_COMMIT_SHA"
+ test ! -e /var/run/docker.sock
+ test ! -e /Users
+ test -z ""
+ chown -R 65534:65534 .
+ su -s /bin/bash nobody -c 'set -euo pipefail; test "$(id -u)" -ne 0; export HOME=/opt/zeo-home GOCACHE=/opt/zeo-home/cache GOMODCACHE=/opt/zeo-home/mod; export GOTOOLCHAIN=local GOMAXPROCS=2 GOFLAGS=-p=2; if test "$CI_COMMIT_REF" = refs/heads/main; then
  RELEASE_BASE=$(git rev-parse HEAD^1);
elif test "$CI_PIPELINE_EVENT" = manual; then
  RELEASE_BASE=$(git rev-parse --verify "$ZEO_GOVERNANCE_BASE^{commit}");
else
  RELEASE_BASE=$(git rev-parse refs/remotes/origin/main);
fi; export RELEASE_BASE; printf "ZEO_GOVERNANCE_RANGE %s %s
" "$RELEASE_BASE" "$CI_COMMIT_SHA"; make verify; printf "make verify GREEN: every configured Go corpus gate passed
"'
ZEO_GOVERNANCE_RANGE 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b 2f95187291bf7d191b77efeb37276a41efa3af80
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
[34mRunning Go Unit 1 gate...(B[m
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	37.249s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.017s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.030s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.010s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.061s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.020s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.015s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.325s
ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.366s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.250s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.522s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.027s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.421s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.091s
ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.436s
ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.794s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.005s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.007s
ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.676s
?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	51.517s
ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	4.510s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.076s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.006s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.092s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.521s
ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.536s
ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.314s
ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	15.430s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.469s
ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.042s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.016s
ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.275s
ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.030s
ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.132s
ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.007s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	67.546s
ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.589s
ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.030s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.525s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	48.821s
ok  	github.com/zeroemployeeorg/zero-employee/internal/money	137.076s
ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.161s
ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.668s
ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.263s
ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	2.179s
ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.168s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	52.706s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.015s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.510s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.024s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.036s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.111s
ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.104s
ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.013s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.624s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.015s
ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.858s
ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.102s
ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.212s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.063s
ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	7.409s
ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.457s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	5.003s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	88.583s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.121s
ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.989s
ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.056s
ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	5.576s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.102s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.113s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	21.084s
ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.538s
ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.285s
ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	111.317s
ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.299s
ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	2.028s
[32m=== make verify-go GREEN ===(B[m
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
��
[32m=== make verify GREEN (registry + active projects) ===(B[m
make verify GREEN: every configured Go corpus gate passed

```

## Failed qualification: receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"94deaca50225d1e426188afdfb0fc97c5f0987693f551ea6b8550942128bfda7","plan_id":"ci-review-ff05b4b6-v1","plan_digest":"73abdf2b57a9048c0d1cb637d13da89f738685df9c887167345b0c1c398236bf","repository":"rodriveracom/zero-employee","head_sha":"ff05b4b6c816c00360f8dd38c99f7aabf5de92f0","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"76fa8d5644dd6a323f37d62b4a78d8469db63faf344d03744aaf9c35f0c52aaf","generation":"ledgerprivatecustody1","created_at":"2026-09-22T12:10:12.727854Z"},"plan_digest":"73abdf2b57a9048c0d1cb637d13da89f738685df9c887167345b0c1c398236bf","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-22T12:10:31.429745Z","completed_at":"2026-09-22T12:12:12.598776Z","log_digest":"09944c461da807b580a28feecd965e58a1fff27a631d94c241dda8cc2048c621","log_bytes":7398,"signature":"Eo54xbbx1QJC1mbU2EkzAg1Yb32VmVgGrKTJKadlNhQZiSc0sjrL82yVIpplRkqfH6o0XMB/ys9wWZWuVr6zAg=="}
```

## Failed qualification: output.log

```text
Note: switching to 'ff05b4b6c816c00360f8dd38c99f7aabf5de92f0'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

# workflow
[verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
[verification:L1:0s] + test ! -e /var/run/docker.sock
[verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "ff05b4b6c816c00360f8dd38c99f7aabf5de92f0"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestReadSetAudit|TestReadAudit|TestRulingReadAudit|TestLaneInventory|TestHistorical|TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestBindingEvidence|TestOwnershipEvidence|TestOwnershipInspection|TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run "TestReviewSource|TestReviewSettlement" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L10:1s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:1s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:8s] go: downloading modernc.org/libc v1.74.4
[verification:L14:13s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:13s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:13s] go: downloading modernc.org/memory v1.11.0
[verification:L17:13s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:64s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	29.290s
[verification:L19:80s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	8.271s
[verification:L20:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.054s
[verification:L21:87s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.684s
[verification:L22:89s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.008s
[verification:L23:90s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.008s
[verification:L24:99s] --- FAIL: TestBindingEvidenceRetainsPrivateHistoryAndRevokedExpiredFacts (0.01s)
[verification:L25:99s]     binding_evidence_test.go:46: lost binding evidence { {0   []} { []} 0 } seatprofile.file_type_or_mode_unsafe
[verification:L26:99s] --- FAIL: TestBindingEvidenceEmptyAndCancelledReadsCreateNothing (0.00s)
[verification:L27:99s]     binding_evidence_test.go:118: { {0   []} { []} 0 } seatprofile.file_type_or_mode_unsafe
[verification:L28:99s] --- FAIL: TestOwnershipEvidenceVerifiesWholePrivateChainWithoutMutation (0.01s)
[verification:L29:99s]     ownership_evidence_test.go:37: incomplete ownership evidence { {0   0         } 0 false } seatprofile.file_type_or_mode_unsafe
[verification:L30:99s] --- FAIL: TestOwnershipEvidenceRetainsLegacyOriginThroughRelease (0.00s)
[verification:L31:99s]     ownership_evidence_test.go:139: legacy attribution invented { {0   0         } 0 false } seatprofile.file_type_or_mode_unsafe
[verification:L32:99s] --- FAIL: TestOwnershipEvidenceLegacyDigestBindsKeyAndRefusesAmbiguity (0.00s)
[verification:L33:99s]     ownership_evidence_test.go:170: legacy key not bound seatprofile.file_type_or_mode_unsafe
[verification:L34:99s] FAIL
[verification:L35:99s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/organization	7.540s
[verification:L36:99s] FAIL
uuid=01M34GCPYRNVM3ZFP6M1H8TAP1: exit code 1

{"level":"fatal","error":"uuid=01M34GCPYRNVM3ZFP6M1H8TAP1: exit code 1","time":"2026-09-22T13:12:12+01:00","message":"error running cli"}

```

## Failed qualification: archive.sha256

```text
c839abeaeac676e01c3abba3bdebe36d3338b4685c7cbbb354102b125e6e787c  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-94deaca5/guest.tar.gz

```

## Failed qualification: post-clock.txt

```text
Tue Sep 22 12:14:15 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17939436   1265428      94% /
/dev/vdb1         40971488 15177496  23680560      40% /var/lib/docker

```

## Failed qualification: retirement.json

```text
{"request_id":"94deaca50225d1e426188afdfb0fc97c5f0987693f551ea6b8550942128bfda7","receipt_digest":"a72c088f77652228b7b69b50629f445d318e14fa375ea9c2838016d997a0ed8a","retired_at":"2026-09-22T12:20:23.219384Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

```

## Corrected qualification: request.json

```text
{"schema":"zeo.ci-request/v1","id":"e35984717f228695e94659c55e714a9da81b29f7e390bd80d899a34b44f509aa","plan_id":"ci-review-e6781b6e-v1","plan_digest":"9e87348885d6c4198758f6bb2b2e2287189fe1ecbaa0c168d25fa08c913448a4","repository":"rodriveracom/zero-employee","head_sha":"e6781b6ecc1b4ff48f2e0214059622850438dd51","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"fc3cfc0ac3a04a03cc773939dc95dfbeaeb67cc6354f6a3d7c4f5e2497bdad9f","generation":"ledgerprivatefixtures1","created_at":"2026-09-22T12:20:54.069777Z"}

```

## Corrected qualification: preflight.txt

```text
Tue Sep 22 12:20:41 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889716   1315148  94% /
/dev/vdb1       40971488 15177496  23680560  40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

```

## Corrected qualification: host-capacity.txt

```text
Filesystem   1024-blocks      Used Available Capacity iused      ifree %iused  Mounted on
/dev/disk3s5   482797652 452657556   6520684    99% 4003602   65206840    6%   /System/Volumes/Data
/dev/disk4s1   976760032 433012988 543747044    45% 3671479 4291295800    0%   /Volumes/AIPEMedia1

```
