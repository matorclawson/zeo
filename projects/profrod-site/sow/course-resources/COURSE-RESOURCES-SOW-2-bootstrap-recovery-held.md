---
sow: course-resources
project: profrod-site
rev: b
n: 2
schema_rev: 17
created: 2026-08-26
updated: 2026-08-26
supersedes: a
status: HELD
lifecycle: SELF-CORRECTION
requested_by: "operator: profrodai-resources PR #1 Sparring review, 2026-08-26"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai-resources
work_worktree: /Users/rodbot/code/profrodai/profrodai-resources
branch: stream/course-resources-content
issue_first: true
done_when: "PR #1 truthfully records the README-and-LICENSE bootstrap, .gitignore is the first content-PR diff before resource code merges, git ls-files reports zero agent-exhaust paths, and make verify passes"
restaufwand: 3
abweichung: DISCOVERED-WORK
---

# SOW-2 — Bootstrap recovery is forward, never a fabricated initial commit

The review of `profrodai-resources` PR #1 measured the actual bootstrap: commit `78fad1d` contains
`README.md` and `LICENSE`, not `.gitignore`. SOW-1's literal-initial-commit statement was therefore
false for this already-created repository. This revision corrects the record rather than rewriting
published main history.

RULING-216 Amendment A2 sets the recovery: `.gitignore` remains the first content-PR diff and is
reviewed before the resource code merges; its comments and PR explanation must say that, not claim
it was initial. The literal-initial-commit rule applies prospectively to the next repository birth.

The PR also needs the mandated root `make verify` contract. Until its green output and the zero
tracked agent-exhaust count are attached to PR #1, this stream remains HELD. No content claim is
advanced by this correction.

— PROFROD Master, 2026-08-26.
