#!/bin/bash
# zmail-selftest-v2.sh - exercises zmail-v2.sh end to end on a throwaway mailbox (never the canonical one).
set -u
Z=/Volumes/ZeoWork/zeo-mailbox/bin/zmail-v2.sh
ZEO=/Volumes/AIPEMedia1/code/zeo-recovery-20261003/peer-first-implementation-20261008/current-main-artifacts/artifacts/zeo
T=$(mktemp -d /Volumes/ZeoWork/tmp/zmail-selftest.XXXXXX); chmod 700 "$T"
export ZMAIL_ROOT=$T ZMAIL_LOG=$T.calls.tsv
for s in alpha:stream beta:stream; do "$ZEO" relay register --root "$T" --managed-relay-root "$T" --seat "${s#*:}" --instance "${s%%:*}" --runtime claude >/dev/null; done
pass=0; fail=0
check() { if eval "$2"; then echo "ok    $1"; pass=$((pass+1)); else echo "FAIL  $1"; fail=$((fail+1)); fi; }
a() { ZMAIL_INSTANCE=alpha bash "$Z" "$@"; }
b() { ZMAIL_INSTANCE=beta bash "$Z" "$@"; }
out=$(a send beta --subject "test" --body "first line
second line"); check "send prints STORED" '[[ "$out" == STORED* ]]'
id=$(sed -E 's/^STORED ([^ ]+) .*/\1/' <<< "$out")
check "beta has 1 unread" '[[ "$(b inbox | head -1)" == "1 unread" ]]'
h=$(b notify --hook UserPromptSubmit); check "hook JSON names the event and the count" 'jq -e ".hookSpecificOutput.hookEventName==\"UserPromptSubmit\" and (.hookSpecificOutput.additionalContext|test(\"1 unread\"))" <<< "$h" >/dev/null'
check "alpha's hook is silent (no unread)" '[ -z "$(a notify --hook UserPromptSubmit)" ]'
r=$(b read "$id"); check "read shows the body" '[[ "$r" == *"second line"* ]]'
check "read acknowledged it: 0 unread" '[[ "$(b inbox | head -1)" == "0 unread" ]]'
r1=$(b reply "$id" --body "answer one" 2>&1); check "reply answers" '[[ "$r1" == ANSWERED* ]]'
r2=$(b reply "$id" --body "answer two" 2>&1); check "a second reply makes no second answer" '[ "$(ls "$T"/posts | grep -c ^ans_)" = 1 ]'
check "alpha has the answer unread" '[[ "$(a inbox | head -1)" == "1 unread" ]]'
w=$(a watch --timeout 6); check "watch returns at once when mail is unread" '[ $? = 0 ] && [ -n "$w" ]'
b watch --timeout 6 >/dev/null; rc=$?; check "watch times out with exit 3 when nothing is unread" '[ $rc = 3 ]'
a send nobody --body x >/dev/null 2>&1; rc=$?; check "send to an unknown seat refuses" '[ $rc = 2 ]'
ZMAIL_INSTANCE=ghost bash "$Z" inbox >/dev/null 2>&1; rc=$?; check "an unknown identity refuses with exit 4" '[ $rc = 4 ]'
ZMAIL_INSTANCE=ghost bash "$Z" notify --hook UserPromptSubmit >/dev/null 2>&1; rc=$?; check "notify for a non-seat stays silent and exits 0" '[ $rc = 0 ]'
s1=$(a send beta --id retry-key-1 --body "retry body"); s2=$(a send beta --id retry-key-1 --body "retry body"); check "a retry with the same --id stores one message" '[ "$(ls "$T"/posts | grep -c "msg-alpha-retry-key-1")" = 1 ]'
a send beta --id retry-key-1 --body "a different body" >/dev/null 2>&1; rc=$?; check "the same --id with a different body is refused" '[ $rc != 0 ]'
echo "passed $pass, failed $fail"; [ $fail = 0 ]
