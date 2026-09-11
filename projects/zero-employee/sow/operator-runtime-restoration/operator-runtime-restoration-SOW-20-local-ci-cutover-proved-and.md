---
sow: operator-runtime-restoration
n: 20
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator directive 2026-09-09 complete Runtime lifecycle and alternative
  CI with successful remote cutover reported
abweichung: DISCOVERED-WORK
branch: master/zeo-runtime-operating-20260909-r2
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-runtime-operating-20260909-r2
---

# Local CI cutover proved and org coverage gap requires recovery

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Continues SOW19. The Operator applied both captured CI transitions from /Users/rodrivera/zeo-ci-cutover.DEQrqO on the separate administrative host. Operator-reported completion hashes: Runtime 6083b28803d339dac770683516cc65cbbd624c8030777c1adb1d034ecfc0aae5 and org 3d28dca984908e8dfb40a16d0e82e71d867c2e154fd90d7a5a6fda288518dc6d. Principal independently verified live GitHub rulesets and local variables, then replaced the exact four active policies with the reviewed localci-02 policies while the daemon was stopped. All four App probes passed. The daemon restarted, both consoles remained VERIFIED_RUNNING, all four workspaces stayed clean, and all four active monitors reached MONITORING. Original preimages and admin credentials remain on the Operator host; hidden bypass lists were not independently read here.

The immediate post-start status was loaded=true/running=false, so a synchronous wrapper assertion failed; a later readback verified running=true without repeating start. App Git probes passed for Runtime Master's published branch and org Principal's published branch. Org Master's probe returned github_app.provider_refused: its exact master/zeoruntime-repo1 ref is absent from git ls-remote. AppGitInspector resolves that ref before fetching objects. The raw HTTP status was not exposed, so no authentication-failure status is claimed. No retry or Master branch mutation followed.

Fresh daemon-managed Woodpecker execution passed for Runtime request 70f7e49554032ded47b18ef5560f3ca0ff65b448a4b7563366d0caa2db2ceb37 at 35b7d99f29d065c33f9df055dfa4d5051e94f57b in 130.296382 seconds and org request c9e5f6775a1f9131f53c0eb07faa082f6c68cf414792477b1f7c9b8f3769e0fe at 8ada3abe61a82fda8d821a810c200e98326f1014 in 19.511305 seconds. Both signed receipt verifications passed. Full logs read: Runtime 1168 Python tests pass with one existing sibling-org hook skip, distribution coexistence passes and the configured Go gate passes; org 111 tests and all configured corpus gates pass, plus two changed governed artifacts in the pinned batch. Logs match signed byte counts and SHA256 values. A copying assertion first incorrectly expected a sha256 prefix on log_digest; direct bytes showed a bare hash, and comparison was corrected without changing any receipt or log.

GitHub check summaries match fresh receipt digests sha256:561093a6e486ca4d982ee3b9fc719c38c7150905c0ccdfd12d2147cdd9f1a337 for Runtime and sha256:bcc390cab0f11988309d3b72752ee8414485b6ad7fd0bc7c724705b76c183b50 for org. Runtime check 102589975356 was updated in place; its old completed_at timestamp is not the new run time. Org check 102617255452 is completed/success. Both publishers are App 4796237. No manual local run call was needed. Guest retirement remains false inside retention. Native macOS execution and actual cost savings are not inferred from Linux success.

The second-case audit found the org cutover premature. Ready org PR669 has head c6af2422a7433b57e567e3ca260e81e0012527ce and branch principal/dtp4-authored-kits-20260909. Its only check is hosted zeo success by Actions 15368; ci/zeo/org is absent. Runtime internal/delivery/local_ci.go:104-189 uses delivery-policy author and branch filters for CI discovery; line 172 excludes this other stream. internal/localci/store.go:114-138 additionally requires the exact clean assigned checkout. The installed org policy prefixes master/ and principal/zeo-runtime/ do not cover PR669. Disabling org hosted CI and requiring the App check across that entire repository therefore blocks a real PR. My previous readiness assessment verified Runtime policies but missed repository-wide coverage. The review's green local execution is valid; its scope was insufficient for the broader cutover.

Protective recovery restores ONLY org's exact hosted configuration from the Operator-host preimage. Runtime retains its local selection and native Actions check. Full cause, receipt evidence and the complete org-only rollback command are delivered at https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5607713432; published body matches the local incident. This is protective rollback, not abandonment of org Woodpecker work. No rollback result has arrived at this filing.

Current state: after both fresh jobs finished and all recent CI states were terminal, Principal stopped only org.zeroemployee.zeo.operating again. Verified installed=true, loaded=false, running=false. Both Claude consoles remain alive at PIDs 74771 and 75029. Automatic delivery/CI scheduling is paused pending recovery. GitHub remains local for both repositories until Operator rollback. The four production localci-02 policies remain installed and active in the authority store, with daemon stopped.

Prepared recovery home: /Users/rodbot/.local/share/zeo/runtime-ci-cutover-activation-20260909-v1/org-hosted-restore-v1/. New IDs org-master-zeoruntime-hosted-02 and org-principal-recovery-hosted-03 derive original org-master-zeoruntime-01 and org-principal-recovery-02 bytes, changing ONLY id; dates, scopes, required checks and publishers are unchanged. Both passed isolated-store schema installation. No production recovery-policy installation or localci-policy revocation has occurred.

Resume on Operator org rollback: read ruleset 21196718 and ZEO_CI_PROVIDER to verify the original hosted state, while Runtime ruleset 21196807 still requires ci/zeo/runtime by 4796237 and macos-unit1 by 15368 with local selection. Verify daemon stopped, policy inventory and restoration hashes/expiry. Revoke only org-master-zeoruntime-localci-02 and org-principal-recovery-localci-02, install their corresponding hosted replacements, probe all four active policies, restart the same daemon and verify monitors, consoles and workspaces. PR669's existing hosted success should then satisfy its original check requirement. Keep all remote rollback files and historical receipts. Do not rerun unrelated content work or mutate its branch.

Permanent fix: separate CI-only discovery/publication scope from merge authority; enumerate every supported ready PR, freeze its exact head/base in an isolated verification workspace, run the pinned plan and publish its signed result without granting unrelated branches automatic merge rights. Acceptance must include another stream's branch, changed-head races, duplicate delivery, cancellation/recovery and explicitly allowed source repositories. Do not widen delivery-policy prefixes merely to obtain incidental CI coverage. This is discovered work, not implemented here.

Remaining units rise from two to three: finish protective org recovery and daemon resumption; implement and verify repository-wide CI coverage before retrying org cutover; resolve the actual Master provider-classified merge intervention and then finish console rotation with unchanged grants. The existing denied merge remains held: do not execute as Principal, change permissions, switch transport or rotate to evade it. Full lifecycle/provisioning and org-wide CI completion are not claimed.

Evidence: projects/zero-employee/recon/runtime-ci-cutover-activation-20260909-v1/ contains 48 explicitly selected nonsecret observations, policies, messages, signed receipts and logs plus manifest. Credential stores, private signing keys and the isolated validation store are excluded. All decisions/ruling-requests this session are filed in the SOW chain: yes.
