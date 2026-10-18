#!/bin/bash
# isolation-readback-v1.sh - the elders' behavioural readback for r5 Q-G1 condition 1 (org#722 comment 5833414507):
# run in ZEO-LEDGER's own session AFTER the operator's isolation change. It prints PASS or FAIL per check and never
# prints a credential, a token or a key. All five must PASS before SOW-27 records condition 1 as met.
#   1. gh api user fails, not authenticated
#   2. gh auth status shows no logged-in account
#   3a. git ls-remote on the private org repo over https fails for lack of credentials
#   3b. the same over ssh fails for lack of a key (publickey)
#   4. a call through the wrapper still succeeds
# Checks 3a and 3b unset GIT_ALLOW_PROTOCOL and GIT_SSH_COMMAND for that one command only, so a failure is caused
# by missing credentials and not by the seat checker's transport block (which would make them pass for the wrong reason).
# Usage: isolation-readback-v1.sh "<wrapper command>"   e.g. "sudo -n -u <credential-user> /usr/local/libexec/zeo-ledger/gh-ledger"
set -u
WRAP=${1:?wrapper command}
REPO=rodriveracom/org-zeroemployeeorg
pass=0; fail=0
ok() { echo "PASS $1"; pass=$((pass+1)); }
no() { echo "FAIL $1"; fail=$((fail+1)); }

out=$(gh api user 2>&1); rc=$?
if [ $rc -ne 0 ] && printf '%s' "$out" | grep -qiE 'auth|login|401|credential'; then ok "1 gh api user fails, not authenticated (rc $rc)"; else no "1 gh api user (rc $rc)"; fi

out=$(gh auth status 2>&1)
if printf '%s' "$out" | grep -qiE 'not logged in|no accounts'; then ok "2 gh auth status: no logged-in account"; else no "2 gh auth status reports an account"; fi

out=$(env -u GIT_ALLOW_PROTOCOL -u GIT_SSH_COMMAND GIT_TERMINAL_PROMPT=0 GCM_INTERACTIVE=never \
      git ls-remote "https://github.com/$REPO.git" 2>&1 >/dev/null); rc=$?
if [ $rc -ne 0 ] && printf '%s' "$out" | grep -qiE 'could not read Username|Authentication failed|Repository not found|terminal prompts disabled|403|401'; then ok "3a https ls-remote fails for lack of credentials"; else no "3a https ls-remote (rc $rc)"; fi

out=$(env -u GIT_ALLOW_PROTOCOL -u GIT_SSH_COMMAND GIT_TERMINAL_PROMPT=0 \
      GIT_SSH_COMMAND='ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new' \
      git ls-remote "git@github.com:$REPO.git" 2>&1 >/dev/null); rc=$?
if [ $rc -ne 0 ] && printf '%s' "$out" | grep -qiE 'Permission denied \(publickey\)|Could not read from remote'; then ok "3b ssh ls-remote fails for lack of a key"; else no "3b ssh ls-remote (rc $rc)"; fi

got=$($WRAP api "repos/$REPO/git/ref/heads/records/zeo-ledger" --jq .object.sha 2>/dev/null); rc=$?
if [ $rc -eq 0 ] && printf '%s' "$got" | grep -qE '^[0-9a-f]{40}$'; then ok "4 wrapper call succeeds (records/zeo-ledger at ${got:0:8})"; else no "4 wrapper call (rc $rc)"; fi

echo "readback: $pass passed, $fail failed"; [ $fail -eq 0 ]
