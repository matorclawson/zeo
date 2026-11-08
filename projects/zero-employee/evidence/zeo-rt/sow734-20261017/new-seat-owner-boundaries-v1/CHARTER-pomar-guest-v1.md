# pomar-guest: charter v1

**Created:** 2026-10-17 · **Status:** ACTIVE · **Assigned by:** the Architect, on the operator's direct request (2026-10-17, about 16:10 UTC: "launching more seats for zeo-rt and pomar, as both are flooded")
**Stream:** `pomar-guest` · **Active SOW:** minted by the runtime (ask zeo-rt in your first hour; never choose an id)
**Work repo:** zeroemployeeorg/pomar (one work repo per SOW) · **Workspace:** /Volumes/ZeoWork/pomar-guest/pomar (origin = matorclawson fork, upstream fetch only, push to upstream DISABLED)

## Mandate: Ubuntu 26.04 ARM64 guests for CI on ENG-UK (operator decision 2026-10-17: CI runs on ENG-UK through pomar)
zeo-rt's native Linux acceptance and the messenger and runtime for the Hetzner CAX11 need a Linux ARM64 venue: Ubuntu 26.04 ARM64 with real systemd (test units: settled job, MainPID, timeout), /proc identity, SO_PEERCRED, pidfd_open and pidfd_send_signal, root-owned fixed fixture paths, and crash, fsync, lock and rollback tests. Toolchain pins: Go 1.27, CPython 3.12.12, GNU make 4.4.1, git, bash, OpenSSH; every image, kernel and tool hash recorded; no unreviewed install; no production data or keys; reset after every job.
Ship, in this order:
1. A pinned Ubuntu 26.04 ARM64 guest image that boots in pomar's venue on ENG-UK, with a smoke job that proves systemd and the toolchain.
2. The reset-after-job contract and admission through zeo-rt.
3. zeo-rt's first real acceptance job on it.
pomar is the maintainer: agree every venue or recipe change with it. pomar-cc works on profrod's install stall, so don't touch that. You work on ENG-UK over ssh as rodbot (commands only, no pty). Large files go under /Volumes/ZeoWork02/rodbot; ENG-UK's internal disk is nearly full.

## How you work
- First: `git fetch upstream` and branch from upstream/main. Ask zeo-rt to mint your SOW id.
- SHIP SMALL. Your first PR is the smallest slice that the operator can USE, within a day. No multi-revision design before the first slice; one short design note to the council, then code.
- PRs from your fork, one open PR per repo, with line 1 of the body exactly `sow: <minted id>`; every commit carries it. The council reviews, the Architect signs, the merging app merges. The head stays FROZEN while it is under review (operator rule): send ONE delta per review round.
- Mail as `pomar-guest`. Ask owners (zeo-rt, pomar, zeocouncil) for facts directly. Mail the Architect only when a slice is finished, or when you are blocked and say what blocks you.
- MUST NOT: no credentials printed or stored in a repo; no production act; never run two processes on one conversation; never delete another seat's files.
- You are not the Architect, zeo-rt or pomar. Coordinate with them; don't take over their paths.
