#!/bin/bash
# ducktyper-evict-v1.sh: prepared by ZEO-RT. Run by the operator, or by the
# DuckTyper stream on the operator's go-ahead.
#
# DuckTyper PRs 189, 190, 192 and 193 are refused with
# ci.server_source_capacity_refused. The server's store holds 7 full source
# copies (~482 MB each, 3.38 GB) against a 4 GiB cap, and 1 GiB is reserved
# for the next source. The running binary (re-pin 1) predates PR 144's
# retention, which arrives with re-pin 2.
#
# This does what PR 144's retention does, once:
#   - It moves stored requests whose exact (head, base) no live candidate uses
#     from local-ci/requests/<id> to local-ci/evicted/<id>, on the same volume.
#   - It never deletes anything.
#   - It records each move in the runtime's append-only event log
#     (events/<date>.jsonl), as the runtime would.
# It keeps both requests for main's live tuple (e2648a9a on 4b6d3e4e).
#
# Usage: ducktyper-evict-v1.sh [--dry-run]
set -u
umask 077
ROOT=/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime
REQ=$ROOT/local-ci/requests
EVI=$ROOT/local-ci/evicted
DRY=0; [ "${1:-}" = "--dry-run" ] && DRY=1
# id-prefix:head-prefix:base-prefix of the five superseded requests (as measured
# 2026-09-23T19:45Z). Each is re-checked against its request.json before moving.
MOVE="5397bc7fac22:3c6c03d7:4836d17a e33f4db671dd:82e1930f:3c6c03d7 e3c5c2456015:38c14186:4b6d3e4e 8ec07092abe7:4b6d3e4e:3c6c03d7 33a755b86d3f:6fbe659d:e2648a9a"
say() { echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $*"; }

before=$(du -sk "$REQ" | cut -f1)
say "store before: $(ls "$REQ" | wc -l | tr -d ' ') requests, ${before} KiB"
mkdir -p -m 0700 "$EVI" "$ROOT/events"
moved=0
for m in $MOVE; do
  pfx=${m%%:*}; rest=${m#*:}; head=${rest%%:*}; base=${rest#*:}
  d=$(ls -d "$REQ/$pfx"* 2>/dev/null | head -1)
  if [ -z "$d" ]; then say "SKIP $pfx: not in the store"; continue; fi
  id=$(basename "$d")
  h=$(sed -n 's/.*"head_sha":"\([0-9a-f]*\)".*/\1/p' "$d/request.json"); b=$(sed -n 's/.*"base_sha":"\([0-9a-f]*\)".*/\1/p' "$d/request.json")
  case "$h" in "$head"*) ;; *) say "REFUSE $pfx: head $h is not $head"; continue ;; esac
  case "$b" in "$base"*) ;; *) say "REFUSE $pfx: base $b is not $base"; continue ;; esac
  case "$h" in e2648a9a*) say "REFUSE $pfx: main's live head"; continue ;; esac
  [ -e "$EVI/$id" ] && { say "REFUSE $pfx: already in evicted/"; continue; }
  bytes=$(stat -f %z "$d/source.bundle" 2>/dev/null || echo 0)
  if [ $DRY = 1 ]; then say "WOULD MOVE $id head=${h:0:8} base=${b:0:8} bytes=$bytes"; continue; fi
  mv "$d" "$EVI/$id" || { say "FAILED to move $id"; continue; }
  printf '{"at":"%s","kind":"source.evicted","subject":"%s","detail":{"policy_id":"ducktyper-production-20260919-v2","head":"%s","base":"%s","source_bytes":"%s","moved_to":"local-ci/evicted/%s","by":"ducktyper-evict-v1.sh (manual, before re-pin 2)"}}\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$id" "$h" "$b" "$bytes" "$id" >> "$ROOT/events/$(date -u +%Y-%m-%d).jsonl"
  say "MOVED $id head=${h:0:8} base=${b:0:8} bytes=$bytes"
  moved=$((moved + 1))
done
after=$(du -sk "$REQ" | cut -f1)
say "store after: $(ls "$REQ" | wc -l | tr -d ' ') requests, ${after} KiB; moved $moved (dry-run=$DRY)"
say "The DuckTyper server picks up the room on its next cycle (about 60 s); no restart is needed."
