#!/usr/bin/env sh
# ZEO pre-push v2 — the full gate (make verify) runs before bytes leave this machine.
#
# Why v2. git opens the transport to the remote *before* running this hook and writes the push
# command into it afterwards. The gate takes about six minutes, and over SSH without keepalives
# that write landed in a pipe whose far end had gone: git died of SIGPIPE (exit 141) *after* a
# passing gate, which reads as "the gate failed" and invites --no-verify.
#
# The cause is the idle SSH connection, not the gate's duration, so the fix belongs in the SSH
# configuration and not here. `~/.ssh/config` now carries, for github.com:
#
#   ServerAliveInterval 30
#   ServerAliveCountMax 40
#   TCPKeepAlive yes
#
# Measured on this machine: with those options an SSH push survives a 376-second gate and
# completes; without them it dies at 141. An HTTPS push survives either way.
#
# This hook therefore stays what it always was, a gate, and adds two things:
#   1. It checks that the configuration above is in place and says so if it is not, rather than
#      letting a six-minute gate end in a misleading SIGPIPE.
#   2. It records a receipt keyed to the tree that passed, so an immediate retry (or a push of
#      the same tree to a second remote) is admitted without running the gate twice.
set -eu

[ -f Makefile ] && grep -qE '^verify:' Makefile || exit 0

remote_url=${2:-}
common_dir=$(git rev-parse --git-common-dir)
receipt="$common_dir/zeo-verify-receipt"
head_tree=$(git rev-parse 'HEAD^{tree}')
now=$(date +%s)
max_age=86400   # a receipt older than a day is not evidence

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

# An SSH push is about to sit idle for the length of the gate. Refuse to start rather than fail
# with SIGPIPE at the end of one.
case "$remote_url" in
  ssh://*|*@*:*) ssh_host=$(printf '%s' "$remote_url" | sed -e 's|^ssh://||' -e 's|^[^@]*@||' -e 's|[:/].*$||') ;;
  *) ssh_host="" ;;
esac
case "$remote_url" in *://*) case "$remote_url" in ssh://*) ;; *) ssh_host="" ;; esac ;; esac
if [ -n "$ssh_host" ] && command -v ssh >/dev/null 2>&1; then
  alive=$(ssh -G "$ssh_host" 2>/dev/null | awk '/^serveraliveinterval /{print $2}')
  if [ -z "$alive" ] || [ "$alive" = 0 ]; then
    echo "zeo pre-push: $ssh_host has no ServerAliveInterval, so the connection git opened for"
    echo "  this push will be idle for the whole gate and the push can die of SIGPIPE after it"
    echo "  passes. Add to ~/.ssh/config:"
    echo
    echo "    Host $ssh_host"
    echo "      ServerAliveInterval 30"
    echo "      ServerAliveCountMax 40"
    echo "      TCPKeepAlive yes"
    echo
    echo "  Then push again. (Pushing over https:// also works without this.)"
    exit 1
  fi
fi

echo "zeo pre-push: full gate (make verify) before push."
started=$(date +%s)
make verify
elapsed=$(( $(date +%s) - started ))
grep -v "^$head_tree " "$receipt" 2>/dev/null > "$receipt.next" || true
echo "$head_tree $(date +%s)" >> "$receipt.next"
mv "$receipt.next" "$receipt"
echo "zeo pre-push: gate passed in ${elapsed}s; push admitted."
exit 0
