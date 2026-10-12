---
sow: zeo-rt
project: zero-employee
n: 270
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 269
requested_by: "operator directive 2026-10-12: file custody; Architect msg-architect-20261012T103642Z-bb703e and ans_ab6dceb54097c8ba"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-part2-setup-20261012
last_host: matormini
last_head_sow_repo: f4a2a958d5133a4479d32662bef2b14b345e872c
last_head_work_repo: f4a2a958d5133a4479d32662bef2b14b345e872c
next_three_acts:
  - "Receive each producer's signed release, actual command and root-controlled configuration pins"
  - "Complete the two activatable Part2 plists against those exact inputs and actual account readbacks"
  - "Record role-user startup keycheck with no login, then actual reboot evidence at the next planned reboot"
---

# File custody selected; the current deliverable is Part 2 activation

Architect msg-architect-20261012T102659Z-9d7dd6 reports the operator's file-custody choice. Real keys belong at /private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem and /private/var/db/zeo-service-users/_zs-zeocouncil/mator-approver.pem, owner role account, mode 0400, directly in its 0700 home under the root-owned 0755 parent. No invented same-name group is used: the account procedure reads the actual native GID. The operator, not RT, handles creation and key import through the Architect's guide. The original setup-section-v3a/create-service-users.review.sh remains at its original path with SHA256 9f34bf7397db90753b1df960cbd592133905518bf9fe72f0e87a500286246b64. It was neither moved nor rewritten.

RT prepared v3d and its secret-free import/readback reference. Shell and inactive plist syntax checks passed. Architect ans_ab6dceb54097c8ba accepts section SHA256 59e92e2dc7dcdf2bd0fa04ef4bc08f5ab29dbf42db62973a0b1c94281bc0729d and import script b31259d5b3593da35364b26280e8667536eb1a0662276566d8fe2230cf507bb2 as reference; his live guide already contains the file-import lines and original account-script pin. Therefore v3d is not an additional operator-session requirement. Local rm documentation says -P has no effect; removing a download is not claimed as secure erasure of APFS blocks or snapshots. No key bytes were read, encoded, printed or put in command arguments.

The headless design was independently fetched from rodriveracom/org-zeroemployeeorg at c11c75b8ee92766891ec35b6e01e49e7a8f14bde, projects/zero-employee/design/DESIGN-headless-key-custody-v1-2026-10-12.md; SHA256 dafd526f2734c03780f0db3516ff445ff26c82b69d0825fb3c85a5bc4b8e2029 matched. The chosen role-home paths supersede its example layout and the native GID correction supersedes its nonexistent same-name group example. Newer exact Merger source e0d50911fe667236973515c9062f69c5fe1a18f1 was fetched and its delta read: keycheck now sets StrictFile even when live is false. The owner reports a gate and refusal test; RT has not executed that candidate or installed a checker. SOW-267 remains accurate for its older exact source.

The Architect's later final ruling ans_ab6dceb54097c8ba waives the scratch cold-boot experiment as a first-session gate. It replaces RT's requested dedicated target and throwaway App prerequisites. Those requests are withdrawn, not treated as remaining session blockers. Part 2 requires each actual role-user LaunchDaemon to perform positive keycheck at load, without a login session, and exit zero with its actual App id. The actual cold-boot check is deferred to the next planned reboot and must be recorded then; the waiver is not a successful reboot observation. No physical host was restarted and no daemon or account was mutated by RT.

Section 7a is confirmed by Architect final ans_9cbb33b533123b31: section SHA256 aef0ecbf2cbc6496f3c3a5f727ca98a8a2c7f429f3d8717a122f68737c7ae442, manifest 9c6322ca51690e9ede9a791319c724e8c726c989c7946a64228a5ed4ab21fba4, compact courier fd2fe4248b79b14fdc03d667594e6f2c15fd626525351817f80a4ce7f8ef018f supersede the earlier packet hashes. Folded rulings are latest-push false with count zero and no quality bypass; absent CODEOWNERS is accepted for this session and follow-up belongs to each repository seat; the operator first downgrades matorclawson's zeocore admin role to write; legacy main rules are explicitly replaced rather than layered; the scratch merger-bypass 422 stays unproven and the first real positive proof is on gold after actual App installation and exact rule readback. No gold settings were changed by RT.

Section 6's shape is accepted but deferred by Architect ans_0533dec4ea3f6fd8 to a second session after its coordination allowlist, released tool pins, Messenger route and Council writer inputs exist. The Architect keeps coordinating from rodbot under the named fork transition to 2026-10-26, with no approval key or register write. Moving the Architect is not the first-session gate.

At 2026-10-12T10:44:09Z, read-only Mac-mini metadata returned eDSRecordNotFound for both role names, and sudo -n id -u required a password. These are time-bounded observations, not a claim that the operator's subsequently running guide has failed. No UID/GID or key placement is confirmed until its actual native readback arrives. Council was told these facts and the adopted paths. Its proposed /private/var/db/zeo-council/register.jsonl and journal directory were accepted as path preferences only: proposed named Merger traverse/read ACLs have not been installed or qualified, and the private Council journal has no proposed Merger grant. Egress under the new role user is also unproved.

RT's remaining Part 2 work is concrete: make the Merger and Council plists activatable against each producer's exact signed release and root-controlled config. Combined request msg-zeo-rt-rt-part2-service-activation-release-packet-request-20261012-v1 asks Ledger and Council for their respective release/artifact/signature, installed executable and config paths, exact command/label/lifecycle and startup keycheck behavior. No unsupported serve flag, shell wrapper, invented interval, actual App id or placeholder executable becomes activation authority. Current templates stay inactive until those inputs exist. A service startup receipt is distinct from source review, file metadata and future reboot evidence. No independent native startup or actual App proof is claimed; all six Runtime outcomes and the two-host wake pilot remain unfinished.
