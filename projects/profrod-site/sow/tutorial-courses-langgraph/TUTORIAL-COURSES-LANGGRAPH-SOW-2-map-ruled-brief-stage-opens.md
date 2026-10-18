---
sow: tutorial-courses-langgraph
project: profrod-site
rev: b
n: 2
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: a
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01.local
last_head_sow_repo: 11fae09daa701b9eef7b1c4b3115628fbf9bfe76
last_head_work_repo: 715de3c6aa6e7cc6dcfb19c5c20fce80deb87c24
issue_first: true
resolved_by: "ruling: RULING-066"
done_when: "briefs for lessons 1 and 5 are written and pass brief-lint (or a stated equivalent check where the tool is unavailable), and the lesson-6/7 split question and the lesson-2/3/4 receipt search each resolve to a stated disposition before those lessons are authored"
restaufwand: 8
ledger:
  - claim: ruling-066-read-in-full-and-verified-on-disk-before-citation
    state: FINDING
    commit: "n/a — read-only verification, no work_repo touch"
    check: "ls -la projects/profrod-site/ruling/RULING-066-langgraph-course-map-approved.md confirmed present this session; read in full. Both forks named in SOW-1 are ruled: (1) the 8-lesson regroup and langgraph-agent-orchestration slug APPROVED as proposed, lessons 6/7's possible split explicitly left to brief/draft-stage discretion rather than pre-decided; (2) lessons 2/3/4's ungrounded-receipt handling CONFIRMED as SOW-1 proposed it (proceed on 1/5, keep searching, cut/re-scope if nothing resolves) — not a new instruction, a confirmation. The two process findings (the RULING-206 self-correction, the local sow-lint shim) are also read as ACCEPTED, no further action owed on either."
    gate: "direct read of RULING-066 in full, this session, cross-checked against SOW-1's own two named forks line by line"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# TUTORIAL-COURSES-LANGGRAPH SOW-2 — the map is ruled, brief stage opens on lessons 1 and 5

**Created:** 2026-08-20 · **Status:** `PROGRESS` · **Supersedes:** SOW-1 (`a`).

`RULING-066` answers SOW-1 in full. Both forks are closed: the 8-lesson regroup and
`langgraph-agent-orchestration` slug are approved as proposed, with lessons 6/7's possible 2-way
split left to this stream's own brief/draft-stage discretion rather than pre-decided from the map
alone; lessons 2/3/4's ungrounded-receipt handling is confirmed correct as SOW-1 proposed it,
not amended. This rev is the receipt and the transition into brief-stage work, mirroring
`COURSE-MIGRATION-SOW-2`'s own `RULING-047` receipt pattern exactly, per the Master's direct
instruction this session to file it in that shape.

## WHAT HAPPENS NEXT

Per `RULING-065` s4's inherited pipeline (brief → content-author draft → editor FORCE pass →
content-lint-loop to >= 89 → operator eyes), starting with the two lessons SOW-1's own receipt
search already grounded:

1. **Lesson 1 (quickstart rebuild)** — brief against the confirmed API break
   (`langgraph.prebuilt.create_react_agent` deprecated in favor of `langchain.agents.
   create_agent`), receipt path named as UNGROUNDED for a Rod-specific incident in SOW-1 s5 —
   proceeds on the API-migration fact itself as the misconception-first hook, stated honestly in
   its own brief rather than padded with an invented receipt.
2. **Lesson 5 (tools: the basic loop)** — brief against unit-21's five source files, receipt path
   GROUNDED via citation to `tools-memory-and-multi-agent-systems` lesson 09's Edinburgh API lab,
   the six-discipline checklist, and the M x N MCP math — paraphrased and credited per the
   directive s2, not copied.

**Lessons 6 and 7's split question** is deferred to when their own briefs are drafted, per
`RULING-066`'s own instruction to decide it from inside the material rather than from the map.
Whichever way it lands, the brief or the SOW rev that decides it states the reason.

**Lessons 2/3/4** continue their receipt search at brief stage (per `RULING-065` s5's refusal
rule) rather than blocking on this rev — a lesson that resolves to no receipt is cut or
re-scoped there, not authored generic.

**Lesson 8 (human-in-the-loop / production deployment, new material)** waits behind lessons 1
and 5 in sequence; no source file to brief against, so its brief is written from the confirmed
gap named in SOW-1 s4 directly.

## RESUME POINTER

Next act: write lesson 1's and lesson 5's briefs (source, target, door, thesis, misconception,
receipts, keyword, lineage, blocks, not-this per the directive s3), run `brief-lint` if reachable
or state its absence honestly, then spawn/act as `content-author` against each brief per the
inherited charter's pipeline. No lesson is drafted before its brief exists.

## CHANNEL AUDIT

The ruling, its receipt, and the transition into brief stage are filed here in full, in the same
session the ruling landed, per this program's own repeatedly-stated preference for the ruling and
its receipt to land in the same batch rather than drift apart.

— `tutorial-courses-langgraph` stream, 2026-08-20.
