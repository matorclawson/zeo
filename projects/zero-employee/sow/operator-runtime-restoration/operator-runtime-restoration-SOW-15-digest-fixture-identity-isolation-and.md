---
sow: operator-runtime-restoration
n: 15
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-09 complete the remaining operating commission
branch: principal/zeo-runtime/operating-recovery-20260909
last_head_work_repo: b159412cb6e9bde30f90a94e8476bcf51e792c76
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Digest fixture identity isolation and final proposal

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW14. Both seats independently reviewed4bacf1a..7aed8f4 without blockers and ran focused tests in their normal managed environment. Master review e4631e6b and Sparring fa610f90 remain immutable and preserved remotely through their archive refs. The next ordinary guarded Master push ran all1168 Python tests: relay isolation held, but two digest fixture tests failed. No branch or PR was published, and no push bypass occurred.

Original second-push tool output is preserved as master-second-prepush-failure.log under private successor-g4-v1. Exact failures: test_digest_walks_the_author_boundary_not_a_clock_window and test_digest_rulings_and_sows_filed_sections. Master filed the independent finding at org4230cdb8, runtime-master-prepush-block-git-identity-v1.md; its archive ref now preserves that head. The cause is grounded in seatprofile.Profile.Environment: it pins GIT_AUTHOR/COMMITTER identity and command-scope user.name/user.email overrides. The digest fixture's repository-local seat-a/seat-b configuration cannot override those values, so its two authors collapse into one. This is another test integration defect in commissioned managed push behavior, not a reason to change production identity.

Runtime b159412cb6e9bde30f90a94e8476bcf51e792c76 changes only tests/test_digest_item4.py and adds tests/test_digest_identity_isolation.py,63 insertions and one deletion. two_author_repo now receives monkeypatch and clears inherited author/committer and command-scope Git config overrides only for that fixture. It leaves all production profiles, guards and other tests untouched. The new test copies the actual digest test module and conftest into a nested subprocess with explicit inherited author/committer/config overrides and executes the original two failing tests.

The new regression was first run against the old fixture: it reproduced both original failures, captured in digest-identity-control-red.log. After the scoped fixture correction,16 focused tests passed with one documented skip. Full make verify gate19 then ran under umask022 with BOTH inherited relay root and Git identity/config overrides, including GIT_CONFIG_PARAMETERS. Result:1168 Python passes, one existing skip, all Go vet/race packages green, final process exit0, disposable external registry unchanged. Full original log and machine receipt are at /Users/rodbot/.local/share/zeo/operating-proof-20260909/successor-g4-v1/full-gate19-*. The falsification condition was either original digest test still losing its author boundary under inherited overrides, or unrelated managed-root behavior regressing; neither occurred in these checks. Actual full managed push remains the required end-to-end proof.

Host will advance the same clean assigned runtime branches to b159412, merge this committed SOW and new PR body v3 into their assigned org branches, and commission independent review ONLY of7aed8f4..b159412. Prior reviews keep their exact ranges. Master may then use its ordinary guarded push and open the one real PR from master/zeoruntime-repo2 to main with committed projects/zero-employee/review/runtime-master-advance-pr-body-v3.md. Sparring must verify the real PR head through the possession fetch and submit its own committed exact-head review if satisfied. No raw API review, identity substitution, force push or hook bypass.

Generation4 serving and console release stays4bacf1a: all post-rollout runtime changes are test files, production source unchanged. Verify App merge/certification and then the continuing branch advance. Complete the one flat source/evidence packet with original failures, corrections and exact independent review chains. Actual protected CI cutover still awaits the separately requested administrator authentication; preserve full preimage/rollback and do not replace it with an invented empty bypass list. No new elder checkpoint is requested.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
