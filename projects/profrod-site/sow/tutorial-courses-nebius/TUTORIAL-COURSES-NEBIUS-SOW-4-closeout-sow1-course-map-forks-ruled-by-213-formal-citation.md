---
sow: tutorial-courses-nebius
project: profrod-site
rev: a
n: 4
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 3
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "sow-lint --triage / --inbox, run 2026-08-21 by the successor Master session: SOW-1
  (course-map proposal, RULING-REQUESTED 2026-08-20) still shows truly OPEN despite the course
  being complete on disk and its forks ruled — the same mechanical-citation gap class
  content-persona-review SOW-54/SOW-56 document."
resolved_by: "ruling: RULING-213"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_sow_repo: '2363634'
last_head_work_repo: '2700646'
standdown_cause: SCOPE-COMPLETE
standdown_ground: "SOW-3's own done_when is MET (all four lessons shipped >= 89, currency review
  run, its one STALE finding fixed and re-verified) with restaufwand 0; this filing adds no work,
  it adds the formal citation that lets the inbox see the closure that already happened."
done_when: "sow-lint --inbox tutorial-courses-nebius shows 0 truly open — verified by actually
  re-running the inbox after this file lands on disk, before push, and re-verified after push
  against origin/main, not assumed from the diff."
restaufwand: "none. SOW-3 already names the only conditional futures (a fifth lesson if a real
  fine-tuning receipt ever surfaces; a courses-listing/nav wire-up), both explicitly outside this
  stream's charter."
ledger:
  - claim: sow1-forks-verified-actually-ruled-and-course-verified-complete-on-disk
    state: FINDING
    commit: "n/a — read-only verification, this session; this SOW's own commit is the record"
    check: "Read RULING-213 (org, projects/profrod-site/ruling/, ACTIVE, binds
      tutorial-courses-nebius): the operator's own direct calls close SOW-1's forks —
      relationship_since stays 2026-08-20, lesson 05 (dedicated endpoints) cut; SOW-3 further
      records lesson 03 (fine-tuning) cut under RULING-213 s2's own pre-authorization after a
      receipt recon found no first-party receipt. Verified on disk this session:
      content/courses/nebius-token-factory-in-production/lessons/ holds exactly the ruled
      4-lesson shape (00-week-0, 01, 02, 03-reading-the-model-catalog), matching SOW-3's SHIPPED
      ledger and its done_when: MET, restaufwand 0."
    gate: "direct Read of RULING-213 and SOW-3, plus ls of the course's lessons/ dir on disk,
      this session"
  - claim: sow1-closed-mechanically-by-this-filing
    state: FINDING
    commit: "this SOW's own landing commit in profrodai/org"
    check: "This file's resolved_by carries the valid ruling: RULING-213 form; per RULING-331's
      chain-walk (the mechanism content-persona-review SOW-56 documents from the tool's own
      source), SOW-1 — the chain's only unresolved ask — adopts it, and the inbox attribution
      (<- ruling: RULING-213) is exactly the ruling that in fact answered it. Behavioural
      verification per done_when: the inbox re-run's output, not this paragraph."
    gate: "sow-lint --inbox tutorial-courses-nebius, re-run after landing and again after push,
      this session"
---

# TUTORIAL-COURSES-NEBIUS SOW-4 — closeout: SOW-1's course-map forks were ruled by RULING-213; the formal citation the inbox needed

**Created:** 2026-08-21 · **Status:** `CLOSEOUT` · **Supersedes:** SOW-3 (as chain tail only —
SOW-3's record stands in full).

Filed by the successor Master session, 2026-08-21, as an administrative closure in this stream's
chain. Cites: `RULING-213` (the relieving ruling — both of SOW-1's live forks closed by the
operator's own direct calls), `SOW-3` (the chain's completion record, done_when MET),
`content-persona-review-SOW-56` (the tool-source finding this filing applies).

## 1 — WHY A FOURTH SOW EXISTS FOR A FINISHED COURSE

No work was open. `sow-lint --inbox tutorial-courses-nebius` nevertheless showed SOW-1 truly
OPEN, because no rev in this chain carried a valid-form `resolved_by:` for the chain-walk to
adopt — SOW-3 cites RULING-213 throughout its prose and ledger, but its frontmatter has no
`resolved_by:` field at all. A board row that says a ruling is owed when none is, is a false
signal the fleet pays for on every triage read. This filing is the one-field fix: a resting-state
closeout whose `resolved_by: "ruling: RULING-213"` names the ruling that actually answered
SOW-1's forks, in the exact form the tool verifies against disk.

## 2 — THE SUBSTANCE, FOR A READER LANDING HERE FIRST

- **SOW-1** proposed the course map and named its forks rather than guessing.
- **RULING-213** closed the two live forks with the operator's own direct calls
  (`relationship_since: 2026-08-20` confirmed; dedicated-endpoints lesson cut, matching the NIM
  precedent), and pre-authorized the same cut-not-flag logic for the fine-tuning lesson if its
  receipt recon came up empty.
- **SOW-2/SOW-3** shipped the course: relationship-disclosure infrastructure built and tested,
  4 lessons at >= 89, fine-tuning lesson cut after an exhaustive no-receipt recon, adversarial
  currency review run by a fresh seat, its one STALE finding fixed and verified end-to-end.

Nothing in this filing changes any of that; it makes the record's closure visible to the
instrument that reports it.

## CHANNEL AUDIT

The RULING-213 read, the on-disk 4-lesson verification, and the mechanical-closure mechanism are
all cited above with their grounds; the inbox re-run before and after push is the verdict this
filing is graded on.

— successor Master session, acting for the tutorial-courses-nebius chain, 2026-08-21.
