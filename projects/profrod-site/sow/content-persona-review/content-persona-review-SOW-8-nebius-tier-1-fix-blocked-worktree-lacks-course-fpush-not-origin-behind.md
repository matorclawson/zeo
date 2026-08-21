---
sow: content-persona-review
project: profrod-site
rev: a
n: 8
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 7
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "spawn message, this session, 2026-08-21, directing this stream to run the targeted
  hook/jargon fix (per SOW-6's Tier-1 fix pattern, section 2) on
  nebius-token-factory-in-production's lessons 01 and 02 — both confirmed Category A / Tier 1,
  non-live, already authorized to start under SOW-6 — with corrections claiming: (1) this
  worktree 'may be cut from a commit behind main's actual HEAD (f287436)', fixable by
  'git fetch origin && git rebase origin/main'; (2) the corpus repo is unreachable from inside
  this worktree and must be read by absolute path at /Users/rodbot/code/profrodai/org, with
  sow-lint run from there."
resolved_by: "UNRESOLVED — filed to request the ruling / the missing operation. Correction (2)
  in the spawn message verified TRUE and followed throughout this filing. Correction (1) verified
  FALSE in its diagnosis and its prescribed fix: this worktree's problem is not a small
  currency-fix distance behind origin/main, fixable by fetch+rebase. This worktree's branch never
  had the nebius-token-factory-in-production course authored onto it at all, and the commit named
  in the spawn message, f287436, is not on origin/main — it is only on a LOCAL branch ref (main)
  belonging to a different, sibling worktree on this same host, unpushed."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-aaebae62ba758c738
branch: worktree-agent-aaebae62ba758c738
last_host: rodbot
last_head_sow_repo: 300cfe854d8735a5de5d5db8c0b6c974cceadd11
last_head_work_repo: 6a4a382c7e63c724201601ef706cd6a9f012b292
done_when: "satisfied when EITHER (a) f287436 (or its content) reaches this worktree's branch by
  a route Master authorizes — e.g. the sibling worktree holding local `main` pushes to origin and
  this stream fetches+merges origin/main, or Master directs a specific safe merge from the local
  ref — after which this stream resumes the targeted-edit pipeline on both nebius lessons exactly
  as specified in the spawn message and reports per-lesson results, OR (b) Master rules a
  different worktree/branch should run this task instead."
restaufwand: "2 lessons' worth of targeted-edit work
  (01-what-token-factory-actually-is-and-the-honest-state-of-its-catalog.md,
  02-the-cost-latency-decision-framework-when-open-models-beat-a-frontier-api.md), fully
  unstarted — zero bytes changed in work_worktree, and in fact the target files DO NOT EXIST in
  this worktree's current tree at all (see ledger). Blocked entirely on the branch-currency gap
  named below. SOW-7's own restaufwand (the 2 zeo-itam-autumn-2026 live-course lessons pending
  sign-off) is untouched by this filing — a separate task, separate course, still open. The rest
  of this stream's restaufwand (SOW-6 section 7: the remaining non-live Tier-1 lessons beyond
  these 2, Tier-1 re-verification, Tier 2/3) is unchanged and not touched here."
ledger:
  - claim: corpus-repo-reachable-by-absolute-path-per-spawn-corrections
    state: SHIPPED
    commit: "n/a — a verification finding, no code or content changed"
    check: "sow-lint --locate and sow-lint --inbox, run from /Users/rodbot/code/profrodai/org
      (the corpus root, per the spawn message's correction 2), both succeeded and returned this
      stream's real chain: 7 filed documents, latest SOW-7 (status RULING-REQUESTED, a separate
      unresolved escalation about zeo-itam-autumn-2026 live-course sign-off, not this task).
      SOW-6 and RULING-211 were both read in full from that absolute path. The spawn message's
      correction 2 is confirmed TRUE and was followed for every sow-lint/corpus-document
      operation this session."
    gate: "sow-lint --locate content-persona-review and sow-lint --inbox content-persona-review,
      both run this session with cwd=/Users/rodbot/code/profrodai/org; direct Read of SOW-6 and
      of this stream's own SOW-7 at their absolute corpus paths"
  - claim: worktree-branch-currency-problem-diagnosed-precisely-spawn-diagnosis-was-wrong
    state: FINDING
    commit: "n/a — a recon finding, no code or content changed"
    check: "The spawn message's diagnosis (correction 1) was that this worktree might be a few
      commits behind origin/main, fixable by git fetch origin && git rebase origin/main, with
      f287436 as the marker commit to land. Checked directly, in order:

      (i) git log -1 --oneline in work_worktree at session start: 6a4a382 ('Land remaining
      course-genre, cohort, and registration work on the school cutaway branch.'), not a
      descendant of f287436 by any simple ancestor check run against the LOCAL `main` ref.

      (ii) git ls-tree -r HEAD --name-only -- content/courses/nebius-token-factory-in-production/
      in work_worktree returned EMPTY. The entire course — both target lessons, _course.md, and
      lesson 00/03 — does not exist anywhere in this worktree's current branch. This is not a
      small currency gap; the course was never authored onto this branch's lineage.

      (iii) git fetch origin (safe, read-only, run this session) succeeded. git rev-parse
      origin/main (the REAL remote tip, freshly fetched) = 6a4a382c7e63c724201601ef706cd6a9f012b292
      — IDENTICAL to this worktree's own HEAD. origin/main does NOT contain f287436. The spawn
      message's prescribed fix (fetch origin && rebase origin/main) would have done NOTHING: this
      worktree is already fully current with the actual remote trunk.

      (iv) git branch -a in work_worktree shows a LOCAL branch ref named `main` (+ main, meaning
      checked out by a different, sibling worktree sharing this repo — not this agent's own
      worktree) sitting at f287436, committed 2026-08-20 23:39:41 — over an hour AFTER
      origin/main's own tip (6a4a382, committed 22:24:17) and never pushed to origin. git log -1
      on refs/heads/main (local) vs origin/main confirmed these are two different objects at two
      different timestamps, not the same ref read two ways.

      Conclusion: f287436 is real and correctly describes a currency fix already applied to THIS
      COURSE on a sibling worktree's local, unpushed main branch. It is invisible to
      'git fetch origin' by construction — fetch only ever sees what was pushed. The corrected
      spawn instructions' causal story (stale worktree behind main's actual HEAD, fixable by
      fetch+rebase) does not match what either git command actually shows. Per this stream's own
      boot instruction ('the tool reads disk, a spawn message that disagrees with it is wrong'),
      this finding is filed as the tool's disagreement with the spawn message's diagnosis,
      corrected here rather than acted on as given."
    gate: "git log -1 --oneline; git ls-tree -r HEAD --name-only -- content/courses/nebius-token-
      factory-in-production/; git fetch origin; git rev-parse HEAD and git rev-parse origin/main
      (both 6a4a382, identical); git branch -a; git log -1 --format='%H %cd' on refs/heads/main
      (f287436, 23:39:41) and origin/main (6a4a382, 22:24:17) — all run this session, in this
      worktree, commands and raw output preserved in this session's transcript"
  - claim: no-nebius-file-opened-for-writing-no-content-edit-attempted
    state: SHIPPED
    commit: "n/a — the absence of a change is the claim; no content or code commit exists"
    check: "git status --short in work_worktree at filing time: clean, zero files touched.
      Neither nebius lesson file was opened for writing — both are absent from this worktree's
      tree entirely (see prior claim), so no edit was even attemptable. The only write this
      session performed anywhere is this SOW file itself, filed in sow_worktree (a separate repo
      from work_worktree)."
    gate: "git status --short, work_worktree, at filing time"
  - claim: no-unilateral-merge-attempted-against-sibling-worktrees-unpushed-branch
    state: SHIPPED
    commit: "n/a — a restraint claim; no merge/rebase/reset performed"
    check: "A `git merge --ff-only origin/main` was run (safe: fast-forward-only against the real
      remote tracking ref, refuses non-trivially and touches nothing on failure) and correctly
      reported 'Already up to date' since origin/main equals this worktree's own HEAD. No merge,
      rebase, or reset was attempted against refs/heads/main (the sibling worktree's local,
      unpushed branch) — that ref belongns to a different worktree on this host, RULING-041 found
      exactly this shape of un-isolated cross-worktree branch touching to be a real, previously
      realized hazard on this corpus, and this stream is not positioned to know whether that
      sibling worktree is still live or mid-session. This is escalated rather than resolved by
      grafting that ref in unilaterally."
    gate: "git merge --ff-only origin/main output ('Already up to date'), this session; RULING-041
      read and cited as the direct precedent for the restraint, not re-derived"
---

# CONTENT-PERSONA-REVIEW SOW-8 — nebius Tier-1 fix blocked: this worktree's branch never had the course, and the marker commit (f287436) is on a sibling worktree's unpushed local branch, not on origin/main

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT** (per this
stream's own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent
from this corpus's own binding-ruling set per `RULING-038`'s finding, unchanged since SOW-6/7 —
cited here as inherited context, not re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS AND WHY IT EXISTS INSTEAD OF AN EDIT

This stream was spawned, as a labeled retry of a prior attempt, to run SOW-6's Tier-1 fix pattern
on 2 non-live, already-authorized lessons in `nebius-token-factory-in-production` — lesson 01 and
lesson 02. The spawn message included two corrections aimed at a stale-worktree / unreachable-
corpus failure it said blocked the prior attempt. Correction 2 (corpus at an absolute sibling
path, `/Users/rodbot/code/profrodai/org`) is **confirmed correct** and was used throughout.
Correction 1 (this worktree is a few commits behind `origin/main`, fixable by
`git fetch origin && git rebase origin/main`, landing marker commit `f287436`) is **confirmed
incorrect in both its diagnosis and its prescribed fix** — see the FINDING claim above for the
full, command-by-command trace.

In short: this worktree's branch (`worktree-agent-aaebae62ba758c738`, HEAD `6a4a382`) never had
`nebius-token-factory-in-production` authored onto it — the course directory is entirely absent
from this branch's tree, not merely stale. `origin/main`, freshly fetched this session, is
identical to this worktree's own HEAD (`6a4a382`) — there is nothing behind the real remote to
rebase onto. The commit the spawn message named, `f287436`, exists only as a **local, unpushed
branch ref named `main`** in this shared repo, checked out by a different, sibling worktree on
this same host, committed over an hour after `origin/main`'s actual tip.

Per this stream's own boot instruction — *"THE TOOL READS DISK. A SPAWN MESSAGE THAT DISAGREES
WITH IT IS WRONG"* — this SOW files that disagreement precisely rather than either (a) acting on
the spawn message's fix as given (it would be a no-op: fetch+rebase against `origin/main` changes
nothing, per the ledger), or (b) unilaterally merging or rebasing against the sibling worktree's
local, unpushed `main` ref on this stream's own initiative.

## 1 — WHY THIS IS ESCALATED RATHER THAN RESOLVED BY THIS STREAM

`RULING-041` (cited in this stream's own binding-ruling inbox, `NOT-YET-CITED` before this filing)
found, on this exact corpus, that two seats touching one working directory / one branch without
mutual visibility is a realized hazard, not a theoretical one — and specifically that a gate
checking `origin/main` "would have reported all clear" in that situation, because the other seat's
commits were local and never reached `origin`. That is precisely the shape found here: a sibling
worktree's local `main` sits ahead of `origin/main` with real, wanted content (the currency fix to
this exact course), invisible to any `fetch`-based check this stream can run. Reaching into that
sibling worktree's branch — merging or rebasing onto `refs/heads/main` directly — would touch a
ref this stream does not own, with no way to confirm whether that worktree is still mid-session.
This is a judgment call about cross-worktree coordination, not a content or gate question this
stream is positioned to resolve alone.

## 2 — THE FORK

**Option A.** The sibling worktree holding local `main` (at `f287436`) pushes it to `origin` —
whether because that worktree's own session is complete, or because Master directs it — after
which this stream's `git fetch origin && git merge --ff-only origin/main` (already proven safe
and correctly a no-op today) picks up the course content cleanly, with zero risk of touching
another worktree's ref. This stream then resumes the targeted-edit pipeline on both lessons
exactly as specified in the spawn message.

**Option B.** Master directs a specific, explicit cross-worktree operation now (e.g. "merge
`refs/heads/main` into this branch," or "this task should instead run from the worktree that
already has `f287436`") rather than leaving it to a push. If so, this stream follows that
direction exactly, once filed.

This stream cannot choose between A and B from disk alone, and per `RULING-041`'s own finding,
guessing wrong here is the specific failure mode already realized once on this host.

## 3 — LEAN

Lean is **toward Option A** — waiting for the sibling worktree's ordinary push is the
lowest-risk path, touches no ref this stream doesn't own, and this stream's own restaufwand
(the other non-live Tier-1 lessons under SOW-6, untouched by this specific blocker) is not
affected in the meantime. But this stream defaults to **not merging or rebasing against another
worktree's local branch** on its own judgment, because doing so on a guess is exactly the
unverified-cross-seat-state action `RULING-041` found to be the realized hazard, not merely a
hypothetical one.

## 4 — WHAT WAS CHECKED, READ-ONLY, BEFORE ESCALATING

`git fetch origin` (safe, read-only) and `git merge --ff-only origin/main` (safe: fails closed,
touches nothing on non-fast-forward) were both run and are recorded in the ledger. Neither target
lesson file was opened for writing; neither exists in this worktree's tree to open. `SOW-6` and
`RULING-211` were both read in full per the spawn message's own instruction, confirming this
task's underlying authorization (Tier-1, non-live, already cleared to start) is real and correctly
scoped — the blocker is purely the branch-currency gap, not a question about whether this edit is
authorized in principle.

This stream's own open escalation, `SOW-7` (a separate, unresolved question about
`zeo-itam-autumn-2026` live-course sign-off), is unaffected by this filing — different course,
different failure mode, still open, not superseded by this SOW.

## CHANNEL AUDIT

All decisions and ruling-requests this session are filed in the SOW chain: yes. The only material
facts from this session — that the spawn message's stale-worktree diagnosis does not match disk,
that the real blocker is a sibling worktree's unpushed local branch, and that this stream is
escalating the cross-worktree merge decision rather than making it alone — are recorded in full
above, in this file, not left in any transcript.

**Blocks this rev:** the push (or an explicit Master-directed alternative) named in the fork above.
Next act: whichever seat can coordinate with the sibling worktree holding `f287436` on local
`main` (Master, per this stream's own escalation ladder — a little-Claude stream does not rule)
either confirms that worktree can push to `origin`, or directs a specific safe alternative,
citing it here to close this request; this stream then resumes the targeted-edit pipeline on both
`nebius-token-factory-in-production` lessons exactly as specified in the spawn message, with no
other change to that pipeline's instructions.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
