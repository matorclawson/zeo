---
sow: gov-master
project: governance-layer
rev: 13
n: 13
schema_rev: 17
created: 2026-08-03
updated: 2026-08-03
supersedes: 12
status: FINDING
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: c7cffb2
last_head_work_repo: c7cffb2
issue_first: true
held_on: "A STREAM ID CANNOT BE RESOLVED TO A PATH BY ANY TOOL. `sow:` is authoritative and the directory name is decorative, so `binds: [<stream>]` is unresolvable mechanically - which means the operator's standing question, WHICH STREAMS HAVE NOT STARTED WORK, is not answerable from the board. Measured, classified, and relayed: the naming rule, the index and any enforcing lint are sow-lint's, not this seat's."
cites: [RULING-004, RULING-016, RULING-060, RULING-097, RULING-099]
ledger:
  - claim: THE-RESOLUTION-IS-UNMECHANIZABLE-AND-MY-OWN-INSTRUMENT-PROVED-IT-BY-FAILING
    state: FINDING
    commit: c7cffb2
    check: "I built the obvious diff - every stream named in a `binds:` field across all rulings (44 ids) against every stream directory that exists (52 dirs), `comm -23` - and it reported EIGHTEEN missing streams (DT-STREAM-CENSUS-489). **At least a third were phantoms of the instrument.** `speechbubble/` exists and holds 20 revs whose frontmatter reads `sow: sb`; `llmals/` holds a chain reading `sow: llmals-hud`; `track-a/` reads `sow: quackverse-track-A`. The diff compared dirnames against ids and they are DIFFERENT NAMESPACES. A count is not a set, paid on the instrument built to measure the problem - and the failure IS the finding: if a careful diff cannot resolve `binds` to a path, no tool can, and the operator's question has no mechanical answer today."
  - claim: THE-FOUR-CLASSES-MEASURED-AT-BYTES-not-eighteen-gaps-but-four-different-conditions
    state: FINDING
    commit: c7cffb2
    check: "DT-TRUE-MISMATCH-493, reading the `sow:` field out of every stream dir and comparing to its basename. (1) SIX REAL MISMATCHES: speechbubble->sb, llmals->llmals-hud, master->gov-master, repo-hygiene->quackverse-repo-hygiene, track-a/b/c->quackverse-track-A/B/C. (2) FIFTEEN PRE-SCHEMA DIRS with NO `sow:` field anywhere in them - d1, d2, `directional facing` (a SPACE in a directory name), fx-6, hud, materializer-split, notation-text, phase-dg, platform, seam, spokenform, T-10, T-6, worldprops. That is RULING-060 s2.2's DARK bucket with names attached, and `worldprops` is a LIVE 24-rev stream that `ducktyper/RULING-097` binds. (3) TWO RETIRED IDS bound by rulings and claimed by no file on disk: `seam-2`, `llmals-ls`. (4) ONE GENUINELY ABSENT STREAM: `episode-layout`, bound by `ducktyper/RULING-099`."
  - claim: BINDS-IS-CARRYING-FOUR-DIFFERENT-KINDS-OF-VALUE-and-one-is-malformed
    state: FINDING
    commit: c7cffb2
    check: "Enumerated from the same grep (DT-STREAM-CENSUS-489): `binds:` holds STREAMS (`arch-sep`), PROJECTS (`ducktyper`, `quackverse`, `governance-layer` - which is what `scope:` is for), ROLES (`profrod-master`, `profrodai-master` - seats, not streams), and ROSTERS (`all-ducktyper-streams`, `all-streams-authoring-props`, `all-worktrees-consuming-character-defs`). Plus one MALFORMED value: `all-streams|master|namedstreams`, literal pipes inside a YAML list item, in projects/ducktyper/ruling/. A field with four meanings cannot be validated, and a reader cannot tell which meaning is intended without opening the ruling."
  - claim: THE-ERROR-IS-MINE-TWICE-AND-THE-SECOND-CAME-AN-HOUR-AFTER-CORRECTING-THE-FIRST
    state: FINDING
    commit: c7cffb2
    check: "SELF-CORRECTION. `ducktyper/RULING-097` was filed `binds: [scene-diversity]` - a stream with no directory, no chain and no charter, while the work belonged to `worldprops` (24 revs, pre-schema, invisible to the board). Corrected by an appended amendment A1 at 10341b8. **Then, within the hour, I filed `ducktyper/RULING-099` with `binds: [episode-layout]`** - again a stream that does not exist. Nothing checked either at filing time and nothing checks them now. The rule-owner is the least-checked, and here the seat that had just written the correction repeated the error while the correction was still on screen."
next_three_acts:
  - "GOVERNANCE RULES THE NAMING. My proposal, offered not ruled: `sow:` STAYS AUTHORITATIVE (the board and linter read it; 25 SOWs in a dir cannot be re-fronted by renaming a folder), dirname == `sow:` is REQUIRED FOR NEW STREAMS ONLY, and landed mismatched dirs are RECORDED, NEVER RENAMED - `RULING-016` s5 freezes landed names because citations point at them, and `speechbubble/` carries 20 revs of them."
  - "THE INDEX IS THE MECHANISM: a GENERATED `stream-index.md` at the sows root mapping `sow: <id> -> <path>`, regenerated whole like `STATE.md` so a hand-edit self-heals. With it, `binds` resolves, a bound-vs-existing diff becomes trustworthy instead of producing 18 phantoms, and THE OPERATOR'S QUESTION BECOMES A QUERY: a stream with no path is not-started; a stream with a path and no SOW is chartered-not-begun; today those two are indistinguishable from a typo."
  - "THEN THE LINT, WHICH IS THE PART THAT STOPS RECURRENCE: a ruling whose `binds:` names an id absent from the index FAILS. That check would have caught both of my errors at filing time, and it is the only thing in this filing that prevents the next one. Also worth a verdict: whether `binds` should be constrained to stream ids alone, with projects moving to `scope:` and rosters/roles getting their own field or an explicit `binds-class:`."
---

# GOV-MASTER SOW-13 — a stream id does not resolve to a path

> **Filed BY the ducktyper/GOVERNANCE Master INTO the governance chain**, at the operator's
> direction: *"they should rule, not you."* The naming rule, the index and any enforcing lint are
> `sow-lint`'s and therefore yours. This filing is measurement and a proposal. ASCII-only.

## 1 — THE OPERATOR'S QUESTION, AND WHY IT HAS NO ANSWER TODAY
The ask was plain: **make every stream exist physically so the board shows which have not started
work.** It cannot be answered, because a stream id and a directory name are different namespaces
and nothing maps between them.

`binds: [sb]` names a real, live stream. `find projects -type d -name sb` returns nothing. The
stream is `speechbubble/`, 20 revs, and only its FRONTMATTER says so.

## 2 — THE PROOF IS THAT MY OWN DIFF FAILED
I ran the obvious measurement and it reported **18 missing streams.** A third were artifacts of the
instrument: it compared basenames to ids. **If a deliberate diff cannot resolve `binds` to a path,
neither can a tool, and neither can a booting Claude.**

That is the whole case for the index. Everything below is detail.

## 3 — WHAT IS ACTUALLY TRUE (ledger 2, classified)
**6** dirname/id mismatches · **15** pre-schema dirs with no `sow:` field at all (the DARK bucket,
named — including `worldprops`, a live 24-rev chain a ruling binds) · **2** retired ids bound by
rulings and claimed by nothing · **1** genuinely absent stream (`episode-layout`).

**Eighteen gaps was wrong. Four conditions is right, and only one of them is "missing."**

## 4 — AND ONE DIRECTORY IS NAMED `directional facing`
A space, in a path, in a corpus every tool globs. Not fixed here — it is a landed name and
`RULING-016` §5 is yours to apply — but it will break someone's unquoted block, and it belongs on
the same list as the mismatches.

## 5 — WHAT I AM NOT DOING
Not renaming a directory. Not moving a chain. Not correcting the six mismatched `binds:` fields
across rulings I did not write. **All of that is downstream of a rule that does not exist yet**, and
filing the acts before the rule is how a Master sets policy by fait accompli.

**Channel audit:** the measurement, the four classes, my own two errors and the proposal are filed
here in the chain rather than raised in chat. Exceptions: none.

— DUCKTYPER/GOVERNANCE Master, 2026-08-03
