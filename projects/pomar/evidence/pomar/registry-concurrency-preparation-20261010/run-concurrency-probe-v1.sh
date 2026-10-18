#!/bin/bash
set -euo pipefail
umask 077
export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
export GOMAXPROCS=2 GOMEMLIMIT=2GiB
cd /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation
[ "$(id -u)" = 503 ] || exit 1
C=$PWD
D=$C/tmp/d7
root=$D/data
evidence=$C/tmp/profrod-end-to-end-followthrough-20261010T0243Z/registry-concurrency-diagnosis
pomar=/usr/local/libexec/pomar/pomar
helper=/usr/local/libexec/pomar/pomar-host
shim=/usr/local/libexec/pomar/pomar-shim-linux-arm64
layout=$C/tmp/integration-20261007T0230Z/image-preparation/tools-layout-v5
fixture=15ce98534ccd04f2073453ce856fd307b7af095c
kernel=fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d
attempt=np6602
[ ! -e "$root" ] || { echo 'REFUSE: fresh diagnostic root already exists; reconcile original, never resubmit.'; exit 1; }
[ "$(shasum -a 256 "$pomar" | awk '{print $1}')" = 23bab93ccdb3c2ad62672c64fe0f40de699fda85ce35e1caf1fe30e4b50b123c ] || exit 1
[ "$(shasum -a 256 "$helper" | awk '{print $1}')" = 9f81f5c39b4ad8591986dae1d7ec603ecf48f9f5ffe1f4aef1e8dd340180e50d ] || exit 1
[ "$(shasum -a 256 "$shim" | awk '{print $1}')" = 246bd85fcabe81d986e1e90d6d53204b5189839f24104c48e866b4e745a06a5a ] || exit 1
[ "$(git -C "$D/source" rev-parse HEAD)" = "$fixture" ] || exit 1
[ -z "$(git -C "$D/source" status --porcelain)" ] || exit 1
# Architect's new 19:51:54 directive requires this exact design reviewed before guest work.
[ -f "$evidence/architect-probe-approval.json" ] || { echo 'HELD: exact diagnostic review pending; no venue, manager, or guest created.'; exit 2; }
jq -e --arg script "$(shasum -a 256 "$evidence/run-concurrency-probe-v1.sh" | awk '{print $1}')" '.approved == true and .script_sha256 == $script and .fixture_head == "15ce98534ccd04f2073453ce856fd307b7af095c" and .probe_sha256 == "a4978c3a9db9c648dd007fbb890722673c593dd0ba0b56b2db398fa27e2b30e6"' "$evidence/architect-probe-approval.json" >/dev/null
printf '%s\n' 'Ordinary reservation admitted: fresh unsigned diagnostic preparation begins.'
date -u +%FT%TZ > "$evidence/preparation-admitted.utc"
[ "$(shasum -a 256 "$evidence/capacity-check" | awk '{print $1}')" = afcbbf5fd735992d9ea15b87cd83f09dc2e0e9d041f481cf6cf6b65e7010c339 ] || exit 1
"$evidence/capacity-check" > "$evidence/measured-admission.json"
[ "$(shasum -a 256 "$evidence/proxy-statistics-v1.mjs" | awk '{print $1}')" = f3adebd913f0ac1fe81fa041420b77e77ba7f378f2edc42838e828833661a3b7 ] || exit 1
mkdir -m 0700 "$root"
"$pomar" venue init -root "$root"
"$pomar" image load -root "$root" -host-bin "$helper" -layout "$layout" -catalogue node24-python314-chromium > "$evidence/image-load.log" 2>&1
"$pomar" base build -root "$root" -host-bin "$helper" -image node24-python314-chromium > "$evidence/base-build.log" 2>&1
"$pomar" smoke fetch-kernel -root "$root" -host-bin "$helper" > "$evidence/kernel-fetch.log" 2>&1
[ "$(shasum -a 256 "$root/kernels/vmlinux-6.18.35-197-debug" | awk '{print $1}')" = "$kernel" ] || { echo 'REFUSE: actual development kernel differs from frozen expected pin.'; exit 1; }
"$pomar" mirror sync -root "$root" -name registry-fixture -url "file://$D/source" > "$evidence/mirror-sync.log" 2>&1
[ "$("$pomar" mirror resolve -root "$root" -name registry-fixture -ref refs/heads/main)" = "$fixture" ] || exit 1
"$pomar" manager -root "$root" -host-bin "$helper" -shim-bin "$shim" -kernel-sha256 "$kernel" \
  -class-name registry-diagnostic -class-image node24-python314-chromium \
  -class-vcpu 2 -class-memory-mib 8192 -class-disk-peak-gib 8 -class-concurrency 1 \
  -class-time-limit 13m -class-job-user -class-npm -class-allow registry-diagnostic=rodbot \
  -budget-vcpu 2 -budget-memory-gib 9 > "$evidence/own-manager.log" 2>&1 &
manager_pid=$!
printf '%s\n' "$manager_pid" > "$evidence/own-manager.pid"
hold_custody() {
  trap - ERR
  echo 'UNRESOLVED: retain original root/evidence; reconcile original ID, no restart or new start.' >&2
  date -u +%FT%TZ > "$evidence/custody-unresolved.utc"
  # Bound diagnosis custody. If control is still unresolved, no writer absence
  # is inferred from ordinary wrapper release; manual reconciliation remains due.
  for ((custody_tick=0;custody_tick<240;custody_tick++)); do sleep 5; done
  echo 'UNRESOLVED AFTER 20 MINUTES: reservation ending nonzero; root/manager evidence retained. Writer absence NOT established. Operator and Architect must reconcile original root before another heavy admission.' >&2
  date -u +%FT%TZ > "$evidence/custody-deadline.utc"
  /usr/bin/env ZMAIL_INSTANCE=pomar /Users/rodbot/.local/bin/zmsg send architect --id pomar-registry-np6602-custody-deadline-20261010-v1 --body 'UNRESOLVED np6602 after bounded20min custody. Own UID503 root /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/d7/data and manager PID/evidence retained. Shared wrapper ends nonzero, but writer absence is NOT established. Please notify operator and arrange manual original reconciliation before new heavy admission; no restart/resubmit/foreign signal.' > "$evidence/custody-deadline-zmsg.txt" 2>&1 &
  notice_pid=$!
  for ((notice_tick=0;notice_tick<15;notice_tick++)); do
    if ! kill -0 "$notice_pid" 2>/dev/null; then wait "$notice_pid" || true; break; fi
    sleep 1
  done
  if kill -0 "$notice_pid" 2>/dev/null; then
    # Own bounded notification child only, never manager/VM/predecessor.
    kill -TERM "$notice_pid" 2>/dev/null || true
    wait "$notice_pid" || true
  fi
  exit 2
}
# Unexpected control/readback failure cannot release a live writer silently.
trap hold_custody ERR
terminal_observed=false
manager_ready=false
for ((i=0;i<60;i++)); do
  if "$pomar" attempt capacity -root "$root" > "$evidence/capacity.json" 2> "$evidence/capacity.stderr"; then manager_ready=true; break; fi
  kill -0 "$manager_pid" 2>/dev/null || { echo 'REFUSE: own manager exited before any start.'; trap - ERR; wait "$manager_pid" || true; exit 1; }
  sleep 1
done
[ "$manager_ready" = true ] || hold_custody
date -u +%FT%TZ > "$evidence/start-intent.utc"
# Exactly one start. On an uncertain answer, reconcile this original ID only.
start_exit=0
"$pomar" attempt start -root "$root" -id "$attempt" -class registry-diagnostic \
  -mirror registry-fixture -sha "$fixture" -base-sha "$fixture" -git \
  -output probe.json -output b1.json -output npm-ci.log -- node registry-concurrency-probe-v1.mjs > "$evidence/start.json" 2> "$evidence/start.stderr" || start_exit=$?
printf '%s\n' "$start_exit" > "$evidence/start.exit"
for ((i=0;i<450;i++)); do
  if "$pomar" attempt get -root "$root" -id "$attempt" > "$evidence/original-get.json" 2> "$evidence/original-get.stderr"; then
    state=$(jq -r .state "$evidence/original-get.json")
    case "$state" in exited|failed|stopped|timed-out|lost) terminal_observed=true; break;; esac
  fi
  sleep 2
done
[ "$terminal_observed" = true ] || hold_custody
cp "$evidence/original-get.json" "$evidence/terminal-entry.json"
"$pomar" attempt result -root "$root" -id "$attempt" > "$evidence/unsigned-result.json" || true
"$pomar" attempt log -root "$root" -id "$attempt" -o "$evidence/terminal-log.txt" || true
probe_output_exit=0
"$pomar" attempt output -root "$root" -id "$attempt" -name probe.json -o "$evidence/probe.json" || probe_output_exit=$?
b1_output_exit=0
"$pomar" attempt output -root "$root" -id "$attempt" -name b1.json -o "$evidence/b1.json" || b1_output_exit=$?
npm_output_exit=0
"$pomar" attempt output -root "$root" -id "$attempt" -name npm-ci.log -o "$evidence/npm-ci.log" || npm_output_exit=$?
printf '%s\n' "$probe_output_exit" > "$evidence/probe-output.exit"
printf '%s\n' "$b1_output_exit" > "$evidence/b1-output.exit"
printf '%s\n' "$npm_output_exit" > "$evidence/npm-output.exit"
"$pomar" attempt drain -root "$root" > "$evidence/own-drain.txt"
"$pomar" attempt list -root "$root" > "$evidence/final-list.json"
"$pomar" attempt vm-orphans -root "$root" > "$evidence/final-vm-orphans.json"
jq -e 'all(.[]; .state != "starting" and .state != "running" and .state != "stopping")' "$evidence/final-list.json" >/dev/null
for ((i=0;i<60;i++)); do
  "$pomar" attempt vm-orphans -root "$root" > "$evidence/final-vm-orphans.json"
  if jq -e 'all(.[]; .gone == true)' "$evidence/final-vm-orphans.json" >/dev/null; then break; fi
  sleep 2
done
jq -e 'all(.[]; .gone == true)' "$evidence/final-vm-orphans.json" >/dev/null
# Signal only this newly created idle development manager, after identity and
# terminal/VM reconciliation. No permanent or predecessor process is touched.
[ "$(ps -p "$manager_pid" -o uid= | tr -d ' ')" = 503 ] || exit 1
ps -p "$manager_pid" -o args= | /usr/bin/awk -v expected="$root" 'index($0,expected)>0 {found=1} END {exit !found}'
kill -TERM "$manager_pid"
manager_exit=0
wait "$manager_pid" || manager_exit=$?
printf '%s\n' "$manager_exit" > "$evidence/own-manager.exit"
date -u +%FT%TZ > "$evidence/own-manager-ended.utc"
trap - ERR
if [ "$probe_output_exit" = 0 ]; then
  /Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node "$evidence/proxy-statistics-v1.mjs" "$root/attempts/$attempt/npmproxy.log" "$evidence/probe.json" "$evidence/proxy-completions.json"
fi
[ "$probe_output_exit" = 0 ] && jq -e '.verdict == "PASS_CONCURRENT_AND_NPM_INSTALL_ONLY"' "$evidence/probe.json" >/dev/null
echo 'PASS: original unsigned fixture concurrent tarball and lifecycle-disabled npm install; production660 build/deployment remains unqualified.'
