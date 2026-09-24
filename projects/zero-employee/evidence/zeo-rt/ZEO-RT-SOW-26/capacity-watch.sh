#!/bin/bash
# capacity-watch.sh: R-34b's interim capacity watch (ZEO-RT, SOW-26). Every
# 300 s, for each CI worker, it applies external_storage.go's rule
# (free - ceil(total/5) >= reserve) on the venue and parent volumes, using the
# policy of the plan that owns the venue now. It appends one line per check to
# capacity-watch.log, and exits (so ZEO-RT is woken) when any headroom is under
# 20 GiB. Read-only.
LOG=/Volumes/ZeoWork/tmp/zeo-rt/capacity-watch.log
ALERT=$((20 << 30))
check() { # <worker root> <venue colima home>
  local root=$1 venue=$2 dig pol line out="" low=0
  dig=$(plutil -extract policy_digest raw -o - "$venue/.zeo-worker-admission-owner.json" 2>/dev/null)
  for pol in "$root"/local-ci/workers/*/policy.json; do
    [ "$(shasum -a 256 "$pol" | cut -d' ' -f1)" = "$dig" ] && break
    pol=""
  done
  [ -n "$pol" ] || { echo "$(basename "$venue"): owner ${dig:-none} matches no installed policy"; return 0; }
  for pair in "mount_point reserved_bytes" "parent_mount_point parent_reserved_bytes"; do
    set -- $pair
    m=$(plutil -extract "storage.$1" raw -o - "$pol"); r=$(plutil -extract "storage.$2" raw -o - "$pol")
    line=$(df -k "$m" | awk 'NR==2{print $2, $4}'); t=$(( ${line% *} * 1024 )); f=$(( ${line#* } * 1024 ))
    h=$(( f - (t + 4) / 5 - r )); out="$out $m=$(( h >> 30 ))GiB"
    [ "$h" -lt "$ALERT" ] && low=1
  done
  echo "$(basename "$(dirname "$pol")")$out"; return $low
}
# A worker already under 20 GiB when the watch starts (DuckTyper until re-pin 2,
# accepted by the operator) is logged, not alerted; it alerts once it recovers
# and falls again, or when its owning plan changes.
known=""
first=1
while :; do
  a=$(check /Users/rodbot/.local/share/zeo/org-runtime-worker-20260920 /Volumes/ZeoOrg20260920/runtime-ci/colima); ra=$?
  b=$(check /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1 /Volumes/ZeoCI20260914/runtime-ci/colima); rb=$?
  echo "$(date -u +%FT%TZ) $a | $b" >>"$LOG"
  now=""; [ $ra != 0 ] && now="$now ${a%% *}"; [ $rb != 0 ] && now="$now ${b%% *}"
  if [ $first = 1 ]; then known=$now; first=0; [ -n "$known" ] && echo "$(date -u +%FT%TZ) known low at start:$known" >>"$LOG"
  else
    for w in $now; do case " $known " in *" $w "*) ;; *) echo "$(date -u +%FT%TZ) ALERT headroom under 20 GiB: $a | $b" | tee -a "$LOG"; exit 1 ;; esac; done
    known=$now
  fi
  sleep 300
done
