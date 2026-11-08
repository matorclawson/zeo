---
sow: zeo-rt
project: zero-employee
n: 352
rev: 1
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
supersedes: 351
requested_by: "operator directive 2026-10-13"
status: BLOCKED
lifecycle: DESIGN-MEMO
done_when: "Owner-adopted operator-window adapter and council exact design review -> zero blockers; subsequent ordinary ENG-UK mounted/missing/wrong-root/readonly/full and dedupe/hook tests PASS before source deployment"
restaufwand: 3
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: 57637010822a0e1d68d67e39a2712b7466263d65
last_head_work_repo: 57637010822a0e1d68d67e39a2712b7466263d65
next_three_acts:
  - "Receive Messenger owner-adopted operator-window adapter contract; do not build or inject into foreign sessions while absent"
  - "Obtain Council review of separate corrected mount-loss design including exact adapter and delivery semantics"
  - "Implement first mount-check and guarded-hook increment in next Runtime source lane without moving frozen PR248"
---

# Separate corrected mount-loss design before build

This note addresses Council ans_9e6a99646370969d M1-M3, two LOWs and the mixed-scope INFO. It supersedes the disk-watch portion of SOW349 only. The separate actual 7a proof and successor qualification are in SOW350/351; this design makes no statement of their completed native outcome.

## Mount identity and states

Each host has its own explicit watched-root configuration. Require an exact getmntinfo/statfs f_mntonname match to configured root, st_dev(root) unequal to st_dev(/), pinned filesystem type and exact VolumeUUID. Device node and volume label are informational; neither authorizes writes. Mat read-only observation currently identifies ZeoWork UUID72DAFAEF-44C0-4F2B-ADA9-E69A82CBCE10 with apfs and AIPEMedia1 UUID8A5FA18C-96EE-3D0E-85CB-26CEF0389E85 with hfs, not apfs. Proposed public bindings are retained in sow352 evidence; actual config installation remains a separate operator act. ENG-UK and other hosts have their own local volume inventory, never an implicit requirement for Mat paths.

States: healthy mounted, missing, wrong identity, expected UUID at another root, observation unavailable, mounted read-only, capacity-full. A leftover startup-disk directory is missing, not a valid mount. If pinned UUID is at /Volumes/ZeoWork 1, report expected and actual roots and any shadowing leftover directory; do not rename/unmount/remove it. Read-only is derived from MNT_RDONLY in statfs flags, not absent diskutil plist fields. Capacity uses unprivileged available blocks, not total free blocks; existing warning85percent/orunder100GiB, critical95percent/orunder20GiB, and full under2GiB thresholds remain. Mounted health is independent of capacity severity.

Refusal text: "ZeoWork is not mounted"; "AIPEMedia1 is not mounted"; "<volume> mount identity mismatch"; "<volume> is mounted at <actual>; expected <configured>"; "<volume> mount observation unavailable"; "<volume> is read-only"; "<volume> has under 2 GiB available". Registered mutating tools return stable unavailable exit6, one named line, no open retry, fallback directory or repair. Hook behavior is specified separately below. No low-space write probes are necessary for observation.

## Minute service and one incident per episode

A proposed LaunchDaemon ac.zeo.runtime.disk-watch uses UserName rodbot on Mat, installed executable and WorkingDirectory on internal disk, StartInterval60 and RunAtLoadtrue. The operator installs/loads its root-owned0644 plist; process remains unprivileged. Per-host configuration, incident journal and lock live beneath /Users/rodbot/.local/share/zeo/runtime/disk-watch, directory0700 and files0600 ownedrodbot. Different hosts explicitly choose their service principal. This is a proposed service contract, not a deployed or root-authorized action by RT.

One watcher per host holds a journal lock for its lifetime; duplicate start refuses. On every minute sample detect mount availability/read-only/full before slower attribution or hourly work-safety scans. A first bad tick opens immediately. Three consecutive healthy scheduled samples close the same episode; any bad sample resets the recovery count. Repeated flapping within those three minutes does not generate another p0. One loss message and one restored message target Architect and operator window, using stable host/volume/monotonic-episode-counter/event/target IDs. Persist events before delivery. Keep UUID-independent monotonic sequence in the durable local journal; UTC and wallclock are labels, not identifiers. Restart retains open episode and pending target acknowledgments. An elapsed wake gap is recorded and causes one current fresh sample; do not synthesize unobserved failures during sleep. Standard timer catch-up handles current availability after resume, at the next scheduler opportunity.

## Delivery blocker, explicitly retained

Messenger owns its store on ZeoWork. On loss of that volume no store-based Architect delivery can be assumed. A separately admitted operator-window adapter is the only proposed immediate live path; no arbitrary tmux, AppleScript, accessibility, transcript or Codex prompt injection is authorized by this design. Messenger owner request msg-zeo-rt-rt-mount-loss-operator-adapter-contract-20261013-v1 asks for adapter owner, command/API/source pin and host/session binding. Until the actual contract is named and independently reviewed, this design and implementation are BLOCKED; M2 is not claimed closed by merely naming a future gate.

Target delivery should be at-least-once with episode-keyed receiver dedupe; a lost acknowledgement retains the same pending ID and never creates a new alert. Since Architect's "No retries" wording must not be broadened silently, automatic delivery reattempt is not yet adopted. Proposed interpretation: failing writer/hook and observation have zero retry; after mount restoration the service may flush the already-persisted Architect notification with its original stable ID. The adapter/owner and Architect must resolve ack-lost reattempt semantics before build. No busy loop, repeated modal error or periodic prompt injection is allowed. Journal or lock failure refuses further dispatch and exposes a single current health error rather than falsely promising durable dedupe. A missing operator target is reported as undeliverable, never marked delivered.

## Shared guarded writer and hook contract

One runtime-owned shared volume check backs zeo disk status --json and a write-preflight operation, with stable state/host/root/UUID/available-bytes/episode fields and unavailable6. Each owning product adopts this same contract; RT cannot silently modify foreign services. Registered writer inventory: zmsg/zmail notification and receipt writes; Stop and other mailbox hooks; RT evidence/review-clone/CI preparation and build dispatch; zeocouncil serve journal/register and zeomerger state/receipt writes on these volumes. Check target mount identity before mkdir/open/writing. A later disappearance still requires the writer to handle an I/O error; preflight cannot eliminate the race.

Stop and other nonblocking notification hooks: one named line to the approved log/stderr channel per invocation, exit0 on unavailable, no mkdir-p, resend or blocking refusal. Normal mutating commands exit6. This deliberately separates hook control flow from the writer's stable failure code; neither mislabels the write as completed.

Git has no universal pre-write hook. Runtime-controlled clone/init/worktree/create/commit/publication operations and gate preparation must call preflight for their target. Session launch verifies the registered cwd mount before handing a task to an agent. Direct shell git can bypass a wrapper, so this increment cannot promise a universal kernel-level ban; owner adoption of wrappers and session routing is required and doctor reports unguarded registered writers. Never create a /Volumes mountpoint as part of clone/init. Repository reads are independent only when their own paths remain usable. ZEO_WORK_ROOT and inherited capacity/lease hygiene remain the separately planned disk-watch/work-clean integration.

## Qualification before deployment

Native ordinary ENG-UK dummy OS/adapter observations exercise exactroot/fs/UUID/device, leftover directory, wrong identity, expected UUID at alternate root, unavailable observation, read-only and below2GiB. Check exact unavailable6/no fallback writes and hook exit0/no retry. Exercise flap recovery, three-good close, two simultaneous starters, journal failure, restart with open incident and monotonic counter, duplicate receiver and ack-lost behavior once owner-adopted, messenger-store down plus independent operator adapter, wake gaps and host-specific inventory. Scope does not auto-remount, change TCC, reboot, delete, restart root services or qualify all six persistent-agent goals.
