---
ruling: "002"
title: "The projects/ directory standard - every project tree lives under projects/<project>/ while fleet-wide genre dirs stay at the root, declared as a DELIBERATE DIVERGENCE from inherited doctrine under RULING-001 §6 with every inherited document carrying a DIVERGENCE line, and the measured finding that sow-lint is BLIND to the new depth recorded as defect (l) and as a HARD PREREQUISITE on the upstream corpus's own restructure"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-07-23 (projects move to org/projects/, and this is the standard; all documents and roles must reflect it)
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
binds: [all-streams, master]
genre: ruling
---
# RULING-002 - projects live under projects/; the tool must be taught before anyone else moves

## 1 - THE LAYOUT
`projects/<project>/sow/<stream>/` and `projects/<project>/ruling/` - one project tree per
code repo, all of them under a single `projects/` directory. FLEET-WIDE GENRE DIRS STAY AT
THE ROOT: `claude-md/`, `roles/`, `authoring/`, `ruling/` (org-scope), `learnings/`,
`tools/`, plus `TOPOLOGY.md`, `STATE.md`, `README.md`, `_legacy/`. The distinction is the
reason for the move: a root that mixes eight fleet-wide dirs with N project dirs makes the
project count the noise floor of every `ls`. STRUCTURE RULE, unchanged and inherited: under
any `sow/` there are ONLY stream directories; SOW files never sit flat.

## 2 - THIS IS A DECLARED DIVERGENCE, NOT A DRIFT (RULING-001 §6 in action)
The inherited corpus places project trees at its root. This org does not. Per RULING-001 §6
a deliberate divergence is FILED AS A RULING HERE and noted in the banner of every affected
document - both done in this landing: eight inherited files carry a DIVERGENCE line naming
this ruling, and their layout references are rewritten. Everything else in them stays
verbatim upstream. THE TWO CORPORA ARE NOT FORKING: upstream RULING-046 §2 step (3) already
rules the `org/projects/` restructure for sovereignagents; this org simply arrives first,
because it can - one project, zero inbound citations to break, which is exactly why upstream
sequenced its own move behind a citation backfill.

## 3 - DEFECT (l): THE TOOL IS BLIND TO THE NEW DEPTH - measured, and it gates the upstream move
MEASURED at GM-PROJ-85 [4]: before the move `sow-lint --board` read `1 project · 1 ungraded
stream`; immediately after, `0 streams across 0 projects`. The board scans `<root>/<project>/sow/`
at depth 1 and cannot see `projects/<project>/sow/`. 
ACCEPTED HERE, deliberately: this corpus holds one README-only stream and no SOW has ever
been filed into it, so the blindness costs nothing today and the layout is right for the
decade. It is recorded so no one reads the empty board as truth.
BINDING UPSTREAM CONSEQUENCE: running upstream RULING-046 §2 step (3) with today's tool would
take 29 streams dark in one commit. THE TOOL IS THEREFORE A HARD PREREQUISITE ON THAT STEP -
DS-6 teaches sow-lint to scan `projects/<project>/sow/` (accepting BOTH layouts during the
transition, preferring `projects/` where both exist), and no restructure runs anywhere until
that ships green. This ruling is the evidence for that prerequisite; the upstream amendment
recording it is filed in the upstream corpus, citing this file.

## 4 - HYGIENE LANDED WITH IT
The two placeholder project dirs (`repo-two`, `repo-three`) left EMPTY DIRECTORIES after
their tracked files were removed - git does not track empty dirs, so `git rm` could not see
them and the operator's `mv` carried them into `projects/`. Removed here after asserting they
contain no files. `.DS_Store` is now ignored repo-wide.

## 5 - RECEPTION
Every future SOW in this org files at `projects/<project>/sow/<stream>/` and cites this ruling
if its path would otherwise surprise a reader. DS-6 (upstream toolsmith): defect (l), with §3
as its reproducer and its prerequisite status. The upstream GOVERNANCE Master: the RULING-046
amendment. TOPOLOGY.md and README.md carry the standard as of this commit.

- Filed for profrodai/org, 2026-07-23
---
## AMENDMENT A1 (2026-07-23) - §1's execution COMPLETED across the inherited docs:
The landing pass rewrote three literal path forms and missed the BARE-RELATIVE ones. A
measurement pass (GM-PROJ-88) found them and this amendment records the completion:
- **`sow/<stream>/` in the genre tables and skill prose** (both authoring skills) now reads
  `projects/<project>/sow/<stream>/`. Left bare, it resolved to the REPO ROOT and would have
  sent a stream to build `sow/<its-stream>/` outside `projects/` - the ghost-tree class.
- **`<project>/learnings/`** (BOOT-LITTLE-CLAUDE, twice) corrected to `learnings/<stream>/`:
  the diary is a ROOT genre dir and always was, upstream and here. That line was wrong before
  the restructure and the restructure made it visible.
- **"the sovereignagents/org repo"** in two skill descriptions now names `profrodai/org`. Pass
  one rewrote only the `sow_repo:` field value.
DELIBERATELY NOT REWRITTEN: inherited EXAMPLES naming upstream projects (`ducktyper/ruling/`,
`quackverse/ruling/`). Banner rule 2 already resolves them as upstream references, and
rewriting them would fabricate profrodai history that does not exist. A reader who follows one
lands in the upstream corpus, which is the correct destination for an upstream example.
LESSON, for the next doc sweep in either corpus: a layout change is not done when the
`<project>/`-prefixed forms are rewritten - the BARE-RELATIVE forms (`sow/<stream>/`,
`ruling/`, `learnings/<stream>/`) silently re-point at the new root and are the dangerous half.
Grep for both shapes, and grep AGAIN after the edit.
