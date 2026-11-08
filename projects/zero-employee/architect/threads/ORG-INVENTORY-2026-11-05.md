**Created:** 2026-11-05 · **Last-updated:** 2026-11-05 · **Status:** FINDING

# Branches and worktrees inventory, 5 Nov 2026

Requested by the operator at 15:34 UTC. Read-only scan of the Mac mini, no fetch, nothing changed or deleted. Every checkout is in `ORG-INVENTORY-2026-11-05-all-checkouts.csv` in this folder.

## Limits, read these first

- **Not covered:** ENG-UK, pomar, the Hetzner servers.
- **Depth:** walked 7 levels down, skipping node_modules and virtual environments.
- **Unpushed is an upper limit.** It compares with local copies of remote branches, not fetched. One commit in five clones counts five times. Squash merges and deleted remote branches also count as unpushed. Nobody may read it as lost work, or as safe to delete, without a fetch and a patch comparison.
- **`/Volumes/ZeoWork/tmp` size unknown:** its size count ran out of time.
- **Open PR counts** stop at 200 per owner. RasaHQ hit that limit.

## Totals

| Thing | Count |
|---|---:|
| Git checkouts found | 6,746 |
| With no remote at all | 3,841 |
| Broken (a `.git` pointing at nothing) | 277 |
| Clones with a remote | 1,870, across 704 origin names (some are test names such as test/records and org/demo) |
| Local branches in those clones | 6,194 |
| Stashes | 46 |
| Stale worktree records (prunable) | 55 |
| Unpushed commits, raw | 10,350, in 708 clones |
| Our open PRs | 46, excluding RasaHQ |

## Largest areas

| Area | Checkouts | With remote | Changed files | Untracked | Unpushed (raw) | Stashes | Broken | Commit since 1 Nov |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `ZeoWork/tmp` | 2879 | 627 | 69 | 259 | 412 | 0 | 56 | 210 |
| `ZeoWork/zeomessenger` | 706 | 280 | 2 | 0 | 81 | 0 | 85 | 0 |
| `ZeoWork/zeocouncil` | 658 | 330 | 163 | 72 | 1194 | 1 | 8 | 0 |
| `ZeoWork/zeocore` | 199 | 2 | 3 | 75 | 0 | 0 | 21 | 0 |
| `ZeoWork/zeo-rt` | 176 | 147 | 6 | 0 | 543 | 6 | 11 | 0 |
| `ZeoWorkCS/zeo-ledger` | 144 | 7 | 9 | 1 | 0 | 0 | 0 | 5 |
| `ZeoWorkCS/zeocouncil` | 131 | 91 | 10 | 16 | 24 | 0 | 0 | 63 |
| `ZeoWork/rasa` | 113 | 85 | 13 | 1 | 15 | 5 | 26 | 0 |
| `AIPEMedia1/zeoapp-recovery-20261003` | 109 | 31 | 72 | 20 | 413 | 0 | 7 | 0 |
| `ZeoWork/tmp-zeomessenger-actor` | 102 | 51 | 0 | 0 | 17 | 0 | 0 | 0 |
| `AIPEMedia1/rodriveracom` | 100 | 98 | 2 | 6 | 573 | 1 | 1 | 10 |
| `ZeoWorkCS/zeomessenger` | 92 | 92 | 0 | 0 | 0 | 0 | 0 | 35 |
| `ZeoWork/rasa-bench` | 73 | 38 | 0 | 13 | 37 | 0 | 9 | 0 |
| `ZeoWorkCS/zeo-rt` | 70 | 70 | 8 | 9 | 10 | 0 | 0 | 23 |
| `ZeoWork/profrod` | 66 | 17 | 5 | 47 | 23 | 0 | 2 | 0 |
| `ZeoWorkCS/dt-library` | 63 | 63 | 3 | 1 | 2 | 0 | 0 | 14 |
| `ZeoWork/zeo-ledger` | 52 | 34 | 4 | 2 | 14 | 0 | 4 | 0 |
| `AIPEMedia1/ducktyper-ai` | 46 | 46 | 5 | 4 | 608 | 7 | 0 | 27 |
| `ZeoWork/rasa-ops` | 46 | 25 | 0 | 5 | 2500 | 0 | 18 | 1 |
| `AIPEMedia1/ducktyper-recovery-20261003` | 35 | 31 | 9 | 3 | 309 | 0 | 4 | 0 |
| `ZeoWork/zeroemployee` | 35 | 8 | 0 | 25 | 0 | 0 | 2 | 0 |
| `AIPEMedia1/zeroemployeeorg` | 34 | 32 | 3 | 7 | 96 | 1 | 0 | 10 |
| `ZeoWorkCS/zeoapp` | 34 | 31 | 1 | 1 | 0 | 0 | 0 | 15 |
| `AIPEMedia1/zeo-recovery-20261003` | 33 | 32 | 0 | 1 | 982 | 0 | 0 | 0 |
| `ZeoWork/zeoapp` | 31 | 28 | 0 | 3 | 47 | 0 | 0 | 0 |

## Dated recovery folders

Sizes in GB, measured today: ducktyper-recovery 72, zeo-recovery 25, zeoapp-recovery 25, rasa-community-recovery 20, profrod-site-recovery 161, ducktyper-world-identities 3. About 306 GB in all, on a drive that is 73% full.

| Area | Checkouts | With remote | Changed files | Untracked | Unpushed (raw) | Stashes | Broken | Commit since 1 Nov |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `AIPEMedia1/ducktyper-recovery-20261003` | 35 | 31 | 9 | 3 | 309 | 0 | 4 | 0 |
| `AIPEMedia1/ducktyper-world-identities-20261011` | 11 | 5 | 0 | 0 | 0 | 0 | 6 | 0 |
| `AIPEMedia1/profrod-site-recovery-20261003` | 18 | 11 | 3 | 2 | 16 | 2 | 2 | 0 |
| `AIPEMedia1/rasa-community-recovery-20261003` | 18 | 18 | 1 | 1 | 18 | 1 | 0 | 0 |
| `AIPEMedia1/zeo-recovery-20261003` | 33 | 32 | 0 | 1 | 982 | 0 | 0 | 0 |
| `AIPEMedia1/zeoapp-recovery-20261003` | 109 | 31 | 72 | 20 | 413 | 0 | 7 | 0 |

## Remote branches, largest

matorclawson/org-zeroemployeeorg 1,432; matorclawson/deepagents 1,020; rodriveracom/rudder-transformer 323; matorclawson/zeoconnect 307; matorclawson/zeomessenger 278; matorclawson/rasa-community-resources 261; rodriveracom/org-zeroemployeeorg 203; matorclawson/zeoapp 198. Full list by repo was read for 314 repos across four owners.

## Open PRs, ours

- **Code, active:** dt-library 42, zeoarchitect 28, zeoconnect 323, 325, 330, zeomessenger 142, zeocore 212, zeo-site 8, zeomerger 22 and 23, zeoapp 147 (draft), zeorescue 1, tools-zeroemployeeorg 2.
- **Records and carriers:** org-zeroemployeeorg 2011 and 2075, org-ducktyper-ai 170, org-rasahq 107, tools-zeroemployeeorg 1, tools-zeoledger 1, art-ducktyperai 1 and 3, art-profrodai 1 and 3.
- **Held content:** profrod-site 329 and 330 (drafts to 2099), profrodai-resources 77, 83, 84, 86.
- **Old, likely closable:** Tracktis 2 and 3 and rodrigo_rivera_com 12, 16, 17, 18 (dependency bumps from 2020 to 2023), homework-pub-booking 15, 18, 20, 23, 24, heist 3, zeotool 3, ai-agency-os 1, sovereign-agent-lab 5, juice-shop 1.
- **Class repo:** quackgenai-class-01, one open PR, not yet read.

## Proposed order, nothing started

1. **Finish the reseat.** Git is off in most seats, so nobody can fetch or push until then.
2. **Stop new work and land what is ready.** Each owner finishes or closes its open PRs; zeomessenger's five gated heads go first.
3. **Remove disposable test leftovers.** `ZeoWork/tmp` and the like: no remote and older than 14 days, after a check that nothing there is referenced. Prune the 55 stale worktree records and the 277 broken ones.
4. **Each seat proves what is unique.** Fetch, compare by patch, push or record anything real, then drop its finished worktrees and merged branches.
5. **Archive the recovery folders.** Audit each for unique work, compress to the archive, then delete after the operator's word.
6. **Prune remote branches** merged into main, on the forks first.
7. **Restructure:** one home per repo, one worktree folder per seat, ZeoWork or ZeoWorkCS but not both, fix the `zeobroacastingstudio-zbs` folder name, and a standing weekly report so this does not build up again.

Deleting anything needs the operator's word, area by area.

## Correction, 5 Nov 17:10 UTC

The first scan missed a fourth drive, `/Volumes/ZeoWork02` (895 GB used), reported by zeocouncil. It holds 1,391 more checkouts, in `ORG-INVENTORY-2026-11-05-zeowork02-checkouts.csv`. The total on the Mac mini is 8,137. ENG-UK adds 753.
