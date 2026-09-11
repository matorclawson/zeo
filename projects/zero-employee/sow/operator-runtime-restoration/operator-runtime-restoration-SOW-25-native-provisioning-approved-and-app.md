---
sow: operator-runtime-restoration
n: 25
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
last_head_work_repo: a5226be14dd2bcb88f0536284f2e9626ec7510e9
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
---

# Native provisioning approved and nine App repository additions prepared

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Continues SOW24. Its final observed inventory remains 18 active ZEO-equipped repositories plus two archived; merge and g5 rotation are complete. No Actions or ruleset cutover occurred during this increment.

Read-only App-authenticated probes at 2026-09-09T21:02:13Z proved App4796237 zeo-delivery has three existing unsuspended selected-repository installations: rodriveracom158299297, profrodai158300650, zeroemployeeorg158300250. Nine active fleet repos returned installation access and nine returned 404. Existing accessible repos: sovereign-agent, zeocore, ducktyper, org-profrodai, org-zeroemployeeorg, profrod-site, zeo-site, zero-employee and ffmpeg-zeo. Missing selections are profrodai/{profrodai-website,sovereign-agent-resources,zeo,zeocreator}, rodriveracom/{org-ducktyper-ai,org-rasahq,quacktutorial}, zeroemployeeorg/{homework-pub-booking,quackvideo}. The full per-repo probe is committed in the adjacent evidence directory. These are App installation reads, not an assumption based on Principal's personal push permission.

The exact additions and three existing installation settings links are posted at https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5608720131. Operator was asked to use the existing rodriveracom browser session on its separate host, keep Only select repositories, add the nine named repos, retain existing selections and save. Input is pending. This requires administration not available on Principal's host. No credential transfer is requested. The existing App's installation permissions include contents/PR/checks write; adding a repo grants those existing App permissions, while Runtime fleet token exchanges and merge policy authority remain separately narrowed. No change to permission configuration, required checks or Actions is included in this prepared action. The API add-repository endpoint is documented for classic PATs only; the prepared UI path avoids introducing a new credential: https://docs.github.com/en/rest/apps/installations?apiversion=2022-11-28#add-a-repository-to-an-app-installation .

Credential handling remained in memory and private pipes. A first local JWT signing attempt failed before any HTTP request because macOS security emitted hex-encoded PEM. The hypothesis was checked against accepted Runtime internal/delivery/secret_source.go:52-110, which explicitly handles this form. Correct decoding then produced successful App reads. No auth failure was blindly retried, and no key/token bytes were persisted, printed or copied to a worker. Sanitized metadata and statuses only are recorded.

Master committed RULING-429 at383c60c15afe003551b744e8a1a30a58bd8a2d88, then corrected its stream binding under the real pre-push gate in75634502bb06c6f39ec4da54126dea02262d6ab4 and pushed that exact head. Principal read the full ruling and the correction. Operative provisioning bounds were unchanged by the binding repair. Under that approval, the exact Tart2.36.0 archive was downloaded, its 22905967bytes matched SHA256c72a8ab8d78a6498a1e42688b1a1ec6c512ce46ca35a3a3be130c3de1440c7e8 before safe extraction, and codesign --verify --deep --strict plus spctl --assess --type execute both passed. spctl reported accepted, Notarized Developer ID. The intact app bundle is installed at /Users/rodbot/.local/share/zeo/native-worker-20260909-v1/tart-2.36.0/tart.app; actual --version returned2.36.0.

The one approved image pull is running by digest in dedicated TART_HOME /Users/rodbot/.local/share/zeo/native-worker-20260909-v1/tart-home, with TART_NO_AUTO_PRUNE=1 and concurrency2. Before pull the volume had149.7GiB free,64GiB RAM and12physicalCPUs. Dedicated home support was verified from upstream2.36.0 Sources/tart/Config.swift. After pull, measure that actual home and free volume, derive the ruled sparse disk cap, enforce the30GiB floor, regenerate clone MAC, and boot without graphics/audio/clipboard/host mounts. No VM has yet been started and no native receipt is claimed. Tart's actual CLI supports exec -i via the guest agent; its help contracts for get/list/exec/set/run/stop/delete/clone are recorded. This supports source-bundle streaming without SSH credentials, subject to real guest-agent proof after boot.

Woodpecker3.18.1's darwin/arm64 CLI archive is a platform sibling of the already adopted Linux worker. Its19598680bytes matched both publisher checksums.txt and local SHA256a10f00ca6af4856a7d4c9c1aad83199e30625436def8530702978a496b19e72c. It is downloaded for guest provisioning, not installed or executed on the credential-bearing host. Native Go1.27.0 provenance acquisition and Linux worker toolchain preparation are underway; no success is inferred before their checks complete.

Principal commissioned Master to advance the native plan/receipt/lifecycle integration in parallel with its fleet stream, coordinating ownership of shared localci/service/CLI files. Master now has two actual execution streams. Native adapter must be invoked through real daemon/request/recovery/publication flow, preserve v1 Linux semantics and produce a signed real macOS proof before required-check removal. The full event unit still owes push, schedule and manual execution; schema-reserved fields alone are not delivery.

Principal reviewed the in-progress fleet_congruence.go and found a migration bootstrap deadlock: its initial Congruent gate refused hosted App15368 checks before replacement App4796237 checks could be proved. That would force a premature required-check switch. The finding was delivered to Master: explicit staged/proof enrollment can execute nonrequired replacements while existing hosted checks remain authoritative, visibly reporting desired-versus-live divergence; final activation/cutover must enforce exact congruence. Additional observed ruleset shapes were routed: ~DEFAULT_BRANCH must resolve through repository default_branch, excludes/wildcards need explicit handling, null integration IDs are unpinned not App0, and repositories without rulesets need a real NO_EXISTING_GATE state. These are candidate acceptance corrections grounded in live fleet bytes, not permission to bypass a final congruence gate.

Evidence: projects/zero-employee/recon/runtime-native-and-app-enrollment-20260909-v1 contains10explicit nonsecret artifacts plus byte/SHA256 manifest. The full App access action is reviewable in the issue. Independent implementation, image pull, toolchain preparation and candidate review continue while the external repository-selection reply is pending. All decisions/ruling-requests this session are filed in the SOW chain: yes. This is a durability checkpoint, not a stand-down or full fleet migration claim.
