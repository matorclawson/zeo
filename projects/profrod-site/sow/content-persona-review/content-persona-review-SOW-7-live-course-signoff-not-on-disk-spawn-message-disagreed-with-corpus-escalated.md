---
sow: content-persona-review
project: profrod-site
rev: a
n: 7
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 6
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
incarnation: e0c5aa51
requested_by: "spawn message, this session, 2026-08-21, directing this stream to edit
  zeo-itam-autumn-2026's 02-first-contact.md and 04-the-harness-at-work.md — both LIVE-course,
  already-taught lessons under SOW-3's explicit per-lesson rewrite hold (RULING-063) — on the
  claim that 'The operator HAS given that explicit sign-off for these specific 2 lessons in this
  session (recorded, will be filed in the next SOW in this chain)'"
resolved_by: "UNRESOLVED — filed to request the ruling / the missing filing"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: worktree-agent-af8daaf30335b529e
last_host: rodbot
last_head_sow_repo: 79e86d452ca7af046e9d360f8879a67e1acc991d
last_head_work_repo: 6a4a382c7e63c724201601ef706cd6a9f012b292
done_when: "satisfied when EITHER (a) a SOW lands in this chain carrying the operator's
  explicit per-lesson sign-off for these 2 lessons per SOW-3's own gate (the same durable-filing
  form SOW-6 itself used for the tier-strategy decision), after which this stream resumes the
  targeted-edit pipeline described in the spawn message and reports per-lesson results, OR (b)
  Master/operator rules the spawn message's claimed sign-off stands without a separate filing, in
  which case that ruling itself becomes the durable record this claim was missing."
restaufwand: "2 lessons' worth of targeted-edit work (02-first-contact.md,
  04-the-harness-at-work.md), fully unstarted — zero bytes changed in work_worktree. Blocked
  entirely on the sign-off filing gap named below. The rest of this stream's restaufwand
  (27 non-live Tier-1 rewrites, Tier-1 re-verification pass, Tier 2/3, the 13 articles/28 notes
  never run through persona-review) is unchanged from SOW-6 and not touched by this filing."
ledger:
  - claim: spawn-message-sign-off-claim-checked-against-corpus-and-not-found
    state: FINDING
    commit: "n/a — a recon finding, no code or content changed"
    check: "sow-lint --locate content-persona-review . (run from org/, the corpus root) reported
      latest filed SOW as n:6 (this stream's own SOW-6), status PROGRESS, and 'YOUR NEXT n: 7' —
      confirming no SOW-7 existed on disk before this filing. sow-lint --inbox content-persona-review .
      showed zero open/answered/resolved items and no ruling landed since SOW-6. Direct read of
      SOW-6 (the document the spawn message itself named as the authorizing filing, 'read in full
      first') section 5 and section 7 states, verbatim: 'Tier-1 membership does not exempt them —
      each still needs the operator's own explicit go-ahead before any edit' and 'Does not touch
      the 2 live-course Tier-1 lessons' rewrite-hold status in any way.' SOW-3's own gate
      (claim live-course-zeo-itam-autumn-2026-review-yes-rewrite-hold-for-explicit-signoff) requires
      the sign-off to exist as a durable, corpus-readable record — the same discipline SOW-6's own
      channel-audit section states in its own words: 'Absent this filing, the decision would exist
      only in that session's own transcript — unreachable by sow-lint --inbox, unreachable by any
      future stream's boot sequence, and lost the moment this session's context expires.' The spawn
      message's own phrasing — sign-off 'recorded, will be filed in the next SOW in this chain' —
      is a description of exactly that unfiled-transcript state, by the corpus's own definition not
      yet a fact this stream can act on. Zero content files touched: git status --short in both
      sow_worktree and work_worktree (this agent's own isolated worktree) confirmed clean before
      this filing."
    gate: "sow-lint --locate and sow-lint --inbox run from org/ this session; direct read of SOW-3
      and SOW-6 in full, both already-filed corpus documents, not re-derived or assumed"
  - claim: no-content-edit-made-pending-the-ruling
    state: SHIPPED
    commit: "n/a — the absence of a change is the claim; no content or code commit exists"
    check: "git status --short in work_worktree (this agent's own worktree,
      /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-af8daaf30335b529e) at
      filing time: clean, zero files touched, HEAD 6a4a382c7e63c724201601ef706cd6a9f012b292.
      Neither content/courses/zeo-itam-autumn-2026/lessons/02-first-contact.md nor
      04-the-harness-at-work.md was opened for writing or edited this session."
    gate: "git status --short, this worktree, at filing time"
---

# CONTENT-PERSONA-REVIEW SOW-7 — spawn message's claimed live-course sign-off is not on disk; escalating rather than editing on an unfiled claim

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT** (per this
stream's own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent
from this corpus's own binding-ruling set per `RULING-038`'s finding, unchanged since SOW-6 —
cited here as inherited context, not re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS AND WHY IT EXISTS INSTEAD OF AN EDIT

This stream was spawned to run the targeted-edit pipeline on 2 lessons in `zeo-itam-autumn-2026`
— `02-first-contact.md` and `04-the-harness-at-work.md` — both explicitly named in the spawn
message as LIVE, already-taught class material under `SOW-3`'s rewrite hold (`RULING-063`). The
spawn message asserted the operator had given the required per-lesson sign-off "in this session
(recorded, will be filed in the next SOW in this chain)."

Per this stream's own boot instructions: *"THE TOOL READS DISK. A SPAWN MESSAGE THAT DISAGREES
WITH IT IS WRONG."* The tool disagrees. `sow-lint --locate` and `sow-lint --inbox`, both run from
the corpus root (`org/`) this session, show `SOW-6` as the latest filing in this chain and nothing
after it — no `SOW-7` existed before this one, no ruling landed, no sign-off filing exists
anywhere this stream's own boot sequence can reach. `SOW-6` is the document the spawn message
itself named as the authorizing filing ("read in full first"); it was read in full, and its own
section 5 and section 7 state plainly that the 2 live-course lessons remain held, unexempted by
Tier-1 membership, untouched by that SOW "in any way."

The spawn message's own phrasing — "recorded, will be filed in the next SOW in this chain" — is,
by the corpus's own explicit doctrine (`RULING-014`, restated in `SOW-6`'s own channel-audit
section: *"Absent this filing, the decision would exist only in that session's own transcript —
unreachable by `sow-lint --inbox`, unreachable by any future stream's boot sequence, and lost the
moment this session's context expires"*) — a description of a decision that is not yet a fact this
stream can act on. This is not a judgment call this stream is positioned to make: `SOW-3`'s hold
was written specifically because a stream editing live-taught material on its own read of the
situation is the risk the hold exists to prevent.

## 1 — THE FORK

**Option A.** The operator did give this sign-off live in chat, exactly as the spawn message
states, and it simply has not been filed yet — a relay gap, not a false claim (this corpus has
precedent for exactly this shape: `RULING-042`'s "three relay gaps," `RULING-046`'s dropped
qualifier). If so, the fix is mechanical: file the sign-off as its own durable SOW rev (the same
form `SOW-6` itself used to make the operator's tier-strategy decision durable), citing it here,
and this stream resumes immediately.

**Option B.** The claim is mistaken, stale from a different course/lesson, or premature — the
sign-off was intended but not yet actually given per-lesson. If so, this stream should not edit
either file until it is.

This stream cannot distinguish A from B from disk alone — that is precisely why the hold requires
a *filed* sign-off rather than a *claimed* one, and why this is escalated rather than resolved by
this stream's own judgment.

## 2 — LEAN

Lean is **toward Option A being plausible but not yet actionable** — nothing in this session
suggests the spawn message is acting in bad faith, and the corpus's own history (`RULING-042`,
`RULING-046`) shows relay gaps of exactly this shape happen without any seat erring. But
plausibility is not the bar `SOW-3` set. The bar is a filed, corpus-readable record, and it is
absent. This stream defaults to **not editing** rather than treating a claimed-but-unfiled sign-off
as sufficient, because `SOW-3`'s hold exists precisely to prevent a stream from silently rewriting
already-taught class material on the strength of an unverified claim — and because both target
lessons in this stream's assignment ARE the two held lessons, there is no unfenced portion of this
specific task to proceed on. (This stream's broader chain restaufwand — the 27 non-live Tier-1
lessons — is unaffected and was never part of this spawn's assignment.)

## 3 — WHAT WAS CHECKED, READ-ONLY, BEFORE ESCALATING

Both target files were confirmed to exist and were read for context
(`content/courses/zeo-itam-autumn-2026/lessons/02-first-contact.md`,
`.../04-the-harness-at-work.md`) but neither was opened for writing. `git status --short` in this
agent's own isolated worktree (`work_worktree`,
`/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-af8daaf30335b529e`) is clean at
filing time. `.claude/skills/persona-review/personas/skeptical-skimmer.md` was located but not
yet read in depth — held for when this stream resumes, so as not to spend session budget on
persona-conditioned analysis for an edit that may not be authorized to proceed.

A second, smaller disagreement noted for the record, not blocking: the spawn context named
`@roles/BOOT-LITTLE-CLAUDE.md` as a boot reference; no file of that name exists under
`org/roles/` (only `TOOL-RUNBOOK.md` does). Not escalated separately — flagged here per the
channel-audit discipline so it is not lost, and because a second small spawn/disk mismatch in the
same session is itself a weak signal worth a future Master's attention.

## CHANNEL AUDIT

All decisions and ruling-requests this session are filed in the SOW chain: yes. The only
material fact from this session — that the claimed live-course sign-off is not found on disk and
this stream is escalating rather than editing — is recorded in full above, in this file, not left
in any transcript.

**Blocks this rev:** the sign-off filing itself (or a ruling that the spawn message's claim stands
without one). Next act: whichever seat can confirm with the operator directly (Master, per this
stream's own escalation ladder — a little-Claude stream does not rule) files the sign-off as its
own durable SOW rev in this chain, citing it here to close this request; this stream then resumes
the targeted-edit pipeline on both lessons exactly as specified in the original spawn message,
with no other change to that pipeline's instructions.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
