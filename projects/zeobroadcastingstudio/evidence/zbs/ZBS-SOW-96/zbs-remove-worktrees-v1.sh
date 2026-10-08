#!/bin/bash
# zbs-remove-worktrees-v1.sh: for Rod to run, whenever he likes (adviser note r16 §2, org-zeroemployeeorg#735 6052205440).
#
# ZBS registered worktrees in Rod's checkout, which ruling r1 §6 keeps Rod's. This script removes the ones that are safe
# to remove, and only those. For each worktree it checks:
#   - the worktree exists and is registered in Rod's repository;
#   - it is clean: `git status --porcelain` prints nothing (untracked files count);
#   - nothing in it is unpushed: `git log HEAD --not --remotes` prints nothing;
#   - the repository has no stash (stashes are shared by every worktree; with any stash present, nothing is removed).
# A worktree that passes is removed with `git worktree remove` (no --force, so git refuses it too if anything changed).
# A worktree that fails is kept, and the reason is printed. Nothing else in the repository is touched: no prune, no
# branch deletion, no change to HEAD, branches or working tree. The only network act is `git fetch origin` (no prune),
# so "pushed" is judged against the remote as it is now.
#
# Usage:  bash zbs-remove-worktrees-v1.sh            remove what passes
#         bash zbs-remove-worktrees-v1.sh --check    only report; remove nothing
set -u
REPO=/Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio
CHECK_ONLY=0; [ "${1:-}" = "--check" ] && CHECK_ONLY=1
WORKTREES=(
  /Volumes/ZeoWork/tmp/zbs/assets-zbs/.engine
  /Volumes/ZeoWork/tmp/zbs/r41-38
  /Volumes/ZeoWork/tmp/zbs/verify-main-3b16cf4
  /Volumes/ZeoWork/tmp/zbs/verify-pr-43b283e
  /Volumes/ZeoWork/tmp/zbs/wt-dryrun
  /Volumes/ZeoWork/tmp/zbs/wt-ecamm
  /Volumes/ZeoWork/tmp/zbs/wt-jev
  /Volumes/ZeoWork/tmp/zbs/wt-mcp2
  /Volumes/ZeoWork/tmp/zbs/wt-series
  /Volumes/ZeoWork/tmp/zbs/wt-split
  /Volumes/ZeoWork/tmp/zbs/wt-screensaver
)

[ -d "$REPO/.git" ] || { echo "STOP: $REPO is not a git checkout"; exit 1; }
echo "Fetching origin (no prune) so 'pushed' is judged against the remote as it is now…"
git -C "$REPO" fetch -q origin || { echo "STOP: could not fetch origin; nothing removed"; exit 1; }
if [ -n "$(git -C "$REPO" stash list)" ]; then
  echo "STOP: the repository has stashes (shared by every worktree); nothing removed:"; git -C "$REPO" stash list; exit 1
fi
registered=$(git -C "$REPO" worktree list --porcelain | sed -n 's/^worktree //p')
removed=0; kept=0
for wt in "${WORKTREES[@]}"; do
  if ! printf '%s\n' "$registered" | grep -qxF "$wt"; then echo "SKIP   $wt: not registered (already removed?)"; continue; fi
  if [ ! -d "$wt" ]; then echo "KEPT   $wt: registered but the folder is missing; left for Rod to inspect"; kept=$((kept+1)); continue; fi
  dirty=$(git -C "$wt" status --porcelain 2>&1)
  if [ -n "$dirty" ]; then echo "KEPT   $wt: not clean:"; printf '%s\n' "$dirty" | sed 's/^/         /' | head -10; kept=$((kept+1)); continue; fi
  unpushed=$(git -C "$wt" log --oneline HEAD --not --remotes 2>&1)
  if [ -n "$unpushed" ]; then echo "KEPT   $wt: commits not on the remote:"; printf '%s\n' "$unpushed" | sed 's/^/         /' | head -10; kept=$((kept+1)); continue; fi
  where="$(git -C "$wt" branch --show-current)"; where="${where:-detached at $(git -C "$wt" rev-parse --short HEAD)}"
  if [ $CHECK_ONLY = 1 ]; then echo "PASSES $wt ($where)"; continue; fi
  if git -C "$REPO" worktree remove "$wt"; then echo "REMOVED $wt ($where)"; removed=$((removed+1))
  else echo "KEPT   $wt: git refused the removal (see above)"; kept=$((kept+1)); fi
done
echo "Done: $removed removed, $kept kept."
