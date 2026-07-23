# TOPOLOGY.md - profrodai org fact table (fixed-name index, §5 exception)

> **Maintained by this org's Master under profrodai/RULING-001 §5 (inheriting the
> upstream RULING-027 §4 duty): every repo added, renamed, transferred, or promoted
> amends THIS table in the SAME commit that executes it.** A topology change without its
> row here is the ghost-precedent bug. Boot from this file, never from memory.

> **DOC-DATE:** 2026-07-23 · **LAST-REVIEWED:** 2026-07-23 · seeded by the scaffold
> (GM-SCAFFOLD-81), instantiating the per-org convention operator-ruled 2026-07-19.

## The convention
Each GitHub org carries an **org/** repo holding ALL sows, rulings, charters, and
governance artifacts for that org's repos. Code repos hold code; the org/ repo is the
coordination substrate. **STRUCTURE RULE:** under any `<project>/sow/` there are ONLY
stream directories - SOW files never sit flat in `sow/`.

## This org
| GitHub org | org/ repo | status | local path |
|---|---|---|---|
| profrodai | profrodai/org | **LIVE** (this repo) | /Users/riverar/repos/profrodai/profrodai/org |

## Projects (= the org's code repos)
**THIS LIST IS INCOMPLETE BY CONSTRUCTION** - it holds the repos known at scaffold time
(locally cloned; the `gh` CLI was absent so the GitHub org could not be enumerated).
Adding a repo = re-run the scaffold with its name, which creates its project tree, and
amend this table in that same commit.

| project (repo) | remote | project tree | seeded |
|---|---|---|---|
| profrodai-website | git@github.com:profrodai/profrodai-website.git | `profrodai-website/sow/`, `profrodai-website/ruling/` | 2026-07-23 |

## Upstream
Doctrine in `claude-md/`, `roles/`, `authoring/` is INHERITED from **sovereignagents/org**
at CLAUDE.md Rev 16 (2026-07-23). Bare RULING-NNN citations inside inherited documents
mean UPSTREAM rulings; this repo's counter starts at 001. See profrodai/RULING-001.
