---
design: orgchart-large-root-observation-v1
project: zero-employee
genre: design
created: 2026-10-15
status: OPEN
---

QUESTION: How should the first real orgchart observer obtain current root-session model metadata when the exact live rollout exceeds the existing reader's total byte bound?

APPROACHES:
- name: Bounded complete bootstrap plus incremental cursor
  evidence: Existing CodexMetadata at runtime9287 rejects input after64MiB and refuses mixed root/child session identities anywhere it consumes. Runtime's own live root file is568,914,117bytes, from a fresh exact SQLite ID mapping and matching root-process open-file inode; no conversation contents were read. A separately reviewed larger one-time bootstrap ceiling followed by a stable inode/offset cursor could retain the complete-history mixed-identity check.
  tradeoff: Bootstrap scans hundreds of megabytes per long-lived actor; raising the cap alone is not sufficient. Requires admission for actual I/O, bounded line decoding, stable process/file identity and transactional cursor invalidation. No re-reading large histories every poll, unbounded scan, retained message data or transfer of cached model state across a replacement process. Cannot claim cold coverage if the complete file exceeds the reviewed ceiling or bootstrap fails.
- name: Begin a new PID-bound live metadata observation interval
  evidence: The root process is visible and holds the exact mapped file open. A metadata-only observer can establish the root anchor and begin at a witnessed complete-record boundary, then accept only new turn_context events from that same continuously rechecked process/file incarnation. Existing complete reader can remain unchanged; a new mode explicitly does not attest pre-observation history.
  tradeoff: Model/effort remain UNKNOWN until a fresh bound event arrives; a quiet session cannot become known from a filename, cwd, cached configuration or argv. Requires explicit review of the new observation interval semantics because it does not reproduce complete-history F4 validation. Every observed mismatched/child identity, cursor gap, truncation, replacement, overflow or stale source invalidates the live result. This is a proposal, not an installed event feed or an admitted Codex API.

NOT DECIDING HERE: No enlarged production scan, log-body export, session restart, process control, registration, host/guest bridge, new Codex server, live service installation, quota source, ledger writer, health authority, privacy waiver or operator pilot. Existing full source9287 is frozen and its first complete gate is running independently. Neither approach is selected by this design.

## Measured own-seat case

On2026-10-15 at00:24:59Z, the exact own root ID01a0ffc3-1300-7a00-b419-3ce1c331b012 is still source=cli in state_5.sqlite, cwd /Volumes/AIPEMedia1/code/zeo-recovery-20261003. Its selected rollout path came from that exact row, not a newest-by-cwd or filename guess. The tmux pane zeo-rt:0.0 has PID36981 and tty /dev/ttys003. ps reports root UID501, parent51461, executable /Users/rodbot/.local/bin/codex and start Wed Oct14 15:57:24 local time. lsof for this root and its known direct code-mode-host child found the selected rollout on root36981, FD42, REG, device0x1000010, inode175430486. A later stat reports device16777232, same inode, UID501, size568,914,117. The file grew between metadata observations. No process argv, environment, private SQLite title/message field or rollout body was read/exported.

These are attributed OS metadata observations, not yet the qualified kernel birth/executable/file observation transaction required by F5. Existing processidentity.Observe already supplies kernel birth/boot/UID/parent/executable and a recheck; reuse that package rather than introduce weaker ps text as runtime identity. The child executable's0.162.1 directory is not a model/effort source or a claim of root CLI protocol compatibility. Current model/effort remain UNKNOWN here.

## Common acceptance boundaries

Both approaches must independently select the expected registered seat/root identity, obtain the actual root's kernel process identity and exact open-file device/inode, pin the opened descriptor without following a replacement/symlink, check regular-file/ownership/bounds, and recheck process incarnation and file before returning metadata. Ambiguous/multiple roots, changed UID/parent/executable/birth, permission errors or inaccessible fd yield UNKNOWN. A same-UID host can forge its own observations; this retains the trusted-host threat boundary and does not provide hostile-host origin assurance.

Only existing whitelisted session ID, cwd, model, effort and source timestamps may escape. Drop prompts, instructions, messages, tool output, tokens and account data. Malformed/oversized/partial records cannot be mistaken for committed metadata; use explicit read/time/byte bounds. Observe metadata changes without deriving model from executable args or treating unchanged metadata receipt time as a new task/heartbeat answer. No real private transcript is copied into a fixture; test shape and large-file/cursor changes with synthetic streams.

Required regressions include root/child mismatch, duplicate root anchors, PID reuse or exec/parent change mid-read, fd/path inode replacement, symlink/truncation, partial append, stale/future metadata, long ignored output, byte/time cap refusal, cursor discontinuity and no fresh model event. A full project PASS does not qualify this new source or actual OS binding. Every new source head still needs its own admitted native gate, independent scoped review and receiving/installation before the existing orgchart snapshot can call it live.

The decision is about this local metadata port only. Registered cross-host inventory, Claude metadata, account usage/quota, allowed-volume source, heartbeat/ACTIVE/waiting joins and all14 health/24-hour/iMac acceptance remain separate and unimplemented. No snapshot or metadata cursor becomes an authoritative work ledger.
