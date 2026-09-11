---
sow: operator-runtime-restoration
n: 26
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator-runtime-restoration#22
branch: master/zeoruntime-repo2
last_head_work_repo: 54dd7949128b454087a4263958d668dd4fb8bebb
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
---

# Fleet Linux worker proved and source and native integrity gaps routed

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Continues SOW25 under the full SOW22 commission. The original mega merge and actual Master/Sparring g5 rotation are complete. Fleet migration remains in execution across18active repositories; two archived repositories remain inactive. No new Actions disable, ruleset change or migration-complete claim occurred in this increment. The nine App repository additions remain Operator-pending through issue602comment5608720131.

A private read-only source measurement fetched Ducktyper main77c33d406d41c08457dfac52d5f1313bcc1b0781 into a separate bare measurement repository and exported a self-contained bundle under refs/heads/measured. git bundle verify passed. The bundle is478431636bytes with SHA256f59832b3d4b9e8fd2cd88dbdb1b52c408b01508bf689b42cf83a01e3982309ac. This exceeds the legacy v1 source cap268435456bytes. No actor worktree or branch was changed and no repo code executed. The metadata, not the large bundle, is committed here. Master accepted the finding and routed a separately bounded fleet source contract, aggregate pending-disk and fetch-time limits to its fleet stream, preserving legacy v1 semantics. GitHub size metadata alone was not used as bundle proof.

The Linux fleet toolchain image built inside the existing zeoci guest against exact accepted org image0d18ca32e590454fd13058de887def99e672c5233cc12ae2ebe21fb31e64006e. Its immutable Docker identity is sha256:b04cc6648553588e5c08fb24c70f02b2fb6a7eae75d9651ef0d755addfec7365, architecture linux/arm64, reported image size789666991bytes. An independent container invocation with network disabled, read-only root, bounded writable /tmp, UV_CACHE_DIR=/tmp/uv-cache and inner fail-fast executed Node22.23.2, Node24.21.0, CPython3.12.12/3.13.12/3.14.3, Go1.27.0, ZEO0.12.0 and FFmpeg5.1.9 successfully. This proves tool execution, not any repository workload gate. Node22 is /opt/node22/bin; Node24 is /opt/node24/bin and default PATH; Python jobs must choose UV_PYTHON. Interpreters are under /root/.local/share/uv/python. The inherited old org-gate helper is not a substitute for current hosted ci_changed_governance_v2 behavior.

Download and instrument repairs are explicit. A full Python HTTP download stalled and the Principal-owned process was interrupted; a bounded curl attempt timed out with a partial archive, never admitted. Official HTTP206 range downloads then verified each Content-Range and length and the complete archive against publisher SHASUMS: Node22.23.2 fff4078c5def658577f92c88dbdb3bc0072924bfb93fe52c1e744a54e94abb8 and Node24.21.0 6ad1325edbdb5649c379b75a237147a666c95d4f9ae8d340fef2d1575d289ad2. The first Docker stdin-context build failed with ResourceExhausted because the stream was treated as a Dockerfile. The corrected build explicitly unpacked a SHA-verified tar context inside the private guest and built that directory. The first read-only smoke probe lacked inner fail-fast and uv attempted its default read-only cache, yielding an error despite outer exit0; that probe was rejected. The replacement fail-fast probe with writable cache completed exit0 with empty stderr. Evidence records both the rejected observation and the valid replacement.

RULING430 authorizes the darwin/arm64 Woodpecker3.18.1 sibling of the adopted Linux version, keeping platform versions coordinated. Its extracted native binary SHA256 is d3b31b10b5836c7d9d3cfa414e01db1eaeec16c9e6432d048e7b3266967e5571; archive SHA256a10f00ca6af4856a7d4c9c1aad83199e30625436def8530702978a496b19e72c. Native Go1.27.0 archive68303667bytes matched official SHA25690493b3bbd5e10f91d12153198bf1994fd756399b4fec93b49b0c6e2acdeeb3e. The signed Tart2.36.0 executable SHA256 is e0d71385a2974229c3e97f71862020cce4911c16c3a2fb74ab5e6f540a62131e. RULING431 at27e1ab16a75f740b5913e373e479413067608c54 assigns distinct fleet/native file ownership and coordinated additive shared-file registration. Principal read both rulings and did not edit either stream's Runtime files.

Early native review found that rehashing an unchanged declaration manifest inside a clone would not attest actual template disk/config/tool changes. Master accepted the finding and routed host-side actual template content identity, pinned in the plan and checked before clone, with a negative test for changed disk bytes and unchanged declaration. Guest worker checks remain necessary too. The initial image memorySize8GiB was also incorrectly inferred as a maximum; approved provisioning is4CPU/12GiB, while image minima are separately declared. Master routed the correction. Actual macOS image pull remains underway under RULING429 at this checkpoint; no VM was created, sealed or booted, no native receipt is claimed, and disk cap must still be derived from measured post-pull free space with the30GiB floor.

Master's fleet and native execution streams remain active. Existing Sparring g5 has filed its design verdict and awaits concrete code for independent review. New code presence or a stream commit does not constitute acceptance. Full push, schedule and manual event execution remains within the charter; reserved schema fields alone do not complete that scope. Next actions are sealed native provisioning, actual code review and full gates, per-repository plans and proof runs, and only then reviewable promotion/cutover with preserved rollback preimages. Existing hosted checks remain authoritative until replacements prove coverage.

Evidence: projects/zero-employee/recon/runtime-fleet-worker-proof-20260909-v1 contains13 explicit nonsecret files and a byte/SHA256 manifest. Large source bundles, VM images, executable archives and credentials are excluded. All decisions/ruling-requests this session are filed in the SOW chain: yes. This is a durability checkpoint while execution continues.
