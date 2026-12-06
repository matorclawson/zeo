#!/bin/sh
# zclaude-mbp v2 (2026-09-23): launch a zeo stream's Claude Code session on the MacBook Pro (R-32a).
# Usage: zclaude <stream> <work-checkout> <seat> [extra claude args, e.g. --continue]
# v2 (supersedes v1): starts claude in auto permission mode (the checkout's deny rules still apply first),
#   and passes any extra arguments through to claude.
# What it does:
#   - refuses when the checkout is not a git checkout;
#   - refuses a second live session of the same stream;
#   - puts the session's temp directory under ~/zeo/tmp/<stream>;
#   - uses the seat's own GitHub config (~/.config/zeo-seats/<seat>);
#   - then starts claude in the checkout.
# It reads and prints no credential.
set -eu

if [ "$#" -lt 3 ]; then
  echo "usage: zclaude <stream> <work-checkout> <seat> [claude args]" >&2
  exit 64
fi
stream=$1
checkout=$2
seat=$3
shift 3

case "$stream$seat" in
  *[!A-Za-z0-9._-]*) echo "zclaude: stream and seat may use only letters, digits, dot, dash, underscore" >&2; exit 64 ;;
esac

root="$HOME/zeo"
seatdir="$HOME/.config/zeo-seats/$seat"

if ! git -C "$checkout" rev-parse --show-toplevel >/dev/null 2>&1; then
  echo "zclaude: not a git checkout: $checkout" >&2
  exit 66
fi
if [ ! -d "$seatdir" ]; then
  echo "zclaude: seat config missing: $seatdir (operator: authenticate the seat first)" >&2
  exit 78
fi
if ! command -v claude >/dev/null 2>&1; then
  echo "zclaude: claude is not on PATH" >&2
  exit 69
fi

mkdir -p "$root/run" "$root/tmp/$stream"
pidfile="$root/run/$stream.pid"
if [ -f "$pidfile" ]; then
  oldpid=$(cat "$pidfile" 2>/dev/null || true)
  if [ -n "$oldpid" ] && kill -0 "$oldpid" 2>/dev/null; then
    echo "zclaude: stream $stream already has a live session (pid $oldpid)" >&2
    exit 75
  fi
  echo "zclaude: reclaiming stale lock for $stream (pid ${oldpid:-none} not running)"
fi
echo "$$" > "$pidfile"
trap 'rm -f "$pidfile"' EXIT
trap 'exit 130' INT TERM HUP

export TMPDIR="$root/tmp/$stream/"
export CLAUDE_CODE_TMPDIR="$root/tmp/$stream"
export GH_CONFIG_DIR="$seatdir"
export ZEO_STREAM="$stream"
export ZEO_SEAT="$seat"

cd "$checkout"
echo "zclaude: stream=$stream seat=$seat checkout=$(pwd) branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo unknown) tmp=$TMPDIR"
claude --permission-mode auto "$@"
