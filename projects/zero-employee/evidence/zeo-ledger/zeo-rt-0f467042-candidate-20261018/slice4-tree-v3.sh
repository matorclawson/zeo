#!/bin/bash
# slice4-tree-v3.sh <head> <covered-file> <exclude-file> <covered-sha256> <exclude-sha256> <previous-covered-file> <sow-path> <sow-blob> [<hold-file> <hold-sha256>]
# v2 over v1: an optional HELD list (a path the council holds out of the carry): the three lists must partition the delta, and no held path may be in the tree.
# Read-only. For the zeo-rt filtered last slice (council ruling ans_6012344010fc5534 and zc-rt734-doc-*): checks the council's lists against the real delta from the replayed
# head e03767017224d515ea99efa429295a7ff30d7e28 to <head> (hashes as stated, one list per path, none outside, none in both, every path covered before still covered, the
# exclude list equal to the first one, the named SOW blob equal to the blob at the head) and builds the tree: the tree of the replayed head plus exactly the covered blobs.
# Prints the tree and its checks (added files, excluded present, .github, modes). Creates only a temporary index and tree objects; nothing is pushed or deleted.
set -uo pipefail
H=$1; COV=$2; EXC=$3; CSHA=$4; ESHA=$5; PREV=$6; SP=$7; SB=$8; HOLD=${9:-}; HSHA=${10:-}
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; cd "$GD" || exit 2
export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=diff.renameLimit GIT_CONFIG_VALUE_0=20000
E0=e03767017224d515ea99efa429295a7ff30d7e28; EXC1=c159a5899dac29534bb6b2c8c3cfc1d4878ede8a21840ad2934cd4c3318a32eb
fail=0; ck() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; fail=1; fi; }
[ "$(git cat-file -t "$H" 2>/dev/null)" = commit ] || { echo "REFUSE: head $H is not a commit here (fetch it first)"; exit 2; }
ck "covered list sha256 is $CSHA" '[ "$(shasum -a 256 < "$COV" | cut -c1-64)" = "$CSHA" ]'
ck "exclude list sha256 is $ESHA" '[ "$(shasum -a 256 < "$EXC" | cut -c1-64)" = "$ESHA" ]'
# v3: the exclude list is the first one minus the two paths the Architect ruled in (ans_c465874ff625f3d5, zeocore-SOW-37 and 38); the first list is rebuilt by adding them back and must hash to EXC1
ck "exclude list plus the two ruled-in paths hashes to the first list ($EXC1)" '[ "$( { cat "$EXC"; echo projects/zeocore/sow/zeocore/zeocore-SOW-37-flaky-tests-and-release-merge.md; echo projects/zeocore/sow/zeocore/zeocore-SOW-38-data-only-ui-component-schema.md; } | sort | shasum -a 256 | cut -c1-64)" = "$EXC1" ]'
T=$(mktemp -d /private/tmp/claude-501/s4.XXXXXX); sort "$COV" > $T/cov; sort "$EXC" > $T/exc; sort "$PREV" > $T/prev
if [ -n "$HOLD" ]; then sort "$HOLD" > $T/hold; ck "hold list sha256 is $HSHA" '[ "$(shasum -a 256 < "$HOLD" | cut -c1-64)" = "$HSHA" ]'; else : > $T/hold; fi
echo "lists: covered $(wc -l < $T/cov | tr -d ' ') excluded $(wc -l < $T/exc | tr -d ' ') held $(wc -l < $T/hold | tr -d ' ')"
git diff --no-renames --name-status $E0 "$H" | awk '{print $1}' | sort | uniq -c | tr '\n' ' '; echo
git diff --no-renames --name-only $E0 "$H" | sort > $T/delta
ck "every delta change is an addition" '[ "$(git diff --no-renames --name-status $E0 "$H" | awk '"'"'$1!="A"'"'"' | wc -l | tr -d " ")" = 0 ]'
ck "covered not in delta: 0" '[ "$(comm -23 $T/cov $T/delta | wc -l | tr -d " ")" = 0 ]'
ck "exclude not in delta: 0" '[ "$(comm -23 $T/exc $T/delta | wc -l | tr -d " ")" = 0 ]'
ck "hold not in delta: 0" '[ "$(comm -23 $T/hold $T/delta | wc -l | tr -d " ")" = 0 ]'
ck "delta outside the three lists: 0" '[ "$(cat $T/cov $T/exc $T/hold | sort | comm -13 - $T/delta | wc -l | tr -d " ")" = 0 ]'
ck "hold overlaps covered or exclude: 0" '[ "$(cat $T/cov $T/exc | sort | comm -12 - $T/hold | wc -l | tr -d " ")" = 0 ]'
ck "covered and exclude overlap: 0" '[ "$(comm -12 $T/cov $T/exc | wc -l | tr -d " ")" = 0 ]'
ck "every previously covered path is still covered" '[ "$(comm -23 $T/prev $T/cov | wc -l | tr -d " ")" = 0 ]'
ck "SOW blob at the head is $SB" '[ "$(git rev-parse "$H:$SP" 2>/dev/null)" = "$SB" ]'
IDX=$T/idx; export GIT_INDEX_FILE=$IDX; git read-tree $E0^{tree}; n=0
while IFS= read -r p; do e=$(git ls-tree "$H" -- "$p"); mode=$(echo "$e" | awk '{print $1}'); blob=$(echo "$e" | awk '{print $3}'); [ -n "$blob" ] || { echo "MISSING $p"; fail=1; continue; }; git update-index --add --cacheinfo "$mode,$blob,$p"; n=$((n+1)); done < $T/cov
TREE=$(git write-tree); unset GIT_INDEX_FILE
echo "added $n; tree $TREE"
echo "added files by git: $(git diff --no-renames --name-status $E0^{tree} $TREE | awk '$1=="A"' | wc -l | tr -d ' ') (non-add: $(git diff --no-renames --name-status $E0^{tree} $TREE | awk '$1!="A"' | wc -l | tr -d ' '))"
ck "excluded paths present in the tree: 0" '[ "$(git ls-tree -r --name-only $TREE | sort | comm -12 - $T/exc | wc -l | tr -d " ")" = 0 ]'
ck "held paths present in the tree: 0" '[ "$(git ls-tree -r --name-only $TREE | sort | comm -12 - $T/hold | wc -l | tr -d " ")" = 0 ]'
ck "paths under .github: 0" '[ "$(git diff --name-only $E0^{tree} $TREE | grep -c "^\.github/")" = 0 ]'
ck "all added modes are 100644" '[ "$(git diff --raw $E0^{tree} $TREE | awk '"'"'{print $2}'"'"' | sort -u | tr -d "\n")" = 100644 ]'
ck "added files at most 3000" '[ "$(git diff --name-only $E0^{tree} $TREE | wc -l | tr -d " ")" -le 3000 ]'
[ $fail = 0 ] && echo "RESULT PASS tree $TREE" || echo "RESULT FAIL"
