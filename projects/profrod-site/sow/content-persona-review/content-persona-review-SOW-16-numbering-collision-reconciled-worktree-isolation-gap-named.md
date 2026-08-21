---
sow: content-persona-review
project: profrod-site
rev: a
n: 16
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 15
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: false
requested_by: "Master's own dispatch decision, this session, 2026-08-21: 9 concurrent
  zeo-stream agents were launched via Agent isolation:'worktree' to run Tier-1 hook-fix
  work across 9 courses in parallel, following the operator's explicit request (mid-session)
  to actually parallelize this batch rather than run it course-by-course. Each agent
  correctly received its own isolated git worktree for the profrod-site (work_repo) content
  tree, preventing any collision on lesson files. Master did NOT provide equivalent
  isolation for org (sow_repo), the corpus directory every stream also writes SOW filings
  into — that directory has no worktree mechanism applied to it at all, git or otherwise,
  so all 9 concurrent streams shared one working tree and one index for their SOW filings."
resolved_by: "self — Master reconciled directly this session, no ruling needed; this is a
  mechanical/numbering correction, not a judgment call, per RULING-041's own precedent for
  flat-counter collisions under concurrent writers"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
done_when: "satisfied by this filing: the SOW chain is a clean, gapless, uniquely-numbered
  sequence from n:1 through n:16 with no duplicate numbers and a correct supersedes chain,
  every renumbered file's content is verifiably unchanged from its original filing (only
  n:/supersedes: frontmatter and a renumbered_note were touched), sow-lint doctor passes
  clean on every touched file, and the root cause (no isolation on the shared corpus
  directory under concurrent stream dispatch) is named so a future Master does not
  reintroduce it at the same scale without a mitigation."
ledger:
  - claim: collision-diagnosed-and-scoped
    state: SHIPPED
    commit: "n/a — read-only diagnosis, this session"
    check: "Direct `command ls` of projects/profrod-site/sow/content-persona-review/ and
      `git log --oneline` on the org repo confirmed two distinct pairs of duplicate-numbered
      files: two files both claiming n:11 (why-agents-fail lesson 08 hook fix, and
      nvidia-nim-in-production lesson 03 hook fix), and two files both claiming n:12
      (the zeo-itam-autumn-2026 live-course sign-off record, and the
      agentic-coding-with-cursor lessons 06/08 hook fix). All four files' actual content
      was independently verified as real, distinct, non-duplicated work — the collision is
      purely a numbering artifact from concurrent filing into a shared, non-isolated
      directory, not duplicated or lost work."
    gate: "direct ls + git log inspection this session"
  - claim: root-cause-identified
    state: SHIPPED
    commit: "n/a — analysis, this session"
    check: "Master dispatched 9 zeo-stream agents concurrently via Agent(isolation:'worktree'),
      one per course, for Tier-1 hook-fix work. The 'worktree' isolation mechanism creates a
      separate git worktree per agent for the REPO NAMED IN THE TOOL CALL'S CONTEXT — in this
      session that is profrod-site (work_repo), the content tree. org (sow_repo), the corpus
      where every stream also files its own SOW record, is a SIBLING directory outside that
      repo entirely and received no isolation of any kind. All 9 concurrent streams therefore
      shared one working directory and one git index for their SOW filings, causing real
      numbering collisions and at least one instance (confirmed by a sibling stream's own
      report) of one stream's `git add`/commit sweeping up another stream's staged-but-
      uncommitted file into its own commit. Multiple streams independently observed and
      correctly flagged this live during the session (their own reports cite RULING-041's
      occupancy-hazard precedent) rather than attempting to unilaterally resolve it — that
      restraint was correct; reconciliation is a Master-level act, not a stream's."
    gate: "cross-referenced against multiple independent stream reports this session, all
      converging on the same diagnosis"
  - claim: renumbered-cleanly-no-content-lost
    state: SHIPPED
    commit: "this commit"
    check: "The two later-landing duplicates were renamed and renumbered into the next free
      slots: the nvidia-nim-in-production filing moved from n:11 to n:14 (supersedes updated
      6 -> 13 to preserve linear chain order matching actual commit landing order), and the
      agentic-coding-with-cursor filing moved from n:12 to n:15 (supersedes updated 12 -> 14).
      Both files' substantive content (findings, ledger entries, evidence) is byte-identical
      to the original filing except for the frontmatter n:/supersedes: fields and one added
      renumbered_note field explaining the change, per this corpus's own no-historical-
      mutation discipline (the ORIGINAL claims and evidence are not rewritten, only the
      chain-position metadata). SOW-14 also had a lifecycle enum error (WORK-RECORD, not a
      valid value) caught and corrected to CLOSEOUT-RECORD during this reconciliation --
      a pre-existing defect in the original filing, not introduced by the renumbering.
      `sow-lint doctor` run against both renumbered files this session: both now report
      SOW READY with zero errors."
    gate: "direct sow-lint doctor run against both files, this session, output captured
      above; diff review confirming only frontmatter fields changed"
mitigation_for_future_sessions: "A future Master dispatching N>1 concurrent zeo-stream
  agents that will EACH file into the same SOW chain should do one of: (a) have each stream
  file into its own uniquely-named SOW file with a Master-assigned number reserved before
  dispatch (avoids the race entirely), (b) have streams report their filing content back to
  Master without writing to the shared corpus themselves, letting Master file sequentially
  after collecting all results, or (c) if the corpus tooling gains worktree-style isolation
  for the sow_repo (as at least two streams suggested this session), use it. This SOW does
  not mandate which — naming the options for whoever hits this next, not deciding it now."
---

# content-persona-review SOW-16 — numbering collision reconciled, root cause named

## What happened

Master dispatched 9 `zeo-stream` agents concurrently, each in an isolated `profrod-site`
worktree, to run Tier-1 hook-fix work (per `SOW-6`'s operator-approved strategy) across 9
different courses at once — the operator had explicitly asked for real parallelism rather
than a course-by-course sequential pattern. The worktree isolation correctly prevented any
collision on the actual content files being edited. It did **not** extend to the `org`
corpus directory, which every one of those 9 streams also writes its own SOW filing into —
that directory is a sibling of `profrod-site`, entirely outside the isolated repo, shared
and unprotected across all 9 concurrent writers.

The result: two pairs of duplicate SOW numbers landed in this chain (`n:11` claimed by both
the `why-agents-fail` and `nvidia-nim-in-production` filings; `n:12` claimed by both the
`zeo-itam-autumn-2026` live-course sign-off and the `agentic-coding-with-cursor` filing).
Multiple streams independently discovered this mid-session and handled it exactly right —
flagging it for Master rather than trying to unilaterally force a resolution into contested
shared state, several explicitly citing `RULING-041`'s prior occupancy-hazard precedent as
the reason to back off rather than push through.

## What this SOW does

Reconciles the chain: the two later-landing files (by actual git commit order) are renamed
and renumbered to the next free slots (`n:14`, `n:15`), their `supersedes` fields corrected
to match real chain order, and one pre-existing frontmatter defect (an invalid `lifecycle`
enum value on the nvidia-nim filing, unrelated to the renumbering itself) is fixed. No
content, finding, or evidence in either file was altered — only chain-position metadata.

## What this SOW does not do

Does not touch any content file. Does not re-litigate any Tier-1 finding or fix. Does not
mandate a specific fix for future concurrent corpus writes — three options are named as
`mitigation_for_future_sessions` above, left as a future Master's or the operator's choice,
not decided here as binding process.

## CHANNEL AUDIT

The collision, its root cause, and the reconciliation are all filed here in full — this was
diagnosed from direct `ls`/`git log` inspection and multiple independent stream reports
converging on the same finding, not asserted from memory or left only in this session's own
chat transcript.

— Master, 2026-08-21, reconciling a dispatch-time gap of its own making.
