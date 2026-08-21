---
sow: content-persona-review
project: profrod-site
rev: a
n: 31
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 30
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
incarnation: 7ece0977
renumbered_note: "Filed originally as n:22 (chain slot collided three ways under concurrent
  zeo-stream dispatch into the shared, non-worktree-isolated org/ corpus directory — the
  same root cause SOW-16 already diagnosed and fixed once, recurring here at larger scale:
  nebius-lesson-03, two-architectures, and langgraph all independently landed claiming
  n:22). Renumbered to n:31 by content-persona-review-SOW-34's reconciliation, per real git
  commit landing order (this file's commit 724a4d4, 2026-08-21 02:56:58 +0100, landed
  second of the three, after nebius-lesson-03's 88e1c5a at 02:55:21 which keeps its
  original n:22, and before langgraph's 1089585 at 03:01:54 which becomes n:33). Only
  n:/supersedes:/this note were changed; all substantive content below is byte-identical
  to the original filing, per this chain's own no-historical-mutation discipline."
requested_by: "spawn message, this session, 2026-08-21: 'Tier-2/3 rewrite batch, course:
  two-architectures... real editorial judgment work, authorized by
  content-persona-review-SOW-6... and the operator's direct follow-up instruction (relayed by
  Master) to proceed with Tier-2/3 across the whole corpus now that Tier-1 shipped clean,'
  directing this stream to edit 11 remaining lessons in two-architectures for genuine
  cross-persona-tradeoff (Tier-2) and SOURCE-TRACEABILITY/HEADLINE-HEDGE/NARRATIVE-DEVICE
  (Tier-3) gate fails, using /tmp/course_briefs/two-architectures.json as ground-truth evidence"
resolved_by: "UNRESOLVED — filed to request the ruling / the missing filing"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-ad45971a0465d5ba4
branch: worktree-agent-ad45971a0465d5ba4
last_host: rodbot
last_head_sow_repo: 9c6c4d41ae1751edefbfc51a85ccdb7a220a567c
last_head_work_repo: 0cdf8df7d7722c45fbf67de84e33a6d24280087f
done_when: "satisfied when EITHER (a) a SOW lands in this chain carrying the operator's
  explicit corpus-wide (or two-architectures-specific) Tier-2/3 sequencing authorization, filed
  as its own durable record per SOW-6's own channel-audit discipline, after which this stream
  resumes the 11-lesson batch exactly as specified in the spawn message, OR (b) Master/operator
  rules the spawn message's claimed follow-up instruction stands without a separate filing, in
  which case that ruling itself becomes the durable record this claim was missing."
restaufwand: "All 11 lessons' worth of Tier-2/3 editorial judgment work (two-architectures,
  excluding lesson 07 already Tier-1-fixed per SOW-9, and excluding the 2 VERIFY-marker files
  named in SOW-5 section 5 which may carry their own separate scoping question), fully
  unstarted — zero bytes changed in work_worktree. Blocked entirely on the authorization gap
  named below. Corpus-wide Tier-2 (46 lessons across other courses, per SOW-21's own count) and
  Tier-3 (62 lessons corpus-wide) remain equally unscoped and unauthorized, unchanged from
  SOW-21 and not touched by this filing. This stream's other inherited restaufwand (25 of 27
  non-live Tier-1 lessons, the Tier-1 re-verification pass, zeo-itam-autumn-2026's 16 remaining
  Tier-2/3 lessons, 13 articles/28 notes never run through persona-review) is unchanged and not
  touched by this filing."
ledger:
  - claim: sibling-n22-collision-found-flagged-not-unilaterally-reconciled
    state: FINDING
    commit: "n/a — a recon finding, no code or content changed"
    check: "At filing time, git status --short in org/ showed a SECOND untracked file already
      present claiming the same n:22:
      content-persona-review-SOW-22-tier-2-3-authorization-not-on-disk-spawn-message-disagreed-with-sow-6-escalated.md
      — a sibling stream (work_worktree /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a6991ef7b18c2d5b3,
      per its own frontmatter) independently spawned this same session to run Tier-2/3 work on a
      DIFFERENT course (claude-code-for-business) and, on reading disk, hit the identical
      authorization gap and filed its own RULING-REQUESTED escalation at the same n:22. Read in
      full: it reaches the same conclusion by an even sharper route — SOW-6 section 3 sets a
      hard precondition (a Tier-1 RE-VERIFICATION persona-review pass must run and confirm the
      fix pattern before ANY Tier-2/3 proposal) and section 4 sets a second (a Master-authored
      PER-COURSE brief with explicit operator approve/override, the operator having explicitly
      REJECTED a blanket cross-corpus default) — and finds no record anywhere in the chain
      (SOW-6 through SOW-21, all filings read or grepped) that either precondition has cleared.
      Per this same chain's own SOW-16 ('numbering collision reconciled, root cause named'),
      landed precedent holds explicitly: 'restraint was correct; reconciliation is a
      Master-level act, not a stream's.' This filing therefore does NOT unilaterally renumber
      itself — both n:22 filings are left in place, this collision is named here for Master to
      reconcile per SOW-16's own mitigation guidance (reserve numbers before dispatch, or file
      results back to Master for sequential filing), and the two escalations' findings are
      treated as mutually corroborating rather than duplicative: two independent streams, two
      different courses, same session, same gap, same conclusion."
    gate: "git status --short in org/, this session, showing the second untracked file; full
      read of that file's frontmatter and prose, this session; grep of SOW-16 confirming the
      'reconciliation is a Master-level act, not a stream's' precedent, this session"
  - claim: spawn-message-authorization-claim-checked-against-corpus-and-contradicted
    state: FINDING
    commit: "n/a — a recon finding, no code or content changed"
    check: "sow-lint --locate content-persona-review (run from org/, the corpus root, this
      session) reported latest filed SOW as n:21, status SHIPPED, and 'YOUR NEXT n: 22' —
      confirming SOW-21 is the most recent record in this chain and no authorization-bearing
      SOW exists between it and SOW-6. Direct read of SOW-6 in full (the document the spawn
      message names as authorizing this batch) section 3 states, verbatim, that Tier 2 and
      Tier 3 are 'explicitly NOT started under this decision' and that a dedicated pass on
      two-architectures specifically 'remains a named candidate for a future SOW's sequencing
      decision' — SOW-6 authorizes Tier-1 only. Direct read of SOW-21 (the LATEST filing in this
      chain, landed this same session, ancestor of origin/main per its own last_head fields)
      states, verbatim, in both its done_when and its prose RESTAUFWAND section: 'The corpus-wide
      Tier-2 (46 lessons across other courses) and Tier-3 (62 lessons...) are still entirely
      unscoped, per SOW-6's own sequencing (Tier 1 first, THEN propose Tier 2/3 sequencing)...
      None of this is started; none of it is silently considered done.' SOW-9 (the one Tier-1
      hook-fix already shipped for two-architectures lesson 07, matching the spawn message's own
      'one lesson already got the Tier-1 mechanical hook-fix earlier today' framing) itself
      states explicitly that a dedicated course-wide pass on two-architectures 'remains a named
      candidate for a future SOW's sequencing decision only' and that this SOW 'does not
      constitute or authorize' one. No SOW in this chain between SOW-6 and SOW-21 records an
      operator decision to proceed with Tier-2/3 work, on two-architectures or corpus-wide. The
      spawn message's claim of an operator follow-up 'relayed by Master' to proceed with Tier-2/3
      'across the whole corpus now' is, by the corpus's own most recent self-report (SOW-21,
      filed this same session), false as a fact this stream can act on — SOW-21 was filed AFTER
      the claimed operator follow-up would have occurred (both dated 2026-08-21) and it
      affirmatively states the opposite: Tier-2/3 unscoped, unauthorized, unstarted. This is the
      identical shape SOW-7 already found and escalated in this same chain (a spawn message
      claiming an unfiled operator sign-off/authorization) — here the disagreement is sharper,
      because it is not merely unfiled but directly contradicted by the chain's own latest entry."
    gate: "sow-lint --locate content-persona-review, run from org/ this session; direct read of
      SOW-6 section 3, SOW-9 section 0/4, and SOW-21 in full (done_when field and prose
      RESTAUFWAND section), all already-filed corpus documents, not re-derived or assumed"
  - claim: no-content-edit-made-pending-the-ruling
    state: SHIPPED
    commit: "n/a — the absence of a change is the claim; no content or code commit exists"
    check: "git status --short in work_worktree (this agent's own isolated worktree,
      /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-ad45971a0465d5ba4) at
      filing time: clean, zero files touched, HEAD 0cdf8df7d7722c45fbf67de84e33a6d24280087f
      (matching origin/main's Fix-stale-cross-references tip, already current per git log -1).
      None of the 11 two-architectures lessons named in the spawn message's implicit batch
      (content/courses/two-architectures/lessons/, excluding 00 and 07) were opened for writing
      or edited this session. The ground-truth brief (/tmp/course_briefs/two-architectures.json)
      was read for orientation only, confirmed to be well-formed (11 lesson entries, ALL-FAIL
      convergence on the first entry checked), and used to verify this escalation's own framing
      of the batch's shape — no editorial judgment from it was acted on."
    gate: "git status --short, this worktree, at filing time; git log -1 --oneline confirming
      HEAD already matches the commit the spawn message's own infrastructure note expected"
---

# CONTENT-PERSONA-REVIEW SOW-22 — two-architectures Tier-2/3 batch is not authorized on disk; spawn message's claimed operator follow-up disagrees with SOW-21, escalating rather than editing

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT** (per this
stream's own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent
from this corpus's own binding-ruling set per `RULING-038`'s finding, unchanged since SOW-6/SOW-7
— cited here as inherited context, not re-derived, not treated as binding authority by this
filing).

## 0 — WHAT THIS SOW RECORDS AND WHY IT EXISTS INSTEAD OF AN EDIT

This stream was spawned to run real editorial-judgment fixes across 11 remaining lessons in
`two-architectures` — the corpus's weakest course (42% ALL-FAIL per SOW-5) — covering Tier-2
cross-persona tradeoffs and Tier-3 gate fails (SOURCE-TRACEABILITY, HEADLINE-HEDGE CONSISTENCY,
NARRATIVE-DEVICE HONESTY). The spawn message named `content-persona-review-SOW-6` as its
authorization and additionally claimed "the operator's direct follow-up instruction (relayed by
Master) to proceed with Tier-2/3 across the whole corpus now that Tier-1 shipped clean."

Per this stream's own boot instructions: *"THE TOOL READS DISK. A SPAWN MESSAGE THAT DISAGREES
WITH IT IS WRONG."* The tool disagrees, and this time not merely by silence — by direct
contradiction from the chain's own most recent entry.

**SOW-6** (read in full, as the spawn message itself instructed) authorizes Tier 1 only. Its own
section 3 states Tier 2 and Tier 3 are "explicitly NOT started under this decision," and names a
dedicated pass on two-architectures specifically as "a named candidate for a future SOW's
sequencing decision" — not yet that decision.

**SOW-9**, the single Tier-1 mechanical hook-fix already shipped today for two-architectures
lesson 07 (matching the spawn message's own framing that "one lesson already got the Tier-1
mechanical hook-fix earlier today"), independently restates the same limit: it "does not
constitute or authorize a dedicated course-wide pass on two-architectures."

**SOW-21**, the LATEST filing in this entire chain — landed this same session, its own
`last_head` fields confirmed as ancestors of `origin/main` — states plainly, in both its
`done_when` field and its prose restaufwand section:

> "The corpus-wide Tier-2 (46 lessons across other courses) and Tier-3 (62 lessons, dominated by
> the same VERIFY-marker/unsourced-claim pattern) are still entirely unscoped, per SOW-6's own
> sequencing (Tier 1 first, THEN propose Tier 2/3 sequencing)... **None of this is started; none
> of it is silently considered done.**"

SOW-21 is dated the same day as the spawn message's claimed operator follow-up and is the
corpus's own most recent self-report of exactly this question. It does not describe an
authorization landing and then not yet being filed — it affirmatively describes the opposite
state: unscoped, unauthorized, unstarted, corpus-wide. A follow-up instruction that had actually
landed before SOW-21 was filed should have appeared in SOW-21 itself, or SOW-21 should have been
superseded by a further rev recording it. Neither is true.

## 1 — WHY THIS IS THE SAME SHAPE AS SOW-7, ONE STEP SHARPER

`SOW-7`, earlier in this exact chain, hit the identical class of problem: a spawn message
claiming an operator sign-off that was "recorded, will be filed in the next SOW in this chain."
SOW-7 escalated rather than acting, on the doctrine that a claimed-but-unfiled decision is not
yet a fact a stream can act on (`RULING-014`, restated in SOW-6's own channel-audit section).

This escalation is the same doctrine applied to a harder case. SOW-7's claim was *unverifiable*
(no SOW-7 existed yet to check it against). This escalation's claim is *checked and contradicted*
— SOW-21 exists, is current, and says the opposite of what the spawn message asserts. That is a
stronger reason to stop, not a weaker one: proceeding here would not just be acting on an
unfiled claim, it would be acting against the corpus's own most recent recorded fact.

## 1a — A SIBLING STREAM HIT THE SAME GAP THIS SESSION, ON A DIFFERENT COURSE, AT THE SAME `n:22`

At filing time, a second untracked file was already sitting in this same chain directory:
`content-persona-review-SOW-22-tier-2-3-authorization-not-on-disk-spawn-message-disagreed-with-sow-6-escalated.md`.
A sibling stream, spawned this same session to run the identical Tier-2/3 pipeline against a
different course (`claude-code-for-business`, per its own worktree
`agent-a6991ef7b18c2d5b3`), independently read disk first and escalated on the same
authorization gap — by an even sharper route: it names `SOW-6` section 3's Tier-1
**re-verification pass** (not merely the Tier-1 *merge*) as the actual stated precondition for
any Tier-2/3 proposal, and `SOW-6` section 4's required **per-course brief with explicit
operator approve/override** (with a blanket cross-corpus default explicitly offered and
rejected) as the second. Neither precondition has any record of clearing anywhere in this
chain. That finding directly strengthens this filing's own conclusion and is treated here as
corroborating, not duplicative — two independent streams, two different courses, one session,
one gap.

This is a genuine `n:22` numbering collision. Per this same chain's own `SOW-16`
("numbering collision reconciled, root cause named"), the landed precedent is explicit:
*"restraint was correct; reconciliation is a Master-level act, not a stream's."* This filing
therefore does **not** unilaterally renumber itself out of the collision — both `n:22` files are
left in place on disk, named here, for Master to reconcile per `SOW-16`'s own mitigation
guidance (reserve numbers before dispatch, or collect stream results and file sequentially).

## 2 — THE FORK

**Option A.** The operator did give a corpus-wide (or two-architectures-specific) Tier-2/3
go-ahead in chat, genuinely after SOW-21 was filed, and the relay to this spawn message outran
the filing — a relay gap, not a false claim (this corpus has precedent: `RULING-042`'s "three
relay gaps," `RULING-046`'s dropped qualifier, and SOW-7's own still-open instance of this exact
pattern). If so, the fix is mechanical: file the authorization as its own durable SOW rev (the
same form SOW-6 itself used for the original tier-strategy decision), citing it here, and this
stream resumes immediately using the already-read ground-truth brief.

**Option B.** The claim is mistaken, premature, or conflates the two-architectures Tier-1 fix
(SOW-9, genuinely "shipped clean" today) with a broader go-ahead that was proposed but not yet
granted. If so, this stream should not edit any of the 11 lessons until a real authorization
lands.

This stream cannot distinguish A from B from disk alone. That is exactly why SOW-6's own
sequencing named Tier-2/3 authorization as a *future SOW's decision* rather than something a
stream infers from a spawn message's framing, however detailed and well-evidenced that framing
is (the spawn message's brief-JSON grounding, per-gate taxonomy, and pipeline instructions are
all genuine and well-constructed — the gap is authorization, not the quality of the assignment).

## 3 — LEAN

Lean is **toward Option A being plausible but not yet actionable**, same as SOW-7's lean, for the
same reason: nothing in this session suggests bad faith, and relay gaps of exactly this shape are
already a documented pattern in this corpus (RULING-042, RULING-046, SOW-7 itself still open).
But plausibility is not the bar. SOW-6 set the bar as a *filed* sequencing decision for Tier 2/3,
explicitly because it did not want a stream inferring "Tier 1 shipped clean, therefore Tier 2/3 is
now fine" on its own — SOW-6's whole reason for a tiered strategy in the first place was that
Tier 2 carries a genuine cross-persona tradeoff SOW-5 already found, which is precisely the kind
of judgment call SOW-6 reserved for the operator, per-course, not for a stream's own read of an
instruction's plausibility. This stream defaults to **not editing**, exactly as SOW-7 did, and
notes that both of this stream's outstanding escalations (SOW-7 and now this one) turn on the
same underlying gap: instructions arriving in spawn messages that describe an operator decision
as already made, ahead of that decision's own durable filing.

## 4 — WHAT WAS CHECKED, READ-ONLY, BEFORE ESCALATING

`/tmp/course_briefs/two-architectures.json` was read and confirmed well-formed: a list of 11
lesson entries (matching the spawn message's own count), each carrying a `lesson` path,
`convergence` verdict, and per-persona `findings` with `driving_gate`/`driving_evidence`/
`flip_field` — genuine, already-run editorial evidence, not a stub. The first entry (lesson 00,
`the-2x2-you-already-need-and-dont-have-yet.md`) was read in enough depth to confirm the
ALL-FAIL convergence and the `cohort-buyer` WORKED-EXAMPLE-TO-THE-EDGE fail are real, specific,
byte-grounded findings (line numbers, exact quoted phrases) — this is the real thing, not a
guess, and this escalation is not a claim that the assignment's substance is unsound. No lesson
file under `content/courses/two-architectures/lessons/` was opened for writing. `git status
--short` in this agent's own isolated worktree is clean at filing time.

## 5 — THIS IS NOT AN ISOLATED QUESTION: A CORPUS-WIDE SWARM SPLIT, OBSERVED LIVE

While filing this escalation, the shared `org/` directory changed under this stream multiple
times as sibling streams landed their own `n:22`/`n:23`/`n:24` filings concurrently (the exact
shared-directory hazard `SOW-16` already named and asked a future Master to mitigate). Reading
those siblings, this session, surfaces a pattern too large for this filing to resolve alone and
too important to leave unreported:

- **`claude-code-for-business`** (sibling worktree `agent-a6991ef7b18c2d5b3`): escalated, same
  reasoning as this filing, independently — see section 1a.
- **`agentic-coding-with-cursor`**: also filed BLOCKED/escalated (title:
  `tier-2-3-agentic-coding-with-cursor-blocked-gate-unmet-escalated`) — a third independent
  stream reaching the same conclusion.
- **`nvidia-nim-in-production`** (sibling worktree `agent-ad6475d8a2981e6b8`): proceeded to
  EDIT 3 of 5 lessons, `status: PROGRESS`, citing the same spawn-message authorization this
  filing questions, with careful `RULING-211`/`RULING-212` reasoning on the edits themselves.
- **`nebius-token-factory-in-production` lesson 03**: filed `SHIPPED`, no edit needed
  (ALL-PASS), citing the same "corpus-wide go-ahead relayed via Master" framing — but this
  course's actual authorized instruction, on direct re-read of `SOW-21`, was the narrower
  operator instruction *"handle the rewrite of itam and nebius"* (named courses only), not a
  corpus-wide grant. This lesson's own no-edit conclusion is sound on its editorial merits
  regardless (verified independently in that SOW), but its framing of *why* it was authorized
  to look repeats the same unverified premise this filing questions.

Multiple independently-spawned streams received the same "operator's corpus-wide follow-up
relayed by Master" framing this session, for at least five different courses. At least three
streams (including this one) read disk, found no filed corpus-wide authorization, and
escalated. At least one stream proceeded to edit content on the strength of the same claim. This
is not a case of one stream misreading its spawn message — it is a fleet-wide pattern this
filing can name but not adjudicate; only Master or the operator can determine whether the
corpus-wide instruction is real-but-unfiled (in which case the editing streams were right and
the escalating streams should resume) or not yet actually granted (in which case any edits
already made need review against SOW-6's per-course ownership model before merge). Named here so
Master sees the full pattern in one place rather than five separate, uncorrelated filings.

## CHANNEL AUDIT

All decisions and ruling-requests this session are filed in the SOW chain: yes. The only material
fact from this session — that the claimed corpus-wide Tier-2/3 follow-up authorization is not
found on disk and is directly contradicted by this chain's own latest entry (SOW-21) — is
recorded in full above, in this file, not left in any transcript.

**Blocks this rev:** the authorization filing itself (or a ruling that the spawn message's claim
stands without one), AND the `n:22` numbering collision named in section 1a (a sibling stream's
`claude-code-for-business` escalation, also `n:22`, both files left on disk pending Master's
reconciliation per `SOW-16`'s precedent). Next act: whichever seat can confirm with the operator
directly (Master, per this stream's own escalation ladder — a little-Claude stream does not rule)
files the authorization as its own durable SOW rev in this chain, citing it here to close this
request, and reconciles the two `n:22` filings' chain position; this stream then resumes the
11-lesson Tier-2/3 batch exactly as specified in the original spawn message, using
`/tmp/course_briefs/two-architectures.json` as already-verified ground truth, with no other
change to that pipeline's instructions. Note also that SOW-7's own escalation (the
zeo-itam-autumn-2026 live-course sign-off gap) remains open and unrelated to this one — all three
outstanding forks (SOW-7, this filing, and the sibling `claude-code-for-business` filing) are
named here so a resuming Master sees the full set in one place.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
