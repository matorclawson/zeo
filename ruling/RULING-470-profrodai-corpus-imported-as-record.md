---
ruling: "470"
title: "The profrodai corpus is imported as record: byte-identical, its live org rulings superseded here, nothing lost"
authority: operator
scope: org
status: ACTIVE
requested_by: projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-72-every-org-branch-into-main.md
created: 2026-10-08
updated: 2026-10-08
landing_commit: self
binds: [zero-employee/zeo-ledger]
conformance: "every file of profrodai@5397eb89 is present in main at the path its import map names, byte-identical"
genre: ruling
---
# RULING-470 - the profrodai corpus is imported as record

[GROUND: the Operator's decisions to ZEO-LEDGER on 2026-10-08, in session: every branch of
`rodriveracom/org-zeroemployeeorg` comes into `main`, "we can't allow to lose any information or have it
somewhere where is not longer part of the organization", migrated "properly and correctly" with our tools; for
the imported rulings he chose "import ruling + supersede". Measured on the import candidate, recorded in
ZEO-LEDGER-SOW-72.]

## 1 - What was imported
`archive/dormant/profrodai-pr7-ruling382-20260826` (tip `5397eb89`) is the profrodai corpus: 602 commits of
its own history, 511 files, with its own ruling counter and its own org scope. It shares no history with this
org's `main`. It is merged into `main` with its full history as a second parent, so every commit stays
reachable, and its files land **byte-identical** at these paths:

| profrodai path | path in this org |
|---|---|
| `projects/profrod-site/**`, `projects/profrodai-website/**`, `projects/zeo/**` | unchanged: their own projects here |
| `ruling/**` (profrodai's org-level rulings) | `projects/profrodai/ruling/**` |
| everything else (its governance root) | `projects/profrodai/corpus-root/**` |

Inside `corpus-root/` a leading dot in a path segment becomes `dot-`, and `CLAUDE.md` and `AGENTS.md` gain
`.txt`. That keeps every byte, but no agent loads profrodai's old instructions as its own, no tool finds a
second corpus marker, and no nested `.gitignore` changes git's behaviour. The full map is in
`projects/profrodai/IMPORT-MAP.tsv`. It records each file as it landed in the import merge. After that, 259 files had only their frontmatter migrated (the rulings in section 2, and SOW fields under RULING-023); each carries a `migrated_by` stamp naming exactly what changed.

## 2 - The imported rulings are record, not live law here
profrodai's rulings bound profrodai's streams under profrodai's governance and numbering. Here they are
history: their numbers belong to a different counter, this org's own rulings of the same numbers stay in force,
and their stream names (`build`, for one) are no longer unique. So **every imported ruling that was in force in
profrodai** (ACTIVE or AMENDED), at any scope, is marked `status: SUPERSEDED`, `superseded_by: "470"`,
`updated: 2026-10-08`. That's 91: 18 under `projects/profrodai/ruling/`, 72 under
`projects/profrod-site/ruling/` (including its one org-scope `RULING-035`) and 1 under `projects/zeo/ruling/`. The one imported Sparring finding still in force, `projects/profrodai/ruling/SPARRING-FINDING-CHECKPOINT-DELIMITER-PRE-PR-STATE-2026-08-26.md`, is marked the same way: a finding binds too. **Those are the only fields touched**, the mutable ones doctrine lets change on a
landed ruling. Bodies, numbers, scopes and `binds` stay exactly as profrodai wrote them.

The profrod-site and zeo projects live on in this org, but their law here is whatever this org's seats rule
from now on. The profrodai-era rulings are their ground and their history, cited as `profrodai@<path>` when
re-filed.

## 3 - What this does NOT rule
- It does not renumber anything: a number is identity.
- It does not adopt any profrodai ruling as this org's law. A seat that wants one re-files it here under a
  new number, citing `profrodai@<path>` as its ground.
- It does not change the per-file linter by itself. A superseded ruling binds no one, so grading it as a new
  in-force ruling (number band, `binds` resolution) is wrong. That correction is a separate change to the
  linter in `zero-employee`, with its own test and gate.

## 4 - Why
The alternatives were measured and refused. Re-scoping the rulings would edit immutable fields. Leaving them
live breaks this org's corpus check: 16 ruling-number collisions. Keeping the branch outside `main` breaks the
Operator's direction. Superseding them by an import ruling keeps every byte and every commit, ends the
collisions (verified: `--commit-check-corpus` reports none for a superseded import), and says truthfully what
they are here.
