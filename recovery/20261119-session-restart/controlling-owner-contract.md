# zeocontrolling: Linux lifecycle / install contract (draft, 19 Nov 2026)
Seat zeocontrolling-maintainer, work ID zeocontrolling-SOW-01. Authorizes no job activation.
Source: rodriveracom/zeocontrolling main 8abce4d5 (PR 72 merge, 18 Nov 20:50:59Z).
Facts only; "unknown" means I have not verified it.

## 1. Components
- zeoctl (Go, cmd/zeoctl, module github.com/rodriveracom/zeocontrolling, go.mod `go 1.27`). 26 .go files on a64b7e44-era tree.
- Build: `go build ./cmd/zeoctl`. Gate: `make verify` (fmt-check vet test build shell-test), run on zeo-internal-production-03/04 via zeoconnect. Last gate: a64b7e44 on production-03 exit 0, 107 s, log sha256 a47cfef8...
- Seat tools: ops/seat-tools/bin, 45 Python 3 scripts (#!/usr/bin/env python3, stdlib only for most; ts_duckdb.py needs duckdb, unverified) and 13 bash / 2 zsh scripts. Legacy; the rule going forward is Go only, no new Python.
- deploy/: run-report.sh, mirror-inputs.sh, one launchd plist (ac.zeo.zeocontrolling.report.plist).

## 2. macOS-specific / host-bound pieces
- launchd: ac.zeo.zeocontrolling.report.plist (repo) and the reaper job ac.zeo.zeocontrolling.reaper (host-only, StartInterval 3600, not in repo). Linux needs systemd timer or cron equivalents; none written.
- Hard-coded host paths in code: /Volumes/ZeoWorkCS/... (evidence, reviews, org chart), /Volumes/AIPEMedia1/code/... (work roots, sched evidence). Overridable today only by ZEOCTL_CHART, ZEOCTL_INPUT_ROOT, ZEOCTL_HOME, ZEOCTL_STORE and some flags. Census roots (internal/cli/council.go censusRoots/censusDisks) and deploy/mirror-inputs.sh still name the retired /Volumes/ZeoWork. Blocker for a public install: defaults must become configurable.
- BSD vs GNU: test-run-report.sh now portable (stat fallback, commit 7f86ad0f). Other scripts unverified on Linux.
- Python scripts call host tools (zmsg, git, gh, launchctl in places); not inventoried per script.

## 3. Execution model
- zeoctl is a one-shot CLI. `work reap` is report-only (--phase-file, --no-remote, --local-root, --chart). No daemon.
- Scheduled runs: hourly reaper and the report job, both launchd on the Mac mini. State in ~/.local/share/zeoctl and /Volumes/ZeoWorkCS/zeo-evidence/zeocontrolling/reaper.
- The installed Mac binary is the old 8 Nov build 293319e; it exits 1 until rebuilt from main (needs a written Architect line).

## 4. Dependencies
Go 1.27 toolchain, git (full clone required by the org pre-push hook), zmsg client, optional gh. PostgreSQL only for held PRs 66/67 (project store, not on main). No network service of its own; no ports.

## 5. Interfaces
CLI subcommands of zeoctl; JSON feed zeo.controlling-feed/v1 (feed_build.py, consumed by zeoapp); report files on disk. Secrets: none read or stored by this component.

## 6. Install contract proposed for Linux
1. Build static binary from a tagged commit through the gate hosts; ship to /usr/local/bin/zeoctl.
2. Config via env or a config file (not yet implemented): input root, evidence root, chart path, state dir.
3. Optional timer unit calling `zeoctl work reap --phase-file ... --no-remote`; shipped disabled.
4. Seat-tools Python scripts: excluded from the public distribution until each is ported to Go or dropped (owner decision).

## 7. Release / publication blockers
- Configurable paths (section 2). - Binary rebuild/reinstall on the Mac (Architect line). - Python seat-tools policy. - Held PRs 62/65/66/67 are not in the distribution. - License and SBOM for go.mod dependencies: not yet checked.
