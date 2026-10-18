#!/bin/bash
# selftest.sh: runs gh-ledger-v16.sh against a FAKE gh (selftest-fake-gh.sh): no network, no credential. Usage: bash selftest.sh (in this folder)
set -u
HERE=$(cd "$(dirname "$0")" && pwd); T=$(mktemp -d "${TMPDIR:-/tmp}/v16test.XXXXXX")
cp "$HERE/selftest-fake-gh.sh" "$T/fake-gh.sh"; chmod +x "$T/fake-gh.sh"
sed -e "s#^GH=/opt/homebrew/bin/gh#GH=$T/fake-gh.sh#" "$HERE/gh-ledger-v16.sh" > "$T/wrap.sh"
export GH_LEDGER_LOG=$T/log.tsv FAKE_CALLS=$T/calls.txt; : > "$T/calls.txt"
run() { name=$1; shift; : > "$T/calls.txt"; out=$(bash "$T/wrap.sh" "$@" 2>&1); rc=$?; gq=$(grep -c graphql "$T/calls.txt"); echo "$name: rc=$rc graphql_calls=$gq | $(echo "$out" | head -1 | cut -c1-110)"; }
B=$'rodriveracom/org-zeroemployeeorg\tmatorclawson/org-zeroemployeeorg\tzeo-ledger/integrate-20261018-16\tmain\topen\ttrue\tPR_kwDOabcdef12'
export FAKE_TSV="$B"; run "1 own integrate draft PR (expect rc=0, 1 graphql)" ready 901
export FAKE_TSV=${B/matorclawson/someoneelse}; run "2 head on another owner (expect refuse)" ready 901
export FAKE_TSV=${B/rodriveracom\/org-zeroemployeeorg/rodriveracom\/zeoapp}; run "3 PR in another repo (expect refuse)" ready 901
export FAKE_TSV=${B/zeo-ledger\/integrate-20261018-16/zeoreviewer\/records-x}; run "4 not a zeo-ledger branch (expect refuse)" ready 901
export FAKE_TSV=${B/zeo-ledger\/integrate-20261018-16/records\/zeo-ledger}; run "5 records/zeo-ledger branch (expect refuse)" ready 901
export FAKE_TSV=${B/open$'\t'true/open$'\t'false}; run "6 already ready (expect refuse)" ready 901
export FAKE_TSV=${B/open/closed}; run "7 closed (expect refuse)" ready 901
export FAKE_TSV=${B/$'\t'main$'\t'/$'\t'develop$'\t'}; run "8 base not main (expect refuse)" ready 901
export FAKE_TSV=${B/PR_kwDOabcdef12/X; drop}; run "9 bad node id (expect refuse)" ready 901
export FAKE_TSV="$B"; run "10 PR number not numeric (expect refuse)" ready 901x; run "11 two arguments (expect refuse)" ready 901 902; run "12 no argument (expect refuse)" ready
export FAKE_FAIL=1; run "13 PR unreadable (expect refuse)" ready 901; unset FAKE_FAIL
run "14 api graphql path (expect refuse)" api graphql -f query='mutation{x}'
run "15 api -X POST graphql (expect refuse)" api -X POST graphql -f query='mutation{deleteRef}'
run "16 api merge PR (expect refuse)" api -X PUT repos/rodriveracom/org-zeroemployeeorg/pulls/901/merge
run "17 ordinary read still allowed" api repos/rodriveracom/org-zeroemployeeorg/pulls/901
echo "the one graphql call of case 1:"; : > "$T/calls.txt"; export FAKE_TSV="$B"; bash "$T/wrap.sh" ready 901 >/dev/null 2>&1; grep graphql "$T/calls.txt" | cut -c1-200
