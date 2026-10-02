#!/bin/bash
# opA1: log the seat's fine-grained token for zeroemployeeorg into its own gh
# directory (elders' ruling r9 §1.2, charter rev 3 addendum 2). The token
# arrives on stdin from the iMac's clipboard; it is never printed, logged or
# written anywhere but gh's own file in that directory.
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-opA1-login-zeo-$TS.log
say(){ printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
GH=/opt/homebrew/bin/gh
D="$HOME/.config/zeo-seats/matorclawson-zeo"
say INFO "opA1 start $TS user=$(id -un) host=$(hostname -s)"
[ "$(id -un)" = rodbot ] || { say FAIL "must run as rodbot (use the iMac line exactly as given)"; exit 1; }
if [ -e "$D/hosts.yml" ]; then say FAIL "$D is already logged in. To redo, run the revert line first."; exit 1; fi
tok=$(cat)
[ -n "$tok" ] || { say FAIL "nothing arrived: the clipboard was empty. Copy the token again and repeat the line."; exit 1; }
case "$tok" in
  github_pat_*) say OK "a fine-grained token arrived (${#tok} characters; not shown)" ;;
  *) unset tok; say FAIL "that is not a fine-grained token (it must start github_pat_). Nothing was written. Copy the right token and repeat."; exit 1 ;;
esac
mkdir -m 700 -p "$D" && chmod 700 "$D"
if printf '%s' "$tok" | GH_CONFIG_DIR="$D" "$GH" auth login --with-token --hostname github.com >/dev/null 2>&1; then
  unset tok; say OK "logged in to $D"
else
  unset tok; say FAIL "gh refused the token. Check it was copied whole and not expired, then run the revert line and repeat."; exit 1
fi
say INFO "files: $(ls -l "$D" | tail -n +2 | awk '{print $1, $NF}' | tr '\n' ';')"
who=$(GH_CONFIG_DIR="$D" "$GH" api user --jq .login 2>&1)
[ "$who" = matorclawson ] && say OK "the token belongs to matorclawson" || say FAIL "the token belongs to '$who', not matorclawson: run the revert line"
perm=$(GH_CONFIG_DIR="$D" "$GH" api repos/zeroemployeeorg/pomar --jq '.permissions.push' 2>&1)
[ "$perm" = true ] && say OK "it can push to zeroemployeeorg/pomar" || say FAIL "it cannot push to zeroemployeeorg/pomar ('$perm'): if the organization requires approval, approve the request (see the runbook), then run the check line"
say DONE "opA1 finished. Log: $LOG. Say 'A-zeo done' in the chat, or 'stuck at A-zeo'."
