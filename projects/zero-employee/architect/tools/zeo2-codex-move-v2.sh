#!/bin/bash
# zeo2-codex-move-v2 <old-session>: (v2 2026-10-23: the keep-old-session step targets the pane id; v1 used "=name", which set-option -p rejects, so the old session closed early)
# zeo2-codex-move-v1 <old-session>: move ONE Codex seat inside tmux zeo2 to its agreed name, with its mailbox fixed.
# Run on matormini as rodbot, only after the seat has confirmed a safe pause. DRY=1 prints the plan and changes nothing.
# Written by the Architect 2026-10-23 (consolidation Track C); the same steps proven today on zeocore, dt-creator,
# dt-newsroom, profrod, zbs, zeomessenger, zeocontrolling and zeo-ledger. It refuses at the first mismatch.
set -u
case "${1:-}" in
  ducktyper)    NEW=dt-animationstudio-maintainer;       MB=ducktyper;    TH=01a101c7-a342-7001-9465-c67760e0c933; DIR=/Volumes/AIPEMedia1/code/ducktyper-recovery-20261003;           EFF=high;;
  zeo-rt)       NEW=zeoruntime-maintainer;               MB=zeo-rt;       TH=01a0ffc3-1300-7a00-b419-3ce1c331b012; DIR=/Volumes/AIPEMedia1/code/zeo-recovery-20261003;                 EFF=high;;
  zeo-rt-seats) NEW=zeoruntime-seats-maintainer;         MB=zeo-rt-seats; TH=01a146f4-2b50-7bb0-935c-33606fbf6b3f; DIR=/Volumes/ZeoWork/zeo-rt-seats/zero-employee;                   EFF=high;;
  rasa)         NEW=rasa-community-maintainer;           MB=rasa;         TH=01a1023d-556f-7e92-ab59-5b1fb5cd23ca; DIR=/Volumes/AIPEMedia1/code/rasa-community-recovery-20261003;       EFF=medium;;
  rasa-bench)   NEW=rasa-community-benchmarks-maintainer; MB=rasa-bench;  TH=01a121da-f744-7513-b32f-cb23acd4a9c5; DIR=/Volumes/AIPEMedia1/code/rasahq/rasa-community-benchmarks;       EFF=medium;;
  zeroemployee) NEW=zeo-site-maintainer;                 MB=zeroemployee; TH=01a13145-4441-7592-b460-9c749fac6750; DIR=/Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site;            EFF=medium;;
  *) echo "usage: [DRY=1] $0 ducktyper|zeo-rt|zeo-rt-seats|rasa|rasa-bench|zeroemployee"; exit 2;;
esac
OLD=$1; T="tmux -L zeo2"
refuse() { echo "REFUSED $OLD: $1"; exit 3; }
[ "$(hostname -s)" = Mac-mini ] || refuse "not matormini (hostname $(hostname -s))"
[ "$(id -un)" = rodbot ] || refuse "not user rodbot"
$T has-session -t "=$OLD" 2>/dev/null || refuse "no zeo2 session named $OLD"
$T has-session -t "=$NEW" 2>/dev/null && refuse "zeo2 session $NEW already exists"
P=$($T list-panes -t "=$OLD" -F "#{pane_pid}")
PID_PANE=$($T list-panes -t "=$OLD" -F "#{pane_id}")
C=$(ps -o command= -p "$P")
case "$C" in /Users/rodbot/.local/bin/codex*) ;; *) refuse "pane process is not codex: $C";; esac
# the old process must be exactly this seat's Codex (resume of its thread, or zeo-rt-seats' fresh start in its folder)
case "$C" in *"$TH"*|*"-C $DIR "*) ;; *) refuse "pane codex is not thread $TH: $C";; esac
N=$(ps -axo pid=,command= | awk -v t="$TH" '$2 ~ /codex$/ && index($0, t)' | grep -v -c "^ *$P ")
[ "$N" = 0 ] || refuse "another process already holds thread $TH"
LAUNCH="/Users/rodbot/.local/bin/codex resume $TH -C $DIR -m gpt-6.1-sol -c model_reasoning_effort=$EFF -c check_for_update_on_startup=false --dangerously-bypass-approvals-and-sandbox --disable shell_snapshot -c allow_login_shell=false"
echo "PLAN $OLD -> $NEW: stop pid $P, then start: ZMAIL_INSTANCE=$MB $LAUNCH (cwd $DIR)"
[ "${DRY:-0}" = 1 ] && { echo "DRY-OK $OLD: nothing changed"; exit 0; }
$T set-option -p -t "$PID_PANE" remain-on-exit on || refuse "could not keep the old session open; nothing stopped"
kill -TERM "$P"
for i in $(seq 1 20); do kill -0 "$P" 2>/dev/null || break; sleep 1; done
kill -0 "$P" 2>/dev/null && refuse "pid $P did not exit after 20 s; old session kept, nothing started"
$T new-session -d -s "$NEW" -c "$DIR" -e ZMAIL_INSTANCE="$MB" "/bin/sh -c '$LAUNCH; exec /bin/zsh -l'" || refuse "could not create $NEW (old process is stopped; rerun after checking)"
sleep 12
NP=$($T list-panes -t "=$NEW" -F '#{pane_pid}')
NC=$(pgrep -P "$NP" -f "codex resume $TH" | head -1)
[ -n "$NC" ] || refuse "new codex not found under $NEW; the session is kept for inspection"
$T kill-session -t "=$OLD"
echo "RESULT MOVED $OLD -> $NEW pid=$NC ZMAIL_INSTANCE=$MB thread=$TH"
