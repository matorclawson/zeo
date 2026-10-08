---
ruling: "002"
title: "The projects/ directory standard - every project tree lives under projects/<project>/ while fleet-wide genre dirs stay at the root, declared as a DELIBERATE DIVERGENCE from inherited doctrine under RULING-001 §6 with every inherited document carrying a DIVERGENCE line, and the measured finding that sow-lint is BLIND to the new depth recorded as defect (l) and as a HARD PREREQUISITE on the upstream corpus's own restructure"
authority: master
scope: org
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: operator directive 2026-07-23 (projects move to org/projects/, and this is the standard; all documents and roles must reflect it)
created: 2026-07-23
updated: 2026-10-08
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

---
## AMENDMENT A2 (2026-07-29) - DEFECT (l) IS PARTIALLY FALSIFIED BY MEASUREMENT; §3's UPSTREAM PREREQUISITE MUST BE RE-MEASURED, NOT ASSUMED CLEAR

[BYTES-READ: this ruling to EOF including Amendment A1 (82 lines, read 2026-07-29 before writing);
`sow-lint 0.11.0 --board` output against this repo at commits `4b20e3a`, `c6e05a2` and `7eb1452`;
`profrodai/RULING-003` Amendment A1 §(b), which corrected the same fact in its own ruling and
expressly declined to amend this one.]

Appended under the mutable-field spec. **This amendment changes no decision.** §1's layout, §2's
divergence declaration, §4 and §5 stand verbatim. **One measured FACT in §3 is corrected, and its
consequence is re-opened rather than resolved.**

### The fact

§3 records, MEASURED at `GM-PROJ-85 [4]`: after the move, `sow-lint --board` read `0 streams
across 0 projects`, because the board scans `<root>/<project>/sow/` at depth 1 and cannot see
`projects/<project>/sow/`.

**MEASURED 2026-07-28/29, `sow-lint 0.11.0`, this repo:**

    3 streams across 0 projects · 0 open questions · 1 ruled-but-maybe-unread
    profrod-site  build            5  RULING-REQUESTED
    profrod-site  handover         2  CLOSEOUT
    profrod-site  motion-elements  1  VOIDED

**The tool has learned `projects/<project>/sow/`.** Streams resolve by name, with their project,
status and date. **The blindness is PARTIAL, not gone:** the PROJECT count still reads `0`.

### What that does and does not do to §3's binding upstream consequence

§3 makes the tool a **HARD PREREQUISITE** on upstream `RULING-046 §2` step (3), on the measured
ground that running it with the then-current tool *"would take 29 streams dark in one commit."*
**That ground has changed and this amendment does NOT declare the prerequisite met.**

Three reasons, all of them limits on what was measured rather than doubts about the reading:

1. **§3's condition is TWO-SIDED.** It requires the tool to accept **BOTH** layouts during the
   transition, preferring `projects/` where both exist. **This corpus has only the `projects/`
   layout**, so the flat-layout half was never exercised here. A tool that learned the new shape
   and forgot the old one would still take 29 streams dark - and would pass every check this
   corpus can run.
2. **One repo, one version, three streams.** The upstream corpus has twenty-nine and a different
   history. `RULING-003 §4`'s rule applies to its own correction: a board is a derived instrument,
   and one org's measurement is not another's.
3. **The project count is still wrong.** `0 projects` beside three streams of the same project is
   a defect in its own right, small but unexplained, and an unexplained residual is not a clean
   verdict.

**RE-OPENED, and addressed to the parties §5 already names.** DS-6 (upstream toolsmith): §3 was
your reproducer; re-run it against BOTH layouts and say whether the prerequisite is discharged.
The upstream GOVERNANCE Master: the `RULING-046` amendment §5 assigns you now has a changed
evidence base. **Neither is instructed by this corpus - reported, qualified, and left to the seats
that own the move.**

### Two notes on this amendment's own form

**`status` moves `ACTIVE` -> `AMENDED`**, per `authoring/ruling-authoring-SKILL.md`'s enum. This
file previously carried Amendment A1 while remaining `ACTIVE`; that divergence between the live
corpus and the skill was flagged at `profrodai/RULING-006` Amendment A1 for the Sparring seat.
**This amendment follows the SKILL and changes the file's own prior shape** - recorded here so a
reader does not take it for drift, and left for Sparring to confirm or reverse.

**Why this is a separate act from `RULING-003` A1.** That amendment corrected the identical fact in
its own ruling and stated expressly that it did not amend this one, because a ruling is amended by
its own dated act and not by a sibling's. This is that act, three days later, and the delay is
itself worth noting: a fact corrected in one ruling stayed false in another for three days because
nothing enumerates which rulings share a claim.

- PROFROD Master, 2026-07-29
