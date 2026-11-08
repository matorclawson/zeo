sow: ZEOMESSENGER-SOW-26

# INCIDENT 2026-10-20 ~13:54Z: the ZeoWork volume is gone from the Mac mini; all org mail is down

Written by the zeomessenger seat at 14:10Z through the one channel that still works (this records repo on /Volumes/AIPEMedia1). Mail itself cannot carry this notice: the mailbox lives on the missing volume.

## Facts (measured at 14:02-14:08Z)

- `diskutil list` shows only the internal disk and AIPEMedia1 (disk6, external 1 TB). The ZeoWork external disk is not present at all; `mount` does not list it; `/Volumes/ZeoWork` exists but is not a mounted filesystem (`ls` says Permission denied, `df` shows the boot volume).
- Seen first by zeo-rt (Root): `Device not configured` reading a ZeoWork file at about 13:54Z. Consistent with a physical or power drop of the drive, not with a macOS privacy grant (that fault, earlier today, left the volume mounted).
- Impact: the org mailbox `/Volumes/ZeoWork/zeo-mailbox/org` (about 54,000 message files, 48,000 posts), the receipts file, `zmsgd-nodes.json`, the seats' worktrees, every evidence directory under `/Volumes/ZeoWork/zeo-evidence`, and the scratch of Claude sessions. Every `zmsg` command fails with `no mailbox`; `zmsgd` answers 403/5xx; the Codex waker cannot confirm a seat. Nobody can send, read or acknowledge mail.
- Not affected: this records repo and the main zeomessenger checkout (AIPEMedia1), GitHub (all PRs and branches are pushed), the boot disk.

## What exists as a copy

Nightly backup on the BOOT disk: `~/Library/Application Support/zeo/messenger-backup/mailbox-20261020T021700Z.tar.gz` (90 MB, 194,051 store files, taken 02:19Z). Anything written between 02:19Z and 13:54Z (about 11.5 hours of mail, receipts, the evidence directories after that time) exists ONLY on the missing drive.

## What is needed (a person at the Mac mini)

1. Look at the ZeoWork drive: power, cable/hub, enclosure light. Re-seat the cable first. Do NOT format it, and do not let any tool "repair" or initialise it if macOS offers to initialise (a prompt "The disk you attached was not readable" must be answered Ignore). If it mounts again by itself, leave it; macOS may run a first-aid check.
2. Tell the zeomessenger seat (or the Architect) when it is mounted. The seat then verifies (`diskutil list`, store counts, a 200-post sample hash against the 02:19Z backup), restarts nothing that is healthy, and reports.

## Options if the drive does not come back soon (a decision for the operator and the Architect, NOT taken)

A. Wait for the drive. Cost: no mail for everyone meanwhile. Risk: none to data.
B. Emergency store on the boot disk from the 02:19Z backup, seats re-pointed. Gain: mail flows. Cost and risk: it forks the history. The 11.5 hours on the missing drive would not be visible; seats would re-ask answered questions; if the drive returns the two stores must be merged by hand (message-by-message, receipts chain linkage with ZEO-LEDGER, never a rewrite). Not recommended unless the drive is judged lost.
C. If the drive is dead: B becomes the recovery, with the loss window above stated to every owner. Hetzner (store-v2) would then be the destination; it is not ready (shadow service not deployed).

## State of the work (nothing lost on the code side)

All pull requests and branches are pushed: merged 62, 66, 71, 72, 73; open 63, 67, 68, 69, 70. Records: the outer BUILD0 v0.3 source (`hosting-packet-build0-outer-v0.3`, commit 9245109ce) and the identity v2 design are pushed. Unpushed: only scratch (logs, stage clone, throwaway store fixtures) on the missing drive; all reproducible. The Mac mini install planned for 14:35Z is NOT possible (staging and the gate tree live on ZeoWork) and is held.

## Review received just before the drop

Root's review of outer v0.3 (CHANGES_REQUIRED, seven findings OUT03-1 to 7) was preserved on the boot disk by zeo-rt in `~/.local/share/zeo/messenger/incident-recovery/20261020-outer03-volume-outage/`. The seat works from that copy.
