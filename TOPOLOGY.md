# TOPOLOGY.md - profrodai org fact table (fixed-name index, §5 exception)

> **Maintained by this org's Master under profrodai/RULING-001 §5 (inheriting the
> upstream RULING-027 §4 duty): every repo added, renamed, transferred, or promoted
> amends THIS table in the SAME commit that executes it.** A topology change without its
> row here is the ghost-precedent bug. Boot from this file, never from memory.

> **DOC-DATE:** 2026-07-23 · **LAST-REVIEWED:** 2026-08-07 · seeded by the scaffold
> (GM-SCAFFOLD-81), instantiating the per-org convention operator-ruled 2026-07-19.
> **Rev 2 (2026-07-27, PROFROD Master):** the `profrod-site` row added and
> `profrodai-website` marked LEGACY (operator, 2026-07-26 - two repos, not a rename).
> **This row is LATE:** the repo was created and filed into on 2026-07-26 and the table
> was not amended in that commit. The duty was missed; recorded rather than smoothed.
> Filed with `profrodai/RULING-003` Amendment A1, which carries the reasoning.
> **Rev 3 (2026-08-07, PROFROD Master on `matormini-01`, filed with `profrodai/RULING-039`):**
> five measured corrections. (a) The **`zeo` row is added** - tree and repo both created
> 2026-08-05 with no row, **eleven days late**, the same breach Rev 2 recorded and the
> reason `RULING-039 §1` rules that a PROJECT is a tree *and* a row. (b) The org's local
> path pointed at a decommissioned host; corrected, **and marked as a per-machine fossil**
> (`RULING-038 §1`). (c) `profrod-site`'s stream list read two streams; it has seven.
> (d) The board note's project count read `0`; it reads `3` - the superseded fact is struck
> in place per §13 temporal-validity, and the *rule* it carries is reaffirmed untouched.
> (e) The upstream line conflated local Rev 17 with inherited-at Rev 16. **`brand` is
> reclassified as a canon SOURCE repo, not a project** - corrected in place, not deleted
> (`RULING-017 §5` seated it deliberately).

## The convention
Each GitHub org carries an **org/** repo holding ALL sows, rulings, charters, and
governance artifacts for that org's repos. Code repos hold code; the org/ repo is the
coordination substrate. **STRUCTURE RULE (profrodai/RULING-002):** every project tree
lives under `projects/<project>/` - `projects/<project>/sow/<stream>/` and
`projects/<project>/ruling/`. Genre dirs (`claude-md/`, `roles/`, `authoring/`,
`ruling/`, `learnings/`, `tools/`) stay at the ROOT: they are fleet-wide, not a
project's record. Under any `sow/` there are ONLY stream directories - SOW files
never sit flat. NOTE: the upstream corpus (sovereignagents/org) still carries project
trees at its root; its move is upstream RULING-046 §2 step (3), gated on the tool
learning `projects/` (profrodai/RULING-002 §3 - **see the board note below: that gate's
measured basis has changed**).

## This org
| GitHub org | org/ repo | status | local path (PER-MACHINE - see warning) |
|---|---|---|---|
| profrodai | profrodai/org | **LIVE** (this repo) | `matormini-01`: /Users/rodbot/code/profrodai/org · *(retired `ENG-UK-0006`: /Users/riverar/repos/profrodai/profrodai/org)* |

> **A LOCAL PATH IN THIS TABLE IS A FOSSIL OF THE LAST HOST TO EDIT IT.** It is correct
> for one machine and wrong for every other, and nothing makes it decay visibly - the same
> defect `profrodai/RULING-038 §1` rules on for `last_host:`. **Derive your path from
> `git rev-parse --show-toplevel`; never boot from this column.** It is kept only so a
> reader can tell which machine last wrote here, which is history, not navigation.

## Projects (= the org's code repos)
**THIS LIST IS INCOMPLETE BY CONSTRUCTION** - it holds the repos known at scaffold time
(locally cloned; the `gh` CLI was absent so the GitHub org could not be enumerated).
Adding a repo = re-run the scaffold with its name, which creates its project tree, and
amend this table in that same commit.

**A PROJECT IS A TREE UNDER `projects/<name>/` *AND* A ROW HERE** (`profrodai/RULING-039 §1`) -
both, never either. A tree with no row is the ghost-precedent bug this table's header names;
a row with no tree is something other than a project and must say what it is.

| project (repo) | remote | project tree | seeded |
|---|---|---|---|
| profrod-site | git@github.com:profrodai/profrod-site.git | `projects/profrod-site/sow/` + `/ruling/` — streams: `build`, `copy`, `handover`, `master`, `motion-elements`, `slides`, `typeface` (7, measured 2026-08-07) | 2026-07-26 |
| zeo | git@github.com:profrodai/zeo.git | `projects/zeo/sow/` + `/ruling/` — streams: `build`, `zeo-sparring`. The ZEO course and theory program; **orders live here, knowledge/sources live in the code repo** (`projects/zeo/README.md:11-18`) | 2026-08-05 |
| profrodai-website | git@github.com:profrodai/profrodai-website.git | `projects/profrodai-website/sow/`, `projects/profrodai-website/ruling/` | 2026-07-23 |

**NOT a project, listed because it was previously tabulated as one:**

| repo | remote | what it is | seeded |
|---|---|---|---|
| brand | git@github.com:profrodai/brand.git | **canon SOURCE repo** (`RULING-017 §5`): brand guides and visual/motion specs. No `projects/brand/` tree and none owed — it holds canon, not a work record. **CORRECTED 2026-08-07 (`RULING-038` A1): this row previously implied the ZEO dossier corpus lives here. IT DOES NOT.** Measured: `brand` holds **0** dossiers; the **33** ZEO dossiers live in the `zeo` code repo at `zeo/theory/`. A true measurement of `brand` was used to corroborate a false one of `zeo`, and a ruling was mis-decided on it — whether `brand` is *supposed* to hold them is an open topology question for the operator and the zeo Sparring, not a rescue | 2026-08-01 |

**`profrodai-website` vs `profrod-site` - read this before filing anywhere (operator,
2026-07-26):** `profrodai-website` is the **LEGACY landing page**. `profrod-site` is the
**NEW production profrod.ai site**, built by copying `sovereignagents/sa-site`. They are
**two repos, not a rename**; both are real and neither supersedes the other's records.
`profrodai/RULING-003 §1` predates the second repo and names only the first - it is
corrected by its own Amendment A1, not by this table. `projects/profrod-site/ruling/`
now EXISTS and holds the project-scope rulings 004 and 005 (filed 2026-07-27).

## The board (re-measured 2026-08-07, sow-lint 0.33.0)
`profrodai/RULING-002 §3` defect (l) and `profrodai/RULING-003 §4` both record that
`sow-lint --board` cannot see `projects/<project>/sow/` and reports zero streams here.
~~**That fact is now PARTIALLY FALSIFIED:** the board resolves both `profrod-site` streams
by name, while the PROJECT count still reads `0`.~~ *(valid_to: 2026-08-07 — superseded;
kept per §13 temporal-validity so no reader resurrects it.)* **NOW FULLY FALSIFIED:** the
project count reads **3**, streams resolve, and `--triage` renders sections the 0.11.0 tool
had no concept of. Do not cite the blindness in either of its retired forms.
**The RULE is untouched and binding: the board is
NAVIGATION, NOT EVIDENCE - no ruling cites a board row as proof, and nobody restructures
to appear on a board.** Upstream consequence (reported, not ruled): defect (l) gated
upstream RULING-046 §2 step (3); that gate's basis has changed and the upstream Masters
and DS-6 should re-measure in their own corpus.

## Upstream
Doctrine in `claude-md/`, `roles/`, `authoring/` is INHERITED from **sovereignagents/org**.
**TWO REV NUMBERS, DO NOT CONFLATE THEM** (this seat nearly did, 2026-08-07):
- **INHERITED-AT: Rev 16** — the upstream Rev the last re-derivation drew from (`SYNCED: 2026-08-01`).
- **LOCAL: Rev 17** — what `claude-md/CLAUDE.md` actually is, its own header line 24.

Bare RULING-NNN citations inside inherited documents mean UPSTREAM rulings; this repo's
counter starts at 001. See profrodai/RULING-001.

**THE COUNTER, ENUMERATED OFF DISK 2026-08-07: `001`–`039`, complete, no gaps**, flat across
all three ruling homes (`ruling/`, `projects/profrod-site/ruling/`, `projects/zeo/ruling/`).
**A bare `RULING-NNN` above 039 in this corpus is a GHOST by construction** and may be treated
as one on sight — `RULING-201/202/204/205/206/208/210` and `intake/` were all cited as binding
by this corpus's own agent definitions and hooks while existing nowhere in it
(`profrodai/RULING-038 §4`, and earlier `RULING-036 §5`, `RULING-037`). Cite upstream rulings
**qualified** — `sovereignagents/RULING-202` — per `RULING-003 §2`.
