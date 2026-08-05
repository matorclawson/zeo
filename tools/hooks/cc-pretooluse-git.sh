#!/usr/bin/env bash
# PreToolUse:Bash (RULING-206). Warns BEFORE a git commit/push runs.
# PAID (c591b46): a bare `git commit` shipped 22 foreign staged renames under a directive's
# message. PAID (18 ghosts): requested_by cited from memory, four by the seat that gated it.
# ADVISORY, not blocking - the git pre-commit hook is the real gate and binds every commit
# including the operator's. This surfaces the problem one step EARLIER, where it is cheapest.
set -uo pipefail
INPUT=$(cat 2>/dev/null || true)
case "$INPUT" in
  *"git commit"*|*"git push"*) ;;
  *) exit 0 ;;
esac
echo "--- ZEO pre-git check ---" >&2
CROSS=$(git diff --cached --name-only 2>/dev/null | grep -oE '(^|/)sow/[^/]+/' | sort -u | wc -l | tr -d ' ')
if [ "${CROSS:-0}" -gt 1 ]; then
  echo "WARNING: staged set spans $CROSS stream directories." >&2
  git diff --cached --name-only 2>/dev/null | head -8 >&2
  echo "Commit BY EXPLICIT PATHSPEC: git commit -m \"...\" -- <path>" >&2
fi
case "$INPUT" in
  *"git commit"*)
    case "$INPUT" in
      *" -- "*) ;;
      *) echo "WARNING: no explicit pathspec (-- <path>). A bare commit ships the whole index." >&2 ;;
    esac
  ;;
esac
exit 0
