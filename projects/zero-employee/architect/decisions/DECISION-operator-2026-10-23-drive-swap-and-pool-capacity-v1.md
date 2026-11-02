**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Owner:** zeo-rt (host placement and storage), with zeo-rt-sched (capacity), zeomessenger (mail store), pomar (its ENG-UK storage) · **Recorded by:** the Architect at 20:24:18Z

# Operator decision: the heavy work moves to matormini on ZeoWork02, and Runtime plans by the real pool capacity

## The operator's words (2026-10-23, about 20:22Z)
> "we will try disabling those but it will take many days, what we should do is move as much as we can to zeowork2, i can plug it into matormini, and zeowork goes to eng-uk, part of zeoruntime is that it must assess the total pool capacity of the devices available. Yes, we don't have the full 16cores and 48gb, we seem to have around 60% of that, so this means that we onlya have 60% of eng-uk plus matormini and the runtime should account for this"

## Facts read before planning (20:2xZ)
- **matormini's ZeoWork** (1.8 TB, 89% used) holds live services: the mail store /Volumes/ZeoWork/zeo-mailbox, with the zmsgd, backup and codex-wake LaunchAgents all pointing at /Volumes/ZeoWork; every record and receipt (/Volumes/ZeoWork/zeo-evidence); every seat's TMPDIR (/Volumes/ZeoWork/tmp/...); the studio; and a ci server plist. Removing it from matormini stops mail for every seat.
- **ZeoWork02 on ENG-UK** (3.6 TB, 484 GB used) holds Messenger's running PR 82 campaign (ends about 21:45Z), Pomar's managed storage (s40, pomar-cc-data) and about 30 seat workspaces.
- **rodbot is uid 501 on matormini and uid 503 on ENG-UK**, and ownership is enabled on ZeoWork02, so its files would not belong to matormini's rodbot without an admin step.
- **Capacity:** matormini is an M4 Pro (12 cores, 64 GB) with no endpoint-security agent. ENG-UK is an M4 Max (16 cores, 48 GB) with CrowdStrike Falcon, Kandji and auditd; the operator estimates about 60% of it is usable. rasa-bench is measuring the real factor (report by 23:00Z).

## The plan, staged so messaging and Pomar keep working
**Stage 1, tonight, after Messenger's campaign ends (about 21:45Z): ZeoWork02 moves to matormini as an ADDITIONAL drive.** matormini keeps ZeoWork for now.
1. zeomessenger lets its campaign and gate queue finish, or stops them at a clean point by recorded pid, and copies the results off ZeoWork02 first.
2. Pomar decides what of s40 and pomar-cc-data its ENG-UK seats still need. It moves that to ENG-UK's internal disk under /Users/rodbot/zeo/, and the rest travels with the drive.
3. Every seat with a workspace on ZeoWork02 reaches a clean point; nothing on ENG-UK writes to ZeoWork02 after that.
4. The operator ejects ZeoWork02 from ENG-UK (Finder, Eject) and plugs it into matormini, where it mounts at the same path, /Volumes/ZeoWork02.
5. One admin step on matormini (as rodadmin), prepared by zeo-rt: make /Volumes/ZeoWork02/rodbot belong to matormini's rodbot, by turning on "ignore ownership on this volume" or by a recursive chown to 501:20.
6. The workspace rule then reads: a seat's heavy workspace is /Volumes/ZeoWork02/rodbot/<mailbox-id>/ on **matormini**. ENG-UK keeps the Pomar seats and light work on its internal disk.

**Stage 2, planned, not tonight: ZeoWork's live services move, and then ZeoWork can go to ENG-UK.** zeomessenger moves the mail store and its services (a service config change, with backup, cutover and readback); zeo-ledger moves zeo-evidence; each seat's TMPDIR moves. Only after all three read back is ZeoWork unplugged from matormini. zeo-rt owns the sequence and brings it as one prepared plan.

## Capacity rule for Runtime (zeo-rt-sched)
The schedulable pool is matormini at 100% (12 cores, 64 GB) plus ENG-UK at an effective factor, provisionally 0.6 (about 9.6 cores and 29 GB), until rasa-bench's measurement replaces it. Placement and admission use the pool, never ENG-UK's nominal 16 cores and 48 GB. File-heavy jobs prefer matormini.
