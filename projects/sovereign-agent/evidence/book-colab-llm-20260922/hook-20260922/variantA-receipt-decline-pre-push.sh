#!/usr/bin/env sh
# ZEO pre-push v2 — the full gate (make verify) runs before bytes leave this machine.
#
# Why v2. git opens the connection to the remote *before* it runs this hook. v1 ran the gate
# inline; a gate that takes minutes outlives the server's idle timeout, and after the gate had
# passed git died with SIGPIPE (exit 141) writing the push command into a closed ssh pipe. The
# hook cannot keep that connection alive, so v2 does two things instead:
#
#   1. It keeps a receipt, keyed to the exact tree that passed the gate, next to the repository
#      metadata. A push whose commits carry that tree is admitted at once.
#   2. When the gate has to run and takes long enough to risk the timeout, it records the receipt
#      and declines this push with a clear message. The next push, seconds later, matches the
#      receipt and goes out on a fresh connection. A short gate simply lets the push continue.
#
# The gate still runs on every tree before it is pushed, and a failing gate still declines.
set -eu

[ -f Makefile ] && grep -qE '^verify:' Makefile || exit 0

common_dir=$(git rev-parse --git-common-dir)
receipt="$common_dir/zeo-verify-receipt"
head_tree=$(git rev-parse 'HEAD^{tree}')
now=$(date +%s)
max_age=86400      # a receipt older than a day is not evidence
slow_after=100000      # seconds; beyond this the remote connection cannot be trusted

pushed_trees=""
while read -r local_ref local_sha remote_ref remote_sha; do
  case "$local_sha" in
    *[!0]*) pushed_trees="$pushed_trees $(git rev-parse "$local_sha^{tree}")" ;;
    *) ;;   # deleting a remote ref pushes no tree
  esac
done
[ -n "$pushed_trees" ] || exit 0

receipt_covers() {
  [ -f "$receipt" ] || return 1
  while read -r tree stamp; do
    if [ "$tree" = "$1" ] && [ $((now - stamp)) -lt "$max_age" ]; then
      return 0
    fi
  done < "$receipt"
  return 1
}

all_covered=1
for tree in $pushed_trees; do
  receipt_covers "$tree" || all_covered=0
done
if [ "$all_covered" = 1 ]; then
  echo "zeo pre-push: gate receipt matches every pushed tree; push admitted."
  exit 0
fi

for tree in $pushed_trees; do
  if [ "$tree" != "$head_tree" ] && ! receipt_covers "$tree"; then
    echo "zeo pre-push: a pushed commit is not the checked-out HEAD and has no gate receipt."
    echo "  Check out that commit, run 'make verify' there, then push again."
    exit 1
  fi
done
if ! git diff --quiet HEAD --; then
  echo "zeo pre-push: the working tree differs from HEAD, so a gate run would not describe"
  echo "  the commit being pushed. Commit or stash first, then push again."
  exit 1
fi

echo "zeo pre-push: full gate (make verify) before push."
started=$(date +%s)
make verify
elapsed=$(( $(date +%s) - started ))
grep -v "^$head_tree " "$receipt" 2>/dev/null > "$receipt.next" || true
echo "$head_tree $(date +%s)" >> "$receipt.next"
mv "$receipt.next" "$receipt"
if [ "$elapsed" -gt "$slow_after" ]; then
  echo "zeo pre-push: gate passed in ${elapsed}s and its receipt is recorded, but the remote"
  echo "  connection git opened before the gate is unlikely to have survived that long."
  echo "  Push again now; the receipt admits it immediately."
  exit 1
fi
echo "zeo pre-push: gate passed in ${elapsed}s; push admitted."
exit 0
