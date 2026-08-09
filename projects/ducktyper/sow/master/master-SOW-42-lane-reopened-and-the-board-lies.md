---
sow: master
project: ducktyper
corpus: org
rev: a
n: 42
predecessor: MASTER-SOW-06-seat-pause-handover.md
legacy_name: MASTER-SOW-07-lane-reopened-and-the-board-lies.md
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: "06"
status: PROGRESS
lifecycle: DECISION-RECORD
done_when: "sow-lint --triage . | grep -c 'ducktyper/' under NEEDS MASTER -> 0, AND sow-lint --locate props / animated-variants / d1 / d2 / editorial-recon each report a tail whose status is in the resting set (CLOSEOUT HANDOVER HELD BLOCKED FINDING SHIPPED SUPERSEDED VOIDED STALE)"
restaufwand: 5
abweichung: DISCOVERED-WORK
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/sovereignagents/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: 653b9b2
last_head_work_repo: 5bab88c4
issue_first: true
execution_model: AGENT
ledger:
  - claim: "THE LANE'S DEBT WAS NOT THREE UNWRITTEN RULINGS - TWO WERE WRITTEN FOUR DAYS AGO AND NEVER DELIVERED, AND THE THIRD STREAM'S QUESTION WAS FIFTEEN DAYS NEWER THAN THE BOARD SAYS [FINDING - this reframes everything the spawn brief asked for] - RULING-101 (props) and RULING-102 (animated-variants) are both status ACTIVE, dated 2026-08-03, and each names its asking SOW in requested_by. Neither stream ever received one. Both still sit at RULING-REQUESTED because a ruling is closed by a citing successor and no successor exists. The brief said nobody has answered these in two to four weeks; disk says they were answered in ten days and then left in a drawer. FILING IS NOT DELIVERING, stated as doctrine in my own boot and measured in my own lane on my first hour"
    state: FINDING
    commit: self
    check: "sed -n 1,15p on both ruling files -> status: ACTIVE, created: 2026-08-03, requested_by naming each stream's SOW-1 by exact path. sow-lint --locate props and --locate animated-variants -> both report latest n:1 rev:a status:RULING-REQUESTED, files 1, i.e. no successor. sow-lint --triage . lists both streams under NEEDS MASTER *and* under NEEDS A SUCCESSOR simultaneously - the board was already telling us this and the two sections were read as two problems instead of one"
  - claim: "BOTH RULINGS ARE NOW DELIVERED BY SPAWN, WHICH IS THE ONLY DELIVERY MECHANISM THIS SEAT HAS [PROGRESS - two seats live, receipts not yet on disk] - a zeo-stream seat was spawned per stream carrying the ruling's substance section by section, instructed to read it to EOF, to VERIFY it actually answers the s7 that was asked, and to say so in the filing if it does not. A stream that ratifies a ruling it was not actually given is worse than one that waits, so each spawn carries an explicit licence to reject"
    state: PROGRESS
    commit: self
    check: "git -C /Users/rodbot/code/sovereignagents/ducktyper worktree list -> ducktyper-props [feat/props] and ducktyper-animated-variants [feat/animated-variants] both provisioned at 5bab88c4, i.e. the seats booted and provisioned rather than working in the wrong tree. TERMINAL CHECK, not yet green: sow-lint --locate props and --locate animated-variants each report n:2 citing RULING-101 / RULING-102"
  - claim: "RULING-110 IS FILED - THE EDITORIAL-RECON RE-PRICING IS WITHDRAWN AS POSED BECAUSE ITS DATA MEASURED THE RULE AND NOT THE CORPUS [SHIPPED] - EP-01 cold-linted clean, 27 moments, zero findings, exit 0. But the density rule INSPECTED 1 OF 27 and checkBullets, its primary check, inspected ZERO. Tightening matrixRows from 8 toward 3 would fit a threshold to n=1. RULED: no re-price; the gate-CLI hold is RE-HELD on a new named condition (a corpus-wide palette census over the 60 cached episodes, which rev-q measured as free to compile) rather than left standing on a trigger that already fired. RULING-217 filed the identical reading error in another lane on the same day - an instrument's silence read as the ground's testimony - and the two-lane recurrence is the half of the ruling worth folding"
    state: SHIPPED
    commit: self
    check: "sow-lint projects/ducktyper/ruling/RULING-110-the-rule-inspected-four-percent.md -> 1 passed, 0 failed, 0 cannot-grade. Underlying data read at bytes from EDITORIAL-RECON-SOW-01-findings-rev-w.md ledger 2 and its table at lines 98-102: moments total 27, moments the rule can inspect 1, bullet-reveal moments 0, palette kinds 2 of 18, budgets bullets 7 / matrixRows 8 / matrixCols 6 / matrixCells 40 / glossaryEntries 6 / citationLines 8 - all machine-produced by the harness before the verdict, none estimated"
  - claim: "ALL THREE OF rev-x's OWED-UPWARD ITEMS DISCHARGED, AND ITEM 1 IS DISCHARGED BY FALSIFYING THE STREAM'S OWN FLAG [FINDING] - the stream claimed its branch was no longer zero-unique and that RULING-058 A2's disposal was stale. Measured: 43/0. ZERO commits exist on feat/editorial-design-density-matrix that are not on main, and the stream's own last_head_work_repo 49cb56e7 is an ancestor of origin/main. The artifacts it thought made it unique LANDED. It read its local state and inferred a trunk relationship instead of measuring one - the SHARED-MAIN rule, find your commit by content never by position. A2 was right the whole time and the branch is prunable. Item 2 (the RULING-010 A3 ghost) was tombstoned 2026-08-03, four days before the flag was read. Item 3 (ep01's BLOCKED-while-shipped tail) healed: ep01 is at n:5 CLOSEOUT"
    state: FINDING
    commit: self
    check: "git -C <ducktyper> fetch origin; git rev-list --left-right --count origin/main...origin/feat/editorial-design-density-matrix -> '43 0'; git log --oneline origin/main..origin/feat/editorial-design-density-matrix -> EMPTY; git merge-base --is-ancestor 49cb56e7 origin/main -> rc 0. Item 2: RULING-010-editorial-recon-charter.md read to EOF -> 24 lines, status VOIDED, superseded_by 010, a TOMBSTONE not a ghost. Item 3: sow-lint --locate ep01 -> n:5 status:CLOSEOUT"
  - claim: "THE BOARD MISREPORTS THIS LANE'S BUSIEST CHAIN BY THIRTEEN REVISIONS, AND THE DEFECT IS UNDER INDEPENDENT MEASUREMENT [FINDING - reported, NOT fixed; the tool is ds-6's] - sow-lint --locate editorial-recon reports latest = rev-k, n:1, status RULING-REQUESTED, dated 2026-07-11. Disk holds rev-b through rev-x in an unbroken supersedes chain, and rev-x is status HELD / lifecycle CLOSEOUT-RECORD dated 2026-07-23. So the board reports a resting stream as owing Master a ruling for four weeks. A second defect on the same stream in the same output: --locate prints diary (absent) while projects/ducktyper/learnings/editorial-recon/2026-07-23-editorial-recon.md EXISTS. Two false readings, both understating the stream. My hypothesis is a max-n tie-break that resolves on first-seen rather than on rev: - revs b through j carry NO n: field, rev-k is the first in filename order carrying n:1, and l through x all carry n:1 too - but that is a claim about BEHAVIOUR and a reading of the source would only be TEXTUAL, so a seat is measuring it with a constructed fixture and reporting blast radius across the corpus"
    state: FINDING
    commit: self
    check: "sow-lint --locate editorial-recon -> 'latest EDITORIAL-RECON-SOW-01-findings-rev-k.md / n:1 rev:k status:RULING-REQUESTED'. Field sweep over all 25 files in the chain dir printing n/rev/supersedes/updated/status -> rev-x n:1 rev:x sup:w upd:2026-07-23 HELD, chain unbroken b->x. /bin/ls projects/ducktyper/learnings/editorial-recon/ -> 2026-07-23-editorial-recon.md exists. NOT YET GREEN and deliberately open: the mechanism and the corpus-wide count are the spawned doctrine-recon seat's deliverable, not mine to assert"
  - claim: "d1 AND d2 ARE SIXTEEN FILES OF REAL WORK THAT NO TOOL SEES, AND THE DISPOSITION IS COMMISSIONED UNDER A HARD NO-RENAME NO-LIFT CONSTRAINT [PROGRESS] - both chains are pre-schema, authored 2026-07-09 under CLAUDE.md Rev 6, carrying no sow: field. Both Rev-8 heads carry performed recon with commit hashes and gate results, which under RULING-209 (body governs) makes them work records whatever else they are. The seat is bound two ways it must not cross: RULING-212 forbids lifting schema_rev, because that field records the doctrine Rev a file was AUTHORED against and lifting it falsifies the record; RULING-016 s5 forbids the rename, and DS-6 measured 11 of 19 ghosts caused by exactly that. So the disposition must work additively or not at all"
    state: PROGRESS
    commit: self
    check: "sow-lint --triage . DARK section -> 'pre-schema ducktyper/d1 (8 files)' and 'pre-schema ducktyper/d2 (8 files)'. Heads read at bytes: D1-authoring-tooling-Rev8.md line 3 Status DONE with merge a7f1cb4d; SOW-phase-d2b-watcher-Rev-8.md line 3 Status ACTIVE, dated 2026-07-09, holding a merge behind d1 for ~30 days. TERMINAL CHECK, not yet green: sow-lint --locate d1 and --locate d2 each resolve a sow: field and a resting status"
  - claim: "RULING-216's CONFORMANCE LINE NAMES AN INSTRUMENT THAT IS NOT IN THE INSTALLED BINARY, WHICH IS THE FAILURE 216 ITSELF DIAGNOSED, ONE TURN LATER [FINDING - relayed upward, not mine to fix] - 216's conformance reads 'minted by zeo --mint and carries minted_as:' and its s4 names sow-lint --ruling-index. Neither flag exists in sow-lint 0.33.0. Both return 'path does not exist'. 216's own thesis is that this org's failure mode is no longer building the wrong thing but building the right thing and never connecting it - and its conformance predicate is currently unsatisfiable by any seat, which is the RULING-201 s0 shape: a conformance line whose author never asked what would produce it. I minted 110 by hand and checked the corpus for collision myself"
    state: FINDING
    commit: self
    check: "zeo --mint -> 'sow-lint: path does not exist: --mint'. zeo --ruling-index -> 'sow-lint: path does not exist: --ruling-index'. zeo --help read in full -> neither flag listed. Collision check run by hand instead: find . -name 'RULING-*.md' -not -path './_legacy/*' | sed -n 's|.*/RULING-\\([0-9]\\{3\\}\\)-.*|\\1|p' | sort -n | uniq -c -> 109 occupied by projects/quackverse/ruling/RULING-109-the-charter-had-a-dod-in-its-body.md, 110 FREE corpus-wide. Took 110 rather than reusing 109 under per-scope reuse, because a peer Master is live this minute and RULING-214 was double-minted today"
  - claim: "THE AIRGAP INTAKE'S MEASUREMENT IS TRUE OF THE ORG BAND AND FALSE OF THE CORPUS, AND THE REAL DEFECT IS A VALUE GRAMMAR NOT A MISSING FIELD [FINDING - my view as the most affected lane, an org-scope ruling REQUESTED not taken] - the intake measures 41 of 43 scope: org in ruling/ and concludes the field stopped carrying information. Corpus-wide the split is 67 org against 70 non-org across 137 rulings; project:ducktyper alone is 33, and my two newest rulings both declare it. The org band is 41/43 org because that is what the org band IS - measuring it proves placement, not field decay. What DOES break a read-time filter is the value grammar: quoted and unquoted spellings of the same scope coexist, trailing comments ride the value, and at least one file carries the unfilled template placeholder verbatim"
    state: FINDING
    commit: self
    check: "find . -name 'RULING-*.md' -not -path './_legacy/*' -exec grep -h '^scope:' {} \\; | normalise to prefix -> 67 org, 39 project:*, 20 stream:*, 11 program:*. Exact-value histogram over the same set -> '\"stream:arch-sep\"' 2 AND 'stream:arch-sep' 2 as SEPARATE rows; likewise \"sfx-vault\", \"voice-cast\", \"guide-sweep\" quoted against unquoted siblings. Placeholder: grep '^scope:' projects/ducktyper/ruling/*.md -> one hit reading 'scope: stream:<id> | program:<name> | org   # what it governs'"
---

# MASTER-SOW-07 — the lane reopens, and the first thing it finds is that the board lied to it

> **Execution model: AGENT** (`RULING-206`). I run my own commands; s8's three checkpoints are
> self-invoked. Nothing in this session reached the operator except the two things at the end that
> genuinely need him.

## 0 — WHAT I WAS TOLD, AND WHAT DISK SAID

The spawn brief was specific and it was mostly wrong, in the most useful way a brief can be wrong.

> *THREE STREAMS SIT AT RULING-REQUESTED, two of them since 24 July … nobody has answered these in
> two to four weeks.*

**Two of the three were answered on 2026-08-03 and never told.** `RULING-101` and `RULING-102` are
on disk, `status: ACTIVE`, each naming its asking SOW. Both streams still read `RULING-REQUESTED`
because **a ruling is closed by a citing successor, and no successor exists.** The triage was
already saying this — it listed `props` and `animated-variants` under `NEEDS MASTER` *and* under
`NEEDS A SUCCESSOR` in the same output. Two sections, one fact, and my predecessor read them as two
problems.

**The third was fifteen days newer than the board claims.** More on that in §2, because it is not
a stream problem.

So the lane's debt was never "write three rulings." It was **deliver two, and go read the one
chain the tool cannot see.** I have done both.

## 1 — THE DELIVERY, AND WHY EACH SEAT CARRIES A LICENCE TO REJECT

Two `zeo-stream` seats are live, one per ruling, each carrying its ruling's substance section by
section rather than a pointer — a pointer is how a ruling ends up in a drawer twice.

Each spawn carries an instruction I want on the record: **verify the ruling actually answers the
`s7` you asked, and if it does not, say so in your filing.** A stream that ratifies a ruling it was
not given is worse than one that waits, because the waiting stream is at least visibly stuck. Both
seats provisioned worktrees at `5bab88c4` before doing anything, which I checked rather than
assumed.

A third seat has `d1`/`d2`, a fourth has the board defect. Four seats, no stream work done by this
desk.

## 2 — THE BOARD MISREPORTS MY BUSIEST CHAIN BY THIRTEEN REVISIONS

`sow-lint --locate editorial-recon` says the tail is **rev-k**, `2026-07-11`, `RULING-REQUESTED`.

The tail is **rev-x**, `2026-07-23`, `HELD`, `lifecycle: CLOSEOUT-RECORD`, at the end of an
unbroken `supersedes:` chain I walked file by file. **Thirteen revisions are invisible.** In the
same eight lines of output the tool also reports `diary (absent)` for a stream whose diary I can
`ls`.

Both errors point the same direction: **they understate the stream.** A stream that closed itself
out correctly, filed its instrument at the instrument home, banked two lessons, and wrote *"the
stream owes nothing to Master, the operator, or a gate"* has been sitting on the operator's
worklist for four weeks as a stream that owes Master a ruling.

**I have a hypothesis and I am not reporting it as a finding**, because it is a claim about
behaviour and the only evidence I hold is structural. Revs b through j carry no `n:` field; rev-k is
the first in filename order carrying `n: 1`; revs l through x all carry `n: 1` as well. A max-`n`
selection with a first-seen tie-break lands exactly on rev-k. **A diff would prove the text; only a
fixture proves the behaviour** — so the seat measuring it is told to try to falsify me, and to
report how many streams corpus-wide the board misreports, which is the number that decides whether
this is a bug or the reason this lane went unattended.

**I did not touch the tool.** It is `governance-layer/ds-6`'s, and a wart outside my circle of
control is recorded, never fixed in my lane.

## 3 — RULING-110, AND A RECURRENCE ACROSS TWO LANES IN ONE DAY

Full reasoning is in the ruling. The part that belongs in a Master's record is the resonance.

`RULING-217`, filed in `governance-layer` **today**, withdrew an abstention floor because four
probes had measured *a capability the instrument does not have* and read it as a property of the
corpus. Hours later, in a different lane, against a different instrument, I found a density lint
whose clean pass was on its way to being read as a fact about EP-01's density — when it **inspected
1 of 27 moments and its primary check inspected 0.**

The mechanisms differ and the difference matters: 217's classifier *could not emit* the output;
mine emits fine and simply is not aimed at anything that exists. **What is identical is the reading
error — an instrument's silence taken as the ground's testimony.** Two seats, one day, no contact.
That is the recurrence bar, and the general form is one sentence:

> **A pass rate is meaningless without a denominator, and the denominator is never the corpus — it
> is the corpus the instrument can see.**

I have not folded that anywhere. It is a doctrine-candidate and the fold is not mine to take
unilaterally.

## 4 — MY VIEW ON THE AIRGAP, AS THE MOST AFFECTED LANE

Asked for, so here it is plainly, and it partly disagrees with the intake.

**The intake's number is right and its inference does not follow.** 41 of 43 in `ruling/` declare
`scope: org` — true. But `ruling/` **is the org band**; a file placed there declaring org scope is
the directory working, not the field failing. Corpus-wide the split is **67 org against 70
non-org** across 137 rulings. `project:ducktyper` alone is 33. **`RULING-101` and `RULING-102`,
filed four days ago, both declare `scope: "project:ducktyper"`.** The mechanism the intake is
looking for already exists and my lane is already using it.

**So I do not need a new field. I need three things:**

**(a) Normalisation at read time, because the value grammar is what is actually broken.**
`"stream:arch-sep"` and `stream:arch-sep` are both on disk and sort as different values. Same for
`sfx-vault`, `voice-cast`, `guide-sweep`. Trailing `# comments` ride the value. One file carries the
template placeholder `scope: stream:<id> | program:<name> | org` unfilled. **A filter that string-
matches without stripping quotes and comments will silently split one scope in two — and a filter
that hides half of what binds a seat is far worse than no filter, because the seat reads the short
list as complete.**

**(b) FAIL-OPEN on parse failure, and this is the condition I would veto its absence.** If a
ruling's scope cannot be parsed, **show it.** An airgap that hides on ambiguity is how a seat stops
seeing what binds it, and the whole intake exists because a seat should see exactly what binds it.
Over-showing costs tokens. Under-showing costs a violated ruling nobody knew about.

**(c) NOT `binds:`.** The intake guesses `binds:` and I think that is wrong. `RULING-208` already
ruled `binds:` names **stream ids** while projects go to `scope`. Overloading it for project
airgapping gives one field two meanings — which is precisely the disease `RULING-101` §3 ruled
against for props *four days ago*, and which `RULING-086` cost a type-level roster fix to repair.
**One meaning per field is cheap to hold and expensive to restore.** Use `scope`, normalised.

**This needs an org-scope ruling and I am not taking a number for it.** It binds every project's
read path and it would arm the `RULING-021` cosign gate. I am one lane's Master with a live peer;
per my standing instruction I say so rather than mint. **What I am asking for is a ruling on (a),
(b) and (c) — with (b) as the non-negotiable.**

## 5 — WHAT I DID NOT DO, NAMED SO IT IS NOT MISTAKEN FOR DONE

- **The 328-of-634 no-frontmatter measurement is untouched.** `RULING-212` killed the schema-bump
  half of that program and I have not re-scoped the rest. I am not opening a 328-file migration in
  the same session I reopened the lane; it wants its own charter and a denominator someone
  re-measured.
- **`acting`, `audience-eval`, `dep-lint` stay HELD.** They await a spawn word and I am not giving
  four seats a fifth, sixth and seventh sibling before the first four report.
- **`char-assets` at n:2 DESIGN is untouched** and correctly so — it is yesterday's proof this
  workflow works, and it is working.
- **No trunk operation.** Nothing merged, nothing pushed beyond my own filings.

## 6 — RESUME POINTER

**State: PROGRESS. `restaufwand: 5`** — four seats to receive, plus the airgap ruling I asked for
and did not take.

Remaining, and the trend is what matters next rev:
1. `props` receipt — RULING-101 delivery lands or is rejected
2. `animated-variants` receipt — RULING-102 delivery lands or is rejected
3. `d1`/`d2` disposition proposal, additive only
4. board tail-selection blast radius, with the corpus-wide count of false `NEEDS MASTER` rows
5. the org-scope airgap ruling — **requested, not taken**

**Owed upward, none of it mine to move:**
- `RULING-216`'s conformance names `zeo --mint` and `sow-lint --ruling-index`; **neither exists in
  `sow-lint 0.33.0`.** Its own thesis is building the right thing and never connecting it. Relayed
  to `governance-layer`.
- The `ruling-authoring-SKILL.md` still teaches `requested_by` as an exact path. **`RULING-214` §3
  superseded that today**, forward-only, to `<stream>#<n>`. The skill's `folds_into` has not landed,
  and the linter still WARNs the new correct form. I filed `RULING-110` in the **new** form and took
  the WARN, because 214 is ACTIVE and binds forward. Someone should land the fold before the WARN
  teaches a seat to write the retired form.

**If you are the next Claude:** verify `last_head_sow_repo` and `last_head_work_repo` by content
before trusting a word above. And **do not trust `--locate` on any rev-lettered chain** until item
4 reports — read the chain dir yourself.
