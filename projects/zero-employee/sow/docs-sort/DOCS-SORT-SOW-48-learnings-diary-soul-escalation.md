---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 48
n: 48
schema_rev: 12
created: 2026-07-12
updated: 2026-07-12
supersedes: 47
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 9697152
last_head_work_repo: 9697152
issue_first: true
resolved_by: "superseded-by: SOW-54"   # CORRECTED 2026-08-16: prior RULING-004 is the ruling-directory schema, unrelated; both asks adjudicated at DOCS-SORT-SOW-54-learnings-diary-decision-record.md (Ask 1 APPROVED, Ask 2 HELD)
signoffs_required:
  - Master
  - Sparring
ledger:
  - claim: learnings-throwaway-gap-named
    state: FINDING
    commit: 9697152
    check: "this session alone generated ~6 texture-level craft lessons (echo-guard-didnt-halt, absolute-path project_of bug, scratchpad-verify-before-land, dogfood-catches-what-units-cant, per-SOW-TBD-count, script-not-pasted-chain) that will EVAPORATE at context-end and never reach CLAUDE.md - none individually paid-failure-loud enough to escalate, but the PATTERN is exactly the craft a fresh Claude re-derives from scratch. The gap is real and demonstrated."
---

# DOCS-SORT SOW-48 - RULING-REQUESTED: a learnings-diary, and the SOUL.md question (research-gated)

**To Master and Sparring, for ruling - operator-initiated.** The operator observed that little Claudes accumulate hard-won craft learnings that currently evaporate at context-end, and proposed capturing them as a diary/postmortem for posterity - feeding CLAUDE.md or a new document (working name SOUL.md). This SOW opens that design FULLY for Master and Sparring to shape (the operator instruction: do not over-constrain it with my lean). It has TWO separable asks: (1) approve a concrete, buildable learnings-diary NOW; (2) gate the SOUL.md / promotion-pipeline design behind a Sparring-authored deep-research pass on how other Claw systems use non-CLAUDE.md docs. Author: DOCS-SORT-4. Nothing lands here; this is a proposal for adjudication.

## §1 The gap (byte-grounded in THIS session)
The failure->rule loop (§12) only promotes lessons LOUD enough to cause a paid escalation. But a session generates many quieter, texture-level learnings that never reach that bar and vanish:
- a no-overwrite guard that ECHOED "STOP" but did not halt (&&...||echo always succeeds);
- project_of misclassifying ABSOLUTE flat-legacy paths (repo dir mistaken for project) - caught in scratchpad against REAL path shapes before landing;
- "scratchpad-verify logic against real corpus/path shapes BEFORE it touches the repo" (caught 2 bugs);
- "the whole-corpus dogfood catches what unit tests cannot" (found the n-pattern gap 57 green tests missed);
- count-check the TBD-backfill PER SOW, not with a remembered number;
- conditional edit+commit logic belongs in a downloaded SCRIPT, never a pasted &&-chain (2 silent halts).
None is CLAUDE.md-worthy alone. The PATTERN is precisely the craft a fresh little Claude re-derives painfully. Today it is thrown away. That waste is the problem.

## §2 Why this fits the taxonomy JUST ruled (a dividend, not a tangent)
The structure ruling (SOW-43, Option 1-via-3) promoted the PROJECT axis: <project>/sow/<task>/. That created ROOM under <project>/ for sibling artifact types beyond task-SOWs. A per-project <project>/learnings/ diary is the first natural inhabitant of that room - the structure work paying a dividend. (Or a repo-level learnings/ - a placement question for the ruling.)

## §3 Ask 1 (buildable NOW): a learnings-diary
A little Claude, at a checkpoint or session-close, appends a SHORT postmortem: what I learned that is not already doctrine, tagged by kind (craft / gotcha / doctrine-candidate). Append-only, dated, uniquely-named (§5). Cheap, and it starts COLLECTING immediately even before the promotion pipeline is designed. It is the missing INPUT LAYER. My lean (offered, not imposed): this diary is the natural feedstock for the DISTILLER already queued (SOW-08 HYBRID, unbuilt) - which would unify two backlog items rather than invent a new mechanism.

## §4 Ask 2 (research-gated): the SOUL.md question and the promotion pipeline
Whether a SOUL.md (or whatever we name it) is a REAL artifact DISTINCT from CLAUDE.md should NOT be answered from my priors. The operator instruction: LEARN FROM PRIOR ART first. Other Claude-operated systems - OpenClaw, NanoClaw, Hermes, other Claws - use non-CLAUDE.md markdown documents; we should understand HOW they use them and WHAT roles those docs play before inventing our own.
- This needs a DEEP-RESEARCH pass, and it is NOT DOCS-SORT to run. SPARRING authors the research prompt (strategy owns the framing of what we are trying to learn); the OPERATOR launches it with other little Claudes (a multi-agent research effort, not a single-stream web_search).
- The research question, roughly (Sparring to sharpen): how do OpenClaw / NanoClaw / Hermes / other Claws structure agent-facing docs BEYOND CLAUDE.md? What genres exist (identity/values vs operational rules vs memory/diary)? What promotes between them and how is promotion gated? What worked, what rotted? Which patterns port to our relay + SOW + §12-shrink-loop model?
- ONLY THEN do Master/Sparring design our version (SOUL.md-or-not, the distill->promote pipeline, the §12 gate that keeps un-paid lessons from flooding CLAUDE.md) informed by real precedent.

## §5 The three design forks (opened for Master/Sparring, not pre-decided)
- F-1 Diary vs distilled doctrine - the PATH between them. Raw diary and terse CLAUDE.md are different genres; the value is the pipeline. Who/what distills recurring diary lessons into promotable doctrine? (My lean: the queued distiller, with diaries as its input corpus.)
- F-2 SOUL.md vs CLAUDE.md - are they distinct? CLAUDE.md is operational (HOW to work). A SOUL.md might hold what does NOT mechanize - identity, values, judgment, when-to-escalate instinct (the things §12 shrink-loop cannot compress because they are not gate-able rules). RESEARCH-GATED per §4 - do not answer from priors.
- F-3 the §12 tension. §12 demands every CLAUDE.md addition be a PAID failure and fights the doc own growth. A diary feeding CLAUDE.md could VIOLATE that (flooding un-paid lessons) or STRENGTHEN it (giving the recurrence-bar real evidence: this lesson appears in N diaries -> paid N times -> promote). Which one depends entirely on the promotion GATE. This is the crux.

## §6 What proceeds / what waits
- Ask 1 (diary) can be approved and started immediately - independent of the research.
- Ask 2 (SOUL.md + pipeline) waits on: Sparring authoring the research prompt -> operator launching the deep-research -> findings -> Master/Sparring design. HELD behind that chain, correctly.
- DOCS-SORT does NOT run the research (wrong executor - multi-agent, Sparring-framed) and does NOT design SOUL.md from priors (research-gated). If approved, DOCS-SORT can BUILD the diary mechanism (it lives in the sows repo taxonomy) and later the distiller integration.

## §7 Resume pointer
Cursor DS-48 (RULING-REQUESTED, ESCALATION). Pending: Master + Sparring ruling. Two asks: (1) approve the learnings-diary now; (2) Sparring to author the deep-research prompt on other Claws non-CLAUDE.md docs, operator to launch, gating the SOUL.md/pipeline design. Meanwhile: sow-lint v1 five features durable (SOW-47); V1-C + n-pattern-arming HELD behind SOW-46; migration-design SOW still owed after v1. Chain 30->48 contiguous + dated.

DS4-SOW-48-LEARNINGS-DIARY-SOUL-ESCALATION-FILE-52
