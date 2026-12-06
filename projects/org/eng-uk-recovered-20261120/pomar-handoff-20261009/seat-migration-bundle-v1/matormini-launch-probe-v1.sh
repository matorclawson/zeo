#!/bin/sh
# matormini-launch-probe-v1.sh (2026-09-24): read-only. Prints how streams are launched on matormini,
# so the PROFROD launcher is written from the machine's real setup instead of from assumptions.
# It changes nothing, pushes nothing, and prints no credential: only file names, paths,
# the launcher's own comments and usage lines, and the GitHub login name.
# Run it with:   sh /Volumes/ZeoWork/tmp/matormini-launch-probe-v1.sh

echo "=== [1] where: user, host, tmux session and window ==="
id -un; scutil --get LocalHostName 2>&1
if [ -n "${TMUX:-}" ]; then tmux display-message -p 'session=#{session_name} window=#{window_name} pane=#{pane_id}'; else echo "not inside tmux"; fi

echo "=== [2] this pane's seat ==="
tmux show-options -p 2>/dev/null | grep -i zeo || echo "no zeo pane option"
env | grep -E '^(ZEO_[A-Z_]*|GH_CONFIG_DIR|GIT_SSH_COMMAND)=' || echo "no ZEO_, GH_CONFIG_DIR or GIT_SSH_COMMAND set"

echo "=== [3] GitHub login this pane uses ==="
gh api user --jq .login 2>&1 | head -3

echo "=== [4] the launcher: its comments and usage lines ==="
ls -la /Volumes/ZeoWork/bin/ 2>&1
grep -n -E '^#|usage|GH_CONFIG_DIR|seat|claude ' /Volumes/ZeoWork/bin/zclaude 2>&1 | head -60

echo "=== [5] seat configuration locations (names only) ==="
ls -la "$HOME/.config/zeo-seats" 2>&1
ls "$HOME/.config" 2>&1 | grep -i -E 'seat|gh|zeo' || echo "nothing named seat, gh or zeo in ~/.config"

echo "=== [6] the old seat checker: lines naming seats, accounts or config paths ==="
ls -la "$HOME/.local/bin/" 2>&1 | grep -i -E 'seat|zeo|zclaude'
grep -n -i -E 'seat|account|GH_CONFIG|config_dir|\.config' "$HOME/.local/bin/zeo-tmux-seats.py" 2>&1 | grep -v -i -E 'token|secret|password' | head -60

echo "=== [7] how the running streams were started (process command lines, claude only) ==="
ps -axo pid,command | grep -E '[c]laude|[z]claude' | cut -c1-220 | head -20

echo "=== [8] the profrodai checkouts ==="
for d in /Volumes/AIPEMedia1/code/profrodai/profrod-site /Volumes/AIPEMedia1/code/profrodai/profrod-site-profrod /Volumes/AIPEMedia1/code/profrodai/org; do
  echo "-- $d"
  git -C "$d" remote get-url origin 2>&1
  git -C "$d" rev-parse --abbrev-ref HEAD 2>&1
done

echo "=== PROBE DONE ==="
