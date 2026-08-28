---
sow: unit-7-workspaces
n: 8
rev: a
schema_rev: 17
project: sovereign-agent
incarnation: a6dae44d
created: '2026-08-28'
updated: '2026-08-28'
supersedes: 7
status: SHIPPED
lifecycle: DECISION-RECORD
requested_by: "Master's spawn message this session, citing: (1) PR #29
  merged at sovereign-agent commit 26235956a0887753d8b10c04b0d4201a53b8cd04
  (Sparring approved the final round at head 774aa2b0, review id
  5047109929); (2) Sparring's post-merge, read-only acceptance-record audit,
  filed as GitHub comment id 5447432090 on PR #29 (authenticated
  profrod-ai, write permission confirmed live), verdict PASS at
  main = 26235956; (3) the Principal's own explicit acceptance message to
  Master, given directly in response to Master asking whether to accept
  Unit 7 -- per this project's standing rule that acceptance is never
  inferred from a green gate, a merged PR, or an audit pass, it arrives as
  an explicit message. The spawn message named this stream as the author
  of the status flip itself, per the audit comment's own words: 'The status
  flip itself is authored work -- Master/stream authors it, this seat
  co-signs the PR that carries it; Sparring does not author-and-co-sign.'"
done_when: "docs/v1-unit7-workspace-lifecycle.md's status header is changed
  from 'proposed for acceptance' to ACCEPTED, dated 2026-08-28, with
  authority: principal, and audit/accepted target both naming
  26235956a0887753d8b10c04b0d4201a53b8cd04; the audit's evidence (gate
  counts, property-block pass counts, budget-table double verification,
  credential-absence confirmation, pulse-cleanliness, named deferrals) is
  transcribed into the document accurately from the audit comment body,
  nothing invented; no file under src/ or tests/ is touched; the full gate
  (make verify) and scripts/verify_curriculum.py both re-run green after
  the edit; the change is committed on a fresh branch off sovereign-agent
  main and opened as a PR, not pushed to main directly and not merged by
  this stream."
restaufwand: "None on this stream's own initiative. The work-repo PR
  (zeroemployeeorg/sovereign-agent #30, branch
  unit-7/accept-status-flip) and this corpus PR are both left OPEN for
  Master to review and merge -- this stream does not have merge authority
  over either main. If Master or the operator finds the one-commit choice
  (audit target == accepted target) wrong on reflection, that is a fresh
  finding against this rev, not a silent edit."
next_three_acts:
- "Master reviews sovereign-agent PR #30 (commit f79145a on branch
  unit-7/accept-status-flip) against the actual audit comment
  (5447432090) and the Principal's acceptance message, and merges it to
  sovereign-agent main if it agrees the transcription is faithful and the
  one-commit reasoning holds"
- Master reviews and merges this corpus PR to zeroemployeeorg/org main,
  closing out the unit-7-workspaces SOW chain's final rev
- Once both merge, Unit 7 is ACCEPTED in both the work repo's
  documentation and the corpus's own record of the arc that got it there;
  no further action is owed on this stream unless a future round finds the
  status-flip PR's content wrong
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-7/accept-status-flip
last_head_sow_repo: cdeb3a6d
last_head_work_repo: f79145a5d064928efbb9ddfea3a8fd5a78c4fff3
issue_first: true
ledger:
- claim: audit-comment-read-live-and-verbatim-before-any-doc-edit
  state: SHIPPED
  commit: sovereign-agent@26235956a0887753d8b10c04b0d4201a53b8cd04
  check: 'Ran `gh api
    repos/zeroemployeeorg/sovereign-agent/issues/comments/5447432090
    --jq ".body"` against the live GitHub API before touching the doc.
    Confirmed the full body: verdict PASS at `main = 26235956` (PR #29''s
    merge commit); every command in the record''s own "How to check this
    document" section executed with exit codes read directly, no pipes;
    full gate 230 passed / 9 deselected; verify_source_budget.py and
    verify_curriculum.py both exit 0; Property 1-5 block pass counts 9,
    13, 6, 6, 4, all exit 0; budget table verified both directions (live
    run on main matches the final row byte-for-byte, historical baseline
    row re-verified in a worktree at 33e51d19); credential-absence
    confirmed (env grep empty, 9 deselected are exactly the Unit 12
    credentialed smokes); pulse occurrences all governing-ruling
    references or the explicit non-scope line; deferrals (Unit 8, 9, 12)
    named and claimed nowhere as done; six-round review narrative matches
    the filed chain on PR #29; and the closing statement that the status
    flip itself is authored work for Master/stream, co-signed by Sparring
    on the PR, not authored by Sparring.'
  gate: none -- a GitHub API read, verified live against the real comment
- claim: units-0-6-contract-precedent-read-for-header-shape-and-two-commit-reasoning
  state: SHIPPED
  commit: sovereign-agent@26235956a0887753d8b10c04b0d4201a53b8cd04
  check: 'Read docs/units-0-6-contract.md in full. Its header names an
    audit target (9c242828, where the audit found three
    CHANGES_REQUESTED verdicts outstanding) and a different accepted
    target (33e51d19, after remediation), with the document''s own stated
    reason: "Both are named because they are different commits ...
    naming it alone as the acceptance target would make a failing commit
    read as accepted." Unit 7''s situation is not that shape: all six
    review rounds and their fixes happened before merge, on PR #29''s
    branch; Sparring''s post-merge audit ran once against main at its
    head (26235956) and passed there, with no remediation step between
    audit and acceptance. Judgment made and stated in the document
    itself: one commit (26235956) serves as both audit target and
    accepted target, because there is no gap between them for two
    commits to bridge.'
  gate: none -- a precedent-reading and judgment call, recorded in the
    doc''s own prose per the task''s instruction to state which was
    chosen and why
- claim: status-header-flipped-and-audit-evidence-transcribed-accurately
  state: SHIPPED
  commit: sovereign-agent@f79145a5d064928efbb9ddfea3a8fd5a78c4fff3
  check: 'docs/v1-unit7-workspace-lifecycle.md''s header changed from
    "status: proposed for acceptance (...)" to "status: ACCEPTED,
    2026-08-28 (ratified as a contract 2026-08-28)", "authority:
    principal" added, "audit target" and "accepted target" both added
    naming 26235956a0887753d8b10c04b0d4201a53b8cd04 with the one-commit
    reasoning stated inline. A new "Acceptance audit at `26235956`"
    section transcribes the audit''s evidence list (gate counts,
    property-block counts, budget-table double verification,
    credential-absence, pulse-cleanliness, deferrals, review-chain match)
    directly from the comment body read above -- no claim added that the
    audit comment itself does not make. `git diff --stat` on the work
    repo confirms only docs/v1-unit7-workspace-lifecycle.md touched.'
  gate: 'git diff --stat (work repo): 1 file changed,
    docs/v1-unit7-workspace-lifecycle.md, 56 insertions(+), 3
    deletions(-) -- no src/, no tests/'
- claim: full-gate-and-curriculum-verify-still-green-after-doc-edit
  state: SHIPPED
  commit: sovereign-agent@f79145a5d064928efbb9ddfea3a8fd5a78c4fff3
  check: 'Ran `make verify` on the work repo after the edit: ruff format
    check (66 files already formatted), ruff check (all checks passed),
    mypy (no issues in 24 source files), pytest (230 passed, 9
    deselected), verify_runtime_dependencies.py (pydantic only),
    verify_source_budget.py (24/40, 4307/6000, 7/30 -- unchanged from the
    audit''s own live-run figures), sovereign-agent doctor, and a demo
    store run, all exit 0. Separately re-ran
    scripts/verify_curriculum.py directly per the task''s explicit
    instruction to confirm the doc change did not break a doc-linked
    check: "curriculum sound: 4 chapters, 4 exercises executed, all links
    resolve", exit 0.'
  gate: 'make verify: exit 0 (full output captured this session); python
    scripts/verify_curriculum.py: exit 0'
- claim: committed-on-fresh-branch-pr-opened-not-merged-by-this-stream
  state: SHIPPED
  commit: sovereign-agent@f79145a5d064928efbb9ddfea3a8fd5a78c4fff3
  check: 'Branched unit-7/accept-status-flip off sovereign-agent main at
    26235956 (clean, no uncommitted changes at start). Staged
    docs/v1-unit7-workspace-lifecycle.md by explicit pathspec (`git add
    docs/v1-unit7-workspace-lifecycle.md`), committed as f79145a, pushed,
    and opened zeroemployeeorg/sovereign-agent PR #30 against main via
    `gh pr create`. Not pushed to main directly. Not merged by this
    stream -- left open for Master.'
  gate: 'gh pr create exit 0, returned
    https://github.com/zeroemployeeorg/sovereign-agent/pull/30; git log
    confirms f79145a on unit-7/accept-status-flip, main untouched at
    26235956'
open_questions: []
binds: []
---

# Unit 7: status flip to ACCEPTED

## What this rev is

The narrow, status-only documentation change the six-round review chain
(SOW-01 through SOW-07 on this stream) was building toward. PR #29 merged
Unit 7 into `sovereign-agent` main at `26235956` after Sparring's final
approval (review id 5047109929, head `774aa2b0`). Sparring then ran a
separate, read-only acceptance-record audit against merged main and filed
a PASS verdict as GitHub comment id 5447432090 on PR #29. Master then asked
the Principal directly whether to accept Unit 7, and the Principal said
yes.

Per the audit comment's own closing words, quoted here because they are
the reason this rev exists rather than a further Sparring action: "The
status flip itself is authored work -- Master/stream authors it, this seat
co-signs the PR that carries it; Sparring does not author-and-co-sign."
This SOW is that authored flip.

## The one-commit-vs-two-commit judgment call

`docs/units-0-6-contract.md` names two different commits in its header --
an **audit target** (`9c242828`, where the audit found three
`CHANGES_REQUESTED` verdicts still outstanding) and a different
**accepted target** (`33e51d19`, reached only after those three were
remediated and re-reviewed) -- and states its own reason: naming the
failing commit alone as "the acceptance target" would make a failing
commit read as accepted.

Unit 7 does not have that shape. All six review rounds and every fix they
produced happened *before* merge, on PR #29's own branch (SOW-01 through
SOW-07 record each round). Sparring's acceptance-record audit ran *after*
merge, once, against `main` at its head (`26235956`), and passed there on
first read -- no `CHANGES_REQUESTED`, no remediation step between the
audit and the acceptance it supports. There is no gap for two commits to
bridge. This rev therefore names `26235956a0887753d8b10c04b0d4201a53b8cd04`
as both the audit target and the accepted target, with the reasoning
stated inline in the document itself so a future reader does not have to
re-derive why Unit 7's header differs in shape from the Units 0-6
precedent it otherwise mirrors.

## The arc this closes out

- SOW-01/02: implementation and an early falsification fix.
- SOW-03/04 (two variants each, reflecting mid-chain renumbering as
  findings arrived): review round two's four P1 findings, and finding B3
  from round three.
- SOW-05: round four's C1/C2 findings (recreate-fresh at allocation time).
- SOW-06: a scope-decline rev -- an unattributed, out-of-band claim about
  mid-execution replacement was checked against the authenticated PR
  record and correctly declined rather than built on, per that rev's own
  discipline.
- SOW-07: round five's E1 finding (a false completeness comment, fixed by
  refusing the shape explicitly).
- PR #29 merged at `26235956` after Sparring's final approval.
- Sparring's post-merge acceptance-record audit: PASS (comment 5447432090).
- The Principal's explicit acceptance message to Master.
- This rev: the authored status flip, `docs/v1-unit7-workspace-lifecycle.md`
  now reads `ACCEPTED`, `authority: principal`, both targets naming
  `26235956`.

## Where the work lives

- `zeroemployeeorg/sovereign-agent` PR #30, branch
  `unit-7/accept-status-flip`, commit `f79145a`. Open, not merged by this
  stream.
- This corpus PR, branch `unit-7-workspaces/sow-08-accepted-status-flip`.
  Open, not merged by this stream.
