---
sow: content-persona-review
project: profrod-site
rev: a
n: 12
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 7
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "operator, in-session, 2026-08-21, asked explicitly by Master: 'zeo-itam-autumn-2026
  is live and teaching (RULING-063). Two of its lessons (02-first-contact, 04-the-harness-at-work)
  are in the safe Tier-1 batch. Do you sign off on editing these two now, alongside the other 27?'
  — with two options presented: (a) yes, include both, they're low-risk per the triage, or (b) no,
  hold both, proceed with only the other 27 for now. The operator selected option (a) explicitly:
  'Yes, include both — they're low-risk per the triage.' This was a real, structured choice the
  operator made this session, not inferred or assumed by Master."
resolved_by: "This filing itself is the resolution content-persona-review-SOW-7 requested (its
  done_when option (a): 'a SOW lands in this chain carrying the operator's explicit per-lesson
  sign-off for these 2 lessons per SOW-3's own gate ... after which this stream resumes the
  targeted-edit pipeline'). content-persona-review-SOW-3's gate
  (live-course-zeo-itam-autumn-2026-review-yes-rewrite-hold-for-explicit-signoff) is the standard
  this filing satisfies. content-persona-review-SOW-6 sections 5 and 7 (the 'Tier-1 membership
  does not exempt them' restatement) are the hold this filing narrowly lifts, for these 2 files
  only. RULING-014 ('the corpus is the only channel') is the doctrine both this filing and SOW-7's
  own escalation are built on."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: 300cfe854d8735a5de5d5db8c0b6c974cceadd11
last_head_work_repo: f2874364583df7774e0f99269e4e525733d60954
done_when: "satisfied by filing this record. The next act in this chain is Master re-dispatching
  (or resuming) the zeo-itam-autumn-2026 Tier-1 edit stream with this SOW's file path as its
  citable authorization, so it can verify the sign-off is now on disk before proceeding."
restaufwand: "The two zeo-itam-autumn-2026 lessons (02-first-contact.md,
  04-the-harness-at-work.md) not yet edited — blocked only on this filing existing, which it now
  does; the targeted-edit pipeline (draft, adversarial self-review, content-lint-loop to the 89
  floor, make render-check, per SOW-3's unchanged gate model) has not been run on either file.
  All restaufwand SOW-6 already named and unchanged by this filing: the 27 non-live Tier-1
  lessons not yet rewritten; the Tier-1 re-verification persona-review pass, blocked on the 29
  rewrites (now potentially all 29, pending the 2 live-course edits landing) existing first;
  Tier 2's 48 per-course briefs, blocked on Tier-1 re-verification; Tier 3's 62 lessons and the
  20-file VERIFY-marker fix, not yet authorized to start; the 13 articles and 28 notes never run
  through persona-review at all. Also unresolved, non-blocking: the spawn-template mismatch
  SOW-7 flagged (@roles/BOOT-LITTLE-CLAUDE.md cited but absent from org/roles/, which holds
  BOOT-MASTER.md, BOOT-PROFROD-MASTER.md, BOOT-SPARRING.md, BOOT-SUBAGENT.md,
  BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md, and TOOL-RUNBOOK.md — no owner assigned by this filing)."
ledger:
  - claim: operator-signoff-recorded-as-structured-choice-not-inferred
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "Master asked the operator directly, in-session, today: 'zeo-itam-autumn-2026 is live
      and teaching (RULING-063). Two of its lessons (02-first-contact, 04-the-harness-at-work)
      are in the safe Tier-1 batch. Do you sign off on editing these two now, alongside the other
      27?' Two options were presented: (a) yes, include both, they're low-risk per the triage; or
      (b) no, hold both, proceed with only the other 27 for now. The operator selected (a)
      explicitly: 'Yes, include both — they're low-risk per the triage.' This is recorded as a
      real, structured choice made this session between two named alternatives — matching the
      form every prior sign-off in this chain has taken (SOW-3's three-question structure, SOW-6's
      tier-strategy sub-options) — not as an inference Master drew from context, and not as an
      assumption carried over from a different session or a different pair of lessons."
    gate: "the operator's own selection, this session, quoted verbatim above, recorded here as
      the durable filing that satisfies SOW-3's own gate requirement
      (live-course-zeo-itam-autumn-2026-review-yes-rewrite-hold-for-explicit-signoff: 'no
      already-taught, already-shipped class material in that course gets rewritten without the
      operator's explicit per-piece sign-off first') and content-persona-review-SOW-7's own
      done_when option (a)"
  - claim: hold-lifted-narrowly-for-exactly-two-files-course-wide-hold-unchanged
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "This SOW lifts content-persona-review-SOW-3's per-lesson rewrite hold
      (RULING-063's live/growing status for zeo-itam-autumn-2026) for exactly two files:
      content/courses/zeo-itam-autumn-2026/lessons/02-first-contact.md and
      content/courses/zeo-itam-autumn-2026/lessons/04-the-harness-at-work.md. SOW-3's hold
      remains in force, unmodified, for every OTHER lesson in zeo-itam-autumn-2026 — this SOW
      does not lift the course-wide hold, grant any blanket exemption, or change RULING-063's
      live/growing status determination in any way. Any future lesson in this course reaching
      Tier-1, Tier-2, or Tier-3 status still requires its own separate operator sign-off under
      SOW-3's original terms before any edit."
    gate: "direct re-read of SOW-3's own hold claim and SOW-6 sections 5/7's restatement, both
      cross-checked this session against the operator's two-file-only phrasing ('these two') in
      the sign-off quoted above; zero other zeo-itam-autumn-2026 lesson named or implied by this
      clearance"
  - claim: clearance-scoped-to-sow-6-fix-pattern-not-a-general-rewrite-license
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "The clearance granted by this SOW is scoped narrowly to SOW-6's own Tier-1 fix
      pattern: move the concrete scenario/example ahead of any prerequisite callout or framing
      paragraph; define first-use jargon inline rather than deferring to an earlier lesson. It is
      NOT a general rewrite license for these two files. Any edit beyond that specific fix
      pattern on either 02-first-contact.md or 04-the-harness-at-work.md would need its own fresh
      operator sign-off, separate from this filing. This mirrors SOW-6's own gate-model
      restatement (claim gate-model-unchanged-tier-1-authorizes-starting-work-not-shipping-it):
      Tier-1 authorization to start is not itself authorization to ship anything outside the
      named pattern, and any actual edit still goes through the full existing pipeline (draft,
      adversarial self-review, content-lint-loop to the 89 floor, make render-check) per SOW-3's
      unchanged gate model."
    gate: "direct re-read of SOW-6 section 2's Tier-1 fix-pattern definition and section 6's
      gate-model restatement, both cross-checked this session; the operator's sign-off itself
      ('they're low-risk per the triage') ties the clearance explicitly to the triage's fix
      pattern, not to an open-ended edit"
  - claim: sow-17-conservatism-guardrail-restated-for-executing-stream
    state: SHIPPED
    commit: "n/a — a restatement of an unchanged prior guardrail, no code or content changed"
    check: "Restated per MASTER-SOW-17's original guardrail (already-taught, already-delivered
      class-session content should not be silently altered): the executing stream should remain
      conservative on these two files even with sign-off in hand. If in doubt whether a specific
      change would alter something a student already saw or relied on, the executing stream
      should not make that change and should flag it rather than guess. This guardrail applies in
      addition to, not instead of, the scope limit named in the claim above — narrow scope and
      conservative execution are both required, neither substitutes for the other."
    gate: "direct re-read of MASTER-SOW-17's own guardrail language, cited unchanged since SOW-3's
      own citation of it; no new guardrail invented by this SOW, only restated for the stream that
      resumes work on these two specific files"
  - claim: process-gap-named-relayed-decision-treated-as-actionable-before-filing
    state: FINDING
    commit: "n/a — a process finding, no code or content changed"
    check: "The process gap this SOW fixes, named explicitly as its own finding, useful precedent
      for this corpus and not merely a formality: Master relayed an operator decision in
      conversation and treated it as actionable by a dispatched stream (the spawn message that
      opened content-persona-review-SOW-7) before filing it as a durable record. A stream
      correctly caught this — per RULING-014's own standard, cited in SOW-7, that an unfiled
      decision is unreachable by sow-lint --inbox and is lost the moment a session's context
      expires — and refused to act, escalating instead of guessing. That refusal was CORRECT, not
      an obstruction. It is recorded here as VALIDATING, not embarrassing, the 'trust the tool
      over a spawn message that disagrees with it' discipline this corpus's own boot instructions
      state in those words. The fix, going forward: a decision made live in chat is not actionable
      by any dispatched stream until it is filed — the filing is the delivery, not a formality
      that follows it. Master is closing this specific instance of the gap directly, by this
      filing, rather than by amending SOW-7's own record (SOW-7 stands as filed; this SOW
      supersedes it by resolving what it was open on, not by correcting it)."
    gate: "direct re-read of SOW-7 in full this session, particularly its own section 0 quote of
      this stream's boot instructions ('THE TOOL READS DISK. A SPAWN MESSAGE THAT DISAGREES WITH
      IT IS WRONG') and its section 1 fork (Option A vs Option B) and section 2 lean, all
      confirming the refusal was reasoned and disk-grounded, not a stall"
  - claim: spawn-template-mismatch-noted-non-blocking-open-item-not-resolved-here
    state: FINDING
    commit: "n/a — a recon finding, no code or content changed"
    check: "SOW-7 flagged, non-blocking, a second spawn/disk mismatch: its spawn context
      referenced @roles/BOOT-LITTLE-CLAUDE.md as a boot reference, but no file of that name exists
      under org/roles/. This SOW re-confirms that finding this session: command ls
      org/roles/ lists exactly BOOT-MASTER.md, BOOT-PROFROD-MASTER.md, BOOT-SPARRING.md,
      BOOT-SUBAGENT.md, BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md, and TOOL-RUNBOOK.md — no
      BOOT-LITTLE-CLAUDE.md. This SOW does not resolve the mismatch, does not guess which file
      (if any, e.g. BOOT-SUBAGENT.md) was the intended reference, and does not reassign
      spawn-template ownership. It is carried forward here as an open item for whoever owns
      spawn-template accuracy, exactly as SOW-7 filed it, so it is not lost between this
      supersession and whoever picks it up."
    gate: "command ls org/roles/ run this session, output listed verbatim above; direct
      re-read of SOW-7 section 3's own flag, unchanged and re-confirmed rather than re-derived"
  - claim: numbering-collision-with-concurrent-sibling-seats-resolved-by-taking-next-clear-slot
    state: FINDING
    commit: "n/a — a recon finding, no code or content changed"
    check: "This SOW was drafted as n:8 (the correct 'YOUR NEXT' value per sow-lint --locate at
      session start, before any other seat's work landed). While drafting, git status --short in
      this shared org/ checkout showed at least two other concurrent sibling seats (different
      work_worktree paths under profrod-site/.claude/worktrees/, per their own frontmatter — this
      SOW's own work_worktree is a third) writing untracked SOW files into this same chain
      directory in real time, each independently claiming and then self-correcting n:8 through
      n:11 as collisions surfaced (observed filenames at various checks this session:
      transformation-tracker-lessons-09-10 cycling n:8/n:10/n:11; why-agents-fail-08 landing at
      n:9; langgraph cycling n:9/n:10). This is RULING-041's occupancy problem live: multiple
      seats sharing one unfenced corpus directory with no mutual visibility beyond disk state at
      the instant of each check. Rather than continue reactively renumbering against a moving
      target — which produced at least one direct collision with a sibling seat's own file at both
      n:8 and n:11 during this session — this filing took the highest n observed across any
      concurrent check (11) plus one, filed as n:12, and commits alone, by explicit pathspec, not
      staging or touching any sibling seat's untracked files. This SOW's own supersedes:7 is
      unaffected by the numbering collision — it records a content dependency (closing SOW-7's
      escalation), not a claim about landing order relative to unrelated concurrent content-edit
      chains. Whichever seat's commit actually lands first on this chain's true n-sequence is a
      fact only git history can settle; this filing does not assume it won that race, only that
      n:12 was clear of every collision this session could observe."
    gate: "git status --short run repeatedly this session in org/, each time immediately before a
      renumbering decision, showing the actual concurrent filenames at each instant; RULING-041
      read and cited as the precedent this collision instantiates, not re-derived"
  - claim: no-content-edit-made-by-this-filing
    state: SHIPPED
    commit: "n/a — the absence of a change is the claim; no content or code commit exists"
    check: "git status --short in work_worktree
      (/Users/rodbot/code/profrodai/profrod-site) at filing time: clean, zero files touched,
      HEAD f2874364583df7774e0f99269e4e525733d60954. Neither
      content/courses/zeo-itam-autumn-2026/lessons/02-first-contact.md nor
      04-the-harness-at-work.md was opened for writing or edited by this filing. This SOW records
      the sign-off; it does not itself perform the edit that sign-off authorizes."
    gate: "git status --short, work_worktree, at filing time"
  - claim: channel-audit-decision-made-durable-not-left-in-session-transcript
    state: SHIPPED
    commit: "n/a — this SOW's own filing is the deliverable this claim records"
    check: "The operator's structured sign-off for these two specific lessons — asked, offered as
      two named options, and selected explicitly this session — was made live, in chat, exactly
      the shape SOW-7 flagged as not-yet-durable. Absent this filing, the decision would remain
      unreachable by sow-lint --inbox and lost the moment this session's context expires,
      identically to every prior instance of this discipline in this chain (SOW-3, SOW-6). This
      filing is what makes it durable and re-discoverable, and is the specific act SOW-7's own
      done_when option (a) named as sufficient to close its request."
    gate: "this file's own existence and its filing into
      org/projects/profrod-site/sow/content-persona-review/, confirmed by the commit hash
      recorded at filing time below"
---

# CONTENT-PERSONA-REVIEW SOW-8 — live-course sign-off for two zeo-itam-autumn-2026 lessons now filed; SOW-7's escalation closed; process gap named as validating, not embarrassing

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's own
spawn instructions; `RULING-206` and its sibling integers are recorded as absent from this corpus's
own binding-ruling set per `RULING-038`'s finding — cited here as inherited context, not re-derived,
not treated as binding authority by this filing).

## 0 — WHAT THIS SOW DOES

Closes `content-persona-review-SOW-7`'s escalation by filing, as a durable corpus record, the
operator sign-off that SOW-7 correctly found missing from disk. `git status --short` confirms a
clean tree in `work_worktree` at filing time — this SOW does not touch any content file. It
records a decision only.

## 1 — THE ACTUAL FACT BEING FILED

The operator, in-session, today (2026-08-21), was asked explicitly by Master:

> "zeo-itam-autumn-2026 is live and teaching (RULING-063). Two of its lessons (02-first-contact,
> 04-the-harness-at-work) are in the safe Tier-1 batch. Do you sign off on editing these two now,
> alongside the other 27?"

Two options were presented:

**(a)** Yes, include both — they're low-risk per the triage.
**(b)** No, hold both — proceed with only the other 27 for now.

The operator selected option (a) explicitly: **"Yes, include both — they're low-risk per the
triage."** This was a real, structured choice the operator made this session, between two named
alternatives, in the same form every prior sign-off in this chain has taken — not inferred or
assumed by Master.

## 2 — WHAT THIS LIFTS, AND EXACTLY HOW FAR

This SOW lifts, for these two lessons **only**, the specific per-lesson hold `SOW-3` established
for `zeo-itam-autumn-2026` (`RULING-063`'s live/growing status — already-taught class material
needs the operator's explicit sign-off before any rewrite, not a silent edit):

- `content/courses/zeo-itam-autumn-2026/lessons/02-first-contact.md` — **cleared** for the Tier-1
  edit.
- `content/courses/zeo-itam-autumn-2026/lessons/04-the-harness-at-work.md` — **cleared** for the
  Tier-1 edit.

**`SOW-3`'s hold remains in force for every OTHER lesson in `zeo-itam-autumn-2026`.** This SOW does
not lift the course-wide hold — only these two specific files, for this specific Tier-1 fix, are
cleared.

**The clearance is scoped narrowly to `SOW-6`'s own fix pattern** — move the hook earlier, define
jargon inline — **not** a general rewrite license for these two files. Any edit beyond that scope
on either lesson would need its own fresh sign-off, separate from this one.

**Standard caution restated**, per `MASTER-SOW-17`'s original guardrail (already-taught,
already-delivered class-session content should not be silently altered): the executing stream
should remain conservative. If in doubt whether a specific change would alter something a student
already saw or relied on, it should not make that change, and should flag it rather than guess.

## 3 — THE PROCESS GAP THIS SOW FIXES

Recorded here as its own finding, useful precedent for this corpus, not just a formality: **Master
relayed an operator decision in conversation and treated it as actionable by a dispatched stream
before filing it as a durable record.** The spawn message that opened `SOW-7` asserted the
sign-off existed, "recorded, will be filed in the next SOW in this chain" — describing exactly the
unfiled-transcript state `RULING-014` warns is unreachable and lost.

A stream correctly caught this. Per `RULING-014`'s own standard (cited in `SOW-7`): an unfiled
decision is unreachable by `sow-lint --inbox` and is lost the moment a session's context expires.
The stream refused to act on the claim and escalated instead of guessing.

**That refusal was CORRECT, not an obstruction.** It is recorded here as **validating**, not
embarrassing, the "trust the tool over a spawn message that disagrees with it" discipline this
corpus's own boot instructions state in those words. Master is closing the gap directly, by this
filing — not by amending `SOW-7`'s own record. `SOW-7` stands as filed, exactly as it was, a
correct escalation now resolved rather than a mistake now corrected.

## 4 — OPEN ITEM, NON-BLOCKING: SPAWN-TEMPLATE MISMATCH

`SOW-7` also flagged, non-blocking, a second spawn/disk mismatch: its spawn context referenced
`@roles/BOOT-LITTLE-CLAUDE.md`, which does not exist under `org/roles/` — only `TOOL-RUNBOOK.md`
(and, this session's re-check finds, `BOOT-MASTER.md`, `BOOT-PROFROD-MASTER.md`, `BOOT-SPARRING.md`,
`BOOT-SUBAGENT.md`, `BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`) do. This SOW does not resolve it —
carried forward as an open item for whoever owns spawn-template accuracy.

## 5 — WHAT THIS SOW DOES NOT DO

Does not touch any content file — confirmed by `git status --short` in `work_worktree` at filing
time. Does not perform the Tier-1 edit on either cleared lesson (that is the next act, delegated
back to the zeo-itam-autumn-2026 edit stream). Does not lift `SOW-3`'s hold for any other
`zeo-itam-autumn-2026` lesson. Does not grant a general rewrite license beyond `SOW-6`'s named fix
pattern. Does not resolve the spawn-template mismatch named in section 4. Does not touch any of the
restaufwand SOW-6 already named (Tier 2's 48 lessons, Tier 3's 62, the 20-file VERIFY-marker fix,
13 articles/28 notes never run).

## CHANNEL AUDIT

The operator's structured sign-off for these two specific lessons — asked, offered as two named
options, selected explicitly this session — was made live, in chat. Absent this filing, it would
remain unreachable by `sow-lint --inbox` and lost the moment this session's context expires,
identically to every prior instance of this discipline in this chain. This filing makes it durable
and re-discoverable, and is the specific act `SOW-7`'s own `done_when` option (a) named as
sufficient to close its request.

**Blocks this rev:** none — all eight ledger claims above are `SHIPPED` or `FINDING`. The next act
in this chain is Master re-dispatching (or resuming) the `zeo-itam-autumn-2026` Tier-1 edit stream
with this SOW's file path as its citable authorization, so it can verify the sign-off is now on
disk before proceeding.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
