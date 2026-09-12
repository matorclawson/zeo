# Remaining org and runtime local cleanup review

Created: 2026-09-12 · Status: READ_ONLY_RECON_COMPLETE

Current census: **87 worktrees and 91 local branches** — runtime 51 worktrees / 52 branches; org 36 worktrees / 39 branches. Two runtime worktrees are detached; six branches have no registered worktree. Remote branches were observed as evidence, not proposed for deletion.

Only **two obsolete execution-source checkouts** meet the observed source-preservation, cleanliness, no-binding and no-live-cwd checks: **37532 KiB, approximately 36.65 MiB total**. Principal decides whether this small recovery is worthwhile. No deletion is authorized or performed by this read-only report.

| Candidate checkout | Exact head | KiB | Preservation |
|---|---|---:|---|
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260911` | `fb92ed06b3a97c4c62053cb646e14a6251652ad9` | 15860 | Ancestor of fresh advertised runtime PR113 head `4875aa84a219b83ba9ea9f8d00686dcd029a84a9` |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/hosted-bootstrap-source-129d107-20260912` | `129d107e8040deba2ef50dcaa5c6d3871e25ed81` | 21672 | Ancestor of fresh advertised runtime PR113 head `4875aa84a219b83ba9ea9f8d00686dcd029a84a9` |

Both candidates have empty tracked/index/untracked status, zero ignored files, zero assume-unchanged/skip-worktree flags, zero live process cwd descendants and zero installed path/full-ref/short-ref/head matches. Installed scan covered 1185 JSON/spec/LaunchAgent files with no parse errors. Parent must repeat live identity and binding checks immediately before any normal removal. Shared Git object storage is not included in reclaimable checkout sizes.

Keep all other 85 worktrees. Four later retirement-simulation source heads are still not ancestors of current advertised main or PR113; exact historical custody remains unresolved. The aff1725 detached native source remains under the explicit Principal custody hold even though remote-preserved. Current migration agent worktrees are conservatively retained whether their agents are running, idle or completed; no ownership release is inferred from an empty cwd. The active v16 guest request b3a10846 and both Principal worktrees are protected.

Legitimate unmerged work is not abandoned migration residue: `internal-operations-integration-20260912` has 112 branch-changed paths including 91 Swift files; `team-native-20260911` has 7 Swift files. Team API/config and vendor-admission branches retain 6 / 23 / 16 Go-file changes supporting the app. The staffing I1 gate branch has two Go changes. These branches require their owning streams’ reconciliation, not cleanup by this audit. Exact changed-path evidence is in `/tmp/org-runtime-remaining-app-work-evidence-20260912-v1.json`.

All six checkout-free local branches are retained. The runtime/org recovery branch names are referenced by installed delivery policies, plans and transactions. Two DTP4 refs belong to another project. The local-components and unified-operator refs retain upstream branch configuration; unified-operator additionally lacks ancestry in current main/PR113. Upstream configuration is distinguished from installed runtime authority in the JSON evidence; no config was changed for negligible ref-only space savings.

## Classification counts

| Repo | Classification | Count |
|---|---|---:|
| runtime | KEEP_PRIMARY_REPOSITORY | 1 |
| runtime | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK | 19 |
| runtime | KEEP_RECOVERY_SOURCE_CUSTODY | 1 |
| runtime | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE | 13 |
| runtime | CLEAN_OBSOLETE_EXECUTION_SOURCE_REMOVAL_CANDIDATE | 2 |
| runtime | KEEP_EXACT_HISTORY_NOT_REMOTE_PRESERVED | 4 |
| runtime | KEEP_OTHER_PROJECT_OR_SWIFT_WORK | 5 |
| runtime | KEEP_EXISTING_PRINCIPAL_WORK_OWNERSHIP_UNRELEASED | 4 |
| runtime | KEEP_EXPLICIT_PRINCIPAL_AFF_CUSTODY_HOLD | 1 |
| runtime | KEEP_ACTIVE_PRINCIPAL | 1 |
| org | KEEP_PRIMARY_REPOSITORY | 1 |
| org | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK | 28 |
| org | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE | 1 |
| org | KEEP_OTHER_PROJECT_OR_SWIFT_WORK | 4 |
| org | KEEP_EXISTING_PRINCIPAL_WORK_OWNERSHIP_UNRELEASED | 1 |
| org | KEEP_ACTIVE_PRINCIPAL | 1 |

## Finite local census

| Repo | Worktree | Exact head | Classification |
|---|---|---|---|
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee` | `2bcc12f18f182a69b15cac6a2a24814565e58953` | KEEP_PRIMARY_REPOSITORY |
| runtime | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2` | `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-codex-runtime` | `7bb472db77f1f5ca345347cdd0243cefdc34a0e4` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2` | `7bb472db77f1f5ca345347cdd0243cefdc34a0e4` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoapp-repo2` | `35b7d99f29d065c33f9df055dfa4d5051e94f57b` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-codex-runtime` | `7bb472db77f1f5ca345347cdd0243cefdc34a0e4` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-repo2` | `b159412cb6e9bde30f90a94e8476bcf51e792c76` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/runtime-recovery-20260910-v1/source-pools/zero-employee-46029d63` | `35b7d99f29d065c33f9df055dfa4d5051e94f57b` | KEEP_RECOVERY_SOURCE_CUSTODY |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-multiorg-20260911` | `2bcc12f18f182a69b15cac6a2a24814565e58953` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-native-workflow-20260911` | `45b0449ff02013359c3e2fb00a7a047a3a7e76e7` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-provenance-fix-20260911` | `b9326795441113d31c32bbbdd19b8b4bfb96ffed` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-i1-gate-20260911` | `cc00aeeba8e2e3c3a2bf54751dced535953941d6` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-i1-identity-20260911` | `1a7122b76eddb9d8f00555253f6213c1865af947` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-i1-lock-order-20260911` | `e67c105247e7076c20c63c45024277488a4562d7` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-i1-operator-view-20260911` | `e67c105247e7076c20c63c45024277488a4562d7` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-i1-work-view-20260911` | `e67c105247e7076c20c63c45024277488a4562d7` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-k1-20260911` | `64714cd969101d5c8ab1d8ad9d8bcdc16096b1b4` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-k2-20260911` | `9c4e39845a43fd4b72060f48a1fe1aaa4a9d0cee` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-k3-20260911` | `89ab636ee6b0442c4a24e15cb250a5afe879a863` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-w1-20260911` | `da471b3adf6e0f692ea461f0b2c829747c423dbe` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/principal-zeoapp-aggregate-verify-20260911` | `89cc86a14a32ab18fc65d4f5a90511499d4be18c` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/ci-caller-envelope-signing-20260913` | `2e5741ef3e8d05d1bdfbcbe3fe4efc66f5784256` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/ci-policy-distribution-20260913` | `47d11511ff8868590a15e6e3402ad0f39115989c` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/ci-policy-release-20260912` | `8defbe1c6edd9a4d12931aa569a3611912c5ae81` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/corpusmutation-umask-20260913` | `97c40f898b09d46171d58977195909a96b01809a` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-authoring-20260911` | `b2a4709b600e60008366ac4067f541cda568f1ec` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-branch-parity-20260912` | `3f6e00905cafe544593fa29bd7d45b5dca67edc5` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-distribution-20260911` | `41d0b9a5a72c7da4bdeeeaa03acec67365f32cb7` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260911` | `fb92ed06b3a97c4c62053cb646e14a6251652ad9` | CLEAN_OBSOLETE_EXECUTION_SOURCE_REMOVAL_CANDIDATE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260911-v2` | `72712c0edd4ea3cea70d6a48af1f1f9fe4049e51` | KEEP_EXACT_HISTORY_NOT_REMOTE_PRESERVED |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260912-v3` | `8b9363f6231857e5f34a93dc0a038364e2ec2692` | KEEP_EXACT_HISTORY_NOT_REMOTE_PRESERVED |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260912-v4` | `856fd733d8e0f68b422240d87cccbd0906ffc812` | KEEP_EXACT_HISTORY_NOT_REMOTE_PRESERVED |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260912-v5` | `e971f3737bdc1d39bd014021f5bbde05dc270011` | KEEP_EXACT_HISTORY_NOT_REMOTE_PRESERVED |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/hosted-bootstrap-source-129d107-20260912` | `129d107e8040deba2ef50dcaa5c6d3871e25ed81` | CLEAN_OBSOLETE_EXECUTION_SOURCE_REMOVAL_CANDIDATE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/hosted-native-kernel-20260913` | `5b74fbef35f9b5c46582d01f38e222afbf1be00b` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/installer-layout-sdk-20260912` | `b5aa38f318c78fef23b1c904ae7888067b90f37b` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/integration-20260911` | `850d2c49251ade97c6e6fc4d36a22af8b728aee5` | KEEP_OTHER_PROJECT_OR_SWIFT_WORK |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/internal-operations-integration-20260912` | `06dca9624240dc95095d7c3510954f175095478c` | KEEP_EXISTING_PRINCIPAL_WORK_OWNERSHIP_UNRELEASED |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907` | `7d9e7532b10facf1814ddaa656f44285aae8e312` | KEEP_EXISTING_PRINCIPAL_WORK_OWNERSHIP_UNRELEASED |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-runtime-consolidated-20260909` | `dc2572d7a17a4a3093fd2f220b5bb43b411052a9` | KEEP_EXISTING_PRINCIPAL_WORK_OWNERSHIP_UNRELEASED |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/money-read-performance-20260913` | `60d34f26626ee7a1f946cdc20cd44467cccc4e5f` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/native-instrument-build-source-20260912-v1` | `aff172583c345d01f73814ae89bce17f7aba5679` | KEEP_EXPLICIT_PRINCIPAL_AFF_CUSTODY_HOLD |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/nativecontroller-timeout-fixture-20260912` | `e3f6f56295c5dc4de82d0ddf7bc19098d8cff48e` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/operator-shell-compiler-20260912` | `65696537c228ae061ef35aee18f219d0ffeb27e3` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/policy-mirror-publish-prefix-20260912` | `d78bd2db234944f2b048d32b2bddc468848abaf6` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907` | `ca268b7c15ac8a0c66bfbc425a8b9537c302d641` | KEEP_EXISTING_PRINCIPAL_WORK_OWNERSHIP_UNRELEASED |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/runtime-go-only-20260911` | `ee88b1bd6f86a2ff3786c4d149bbf8524a0e47df` | KEEP_ACTIVE_PRINCIPAL |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/team-api-20260911` | `e7407989152420e9d763f5365157a46413be53d1` | KEEP_OTHER_PROJECT_OR_SWIFT_WORK |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/team-config-20260911` | `d7cfa62f3a54bc59edd94138f861e4374dfa4475` | KEEP_OTHER_PROJECT_OR_SWIFT_WORK |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/team-native-20260911` | `28404d3e2f38fb23b7412a95bf5c4a251e20260f` | KEEP_OTHER_PROJECT_OR_SWIFT_WORK |
| runtime | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/vendor-admission-20260911` | `9ec3fb5ba4cf84282b1566feb9a7546b56235388` | KEEP_OTHER_PROJECT_OR_SWIFT_WORK |
| org | `/Users/rodbot/code/zeroemployeeorg/org` | `c7bd1d18a044351cf27a55904764b9959385cd67` | KEEP_PRIMARY_REPOSITORY |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-ducktyper-repo1` | `95323efea761582dd45096dde71c744026eb585b` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-rasacommunityresources-repo1` | `bcb99deebdbdd96fbea427e7e02642d8058c625f` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-rasahq-repo1` | `bcb99deebdbdd96fbea427e7e02642d8058c625f` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-sovereignagent-repo1` | `5334828a99183fb8c6d17aa1a32105e4c461a70a` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-sovereignagentresources-repo1` | `4371dd0d8bc32a96719dc7f7cd20b81e57873cce` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1` | `55c5cd6e72c143104136376bc5f8b37422372586` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoconnect-repo1` | `f1b314210f50e58a938b7a2aa1ea3261f1b547e4` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo1` | `bfec7716b577cac7a24cfc7b63c2b418f471bc85` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeonewsroom-repo1` | `bcb99deebdbdd96fbea427e7e02642d8058c625f` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoorg-repo1` | `f6498652c29cb6d587e9f534db4395102a87dfc7` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-codex-org` | `c2e6038978c2a0605afaca46ccba6789117a6ae0` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1` | `8d0fb43500a4a197e78735e217979fc47ddfd201` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeosite-repo1` | `0867998cf80bb0ea0ae9ed5caa16a94a2aa5e2b4` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-org` | `7bc7bac3caf6351f82769ceea504b4a596d589ec` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-ducktyper-repo1` | `1e24ddf5bfe2dfd98baf8a85321bd326fd5129f8` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-rasacommunityresources-repo1` | `bcb99deebdbdd96fbea427e7e02642d8058c625f` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-rasahq-repo1` | `bcb99deebdbdd96fbea427e7e02642d8058c625f` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-sovereignagent-repo1` | `a28d76290a1a1dfd9531db007badba167f48bd63` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-sovereignagentresources-repo1` | `869ee8e50adbbde154a4052ffb7b016555a64eb3` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoapp-repo1` | `974b85a147ff8ef73bc0ee4f5dafd9d832a5cd56` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoconnect-repo1` | `0269ecd7d67bc00b5d08002d900487457392c627` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeocore-repo1` | `ae5904eddccc064759f478cf880ffcae879a88a4` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeonewsroom-repo1` | `4e045afa775ccd70d8597fb4eed01a09a8ae009e` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoorg-repo1` | `ba1fdeebb45393789db5acdfbdc3c7b8ca7c674d` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-codex-org` | `79ac96d81881a911708a86dd4d01af0bcfb8af69` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-g6-org` | `7bc7bac3caf6351f82769ceea504b4a596d589ec` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-repo1` | `7066a3aa832fe109c8fd934624a6f8fa5e528f39` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeosite-repo1` | `d3960e8c7dbdf01e1e322c57f48be20a38c831a6` | KEEP_MANAGED_SEAT_OR_SWIFT_STAFFING_WORK |
| org | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/go-only-archive-appendix-20260912` | `bb1173daa7ac8bb8dfc6792f8814bc056e769df6` | KEEP_ACTIVE_OR_UNRELEASED_MIGRATION_AGENT_WORKTREE |
| org | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp4-completion-20260909` | `4c3183c480fb8dd4fd4319df805edab650c8d895` | KEEP_OTHER_PROJECT_OR_SWIFT_WORK |
| org | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zcp4-continuation-20260909` | `f41ba4c65509d883f47c23d76be75ec46b0ba627` | KEEP_OTHER_PROJECT_OR_SWIFT_WORK |
| org | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907` | `b34b85700d2fd3eea1a5ebb8d6e5097fbb1fd033` | KEEP_OTHER_PROJECT_OR_SWIFT_WORK |
| org | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907` | `68076a75e5dc1c2de2e24ae02d6736b88e0dfd68` | KEEP_EXISTING_PRINCIPAL_WORK_OWNERSHIP_UNRELEASED |
| org | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeoapp-vendors-20260911` | `916353abbe24c4e7a3c9fc5c0bfa8d70145918a9` | KEEP_OTHER_PROJECT_OR_SWIFT_WORK |
| org | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeoruntime-go-only-20260911` | `e19aa1a710d6b16af5004ad72356d0449a59a859` | KEEP_ACTIVE_PRINCIPAL |

| Repo | Checkout-free local ref | Exact head | Disposition |
|---|---|---|---|
| runtime | `refs/heads/master/zeo-local-components-20260909` | `702098f3377a0f130cc168c21dc3a05aad019abb` | KEEP_INSTALLED_OR_CONFIGURED |
| runtime | `refs/heads/master/zeo-unified-operator-20260909` | `d30d8e4404a96cbc9420550a6e69f43705fa4fbf` | KEEP_INSTALLED_OR_CONFIGURED |
| runtime | `refs/heads/principal/zeo-runtime/operating-recovery-20260909` | `35b7d99f29d065c33f9df055dfa4d5051e94f57b` | KEEP_INSTALLED_OR_CONFIGURED |
| org | `refs/heads/principal/dtp4-authored-kits-20260909` | `6450f7a6c292c95baa95b2b41371350475976bbc` | KEEP_INSTALLED_OR_CONFIGURED |
| org | `refs/heads/principal/dtp4-runtime-continuation-20260909` | `54c05c57cbf9878e31bad8c509e62ed7fe16d6aa` | KEEP_INSTALLED_OR_CONFIGURED |
| org | `refs/heads/principal/zeo-runtime/recovery-20260907` | `f3c9a978de4222b3af5c6936d5413fca3b2442af` | KEEP_INSTALLED_OR_CONFIGURED |

Full evidence: `/tmp/org-runtime-remaining-cleanup-review-20260912-v1.json` SHA256 `6dbd8a9a4f196b8357969718e70d580a797aeba7f1adea64d0a75c9320a1d67b`. It records fresh advertised main/PR heads, exact ancestry, full local branch/worktree census, installed file hashes and matching identity classifications, live cwd matches and all seven execution-source measurements. Files kept on ownership grounds are not falsely claimed clean: detailed status/ignored checks were restricted to the seven bounded obsolete execution-source children.

No local or remote refs, source files, index, HEAD, worktrees, models, VMs or containers were modified. No candidate builds/tests or Python ran. This report does not reintroduce any Python implementation or repeat the eighteen-ref disclosure audit.
