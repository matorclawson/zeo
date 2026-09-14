---
sow: runtime-woodpecker-retirement
n: 17
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Elders issue703 comment5666229249
---

Runtime admission commit e7439f7c0905d89a8f2ed1d7df66df5ce0ba599a passed isolated make verify and exact-source signed qualification request54c1cfba0eb8a7185e7cac6d67e485f44d6a167942f022484315fe3750a8e3f7. Execution ran 2026-09-14T16:22:13.523845Z to16:28:00.100236Z. Signed output digest055a0ec825bf8c26f5e6673efbfade51608b1040259d3d2a1c839f3b6530a9dd covers full verification and clean-source Darwin/Linux arm64 builds. Qualified publication returned receipt digest sha256:8dd20711090f13b2853b36c24943782ee6678df533f724f795b66f1d7b6b6e96 and GitHub independently confirmed that exact source on PR124's branch. The admitted Darwin binary SHA256 is8fb617b0048e54cb0e74048712507a3470ad3e7d218bc7690718bb9483fae60b. Cross-builds do not establish native execution qualification.

The dedicated worker root is /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1, mode0700. Supported installation accepted policy org-worker-20260914-v3 digest a913ee63fb17d2fa7e327aef3507c03fc5f4a4cb5519d04cbe2f859d13592e8d. An initial installation before creating this private root refused ci.root_unsafe; no default root was used.

The first actual startup attempt on this qualified binary refused ci.worker_running_identity_mismatch. All307 observations from16:29:19.372111Z through16:30:49.416043Z show scheduling paused and pipeline15 pending with started=0. No enabled interruption occurred, so this is not crash acceptance. Complete JSONL digest10be40d713a07b6fdbcab8ce96571f8bacd7e51ab02a8394b12d6f0ce2909520 is preserved privately. Failure cleanup unloaded only the owned canary launchd service; its absence and absence of an ownership claim were verified.

Direct systemd and journal evidence shows the cause: the disconnected Woodpecker agent exited successfully at16:04:57Z, while its unit specified Restart=on-failure. Thus the worker remained inactive with MainPID=0. The startup path must establish this prerequisite, not assume a manually started agent. A twenty-line Go correction verifies all three pinned executable/environment/unit inputs, reloads systemd, refuses drop-ins and starts the exact canary service once under the durable admission claim, while scheduling and transport remain closed. Normal live checks and fresh authenticated heartbeat still precede enable. This correction is not yet qualified or deployed; full gate v8 is running. No provenance requirement was relaxed.

Nine negative admission policies are prepared privately for absent mount, substituted volume/parent identities, insufficient capacity, repository filter, resource limit, firewall identity, unavailable credential and SSH host-authentication failure. They have not yet executed and do not count as acceptance. Older pending pipeline14 was canceled before the single-source test; pipeline15 at6b44bcb2911e262bf045cb19846c4ca98fd36d71 remains pending. Continue corrected exact-source qualification and live admission proof before the later commissioned negatives and protected cutover. Production services and inference remain preserved.
