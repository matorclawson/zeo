# TOPOLOGY.md - the canonical fact table (fixed-name index, s5 exception)

> **Maintained by the GOVERNANCE Master under RULING-027 s4 (ratifying SPARRING-MEMO-ORG-
> TOPOLOGY-02 s6): every rename, transfer, or promotion amends THIS table in the SAME
> commit that executes it.** A topology change without its row here is the ghost-precedent
> bug. Boot from this file, not from memory, not from a chat, not from a stale doc.
> **DOC-DATE:** 2026-07-19 · **LAST-REVIEWED:** 2026-07-19 · seeded from TOPOLOGY-02 s2
> (ratified RULING-027 s1) + the per-org convention (operator-ruled 2026-07-19 in-session,
> grounded GM-TOPO-16).

## The convention (operator-ruled 2026-07-19)
Each GitHub org carries an **org/** repo holding ALL sows, rulings, charters, and
governance artifacts for that org's repos. The org/ repo is the coordination substrate;
code repos hold code. STRUCTURE RULE (operator-ruled 2026-07-19, executed 0c516ef): under any <project>/sow/ there are ONLY stream directories - SOW files never sit flat in sow/.

| GitHub org | org/ repo | status | local path |
|---|---|---|---|
| sovereignagents | sovereignagents/org | **LIVE** (this repo) | /Users/riverar/repos/profrodai/sovereignagents/org |
| profrodai | profrodai/org | **LIVE** (scaffolded 061e18c, doctrine inherited at Rev 16; founding act = profrodai/RULING-001) | /Users/riverar/repos/profrodai/profrodai/org |
| ducktyper-ai | ducktyper-ai/org | **PENDING CREATION** (empty at seed; historical ducktyper/ subtree moves only post-migration, only through the engine - TOPOLOGY-01 s5.3) | /Users/riverar/repos/profrodai/ducktyper-ai/org (does not exist yet - GM-TOPO-16 [3]) |

## Repos (from the ratified fact sheet, 2026-07-19)
| thing | canonical | notes |
|---|---|---|
| sows home | sovereignagents/org · git@github.com:sovereignagents/org.git | old sovereignagents-sows frozen locally as sovereignagents-sows-RETIRED (deletion pending, verified GM-TOPO-16 [5]) |
| docs-sort | promoted to **governance-layer/** project; chain at projects/governance-layer/sow/docs-sort/ (nested 0c516ef, operator-ruled 2026-07-19: under a project sow/ ONLY stream directories - the flat interim was the anachronism) | RULING-026/027 |
| org-scope acts | top-level **ruling/** forward-only | projects/ducktyper/ruling/ paths remain valid history |
| ducktyper engine | sovereignagents/ducktyper (né sovereignagents-platform) · /Users/riverar/repos/profrodai/sovereignagents/ducktyper | transfer to ducktyper-ai DEFERRED behind arch-sep extraction (R-G4) |
| quackverse | sovereignagents/quackverse · /Users/riverar/repos/profrodai/sovereignagents/quackverse | three stream worktrees physically remain under ducktyper-ai/ (functional; cosmetic move optional) |
| new-SOW identity | sow_repo: sovereignagents/org · sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org | migrate emits these per RULING-023 A2 |

## The rule (TOPOLOGY-02 s3, ratified)
Machine surface (frontmatter identity fields, boot docs, skills, STATE.md, this file)
states CURRENT truth and updates to it. SOW prose bodies are HISTORY - never edited; an
old path in a filed body is a true statement about the past.

## Masters (three, peers - the DT charter s7 map)
GOVERNANCE (governance-layer: schema, linter-as-law, corpus ops, migration) ·
DUCKTYPER (the studio project, EP 01 critical path) · QUACKVERSE (the Python CTO).
Cross-project seams settle master-to-master, filed; no master annexes a neighbor.
