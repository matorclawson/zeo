---
sow: course-resources
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-26
updated: 2026-08-26
supersedes:
status: HELD
lifecycle: DESIGN-MEMO
requested_by: "RULING-216, preserving RULING-215 sections 5-6a"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai-resources
work_worktree: /Users/rodbot/code/profrodai/worktrees/profrodai-resources
branch: stream/course-resources
issue_first: true
done_when: "the public profrodai-resources repository has a reviewable initial ignore contract, courses/agentic-coding-with-cursor/order-api is runnable against the taught setup, the affected lessons contain a real repository link and setup step, and the repository plus profrod-site gates pass"
restaufwand: 8
---

# CHARTER SOW-1 — Give the Cursor course its real public example repository

RULING-216 preserves RULING-215's direction: `order-api` is not a missing link but a repository
that was never shipped. This stream creates the public `profrodai-resources` repository, organised
by course, with the Cursor course's runnable `order-api` example and a reviewable initial
`.gitignore` that excludes agent exhaust and credentials.

The literal initial commit contains **only `README.md` and the required `.gitignore`**: no course
source, generated output, or agent-exhaust files. That keeps the safety contract reviewable at
repo birth while preserving the separate rule that all real course resources land by pull request.
Before the initial push, the stream records a zero count of tracked agent-exhaust paths. It then
adds the real setup/link step between lessons 02 and 04 without silently rewriting the rest of the
course.

The resource repository and site-linking work require separate repository gates. The next SOW
names both commits and both checks rather than claiming a cross-repository result from one signal.

**Held state:** this charter is a resting assignment, not an active execution claim. It remains
HELD until the project Master provisions and assigns the stream.

— PROFROD Master, 2026-08-26.
