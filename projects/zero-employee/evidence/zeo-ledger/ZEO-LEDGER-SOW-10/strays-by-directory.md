# Stray locations, classified by directory (R-30g step 5, first pass)

**Created:** 2026-09-24 · **By:** ZEO-LEDGER · **Record:** ZEO-LEDGER-SOW-10 · Names, counts and sizes only; no file was opened. Runtime state was identified from the LaunchAgents plists, reading path strings only.

## Totals by class

| Class | Dirs | Files |
|---|---|---|
| DuckTyper (R-9) | 8 | 67515 |
| evidence + record | 13 | 45122 |
| evidence | 5 | 321 |
| record + evidence | 22 | 10227 |
| runtime-state (admitted binary) | 1 | 124 |
| runtime-state (archive) | 2 | 13 |
| runtime-state (live) | 7 | 12700 |
| scratch (Claude temp) | 7 | 283138 |
| scratch (empty) | 19 | 0 |
| scratch (R-30e) | 10 | 65221 |
| tool | 1 | 18 |
| unknown | 5 | 5846 |

## `~/.local/share/zeo-independent`

| Directory | Files | Size | .md | Class | Writer (from the name) | Reason |
|---|---|---|---|---|---|---|
| `architect-20260916` | 2320 | 106856K | 507 | record + evidence | independent runtime seat (before ZEO-RT) | 507 reports, the rest readbacks |
| `ci-woodpecker-gate-v1-20260919` | 92 | 10908K | 10 | record + evidence | independent runtime seat (before ZEO-RT) | 10 reports, the rest readbacks |
| `claude-resume-20260922` | 137 | 2236K | 11 | record + evidence | ZEO-RT and its predecessor seat | 11 reports, the rest readbacks |
| `issue-717` | 39 | 65196K | 9 | record + evidence | independent runtime seat (before ZEO-RT) | 9 reports, the rest readbacks |
| `org-venue-r9-20260920` | 273 | 93004K | 33 | record + evidence | independent runtime seat (before ZEO-RT) | 33 reports, the rest readbacks |
| `overnight-717-719-20260921` | 2370 | 201532K | 661 | record + evidence | ZEO-RT and its predecessor seat | 661 reports, the rest readbacks |
| `post-pr137-overview-20260920` | 9 | 64K | 3 | record + evidence | independent runtime seat (before ZEO-RT) | 3 reports, the rest readbacks |
| `pr131-reconcile-20260921` | 203 | 13648K | 9 | record + evidence | independent runtime seat (before ZEO-RT) | 9 reports, the rest readbacks |
| `pr132-followup-20260921` | 3 | 12K | 3 | record + evidence | independent runtime seat (before ZEO-RT) | 3 reports, the rest readbacks |
| `pr132-main-6f26535b-20260920` | 58 | 10884K | 1 | record + evidence | independent runtime seat (before ZEO-RT) | 1 reports, the rest readbacks |
| `pr132-reconcile-20260920` | 78 | 20080K | 10 | record + evidence | independent runtime seat (before ZEO-RT) | 10 reports, the rest readbacks |
| `pr133-integration-20260919` | 117 | 11660K | 6 | record + evidence | independent runtime seat (before ZEO-RT) | 6 reports, the rest readbacks |
| `pr135-approved-67d049f9-20260919` | 49 | 91196K | 8 | record + evidence | independent runtime seat (before ZEO-RT) | 8 reports, the rest readbacks |
| `pr135-integration-20260919` | 17 | 45480K | 4 | record + evidence | independent runtime seat (before ZEO-RT) | 4 reports, the rest readbacks |
| `r16a-transfer-20260920` | 525 | 788072K | 53 | record + evidence | independent runtime seat (before ZEO-RT) | 53 reports, the rest readbacks |
| `roborev-ci-review-recon-20260919` | 7 | 68K | 1 | record + evidence | independent runtime seat (before ZEO-RT) | 1 reports, the rest readbacks |
| `standing-controller-main-20260920` | 71 | 32852K | 7 | record + evidence | independent runtime seat (before ZEO-RT) | 7 reports, the rest readbacks |
| `standing-main-6f26535b-20260920` | 124 | 33692K | 17 | runtime-state (admitted binary) | independent runtime seat | holds the admitted validator zeo 54800dd4; must stay at this path |
| `tools` | 18 | 22620K | 0 | tool | independent runtime seat | tool binaries and scripts |
| `worker-v2-migration-20260920` | 38 | 1476K | 5 | record + evidence | independent runtime seat (before ZEO-RT) | 5 reports, the rest readbacks |
| `worker-v2-migration-f8569db9-20260920` | 101 | 15840K | 12 | record + evidence | independent runtime seat (before ZEO-RT) | 12 reports, the rest readbacks |
| `worker-v2-qualification-20260919` | 65 | 10384K | 2 | record + evidence | independent runtime seat (before ZEO-RT) | 2 reports, the rest readbacks |

## `~/.local/share/zeo`

| Directory | Files | Size | .md | Class | Writer (from the name) | Reason |
|---|---|---|---|---|---|---|
| `app-capability-recon-20260909-v1` | 2568 | 33388K | 409 | record + evidence | principal seats | 409 reports |
| `bin` | 25 | 803068K | 0 | runtime-state (live) | runtime | read by a loaded launchd job (plist path) |
| `console-read-trial-20260907` | 5 | 276K | 0 | evidence | principal and runtime seats (Codex era, 09-07 to 09-19) | 0 md, mostly readbacks and receipts |
| `ducktyper-ci-migration-20260919` | 1162 | 55521020K | 12 | DuckTyper (R-9) | DuckTyper seat | listed only; never touched |
| `ducktyper-feedback-media-20260919` | 47 | 1032K | 3 | DuckTyper (R-9) | DuckTyper seat | listed only; never touched |
| `ducktyper-make-cli-parity-20260919` | 40 | 764K | 2 | DuckTyper (R-9) | DuckTyper seat | listed only; never touched |
| `ducktyper-remote-reconciliation-20260919` | 84 | 471212K | 2 | DuckTyper (R-9) | DuckTyper seat | listed only; never touched |
| `exports` | 1 | 84K | 0 | unknown | principal seat | few files; may hold custody material; not opened |
| `fleet-worker-image-20260909-v1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `fleet-worker-image-20260909-v2` | 2 | 7916K | 0 | evidence | principal and runtime seats (Codex era, 09-07 to 09-19) | 0 md, mostly readbacks and receipts |
| `fleet-worker-image-20260909-v4` | 4 | 20K | 0 | evidence | principal and runtime seats (Codex era, 09-07 to 09-19) | 0 md, mostly readbacks and receipts |
| `go-only-migration-20260911` | 44292 | 17677756K | 6306 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 6306 md, mostly readbacks and receipts |
| `incident-20260909-v1` | 17 | 16796K | 2 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 2 md, mostly readbacks and receipts |
| `inference-host-pool-mac-mini-20260913-v1` | 291 | 1160K | 0 | evidence | principal and runtime seats (Codex era, 09-07 to 09-19) | 0 md, mostly readbacks and receipts |
| `launchagents-archive` | 2 | 8K | 0 | runtime-state (archive) | ZEO-RT | archived plists and binaries from re-pin 2; keep, never delete |
| `operating-proof-20260909` | 337 | 179624K | 29 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 29 md, mostly readbacks and receipts |
| `operator-custody-20260915-v1` | 2 | 8K | 0 | unknown | principal seat | few files; may hold custody material; not opened |
| `operator-live-20260909` | 65 | 316K | 2 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 2 md, mostly readbacks and receipts |
| `org-governance-hook-v1` | 4 | 12620K | 0 | unknown | principal seat | few files; may hold custody material; not opened |
| `org-repo-server-20260923` | 263 | 186672K | 0 | runtime-state (live) | runtime | read by a loaded launchd job (plist path) |
| `org-runtime-worker-20260920` | 54 | 232K | 0 | runtime-state (live) | runtime | read by a loaded launchd job (plist path) |
| `org-wps` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `principal-pr-reconciliation-20260911-v1` | 117 | 39420K | 14 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 14 md, mostly readbacks and receipts |
| `principal-resume-20260911-v2` | 93 | 31244K | 1 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 1 md, mostly readbacks and receipts |
| `principal-resume-20260911-v3` | 19 | 6292K | 0 | evidence | principal and runtime seats (Codex era, 09-07 to 09-19) | 0 md, mostly readbacks and receipts |
| `profrod-claude-principal-20260911` | 2 | 8K | 0 | unknown | principal seat | few files; may hold custody material; not opened |
| `repin-2-archive` | 11 | 258192K | 0 | runtime-state (archive) | ZEO-RT | archived plists and binaries from re-pin 2; keep, never delete |
| `runtime-ci-cutover-activation-20260909-v1` | 47 | 224K | 1 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 1 md, mostly readbacks and receipts |
| `runtime-codex-reseat-20260911-v1` | 52 | 22204K | 4 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 4 md, mostly readbacks and receipts |
| `runtime-consolidation-20260909-v1` | 20 | 120K | 6 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 6 md, mostly readbacks and receipts |
| `runtime-operating-continuation-20260909-v1` | 39 | 204K | 3 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 3 md, mostly readbacks and receipts |
| `runtime-operator-cutover-20260909-v1` | 8 | 48K | 1 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 1 md, mostly readbacks and receipts |
| `runtime-org-ci-recovery-20260909-v1` | 24 | 104K | 1 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 1 md, mostly readbacks and receipts |
| `runtime-recovery-successor-20260910-v1` | 1087 | 30528K | 189 | record + evidence | principal seats | 189 reports |
| `self-deploy-20260923` | 2269 | 199136K | 521 | runtime-state (live) | runtime | read by a loaded launchd job (plist path) |
| `supervisor-20260923` | 3 | 12K | 0 | runtime-state (live) | runtime | read by a loaded launchd job (plist path) |
| `woodpecker-retirement-20260914-v1` | 9628 | 6094264K | 1660 | runtime-state (live) | runtime | read by a loaded launchd job (plist path) |
| `wps` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `zcp4-20260909` | 5837 | 77836K | 40 | unknown | principal seat | 3836 scripts; looks like a code copy; needs a look by name |
| `zeoapp-linux-enrollment-20260919` | 11 | 64K | 1 | evidence + record | principal and runtime seats (Codex era, 09-07 to 09-19) | 1 md, mostly readbacks and receipts |
| `zero-employee-ci-gate-20260919` | 458 | 451024K | 0 | runtime-state (live) | runtime | read by a loaded launchd job (plist path) |

## `/Volumes/ZeoWork/tmp`

| Directory | Files | Size | .md | Class | Writer (from the name) | Reason |
|---|---|---|---|---|---|---|
| `claude-ducktyper` | 20311 | 142944K | 22 | DuckTyper (R-9) | DuckTyper seat | listed only; never touched |
| `claude-profrod` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `claude-zbs` | 1132 | 8572K | 0 | scratch (R-30e) | ZBS | scratch |
| `claude-zeo-ledger` | 720 | 5276K | 2 | scratch (R-30e) | ZEO-LEDGER | scratch |
| `claude-zeort` | 133 | 162616K | 44 | scratch (R-30e) | ZEO-RT | 44 md: check for unfiled records before any deletion |
| `code-move` | 9 | 372K | 0 | scratch (R-30e) | various | scratch |
| `ducktyper` | 33923 | 656608K | 425 | DuckTyper (R-9) | DuckTyper seat | listed only; never touched |
| `launchd-probe` | 2 | 8K | 0 | scratch (R-30e) | various | scratch |
| `profrod` | 5 | 60K | 5 | scratch (R-30e) | profrod seat | scratch |
| `sovereign-agent` | 18785 | 1692448K | 8700 | scratch (R-30e) | sovereign-agent seat | 8700 md: check for unfiled records before any deletion |
| `zbs` | 3108 | 293600K | 789 | scratch (R-30e) | ZBS | 789 md: check for unfiled records before any deletion |
| `zeo-ledger` | 32893 | 2286356K | 15628 | scratch (R-30e) | ZEO-LEDGER | 15628 md: check for unfiled records before any deletion |
| `zeo-rt` | 8434 | 20695984K | 42 | scratch (R-30e) | ZEO-RT | 42 md: check for unfiled records before any deletion |

## `/private/tmp/claude-501`

| Directory | Files | Size | .md | Class | Writer (from the name) | Reason |
|---|---|---|---|---|---|---|
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-profrod-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-profrodcommunityresources-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-profrodorg-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-rasahq-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-sovereignagent-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-sovereignagentresources-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-zeoapp-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-zeoconnect-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-zeocore-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-zeocreator-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-zeonewsroom-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-zeoruntime-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-sparring-profrod-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-sparring-profrodcommunityresources-repo1` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot-code-profrodai-profrod-site` | 8089 | 261216K | 74 | scratch (Claude temp) | Claude Code sessions per project | 74 md, likely repo copies; check before deletion |
| `-Users-rodbot-code-zeroemployeeorg-ducktyper` | 11948 | 170816K | 32 | DuckTyper (R-9) | DuckTyper seat | listed only; never touched |
| `-Users-rodbot-code-zeroemployeeorg-org-projects-ducktyper` | 0 | 0K | 0 | DuckTyper (R-9) | DuckTyper seat | listed only; never touched |
| `-Users-rodbot-code-zeroemployeeorg-org-projects-sovereign-agent` | 268 | 131204K | 155 | scratch (Claude temp) | Claude Code sessions per project | 155 md, likely repo copies; check before deletion |
| `-Users-rodbot-code-zeroemployeeorg-org-worktrees-principal-rotation-g2-20260915` | 0 | 0K | 0 | scratch (empty) | - | empty directory |
| `-Users-rodbot-code-zeroemployeeorg-zero-employee` | 26 | 140K | 1 | scratch (Claude temp) | Claude Code sessions per project | session temp |
| `-Volumes-AIPEMedia1-code-rasahq-rasa-community` | 274192 | 7009604K | 5499 | scratch (Claude temp) | Claude Code sessions per project | 5499 md, likely repo copies; check before deletion |
| `-Volumes-AIPEMedia1-code-zeroemployeeorg-zeobroacastingstudio` | 3 | 96K | 0 | scratch (Claude temp) | Claude Code sessions per project | session temp |
| `-Volumes-AIPEMedia1-code-zeroemployeeorg-zeocore` | 43 | 3948K | 10 | scratch (Claude temp) | Claude Code sessions per project | session temp |
| `bash-edit-diff` | 517 | 6468K | 0 | scratch (Claude temp) | Claude Code sessions per project | session temp |

## Found outside the charter's list (R-30f scans `~/.local/share/zeo*`)

- `~/.local/share/zeo-console-repairs/`: 21 117 files, 453 MB. `org.zeroemployee.zeo.principal.succession.20260915` points into it (`overnight-wopo7hp9`).
- `~/.local/share/zeo-terminal-profiles-20260907/`: not profiled.
- `/Volumes/ZeoWork/runtime/`: 1 575 files, 64 GB. It is the DuckTyper server's runtime root (plist), so it is runtime state.

## Stale launch agents

Two plists point at directories that do not exist:
- `org.zeroemployee.zeo.operating` → `~/.local/share/zeo/runtime-operating-20260909`
- `org.zeroemployee.zeo.principal.succession.20260915` → `~/.local/share/zeo/principal-succession-20260915-v1`
