**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Hook invariant ledger addendum

This addendum advances G01-F1 and G01-F2 from the
[resolved disposition v1](go-only-resolved-disposition-20260911-v1.md).
The v1 ledger remains unchanged and correctly describes its original source.
Doctrine: CLAUDE.md Rev 18.

**Implementation checkpoint:** `b5e0b59`.
**Integration API inspected:** `100a0463c5508cb349bbe43bfc21b9216d423b65`.
**Original assertion source:** `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`.

The missing test implementations are now SOURCE_IMPLEMENTED. All 23 F1 and six
F2 original named probes have explicit Go counterparts below. They await the
Principal's isolated execution receipt at the integrated source:
**ISOLATED_PROVED is pending.** Installed acceptance remains INSTALLED_PENDING.
This addendum does not close other G01 parity questions or any archive,
deployment, native or staffing gate.

## What executes

[internal/authoring/trunk_guard_test.go](../../internal/authoring/trunk_guard_test.go)
uses the actual `InstallBridges` implementation to install the embedded
trunk guard and Claude settings into temporary real Git repositories. It runs
the installed shell hook with real Bash, Git and jq, and sends the proposed
command only as JSON on stdin. The dangerous-looking command strings are
inspected by the hook; the test never executes them as Git mutations.

The cases retain allow/deny decisions, exit-zero hook protocol, deny reasons,
trunk versus own-branch behavior, foreign-repository noninterference and the
stash settings contract. The script-location case includes a positive control:
the identical script and payload deny in the owning repository and allow in a
different cwd. Allowed output must be silent; denied output must be a single
PreToolUse JSON decision. HEAD and branch identity must remain unchanged.

[cmd/zeo/hooks_governance_test.go](../../cmd/zeo/hooks_governance_test.go)
installs the actual `cc-pretooluse-git.sh` launcher using
`sessiontools.InstallHooks`, then invokes that executable with the real product
CLI first on PATH. It reuses `mcpAcceptanceBinary` solely for its existing
product-binary build/identity check; no MCP operation substitutes for a hook.
Each hook call is a separate process, so counter assertions cannot be satisfied
by an in-memory test double.

The fixture is deliberately an ordinary work repository with no corpus marker,
as in the original paid failure. Valid seat, instance and conversation trailers
satisfy the current independent admission gate while the message remains
uncited. The mixed-path case uses `src/foo.go` in place of the original source
filename; the governance/source distinction is unchanged. No executable
Python fixture is added.

F2 checks warning-only exit zero, each named governance path, no escalation
before the third warning, third-warning escalation and separate session
counters. It reads the persisted session/author counts and proves each call
leaves both HEAD and the staged tree unchanged. Additional controls require
source-only and SOW-cited edits to remain silent; missing required identity
must still exit two without consuming a warning count.

## Exact original-to-Go case mapping

F1 original file: `tests/test_trunk_guard_hook.py`,
blob `1e73742579236a0eb87e770f937d22814bbb3f6c`.
F2 original file: `tests/test_hooks_install.py`; its blob and complete
declarations remain in the neutral v1 ledger. Line numbers below are frozen
baseline source lines, not current file locations.

| Finding | Original line | Original declaration | Go subtest |
| --- | ---: | --- | --- |
| F1 | 141 | `test_allow_merge_to_trunk` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_merge_to_trunk` |
| F1 | 148 | `test_allow_push_to_trunk` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_push_to_trunk` |
| F1 | 155 | `test_allow_tag_push` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_tag_push` |
| F1 | 162 | `test_allow_own_branch_push` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_own_branch_push` |
| F1 | 168 | `test_allow_own_branch_rebase` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_own_branch_rebase` |
| F1 | 176 | `test_allow_checkout_then_rebase` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_checkout_then_rebase` |
| F1 | 183 | `test_allow_switch_then_rebase` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_switch_then_rebase` |
| F1 | 190 | `test_allow_checkout_dash_b_then_rebase` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_checkout_dash_b_then_rebase` |
| F1 | 197 | `test_allow_merge_abort` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_merge_abort` |
| F1 | 204 | `test_allow_rebase_continue` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_rebase_continue` |
| F1 | 211 | `test_allow_rebase_skip_and_quit` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_rebase_skip_and_quit` |
| F1 | 218 | `test_allow_command_in_other_repo` | `TestInstalledTrunkGuardLegacyBehavior/test_allow_command_in_other_repo` |
| F1 | 231 | `test_deny_force_push_dash_f` | `TestInstalledTrunkGuardLegacyBehavior/test_deny_force_push_dash_f` |
| F1 | 238 | `test_deny_force_push_long_flag` | `TestInstalledTrunkGuardLegacyBehavior/test_deny_force_push_long_flag` |
| F1 | 245 | `test_deny_push_delete_flag` | `TestInstalledTrunkGuardLegacyBehavior/test_deny_push_delete_flag` |
| F1 | 252 | `test_deny_push_colon_refspec_deletion` | `TestInstalledTrunkGuardLegacyBehavior/test_deny_push_colon_refspec_deletion` |
| F1 | 260 | `test_deny_rebase_on_trunk` | `TestInstalledTrunkGuardLegacyBehavior/test_deny_rebase_on_trunk` |
| F1 | 268 | `test_deny_checkout_main_then_rebase` | `TestInstalledTrunkGuardLegacyBehavior/test_deny_checkout_main_then_rebase` |
| F1 | 283 | `test_deny_merge_on_trunk_is_actually_allowed_not_a_deny_case` | `TestInstalledTrunkGuardLegacyBehavior/test_deny_merge_on_trunk_is_actually_allowed_not_a_deny_case` |
| F1 | 297 | `test_repo_identity_resolved_from_script_location_not_cwd` | `TestInstalledTrunkGuardLegacyBehavior/test_repo_identity_resolved_from_script_location_not_cwd` |
| F1 | 330 | `test_settings_json_stash_hook_denies_git_stash` | `TestInstalledTrunkGuardLegacyBehavior/test_settings_json_stash_hook_denies_git_stash` |
| F1 | 360 | `test_settings_json_stash_hook_silent_on_non_stash_commands` | `TestInstalledTrunkGuardLegacyBehavior/test_settings_json_stash_hook_silent_on_non_stash_commands` |
| F1 | 382 | `test_settings_json_has_no_stale_allow_entry_for_git_stash` | `TestInstalledTrunkGuardLegacyBehavior/test_settings_json_has_no_stale_allow_entry_for_git_stash` |
| F2 | 641 | `test_pretooluse_git_warns_on_uncited_settings_json_ruling_277_regression` | `TestInstalledGovernanceWarningHook/test_pretooluse_git_warns_on_uncited_settings_json_ruling_277_regression` |
| F2 | 661 | `test_pretooluse_git_warns_on_uncited_claude_md` | `TestInstalledGovernanceWarningHook/test_pretooluse_git_warns_on_uncited_claude_md` |
| F2 | 671 | `test_pretooluse_git_warns_on_uncited_tools_hooks` | `TestInstalledGovernanceWarningHook/test_pretooluse_git_warns_on_uncited_tools_hooks` |
| F2 | 681 | `test_pretooluse_git_warns_on_mixed_governance_and_source_paths` | `TestInstalledGovernanceWarningHook/test_pretooluse_git_warns_on_mixed_governance_and_source_paths` |
| F2 | 694 | `test_pretooluse_git_escalates_on_third_uncited_commit_same_author_same_session` | `TestInstalledGovernanceWarningHook/test_pretooluse_git_escalates_on_third_uncited_commit_same_author_same_session` |
| F2 | 718 | `test_pretooluse_git_escalation_counter_is_scoped_per_session` | `TestInstalledGovernanceWarningHook/test_pretooluse_git_escalation_counter_is_scoped_per_session` |

The original skip/quit declaration contains two inputs and still exercises
both. The repeated merge-allowed sanity probe remains independently named.
There are 29 retained declarations, not merely 29 newly invented examples.

## Validation and limits

Static validation found all 23 F1 and six F2 original names exactly in the new
test sources. `gofmt` and staged diff whitespace checks passed. Both test files
are new; no existing implementation or test was overwritten. No production
correction was identified by source review.

Behavioral validation must execute the new top-level tests in the isolated
venue, followed by the relevant authoring/CLI gate. Bash, Git and jq are already
required by the retained hook; absence is a failed prerequisite, not a skipped
probe or permission to replace jq with a fake parser. The candidate binary
build in the shared helper executes only when the test runs in that venue.

No candidate test/build, hook invocation or original-language program was run
on the host. No dependency install, push, archive transfer or installed
configuration change occurred. A later named receipt must establish the
behavioral result before either finding is marked ISOLATED_PROVED.
