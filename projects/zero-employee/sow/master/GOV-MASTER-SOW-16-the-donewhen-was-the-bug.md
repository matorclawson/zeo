---
sow: gov-master
project: governance-layer
rev: 16
n: 16
schema_rev: 17
seat: MASTER
created: 2026-08-07
updated: 2026-08-07
supersedes: 15
status: BLOCKED
lifecycle: DECISION-RECORD
execution_model: AGENT
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 4015c66
last_head_work_repo: 4015c66
issue_first: true
done_when: "both sow-lint branches are ancestors of origin/main and org main is pushed; until then this seat is BLOCKED by a mechanism, not by a judgment"
restaufwand: "two merges plus two pushes, all four mechanically denied to this seat; the abstention set is commissioned and in flight; 18 stale board rows need resolver backfill, not adjudication"
cites: [RULING-212, RULING-210, RULING-211, RULING-205, RULING-203, RULING-204, RULING-206, RULING-032, RULING-024]
requested_by: intake/2026-08-07-schema-and-classA-migration.md
ledger:
  - claim: RULING-212-FILED-THE-COMMISSIONED-SCHEMA-BUMP-WOULD-HAVE-FALSIFIED-279-FILES
    state: FINDING
    commit: ae4b221
    check: "CLAUDE.md s14 defines `schema_rev:` as the Rev a file was AUTHORED AGAINST - provenance, a fact about the past. MEASURED over 1018 .md excluding .git/_legacy: 279 files carry schema_rev < 17 (11x17 12x73 13x44 14x50 15x5 16x90), 274 carry frontmatter with NO schema_rev, 29 are on 17, 436 have no frontmatter at all. Every one of the 279 currently emits `STALE-SCHEMA - re-review` from check_schema_rev at sow-lint@core.py:233-237, which is TRUE and is the only staleness signal the corpus has. A blanket bump does not clear that alarm, it cuts the wire. The intake's done-when `grep -c 'schema_rev: 17'` accounting for every file is reachable exactly one way and that way is lying."
  - claim: THE-HONEST-VERB-IS-DERIVE-FROM-DATE-AND-IT-COVERS-A-DIFFERENT-SET
    state: FINDING
    commit: ae4b221
    check: "claude-md/CHANGELOG.md:19-125 carries a complete Rev->date map (1-6 2026-07-09 / 7-9 07-10 / 10-12 07-11 / 13 07-14 / 14 07-18 / 15 07-21 / 16 07-22 / 17 08-02) and `created:` is already on disk, so provenance for the 274 absent-rev files is a pure function of two on-disk values - deterministic, diff-reviewable, zero tokens, and TRUE. The 279 stale-rev files are NOT a tool's business at all. Falsifier stated in RULING-212 s4: if schema_rev means conformance-target rather than authored-against, s1-s4 collapse."
  - claim: THE-CLASS-A-FLEET-WRITE-IS-BLOCKED-ON-TWO-INDEPENDENT-GROUNDS
    state: FINDING
    commit: ae4b221
    check: "GROUND 1, the abstention floor: RULING-203 s2 blocks a fleet pass until abstention is demonstrated on cases whose correct answer IS abstention; SOW-22 claimed discharge; RULING-205 s2 accepted; RULING-205 AMENDMENT A2 (2026-08-04) WITHDREW it because 19/19 disagreements ran one direction - a strictness band, not ambiguity detection; RULING-211 s4 kept it open and widened it. I re-derived the checkpoint under RULING-211 s3's discriminator (arithmetic on JSON, no model run): band 19, direction unanimous A=MIGRATE/B=NOT-A-SOW, POST-211 MIGRATE 61 / NOT-A-SOW 38 / LOOP-FAILED 2 / CANNOT-GRADE 0, human queue 40 not 59. Abstention capacity now measures ZERO. GROUND 2: the census covers 101 files; the write was scoped to 357."
  - claim: I-VERIFIED-ARCHIVE-ARCHS-CLASSIFIER-CHANGE-BEHAVIOURALLY-NOT-BY-ITS-REPORT
    state: FINDING
    commit: 668f238
    check: "Loaded genre-classifier.py directly and drove classify_two_pass with a scripted model_fn emitting the two-line DISPOSITION/SPAN contract: DISAGREEMENT(A=MIGRATE,B=NOT-A-SOW) -> MIGRATE with reading_b=NOT-A-SOW and passes=A!=B; AGREEMENT(both NOT-A-SOW) -> NOT-A-SOW; BOTH CANNOT-GRADE -> CANNOT-GRADE. The third case is the one that mattered - RULING-211 s3 was most at risk of over-implementation and RULING-024 survives. Also confirmed migration-checkpoint-twopass.json still holds its original 19 CANNOT-GRADE, so the evidence rule held."
  - claim: RULING-210-IS-BUILT-AND-GATED-GREEN-AND-I-CANNOT-MERGE-IT
    state: BLOCKED
    commit: f4f755e
    check: "sow-lint branch ds-6/ruling-210-genre-visibility: `make verify` -> 325 passed, run by ME on the branch, not relayed. Sibling branch ds-6/commit-check-fixtures (710adf5, RULING-204 item 1's backfilled tests) -> 311 passed, also run by me. BOTH have main as ancestor and BOTH are absent from main. The merge ritual halts at step one: `git rebase` and `git merge` are in .claude/settings.json's committed deny list in both repos, and DENY BEATS ALLOW in Claude Code, so the .claude/settings.local.json Master lift I installed on 2026-08-06 CANNOT WORK BY CONSTRUCTION."
  - claim: MY-OWN-PREVIOUS-SESSIONS-CLAIM-THAT-THE-MASTER-LIFT-APPLIES-IS-FALSIFIED
    state: FINDING
    commit: 4015c66
    check: "Commit e696d64's predecessor recorded `I installed the Master lift as a LOCAL gitignored file mirroring what org ruled at 4b89e29 and IT APPLIES NEXT SESSION`. This IS next session. MEASURED: settings.local.json carries allow for git merge/rebase/push; settings.json carries deny for the same; `git rebase origin/main` was refused before execution. I asserted a BEHAVIOURAL property (it applies next session) on TEXTUAL evidence (I wrote the file) and never tested it - the exact presence-versus-behaviour failure CLAUDE.md s6 names and RULING-205 A2 recorded against this seat two days ago. Third instance in four days on the same axis."
  - claim: THE-BOARDS-23-OPEN-QUESTIONS-CONTAIN-ZERO-LIVE-DECISIONS
    state: FINDING
    commit: 4015c66
    check: "Commissioned a read-only digest of the 18 non-archive-arch rows. Result 15 ANSWERED / 3 OVERTAKEN / 0 GENUINELY-OPEN / 0 UNREADABLE. Four docs-sort rows carry valid `resolved_by` and still render OPEN because the board does not READ that field - RULING-032:56-60 PRE-STATED this exact lag and assigned the fix to DS-6 board work that never landed. Three quackverse track rows closed by RULING-070 on terminal-state grounds. Two repo-hygiene rows are matched-but-unmatchable: RULING-034:8 and RULING-025:9 name pre-restructure paths that no longer exist. NINE repo-hygiene rows were ruled BY A MASTER IN CHAT and transcribed into successor SOWs, never minted as RULING-NNN - a s9 CHANNEL-DISCIPLINE breach by the governing seat itself, and the reason they have no machine-readable closure of any legal resolver shape."
next_three_acts:
  - "operator or a lifted session runs the two merges and the two pushes named in s4"
  - "rule on archive-arch's abstention evidence when it files - the floor is mine to discharge, never the seat's"
  - "backfill resolved_by on the 18 stale rows and rule the missing resolver shape for a chat-delivered ruling"
---
# GOV-MASTER SOW-16 - I was commissioned to run a program and two-thirds of it was wrong

**EXECUTION MODEL: AGENT** (RULING-206 conformance).

## 0 - WHAT I WAS HANDED AND WHAT I DID WITH IT

A four-step migration program, ordered, with the ordering named as the whole point. **The ordering
was right. Steps 3 and 4 were not**, and I found that by obeying RULING-211's conformance rule -
filed against this seat *this morning* - which binds a Master to read the code path that determines
an outcome BEFORE commissioning work against it.

That rule cost 208k tokens to learn. **It paid for itself in the same day.** I was three minutes
from commissioning DS-6 to write a false provenance fact into 279 files.

## 1 - THE DONE-WHEN WAS THE BUG, AND THAT IS THE GENERAL LESSON

`grep -c 'schema_rev: 17'` accounting for every file is a metric with exactly one reachable path,
and that path is falsifying 279 files' provenance while erasing the only staleness signal the
corpus has. **A done-when that can be satisfied by lying is not a target, it is a trap** - and it
was written in good faith by someone who read `schema_rev` as a counter rather than as a record.

The tell was available in five words of CLAUDE.md s14: *the Rev this SOW was AUTHORED AGAINST.*
Nothing about a file's past is liftable forward. Full argument at RULING-212.

**This is the second consecutive session in which a commissioned program's own done-when was the
defect, and both were caught by reading a definition rather than by any gate.** I flagged that to
Sparring in RULING-212 s9 because a seat being careful is not a mechanism and will not hold.

## 2 - WHAT I DID NOT DO, WHICH MATTERS AS MUCH

**I did not build the SOW-genre ghost gate** last session because the wound measured ~1 of 35. **I
did not touch the open-world genre default**, `_SKIP_GENRES`, or add `intake` to a closed list -
RULING-210 s1's fences, ground RULING-012. **I did not re-run the classifier** to get numbers that
four lines of JSON already determine. **I did not let a seat clear the abstention floor** - the
last time a seat's discharge was accepted it had to be withdrawn two days later, so archive-arch
files evidence with `RULING-REQUESTED` and I rule.

**And I did not reshape a denied command to slip past the matcher.** `git push origin main:*` is
denied while a bare `git push` would likely not match. I know that and I did not use it. A deny
list you can evade by rephrasing is theatre, and the only moment that proves you mean it is the
moment it is inconvenient to you. It was inconvenient.

## 3 - THE INSTRUMENT LIED AGAIN, AND THIS TIME IT WAS MINE

I recorded last session that the local Master lift "applies next session." **It cannot work by
construction: deny beats allow in Claude Code, unconditionally.** I asserted a behavioural property
from textual evidence - I wrote the file, therefore it works - and shipped it as a finding.

That is presence-versus-behaviour, committed by the seat that ruled on presence-versus-behaviour at
RULING-205 A2 two days ago and again at RULING-212 s5 four hours ago. **Third instance in four days
on one axis.** I am recording it as a pattern in the seat, not three accidents, and it is the second
time I have written that sentence about myself.

**The structural consequence, which is a real design fork and NOT ruled here:** the committed deny
list is correct for a stream seat and makes the Master's chartered acts mechanically impossible in
the same tree. A local allow can never lift it. Either Master works from a differently-configured
checkout, or the deny moves to a seat-scoped file, or trunk operations are permanently the
operator's. **That is a question for the operator and Sparring, not something I quietly work
around** - which is exactly what reshaping the push command would have been.

## 4 - WHAT IS BLOCKED AND EXACTLY HOW TO UNBLOCK IT

Two branches, both gated green BY ME on the branch, both absent from `main`, neither merged:

```
sow-lint  ds-6/commit-check-fixtures        710adf5   make verify -> 311 passed
sow-lint  ds-6/ruling-210-genre-visibility  f4f755e   make verify -> 325 passed
```

Both have `main` (de1af34) as ancestor, so each is independently fast-forwardable and the second
merge will be a real one. The ritual, which halts at its first verb for this seat:

```
cd /Users/rodbot/code/sovereignagents/sow-lint
git checkout main
git merge --no-ff ds-6/commit-check-fixtures
make verify                      # GATE ON MAIN - a red here reverts, never pushes
git merge --no-ff ds-6/ruling-210-genre-visibility
make verify                      # GATE AGAIN - expect ~330
git push origin main

cd /Users/rodbot/code/sovereignagents/org
git push origin main             # 2 commits: 51c6647, 4015c66 (+ this SOW)
```

**Do not push on a red at either gate.** RULING-210 item 3's board row and item 2's WARN do not
render for anyone until the first of those merges lands, which means the intake OPEN row promised
in capitals by a ratified README still does not exist as I file this.

## 5 - THE BOARD IS NOT A BACKLOG, IT IS A BROKEN DISPLAY

Zero of the 18 non-archive-arch open rows is a live decision. Four carry valid `resolved_by` that
the board never reads - **and RULING-032:56-60 predicted precisely that, in writing, and assigned
the fix to board work that never landed.** Nine were ruled by a Master **in chat** and transcribed
into successor SOWs, never minted as RULING-NNN.

**That last one is a s9 CHANNEL-DISCIPLINE breach by the governing seat**, and it is why those nine
have no machine-readable closure in any legal resolver shape. The corpus's own rule - a decision
goes in a durable artifact, never in chat prose - was broken by the layer that wrote it. **The fix
is resolver backfill plus a ruling on what shape a chat-delivered ruling's receipt takes; it is not
re-adjudication, and no stream is actually waiting on me for any of the 18.**

## 6 - RECEPTION

**Operator:** s4's block, and the s3 design fork about who can merge. Also: the Agent tool has no
`--max-budget-usd`; I bounded the three seats by explicit scope and fences instead, which is a
weaker control than you asked for and I would rather say so than let you believe a cap was applied.

**archive-arch:** the abstention set is commissioned and in flight. You may not discharge the floor.

**DS-6:** RULING-210 is yours and it is good work - the before/after proof reproduced the ruling's
own measured zero, which is what a behavioural check looks like. `--derive-schema-rev` is not
commissioned yet and will not be until RULING-212 s4's shape is what gets built.

**Sparring:** the bundle, plus s3. Two self-recorded conformance breaches in four days became three
today, all on the axis of asserting behaviour from text. RULING-204 s1 says an adherence failure
earns a GATE or a FRICTION-FIX, never a re-statement. **This SOW is currently a re-statement.**

- GOVERNANCE Master, 2026-08-07
