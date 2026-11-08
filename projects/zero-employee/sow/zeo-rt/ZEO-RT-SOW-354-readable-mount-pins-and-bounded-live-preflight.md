---
sow: zeo-rt
project: zero-employee
n: 354
rev: 1
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
supersedes: 353
requested_by: "operator directive 2026-10-13"
status: BLOCKED
lifecycle: DESIGN-MEMO
done_when: "Exact corrected design review -> zero blockers and named independent operator adapter; ordinary ENG-UK preflight/hung-probe/service-user tests PASS; attended signed Mat no-GUI daemon mount/UUID observation receipt before deployment"
restaufwand: 3
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: 8ddbf49622d443655489bc41cf5bc7ee70f07119
last_head_work_repo: 8ddbf49622d443655489bc41cf5bc7ee70f07119
next_three_acts:
  - "Return N1-N6 corrections to Council for exact before-build design review"
  - "Receive owner-supported independent operator-window adapter; retain current implementation hold"
  - "After design and source qualification, prepare the exact attended signed Mat daemon observation packet for operator, never launch a consent probe automatically"
---

# Separate mount-loss successor addresses N1-N6

Council ans_84c574f57d0856ce reviewed SOW352 at c09655c8a75f14daef5fbdde5126db79d9fa8ad4: REQUEST_CHANGES one MEDIUM, five LOWs and INFO. Accept N1-N6. Prior notes remain immutable. This replaces the conflicting configuration placement and preflight parts of SOW352 and adopts Architect final ans_f8384e006aaa4fe1 on service delivery. The unrelated 7a native PASS/SOW353 and Merger plan-export prerequisite remain unchanged.

## N1: public pins, private incident state, live decision

Pins reside at /Library/Application Support/zeo/runtime/volume-pins-v1.json, root-owned0644 with root-owned0755 internal-disk ancestors. The config contains public per-host root, label, filesystem type, VolumeUUID and schema fields only. It contains no journal, key, mailbox body or credential. rodbot, _zs-zeocouncil and _zs-zeomerger must all be able to read it through the same installed internal-disk zeo binary. Config trust checks validate owner, mode, ancestor writability and no symlink substitution; refusal never falls back to an unpinned mount. This is a proposed install location, not an RT root write.

Only watcher episode journal and watcher lock remain under /Users/rodbot/.local/share/zeo/runtime/disk-watch, directory0700/files0600 ownedrodbot. Their privacy no longer affects other writers. One root-readable, nonsecret watcher status snapshot may be published atomically under a separately installed internal public-readable status directory, writable only by its configured unprivileged owner. It is diagnostic, never write authority.

Preflight decides only from its own call-time OS observation against the installed pins. It does not acquire the watcher journal lock, read protected episode state or pass/fail from journal age. episode is nullable best-effort metadata from public status, and omission is ordinary. Writers can succeed immediately when the actual expected volume returns, even if the watcher has not accumulated three good ticks and still has an open episode.

## N2: parent device and exact mount-root classification

Use exact f_mntonname equals configured root and compare st_dev(root) to st_dev(dirname(root)), not the sealed startup /. If the root is not an actual mount root, classify missing before an identity check. This rejects a leftover /Volumes/ZeoWork regardless of macOS firmlink/device layout. Filesystem type and exact configured VolumeUUID still bind a genuinely mounted volume. If the pinned UUID is positively observed at another mount root, report both roots and the shadowing leftover directory without fixing it. If the scan cannot identify it within the deadline, report missing or observation-unavailable without inventing an alternate path.

Proposed current host bindings stay SOW352 evidence: ZeoWork apfs/72DAFAEF-44C0-4F2B-ADA9-E69A82CBCE10 and AIPEMedia1 hfs/8A5FA18C-96EE-3D0E-85CB-26CEF0389E85. They do not automatically become an installed authority from being observed.

## N3: bounded observations and sample age

Mount inventory uses getmntinfo(MNT_NOWAIT); UUID read uses getattrlist ATTR_VOL_UUID for hfs/apfs. No diskutil invocation, volume-file read, write probe or consent-triggering volume-open fallback is used by the runtime observer. statfs/stat/getattrlist and config/status reads are bounded together by a maximum2second preflight wall deadline, not independent unbounded calls hidden behind a timeout message.

Run potentially blocking observation in an owned helper process supervised from the internal disk. On deadline, return observation-unavailable/6 independently of helper reaping; request termination of that exact owned helper and never wait indefinitely for an uninterruptible syscall. A nonblocking per-caller-UID/per-volume internal observation slot limits outstanding probes to one; if a previous helper is still stuck, do not start another. It holds its slot until it actually exits, so repeated hooks/ticks cannot accumulate probes. Slots are private runtime state for the calling principal, distinct from the watcher incident journal; service-user locations and permissions are installed explicitly, never under rodbot's0700 home or the watched disk. Failure to allocate the bounded slot means observation-unavailable, not an unguarded fallback. No foreign process is killed, no root permission is needed for observation, and no automatic repair follows.

Both hooks and the watcher have the same deadline. A stuck helper cannot hold the watcher dispatch loop or its minute schedule. A writer receives unavailable6 within the bound; a notification hook prints one named line and exits0, with no retry. Native controls must include an intentionally uninterruptible simulated helper and repeated invocations proving bounded response and no growing helper count.

status --json and doctor expose last_sample_at, last_sample_age_ms and stale_sample. Publish last completed sample to the internal diagnostic status snapshot; missing snapshot, invalid boot identity or unavailable age is UNKNOWN rather than healthy. Use monotonic age within the recorded boot identity and mark pre-reboot samples stale. A long sleep gap is recorded, followed by a fresh bounded sample; do not claim the disk's state during the unobserved interval.

## N4: actual no-GUI daemon observation remains a deployment gate

Dummy ENG-UK tests do not prove Mat removable-volume/TCC behavior. Before deploying the watcher, prepare and native-qualify an exact read-only observation mode of the intended signed Runtime binary, using the public pins and fixed two volumes. In an attended operator-owned launchd job running as rodbot without a GUI session, collect exact OS mount root, fs type, parent/root device, VolumeUUID, read-only flag, duration and exit for both volumes, plus signed binary/config hashes and launchd identity. No evidence file is opened on either external volume; the supervisor and receipts stay on internal storage. Both observations must succeed within2seconds without a GUI consent action. EPERM, hang/timeout or any consent prompt is a failed gate, not permission to retry.

RT does not bootstrap a probe, change grants, manipulate TCC, reboot or run a fallback Bash-wrapper probe. Source/signing/qualification and the concrete attended operator packet must be ready and reviewed before that measurement is requested. The prior messenger consent incident is why terminal observations cannot substitute for the actual service identity/no-GUI proof. This gate is planned, not measured.

## N5: operator-only re-pinning

A replaced or reformatted disk remains wrong-identity until the operator installs a reviewed versioned pin configuration with the new UUID/fs/root. The runtime never learns or updates expected UUID from a successful observation. Review and publish the new config hash, atomically install it with original root custody/read permissions, retain the old config for explicit operator restore, and emit a config-version change in status. The next live preflight uses the new pins; the old open episode may close only under the normal three-good rule. No tool silently repairs directories, renames mountpoints or changes the configuration.

## N6: one preflight binary and stable result

Command: zeo disk preflight --path P --json. Go, shell and Python callers execute the same installed hash/signature-bound binary; no copied Bash/Python mount logic or protected-journal reader. Resolve P against its configured watched root without traversing the missing or stalled volume first: absolute lexical mapping, reject traversal/ambiguous/symlink aliases, then bounded OS root checks. A missing child target directory does not cause directory creation; target-path and write-safety rules remain the caller's separate responsibility after mount admission.

JSON mode emits exactly one object with schema zeo.disk-preflight/v1, host, requested_path, configured_root, volume_label, status, write_allowed, reason, config_sha256, expected_uuid, observed_uuid, expected_fs_type, observed_fs_type, observed_mount_root, available_bytes, readonly, observed_at, observation_duration_ms, last_sample_age_ms and episode. Unknown observation fields are null, not false/zero. episode may be null without affecting decision. Successful admission is exit0/write_allowedtrue; invalid argument/config/unregistered path is exit2/write_allowedfalse; missing/wrong-root/wrong-identity/unavailable/read-only/under2GiB is exit6/write_allowedfalse. Non-JSON refusal is exactly one named line with the same code. Notification hooks translate any unavailable result into their specified one-line/exit0 contract; other writers keep exit6. Invalid input is never success or a swallowed write error.

## Episode INFO and adopted delivery

A first positively observed missing, wrong-root, wrong-identity, read-only or full state opens immediately. observation-unavailable alone needs two consecutive scheduled bad ticks before p0, avoiding a single transient query failure; an actual positive failure between them opens immediately. Every writer still refuses on the first unavailable observation. An episode closes after three consecutive good scheduled samples and emits at most one restored notice, about2-3minutes after restoration; this debounce never delays live writer admission.

Architect final ans_f8384e006aaa4fe1 adopts at-least-once service delivery with receiver episode-key dedupe: retain one pending notification and flush after ZeoWork returns, one loss plus at most one resolved notice per receiver. Tooling/hooks themselves perform no retry or loop. Independent operator-window adapter owner/command/API/pin/host-session binding remains unknown and requested from Messenger. No implementation or deployment approval follows from this partial corrected design while that binding is missing.

Retain the prior source and deployment gates, host-specific inventory, minute unprivileged LaunchDaemon, internal executables/state, exact read-only/full behavior and registered writer adoption. Add N1 service-user pin-readable/journal-unreadable/live-decision tests, firmlink parent-device cases, bounded hung-helper/deduped-slot tests, null episode and sample-age cases, explicit reviewed re-pin and one-JSON/exit controls to ordinary ENG-UK qualification. No root or external volume action was performed for this correction.
