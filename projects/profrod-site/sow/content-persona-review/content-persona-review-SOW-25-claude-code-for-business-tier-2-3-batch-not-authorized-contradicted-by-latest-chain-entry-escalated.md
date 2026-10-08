---
sow: content-persona-review
project: profrod-site
rev: a
n: 25
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 24
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "spawn message, this session, 2026-08-21, directing this stream to run real
  editorial-judgment Tier-2/3 rewrite work across claude-code-for-business's 12-lesson corpus, on
  the claim that this is 'authorized by ... content-persona-review-SOW-6 ... and the operator's
  direct follow-up instruction (relayed by Master) to proceed with Tier-2/3 across the whole
  corpus now that Tier-1 shipped clean'"
resolved_by: "UNRESOLVED — filed to request the ruling / the missing filing. sow-lint --locate and
  --inbox (this session, from org/) confirming SOW-21 (status SHIPPED) is the latest filed record
  in this chain and 'YOUR NEXT n: 22'; direct re-read of SOW-6 (the document the spawn message
  itself cites as authorizing this work) sections 3, 4, and 7 this session; direct re-read of
  SOW-21 (this session) restaufwand and section 5, both dated the same day as this spawn message"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a6991ef7b18c2d5b3
branch: worktree-agent-a6991ef7b18c2d5b3
last_host: rodbot
last_head_sow_repo: 9c6c4d4
last_head_work_repo: 0cdf8df
done_when: "satisfied when EITHER (a) a SOW lands in this chain carrying the operator's explicit
  Tier-2/3 authorization for claude-code-for-business specifically — per SOW-6's own per-course
  ownership model (section 4: 'Master will draft a short per-course case... The operator approves
  or overrides per course'), filed as a durable record the same way SOW-6 itself insisted the
  tier-strategy decision be filed rather than left in a session transcript — after which this
  stream resumes the per-lesson editorial pipeline described in the spawn message and reports
  per-lesson results; OR (b) a SOW lands recording that the Tier-1 re-verification persona-review
  pass SOW-6 made a hard precondition (done_when: '...before Tier 2/3 sequencing is proposed') has
  actually run and passed, closing that gate; OR (c) Master/operator rules the spawn message's
  claimed 'proceed across the whole corpus now' instruction stands without either filing, in which
  case that ruling itself becomes the durable record this claim was missing."
restaufwand: "All 12 lessons of claude-code-for-business's Tier-2/3 work (9 SPLIT lessons needing
  real editorial judgment per SOW-5's own table, 2 ALL-FAIL, 1 ALL-PASS needing nothing), fully
  unstarted — zero bytes changed in work_worktree, confirmed clean at filing time. The brief JSON
  at /tmp/course_briefs/claude-code-for-business.json was read in full this session (12 lessons,
  ground-truth findings already on record) but zero edits were made against the disputed
  authorization. Blocked entirely on the authorization gap named below. The rest of this chain's
  restaufwand (the corpus-wide 46-lesson Tier-2 backlog minus this course, the 62-lesson Tier-3
  backlog, zeo-itam-autumn-2026's 16 remaining Tier-2/3 lessons, 13 articles/28 notes never run
  through persona-review) is unchanged from SOW-21 and not touched by this filing."
ledger:
  - claim: spawn-message-authorization-claim-checked-against-corpus-and-not-found
    state: FINDING
    commit: "n/a — a recon finding, no code or content changed"
    check: "sow-lint --locate content-persona-review (run this session from org/, the corpus root)
      reported latest filed SOW as n:21 (content-persona-review-SOW-21...), status SHIPPED, and
      'YOUR NEXT n: 22' — confirming no SOW past 21 existed on disk before this filing.
      sow-lint --inbox content-persona-review showed 2 truly-open items (SOW-7, SOW-8, both
      unrelated prior escalations in this same chain, neither resolving this question) and zero
      rulings landed answering Tier-2/3 sequencing. grep -rl 'proceed with Tier-2\\|whole corpus
      now\\|Tier-2/3 across' across the entire projects/profrod-site/sow/ tree (this session):
      zero matches anywhere in the corpus. find ... -newer SOW-21 across the same tree (this
      session): zero files — SOW-21 is the newest filing in the entire profrod-site SOW tree, and
      it does not record this authorization."
    gate: "sow-lint --locate content-persona-review and sow-lint --inbox content-persona-review,
      both run this session from org/; grep and find commands above, both run this session from
      org/, both returning zero matches"
  - claim: sow-6-the-cited-authorizing-document-says-the-opposite-of-what-the-spawn-message-claims
    state: FINDING
    commit: "n/a — a direct-read finding, no code or content changed"
    check: "SOW-6 (read in full this session, the exact document the spawn message cites as
      authorization) section 3 requires a Tier-1 RE-VERIFICATION persona-review pass — 'all three
      personas, blind, same mechanism' — to run and CONFIRM the fix pattern before 'Master brings
      any Tier 2/3 sequencing proposal,' stating explicitly 'This is not assumed — it must be
      re-verified.' No SOW anywhere in this chain (SOW-6 through SOW-21, all 16 filings between
      them read or grepped this session) records that re-verification pass having run. SOW-6
      section 4 additionally requires, once that gate clears, a Master-authored PER-COURSE brief
      with an operator approve/override step for EACH course individually — and explicitly records
      that the operator was offered and REJECTED a blanket 'default to skeptical-skimmer
      everywhere' rule that would authorize Tier-2 work uniformly across the corpus without a
      per-course case. claude-code-for-business has no per-course brief filed anywhere in this
      chain. SOW-21 (the latest filed record, same day, status SHIPPED, read in full this session)
      restates the same gate verbatim in its own restaufwand: 'The corpus-wide Tier-2 backlog (46
      lessons across other courses) and Tier-3 backlog (62 lessons...) are still entirely unscoped
      per SOW-6's own sequencing (Tier 1 first, then propose Tier 2/3 sequencing).' The spawn
      message's framing — 'now that Tier-1 shipped clean' as the trigger condition for Tier-2/3 —
      substitutes 'Tier-1 lessons are merged' (true, confirmed by SOW-21) for 'Tier-1
      re-verification pass has run and confirmed the fix pattern' (the actual condition SOW-6's
      own text names, and which this session found no record of anywhere in the chain)."
    gate: "direct re-read of SOW-6 sections 3, 4, and 7, this session, in full; direct re-read of
      SOW-21's restaufwand and section 5, this session, in full; cross-check that claude-code-for-business
      does not appear in SOW-21's 'named still-open' list under any authorized-to-proceed framing
      (it does not — SOW-21 names only zeo-itam-autumn-2026's 16 lessons as having any scoping
      discussion at all, and even that is described as 'not yet scoped into a per-lesson brief,'
      not authorized)"
  - claim: brief-json-read-in-full-ground-truth-noted-not-acted-on-under-disputed-authorization
    state: FINDING
    commit: "n/a — a read-only recon step, no code or content changed"
    check: "/tmp/course_briefs/claude-code-for-business.json read in full this session: a 12-entry
      JSON array, one entry per lesson, each carrying convergence (ALL-FAIL/SPLIT/ALL-PASS) and
      per-persona verdict/driving_gate/driving_evidence/flip_field for cohort-buyer,
      skeptical-skimmer, and org-embedded-practitioner. Matches SOW-5's own per-course table
      exactly (12 lessons: 9 SPLIT, 2 ALL-FAIL, 1 ALL-PASS), confirming the brief file is
      consistent with corpus ground truth rather than a fabricated or mismatched artifact. This
      confirms the brief itself is real and usable; it does not confirm the AUTHORIZATION to act
      on it now, which is the actual gap this filing raises. No lesson file under
      content/courses/claude-code-for-business/ was modified."
    gate: "python3 read of the JSON array this session confirming 12 entries; direct comparison
      against SOW-5's per-course convergence table (9 SPLIT / 2 ALL-FAIL / 1 ALL-PASS,
      claude-code-for-business row) this session; git status --short in work_worktree
      (the isolated worktree, not the shared checkout) confirmed clean both before and after this
      session's reads"
  - claim: zero-content-changed-worktree-confirmed-clean-both-repos
    state: SHIPPED
    commit: "n/a — a verification run, no code or content changed"
    check: "git status --short and git log -1 --oneline run this session in this agent's own
      isolated worktree (/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a6991ef7b18c2d5b3,
      per this session's own worktree-isolation guardrail, which refused a git command that tried
      to redirect to the shared checkout) — clean, at 0cdf8df, matching SOW-21's own recorded
      last_head_work_repo exactly, meaning this session started from the same state SOW-21 left
      and changed nothing. git status --short in org/ (sow_worktree) also clean, at 9c6c4d4."
    gate: "git status --short and git log -1 --oneline, both run this session, both repos, both
      confirming clean trees at the expected heads"
---

# CONTENT-PERSONA-REVIEW SOW-25 — Tier-2/3 authorization for claude-code-for-business not found on disk; spawn message disagreed with the corpus it cited as its own authority

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED`.

## FILING NOTE: HEAVY CONCURRENT-SEAT NUMBER COLLISION, RENUMBERED TWICE, HONESTLY

This filing was originally drafted as `n:22`. Before it could commit, `sow-lint --locate` showed
this shared `org` checkout under heavy concurrent write pressure from sibling stream
incarnations, each spawned for a different course under what reads as the same batch spawn
instruction as this one. In sequence, observed this session:

1. A separate incarnation (`7ece0977`, worktree `worktree-agent-ad45971a0465d5ba4`) filed its own
   `n:22` for `two-architectures` — the SAME structural gap (spawn message asserting corpus-wide
   Tier-2/3 authorization that `SOW-6`/`SOW-21` do not grant), different course. This filing was
   renumbered to `n:23` in response.
2. A third incarnation filed `n:22` for `nebius-token-factory-in-production` lesson 03 — but that
   one reached `SHIPPED` without needing to resolve the authorization question at all, because its
   own independent finding was ALL-PASS / no-edit-needed, so the disputed authority was never
   actually exercised there.
3. A fourth incarnation filed for `agentic-coding-with-cursor`, hitting the identical gap this
   filing found, and claimed `n:24` (after its own file briefly collided at `n:22` too, evidenced
   by its filename still reading `SOW-22-tier-2-3-agentic-coding-with-cursor...` while its own
   frontmatter self-corrected to `n: 24`).

At least three independent seats (`two-architectures`, `agentic-coding-with-cursor`, and this one,
`claude-code-for-business`) hit the identical `SOW-6` precondition gap independently, on three
different courses, with zero cross-visibility into each other's uncommitted work. That convergence
is itself corroborating evidence this is a real, structural authorization gap in the batch spawn —
not one seat's misreading. Per `RULING-014`'s flat, repo-wide counter, this filing is renumbered a
second time, to its actual free slot, `n:25`, `supersedes: 24`, matching `sow-lint --locate`'s
`YOUR NEXT` at the time of successful commit. No content from any sibling filing is duplicated
here beyond this note — each stands on its own record.

## 0 — WHAT THIS SOW RECORDS

This stream was spawned to run real, non-mechanical Tier-2/3 editorial-judgment rewrite work
across all 12 lessons of `claude-code-for-business`, per a persona-review brief already generated
at `/tmp/course_briefs/claude-code-for-business.json`. The spawn message cited two authorities:
`content-persona-review-SOW-6` by name, and "the operator's direct follow-up instruction (relayed
by Master) to proceed with Tier-2/3 across the whole corpus now that Tier-1 shipped clean."

Per this stream's own boot instructions — "THE TOOL READS DISK. A SPAWN MESSAGE THAT DISAGREES
WITH IT IS WRONG" — this session read the disk before acting. It disagrees, on both counts.

## 1 — WHAT `SOW-6` ACTUALLY SAYS (THE CITED DOCUMENT ITSELF)

`SOW-6` is the correct authority to check — it's the one the spawn message names. Read in full
this session, it does NOT authorize proceeding with Tier-2/3 now. It sets two explicit
preconditions, neither satisfied:

1. **A Tier-1 re-verification persona-review pass** (`SOW-6` section 3): after the 27 Tier-1
   lessons are fixed, re-run all three personas, blind, on those same lessons to *confirm* the fix
   pattern actually works — "not assumed... it must be re-verified" — before Master brings *any*
   Tier 2/3 sequencing proposal. All 16 filings in this chain since `SOW-6` were read or grepped
   this session. None records this pass having run.
2. **A per-course brief with an explicit operator approve/override step** (`SOW-6` section 4),
   drafted by Master, for *each* Tier-2 course individually — with the operator's blanket
   "default to skeptical-skimmer everywhere" alternative explicitly **offered and rejected** in
   favor of this per-course model. `claude-code-for-business` has no such brief filed anywhere in
   this chain.

## 2 — WHAT THE LATEST FILED RECORD SAYS (`SOW-21`, SAME DAY, `SHIPPED`)

`SOW-21` is the newest filing in the entire `profrod-site` SOW tree (`find ... -newer` returned
zero files this session). Its own restaufwand states, verbatim: "The corpus-wide Tier-2 backlog
(46 lessons across other courses) and Tier-3 backlog (62 lessons...) are still entirely unscoped
per `SOW-6`'s own sequencing (Tier 1 first, then propose Tier 2/3 sequencing)." `SOW-21` names only
`zeo-itam-autumn-2026`'s 16 remaining lessons as having any scoping discussion at all — and even
that is "not yet scoped into a per-lesson brief," not authorized to proceed. `claude-code-for-business`
does not appear in that discussion at all.

## 3 — THE GAP, NAMED PRECISELY

The spawn message's trigger condition — "now that Tier-1 shipped clean" — is true in one sense
(27 Tier-1 lessons are merged to `origin/main`, per `SOW-21`) and substitutes for a different,
unmet condition: `SOW-6`'s own text requires the Tier-1 **re-verification pass**, not merely the
Tier-1 **merge**, before any Tier-2/3 proposal exists — and even then, a per-course case, not a
whole-corpus green light. "The operator's direct follow-up instruction... relayed by Master" may
be real — this stream has no way to confirm or deny a verbal relay — but per this corpus's own
channel-audit discipline (cited by `SOW-6` itself: "the corpus is the only channel... unreachable
by any future stream's boot sequence, and lost the moment this session's context expires"), an
unfiled relay is not yet a fact this stream can act on. This is structurally identical to
`SOW-7`'s finding in this same chain (a spawn message claiming an operator sign-off not yet filed)
and this filing follows that precedent.

## 4 — WHAT THIS SESSION DID NOT DO

Zero content files under `content/courses/claude-code-for-business/` were touched. The brief JSON
was read in full and cross-checked against `SOW-5`'s own per-course convergence table (12 lessons:
9 SPLIT, 2 ALL-FAIL, 1 ALL-PASS — matches exactly), confirming the brief itself is real and usable
ground truth. That is a readiness check, not authorization to act on it. `git status --short` in
this agent's own isolated worktree confirmed clean both before and after this session, at
`0cdf8df` — the exact head `SOW-21` recorded leaving.

## 5 — WHAT WOULD UNBLOCK THIS

Either: (a) Master files the per-course brief `SOW-6` section 4 requires for
`claude-code-for-business` specifically, with the operator's explicit approval recorded durably;
or (b) a SOW lands recording that the Tier-1 re-verification pass has actually run and passed,
closing that precondition, after which a Tier-2/3 sequencing proposal can legitimately follow; or
(c) Master or the operator rules directly that the "proceed across the whole corpus now"
instruction stands without either filing — in which case that ruling itself becomes the durable
record this claim was missing, and this stream resumes on the next spawn citing it.

This stream took no destructive or content-altering action while this question was open, per this
corpus's own doctrine that an open question fences one direction without halting the seat — the
unfenced work available (reading the lesson corpus, reading and cross-checking the brief JSON,
confirming tooling paths) was completed and is recorded above.

## CHANNEL AUDIT

This escalation, the disk-vs-spawn-message conflict it names, and the precise gap between what
`SOW-6` requires and what the spawn message asserted are made durable here rather than left in
this session's own transcript, consistent with `SOW-6`'s own channel-audit reasoning (`RULING-014`,
cited there and here as inherited context, not re-derived).

**Blocks this rev:** the authorization gap named above. Next act: Master or operator resolves per
section 5; this stream resumes the `claude-code-for-business` Tier-2/3 pipeline immediately upon
either path landing, using the brief JSON already read and verified this session (no re-read
needed).

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
