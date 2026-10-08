# TOPOLOGY.md - the canonical fact table (fixed-name index, s5 exception)

> **Maintained by the GOVERNANCE Master under RULING-027 s4 (ratifying SPARRING-MEMO-ORG-
> TOPOLOGY-02 s6): every rename, transfer, or promotion amends THIS table in the SAME
> commit that executes it.** A topology change without its row here is the ghost-precedent
> bug. Boot from this file, not from memory, not from a chat, not from a stale doc.
> **DOC-DATE:** 2026-07-19 · **LAST-REVIEWED:** 2026-07-19 · seeded from TOPOLOGY-02 s2
> (ratified RULING-027 s1) + the per-org convention (operator-ruled 2026-07-19 in-session,
> grounded GM-TOPO-16).

> **BRAND RENAME (operator-instructed, 2026-08-17): "Sovereign Agents" / sovereignagents.*
> is PHASED OUT.** Current identity is **Zero Employee Organizations** / zeroemployee.org /
> the `zeroemployeeorg` GitHub org handle. Per this file's own rule below, the machine-
> surface rows update to current truth; historical rows recording what a thing USED TO be
> called (e.g. the `né sovereignagents-platform` row) stay as true statements about the
> past, per append-don't-revert. The `SA_`-prefixed env var convention and the `@sa/` npm
> scope are explicitly DEFERRED by the operator — real import-path refactors (ducktyper to
> `dt`, the separate sovereignagents-era website to `ze`) land later, not in this pass.
> Host paths below (`/Users/riverar/repos/profrodai/...`) are themselves a known-stale
> fixed-name-index artifact from an earlier user/org migration (riverar → rodbot,
> profrodai → zeroemployeeorg) — left as historical local-path fossils, not re-verified
> here; do not treat them as current without checking disk.

> **2026-10-08 (ZEO-LEDGER, as org integrator):** two rows added to the Repos table, zeocreator
> (council ruling org 795 6069754402 C8) and zeonewsroom (council ruling org 796 6069740644 N5).
> Nothing else in this file changed.

## The convention (operator-ruled 2026-07-19)
Each GitHub org carries an **org/** repo holding ALL sows, rulings, charters, and
governance artifacts for that org's repos. The org/ repo is the coordination substrate;
code repos hold code. STRUCTURE RULE (operator-ruled 2026-07-19, executed 0c516ef): under any <project>/sow/ there are ONLY stream directories - SOW files never sit flat in sow/.

| GitHub org | org/ repo | status | local path |
|---|---|---|---|
| zeroemployeeorg (formerly sovereignagents) | zeroemployeeorg/org | **LIVE** (this repo) | /Users/riverar/repos/profrodai/sovereignagents/org (fossil path, pre-rename — see brand-rename note above) |
| profrodai | profrodai/org | **LIVE** (scaffolded 061e18c, doctrine inherited at Rev 16; founding act = profrodai/RULING-001) | /Users/riverar/repos/profrodai/profrodai/org |
| ducktyper-ai | ducktyper-ai/org | **LIVE** (cold-started 2026-08-17, doctrine ported from zeroemployeeorg/org) | ~/code/ducktyper-ai/org |

## Repos (from the ratified fact sheet, 2026-07-19)
| thing | canonical | notes |
|---|---|---|
| sows home | zeroemployeeorg/org · git@github.com:zeroemployeeorg/org.git | old sovereignagents-sows frozen locally as sovereignagents-sows-RETIRED (deletion pending, verified GM-TOPO-16 [5]); org itself renamed sovereignagents -> zeroemployeeorg (operator, 2026-08-17) |
| docs-sort | promoted to **zero-employee/** project; chain at projects/zero-employee/sow/docs-sort/ (nested 0c516ef, operator-ruled 2026-07-19: under a project sow/ ONLY stream directories - the flat interim was the anachronism) | RULING-026/027 |
| org-scope acts | top-level **ruling/** forward-only | projects/ducktyper/ruling/ paths remain valid history |
| ducktyper engine | zeroemployeeorg/ducktyper (né sovereignagents/ducktyper, né sovereignagents-platform) · /Users/riverar/repos/profrodai/sovereignagents/ducktyper | transfer to ducktyper-ai DEFERRED behind arch-sep extraction (R-G4); its own `@sa/`-scoped imports are a SEPARATE later refactor to `dt`, explicitly deferred (operator, 2026-08-17) |
| quackverse | zeroemployeeorg/quackverse (né sovereignagents/quackverse) · /Users/riverar/repos/profrodai/sovereignagents/quackverse | three stream worktrees physically remain under ducktyper-ai/ (functional; cosmetic move optional) |
| new-SOW identity | sow_repo: zeroemployeeorg/org · sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org (fossil path) | migrate emits these per RULING-023 A2 |
| zeocreator | application repo zeroemployeeorg/zeocreator (transferred from profrodai/zeocreator; the transfer is **observed between 2026-09-10 and 2026-09-26**, not an established date) · records on branch `records/zeocreator`, chain at projects/zeocreator/sow/zeocreator/ | seat: ZEOCREATOR (seat SOW-01, FINDING). Released: zeocreator 0.5.4 on PyPI. The old checkout's retirement is approved in principle, pending the operator. The 43 historical records stay untouched. Added 2026-10-08 by ZEO-LEDGER as integrator, council ruling org 795 6069754402 C8 |
| zeonewsroom | application repo rodriveracom/zeonewsroom · records on branch `records/zeonewsroom`, chain at projects/zeonewsroom/sow/zeonewsroom/ | seat: ZEONEWSROOM, recon-only remit (seat SOW-01, FINDING). Deployment: no operational Runtime entry; N6 prepares one. The earlier chain is kept as history and referenced from the new one. Added 2026-10-08 by ZEO-LEDGER as integrator, council ruling org 796 6069740644 N5 |

## The rule (TOPOLOGY-02 s3, ratified)
Machine surface (frontmatter identity fields, boot docs, skills, STATE.md, this file)
states CURRENT truth and updates to it. SOW prose bodies are HISTORY - never edited; an
old path in a filed body is a true statement about the past.

## Masters (three, peers - the DT charter s7 map)
GOVERNANCE (zero-employee: schema, linter-as-law, corpus ops, migration) ·
DUCKTYPER (the studio project, EP 01 critical path) · QUACKVERSE (the Python CTO).
Cross-project seams settle master-to-master, filed; no master annexes a neighbor.
