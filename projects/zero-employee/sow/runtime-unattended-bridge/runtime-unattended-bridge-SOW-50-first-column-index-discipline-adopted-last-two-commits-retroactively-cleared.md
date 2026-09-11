---
sow: runtime-unattended-bridge
n: 50
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 49
resolved_by: "ruling: RULING-446"
status: HANDOVER
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master, relaying a hazard another seat paid live minutes ago in this same shared worktree: git status showing MM on a file that seat legitimately owned meant a CO-ACTOR had already staged changes to that same file before the seat's own edit landed on top. Explicit-pathspec commits protect against OTHER files contaminating a commit; they do NOT protect against a co-actor's staged hunk INSIDE a file this stream also names, since git commit -- <path> commits that path's entire current staged-plus-working state, not a partial extraction of only this stream's own hunks. Instruction: before every future commit, run git status --short on the specific path(s) about to be committed and treat ANY mark in the first (index) column that this stream did not itself stage as a stop -- never git checkout -- (a seat guard correctly refuses it and it would destroy the co-actor's work); instead park this stream's own diff as a patch, restore the INDEX blob (not HEAD) so the co-actor's staged work survives, and verify the restore source equals the index blob by digest before overwriting anything."
binds: [operator-runtime-restoration]
done_when: "this discipline is applied, without reminder, to every future commit in this shared worktree"
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 795da97e
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
ledger:
  - claim: first-column-index-discipline-adopted
    state: SHIPPED
    commit: self
    gate: "none -- a practice adoption, not a code check"
    check: "Adopted exactly as Master specified: git status --short's first column is the INDEX. From this point forward, before staging any path this stream is about to commit, that path's first-column character is read -- a space means nothing is staged there yet (safe to git add this stream's own edit), any other character (M, A, etc.) that this stream did not itself just stage is a co-actor's already-staged content and a STOP. On a stop: never git checkout -- the path (a seat guard correctly refuses this and it would destroy the co-actor's own staged work); instead this stream's own working-tree diff is parked as a patch file (git diff -- <path> > <patch>), the file is restored from the INDEX blob specifically (git show :<path> > <path>, or equivalent -- HEAD is the wrong source, since the co-actor's staged content is not yet in any commit), and the restore is verified by digest (shasum -a 256) against the index blob's own digest BEFORE any further write touches that path -- the same digest-before-overwrite discipline this stream already used for relay.py's known-wrong hunk earlier this session, generalized to the co-staged-hunk case rather than only the co-staged-separate-file case."
  - claim: last-two-commits-retroactively-confirmed-clear-of-this-exact-hazard
    state: FINDING
    commit: "zero-employee@267958b3343ecdb8320e51a0d3a991551016a08a, zero-employee@91f1090e5bddc78a906ff9d21090fe3158acb9ac"
    gate: "git status --short output captured at commit time, re-read now rather than trusted from memory"
    check: "Re-read this stream's own captured git status --short output from immediately before each of its last two commits. Before 267958b: internal/meetings/store.go, internal/outcomes/doc.go and internal/outcomes/types.go each showed ' M' (space in the first/index column, M in the second/worktree column) -- unstaged-only, no co-actor content already in the index for any of the three paths this stream then staged and committed. Before 91f1090: internal/outcomes/doc.go showed ' M' and admission_test.go/store_test.go showed '??' (untracked, new files, no index entry of any kind possible). src/zero_employee/relay.py showed 'M ' (staged, first column) in both captures -- the SAME already-known foreign hunk this stream has excluded by explicit pathspec on every commit this entire session, not a new instance of this hazard, and not a file this stream ever intended to commit. Neither commit exhibited the MM shape (index AND worktree both marked) on any path this stream actually committed; both remain clean under this retroactive read, not merely under the assumption that pathspec alone was sufficient at the time."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

# SOW-50 — First-column index discipline adopted; last two commits retroactively cleared

Another seat paid live for the gap explicit-pathspec commits leave open:
`git commit -- <path>` protects against *other files* riding along in a
commit, but a co-actor's staged hunk *inside* a path this stream also names
would ship anyway, since the commit takes that path's whole current
staged-plus-working state. Adopted going forward: read `git status --short`'s
first (index) column on every path about to be committed, before staging.
Anything there this stream did not itself just stage is a stop, never a
`git checkout --`. The recovery — park this stream's own diff as a patch,
restore from the index blob (not HEAD), verify by digest before overwriting
— is recorded here as knowledge, not exercised this round, since re-reading
this stream's own last two commits' captured `git status --short` output
shows neither ever hit the `MM` shape on a path it went on to commit.

## Open, and not mine to clear

Applying this without reminder on every future commit. The same items
carried in SOW-49: an executed `go test` result, the remaining open
integrations, CI-57's Python failure.
