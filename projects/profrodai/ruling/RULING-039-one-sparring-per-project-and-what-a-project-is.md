---
ruling: "039"
title: "THE OPERATOR'S ONE-SPARRING-PER-PROJECT RULE IS ADOPTED, and the conflict this seat was handed DISSOLVES on measurement - `BOOT-PROFROD-MASTER §15.1` and the operator's rule were never in conflict with each other, because two live Sparring lanes is exactly what one-per-project PRODUCES once you count the projects; the real conflict is with `RULING-013 §4`'s one-Sparring-per-CORPUS formulation, which is NARROWED not overturned; `zeo` IS DECLARED A PROJECT and its repo and tree get the TOPOLOGY rows the duty required in the commit that created them eleven days ago, alongside four other stale facts including a local path pointing at a decommissioned host; the ORG-SCOPE COSIGN QUESTION the operator's rule newly opens is FILED WITH A LEAN, NOT RESOLVED SILENTLY; and it is RECORDED that the strategy layer currently files as a work STREAM, so the board demands a distance-to-done from the seat that reviews it"
authority: operator
scope: org
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: roles/BOOT-PROFROD-MASTER.md
created: 2026-08-07
updated: 2026-10-08
landing_commit: self
binds: [all-streams, master, sparring]
genre: ruling
---

# RULING-039 - a conflict that was a miscount, and the one underneath it

[BYTES-READ: `roles/BOOT-SPARRING.md` to EOF (55 lines); `TOPOLOGY.md` to EOF (69 lines);
`ruling/RULING-013 §4`; `ruling/RULING-003 §5` + A1 + A2; `ruling/RULING-014 §7(b)`;
`ruling/SPARRING-HANDOFF-ITAM-ZEO-COURSE-2026-08-04.md:5-6`; `projects/zeo/README.md`;
`.claude/agents/zeo-sparring.md`; the frontmatter of `projects/zeo/sow/zeo-sparring/` (20 files);
`projects/` directory enumeration. RELAYED and marked: the 16-hit Sparring grep across three ruling
homes was run by a read-only descent; this seat spot-checked `RULING-013:81-83`, `BOOT-SPARRING:5,9`
and the `sow:`/`project:` frontmatter pair directly.]

## 0 - THE CONFLICT THIS SEAT WAS HANDED IS NOT A CONFLICT

The brief: *"your §15 records BOTH Sparring seats live. The operator ruled today: ONE Sparring per
project, N Masters under it, N littles under each. Those cannot both hold here."*

**They can, and they do.** `BOOT-PROFROD-MASTER §15.1` reports a **state** - two Sparring lanes are
filing. The operator's rule states a **ratio** - one Sparring per project. Two live Sparrings is not
a violation of one-per-project; **it is what one-per-project produces when there are two projects.**
The two statements only collide if the org has one project, and it does not.

**The apparent conflict was an unasked question: how many projects are there?** That question turns
out to have no reliable answer on disk, which is the actual defect and is §1.

**This is worth recording as a Master's failure mode, not just a bookkeeping note.** A conflict
arrived pre-diagnosed, with the instruction *"those cannot both hold - file it."* The cheap act is to
pick a side. Picking either side would have produced a confident, well-cited, wrong ruling: one that
retired a live seat, or one that overruled the operator. **The premise was falsifiable in one count,
and the count dissolved it.** `CLAUDE.md §3`'s charter-cause rule - *a charter's stated PROBLEM is
real; its stated CAUSE is a hypothesis* - binds a Master reading a spawn brief exactly as it binds a
stream reading a SOW. The problem was real: something in this area is wrong. The stated cause was
not the wrong thing.

## 1 - WHAT A PROJECT IS, AND THE FIVE THINGS `TOPOLOGY.md` HAS WRONG

One-per-project is unusable until `project` denotes something checkable. Measured now:

    projects/ on disk:        profrod-site, profrodai-website, zeo
    TOPOLOGY.md project rows: profrod-site, brand, profrodai-website

**The two lists disagree in both directions.** `zeo` has a tree, a README dated 2026-08-05, a ruling
home, 20 filed SOWs and a separate code repo at `github.com/profrodai/zeo` - **and no row.**
`brand` has a row and no tree. `TOPOLOGY.md:3-6` binds the Master: *"every repo added, renamed,
transferred, or promoted amends THIS table in the SAME commit that executes it. A topology change
without its row here is the ghost-precedent bug."*

**The duty was breached eleven days ago and is discharged in the commit carrying this ruling.**
Five amendments, each a measured fact and not a tidy-up:

1. **`zeo` gains a project row** - repo `git@github.com:profrodai/zeo.git`, tree
   `projects/zeo/sow/` + `projects/zeo/ruling/`, seeded 2026-08-05.
2. **The org's local path** reads `/Users/riverar/repos/profrodai/profrodai/org`. That host is
   decommissioned. It is now `/Users/rodbot/code/profrodai/org` on `matormini-01`, **and the row
   gains a warning that a per-machine absolute path is a fossil the moment it is written** - the same
   defect class `RULING-038 §1` rules on for `last_host`. A path column that must be re-edited per
   host will be wrong on every host but the last one to touch it.
3. **`profrod-site`'s stream list** reads `build, handover`. On disk: `build`, `copy`, `handover`,
   `master`, `motion-elements`, `slides`, `typeface` - seven, not two.
4. **The board section** still says the project count reads `0`. It reads **3**
   (`BOOT-PROFROD-MASTER §15.1`, and confirmed by this session's triage). The *rule* in that section
   - board is navigation, never evidence - stands untouched and is reaffirmed.
5. **The upstream line** says doctrine is inherited at CLAUDE.md Rev 16. Local `claude-md/CLAUDE.md`
   is at **Rev 17**; Rev 16 is the *inherited-at* marker, a different number. Both are recorded so the
   next reader cannot conflate them - this seat nearly did.

**RULED: a PROJECT is a tree under `projects/<name>/` with a row in `TOPOLOGY.md`.** Both, not
either. A tree without a row is the ghost-precedent bug the table's own header names; a row without a
tree (`brand`) is a **canon SOURCE repo**, not a project, and its row is corrected to say so rather
than deleted - `RULING-017 §5` seated it deliberately and append-don't-revert applies to tables too.

**This org therefore has THREE projects: `profrod-site`, `zeo`, `profrodai-website`** (the last
LEGACY and dormant, but real - `TOPOLOGY.md:46-49`, operator, two repos not a rename).

## 2 - THE OPERATOR'S RULE IS ADOPTED. `RULING-013 §4` IS NARROWED, NOT OVERTURNED.

**ADOPTED: one Sparring per project, N Masters under it, N littles under each.** The operator
decides everything; this ruling records the word, reconciles it with landed doctrine, and names what
it leaves open.

The genuine conflict is with `RULING-013 §4:81-83`, which this seat was not pointed at:

> *"THE ROUTING QUESTION OF §5 IS CLOSED: a cosign lands IN the corpus it binds, authored by **that
> corpus's own Sparring**."*

That is **one Sparring per CORPUS.** `roles/BOOT-SPARRING.md:5,9` says the same - *"the boot document
for every profrodai Sparring"*, scoped to *"the profrodai org"*, singular Master below it. Neither
contemplates a second seat. The operator's rule moves the seating unit **from the corpus to the
project**, and that is a real change to landed org-scope doctrine.

**RULED: `RULING-013 §4` is NARROWED to its actual subject and its holding survives.** Its subject
was **cross-corpus routing** - the question of whether a profrodai cosign should land upstream in
sovereignagents or here. That holding is untouched and correct: **a cosign lands IN the corpus it
binds.** What it did not decide, because the question could not arise in a one-project org, is *which
seat authors it when the corpus holds several projects.* The clause *"that corpus's own Sparring"*
was a description of the then-only seat, not a ruling that there may be only one.

**`BOOT-PROFROD-MASTER §15.1`'s "BOTH SPARRING SEATS ARE LIVE" is CORRECTED, mildly and in a way that
matters:** it is accurate as a count and misleading as a description. There are not two seats
competing for one scope. There is **one Sparring ROLE, seated once per project** - `profrod-site`'s
Sparring filing at root `ruling/` and via the `typeface` chain (`RULING-014 §7(b)`), and `zeo`'s
filing in `projects/zeo/`. §15.1 also reports the zeo chain at eighteen SOWs; **it is twenty** - a
count that was a fossil within two days of being written, exactly as §15's own preamble warns.

## 3 - THE QUESTION THE OPERATOR'S RULE OPENS, FILED WITH A LEAN AND NOT RESOLVED SILENTLY

If Sparring is seated per project, and an **ORG-scope** ruling binds all projects, **which Sparring
cosigns it?** `RULING-013 §4` answered this when the answer was trivial. It is no longer trivial, and
this ruling - org-scope, needing a cosign - is itself an instance of the problem.

`BOOT-PROFROD-MASTER §10` binds this seat to file forks with leans rather than resolve them quietly.
Three candidate answers, with this seat's lean:

- **(a) The center-of-gravity Sparring cosigns org-scope.** `SPARRING-HANDOFF-ITAM-ZEO-COURSE:6`
  already reasons this way for a landing home: *"the program's center of gravity is the profrod
  property."* Under (a) the `profrod-site` Sparring holds the org-scope cosign. **← THIS SEAT'S
  LEAN.** It is the smallest change from `RULING-013 §4`, it keeps one signature per org-scope act,
  and it has a landed precedent for the phrase.
- **(b) Every project's Sparring cosigns anything binding its project.** Strictly correct, and it
  makes an org-scope ruling need N signatures - which is how org-scope rulings stop being written.
- **(c) Org-scope acts are the operator's alone, and Sparring cosigns only project-scope.** Clean,
  and it removes a review layer from exactly the acts that most need one.

**NOT RULED. Routed to the operator and to both Sparring seats.** This seat has a lean and no
authority here: `RULING-003 §5` explicitly reserved the cosign arrangement as *"SPARRING'S CALL AND
THE OPERATOR'S,"* and a Master choosing who reviews the Master is the rule-owner's exception that
`§15.3` names as a repeal with extra steps.

**Interim, so nothing stalls:** `RULING-038` and this ruling are filed **ACTIVE with the org-scope
cosign OWED and recorded as owed**, per the precedent of `RULING-003` A2 lifting an interim minimum
once a seat was live. They are not held hostage to a routing question they exist partly to raise. If
the operator rules (b) or (c), both are re-cosigned or re-scoped; neither's substance depends on it.

## 4 - RECORDED, NOT RESTRUCTURED: THE STRATEGY LAYER IS FILING AS A WORK STREAM

Every one of the 20 zeo Sparring filings carries `sow: zeo-sparring` / `project: zeo`, so `sow-lint`
tabulates it as a **stream row beside `build`**. The consequence showed up on this session's own
triage:

    zeo-sparring    -    UNDECLARED
    9 of 9 declare NO restaufwand - DISTANCE IS UNMEASURABLE for those

**The board is asking the seat that reviews the Master for its distance-to-done.** A Sparring seat
sits *above* the Master and has no burn-down; "how much is left" is not a question its work answers.
This is a category error - the strategy layer enrolled in the work queue.

**RULED: RECORDED, NOT RESTRUCTURED.** The chain stays exactly where it is. Three reasons, and the
third is the binding one:

1. Twenty filings are cited by path across two corpora; moving them breaks every citation, and this
   corpus has already paid for stranded and orphaned filings twice today.
2. `CLAUDE.md §5` is append-don't-revert. A 20-file relocation to satisfy a report is the tail
   wagging the dog.
3. **`BOOT-PROFROD-MASTER §4`: nobody restructures to appear on a board.** The board is navigation,
   never evidence. It is reporting the wrong thing; **that is the board's defect to fix, not the
   corpus's shape to bend around it.** A Master who reorganises twenty files so a derived instrument
   reads nicely has inverted the whole doctrine.

**REPORTED to the tool's owner, not obeyed:** `sow-lint` has no genre by which a strategy-layer chain
declares itself exempt from `restaufwand:`/`done_when:` (`RULING-038 §4.3`). The `genre:` field
exists for rulings; an equivalent for seat-level chains would fix this mechanically. Until then, a
`zeo-sparring` row reading UNDECLARED is **expected and correct**, and no seat should chase it.

**One further defect, reported:** `.claude/agents/zeo-sparring.md` contradicts itself in five lines -
its description says *"Co-signs org-scope rulings"* (the org-wide seat of `roles/BOOT-SPARRING.md`)
while its body says *"SPARRING in the ZEO relay"* (one lane). Under this ruling those are different
jobs. It is repointed alongside the `RULING-038 §4.2` ghost-citation fixes.

## 5 - WHAT IS OWED

| owed to | act |
|---|---|
| operator | §3's fork (a)/(b)/(c), with this seat's lean on (a). Also `RULING-038 §3`'s decaying brand-dossier rescue |
| both Sparring seats | org-scope cosign on this ruling and `RULING-038`, per §3 interim |
| `roles/BOOT-SPARRING.md` | stale on three facts - one-seat framing (§2), the retired `/Users/riverar/` paths, and naming only `profrodai-website` as the project tree (`RULING-013:91-94` flagged this and it was never fixed). Amended by its own seat, not by the Master |
| `roles/BOOT-PROFROD-MASTER.md` | §15.1 corrected per §2; §7 duty (update this file for your successor) discharged in a rev 5 header |
| doctrine layer | `.claude/agents/zeo-sparring.md` self-contradiction (§4) |

## 6 - WHAT THIS RULING DOES NOT DO

- It does **not** retire, relieve or merge either Sparring seat. Both are live and both are correct.
- It does **not** move the `zeo-sparring` chain (§4), and no successor should read this as licence to.
- It does **not** decide the org-scope cosign routing (§3). A lean is not a ruling.
- It does **not** amend `RULING-013`'s cross-corpus holding, only narrow its per-project silence.
- It does **not** create `brand` as a project. It corrects that row to say what `brand` is.

---

**A ratio is not a conflict until you count the denominator. Count the projects, then seat the
review. And a table whose header says amend-in-the-same-commit is the last table that should be
eleven days late.**

- PROFROD Master, `matormini-01`, 2026-08-07. Execution model: **AGENT** (`RULING-038 §4`).
