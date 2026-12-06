#!/bin/bash
# zclaude <name> <directory> [gh-seat] [claude arguments...]  — start Claude Code with temp files on ZeoWork
# v2 (2026-09-25, elders): identical to v1 (sha256 7612aefc…a7bbae) except that arguments after the
#   seat are passed to claude, for example: --resume <session-id>. If the third argument starts
#   with "-", there is no seat and every argument from the third on goes to claude.
set -u
NAME=${1:?usage: zclaude <name> <dir> [gh-seat] [claude args]}; DIR=${2:?usage: zclaude <name> <dir> [gh-seat] [claude args]}; SEAT=${3:-}
case "$SEAT" in -*) SEAT=""; shift 2;; *) if [ $# -ge 3 ]; then shift 3; else shift 2; fi;; esac
mount | grep -q ' on /Volumes/ZeoWork ' || { echo "FAIL: ZeoWork is not mounted"; exit 1; }
REAL=$(cd -P "$DIR" 2>/dev/null && pwd) || { echo "FAIL: $DIR does not exist"; exit 1; }
[ "$REAL" = "$DIR" ] || echo "NOTE: $DIR resolves to $REAL; starting there"
case "$REAL" in /Users/*) echo "WARN: $REAL is on the internal disk";; esac
N=0; for p in $(pgrep -x claude); do N=$((N+1)); C=$(lsof -a -p "$p" -d cwd -Fn 2>/dev/null | sed -n 's/^n//p')
  [ "$C" = "$REAL" ] && { echo "FAIL: Claude pid $p is already working in $REAL"; exit 1; }; done
echo "checked $N running Claude sessions: none in $REAL"
T=/Volumes/ZeoWork/tmp/claude-$NAME; mkdir -p "$T" && chmod 700 "$T" || { echo "FAIL: cannot create $T"; exit 1; }
export TMPDIR="$T/" CLAUDE_CODE_TMPDIR="$T"
if [ -n "$SEAT" ]; then export GH_CONFIG_DIR="$HOME/.config/gh-$SEAT"; [ -d "$GH_CONFIG_DIR" ] || { echo "FAIL: no gh seat $GH_CONFIG_DIR"; exit 1; }; fi
echo "zclaude: $NAME in $REAL · temp $T · gh ${GH_CONFIG_DIR:-default} · claude args: ${*:-none}"
cd "$REAL" && exec claude ${1+"$@"}
