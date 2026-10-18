#!/usr/bin/env bash
# qualify-d2v27.sh - d2-check-v27 against d2-check-new on LOCAL synthetic heads (nothing pushed), base pomar e285995c.
# Shows the hole in old (a path with a blank in its NAME is cut at the blank, so the credential scan, the 1 MB limit and the
# evidence-folder SHA256SUMS check look at a path that does not exist and pass) and that new closes it, plus a clean control.
# The 'credential' is a fabricated string of the ghp_ shape, written only into a never-pushed local blob.
# Usage: qualify-d2v27.sh <d2-check-new.sh> <d2-check-v27.sh> <out-dir (new, absolute)>
set -uo pipefail
VOLD=$1; VNEW=$2; OUTD=$3; mkdir "$OUTD" || exit 2
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; cd "$GD" || exit 2
H=e285995c9dd2a21e31abf72d39a08d8583f12f83; M=e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
EV=projects/pomar/evidence/pomar
ok=0; bad=0
mk() { local case=$1 oid T C; shift
  export GIT_INDEX_FILE="$OUTD/idx-$case"; git read-tree "$H"
  while [ $# -ge 2 ]; do oid=$(git hash-object -w "$2"); git update-index --add --cacheinfo "100644,$oid,$1"; shift 2; done
  T=$(git write-tree); C=$(printf 'd2v25 qualification %s\n' "$case" | GIT_AUTHOR_DATE="1700000000 +0000" GIT_COMMITTER_DATE="1700000000 +0000" git commit-tree "$T" -p "$H"); unset GIT_INDEX_FILE; echo "$C"; }
d2() { bash "$1" pomar "$2" "$M" "$OUTD/$3" > "$OUTD/$3.out" 2>&1; echo $?; }
check() { # check <case> <want24> <want25> <new substring or ''> <path file>...
  local case=$1 w24=$2 w25=$3 sub=$4 head r24 r25; shift 4
  head=$(mk "$case" "$@")
  r24=$(d2 "$VOLD" "$head" "$case-old"); r25=$(d2 "$VNEW" "$head" "$case-new")
  if [ "$r24" = "$w24" ] && [ "$r25" = "$w25" ] && { [ -z "$sub" ] || grep -qF -- "$sub" "$OUTD/$case-new/checks-pomar.txt"; }; then echo "ok   $case: old exit $r24, new exit $r25 ${sub:+with '$sub'}"; ok=$((ok+1)); else echo "FAIL $case: old exit $r24 (want $w24), new exit $r25 (want $w25), '$sub' $(grep -c -F -- "$sub" "$OUTD/$case-new/checks-pomar.txt" 2>/dev/null) hits"; bad=$((bad+1)); fi; }
printf 'token = ghp_%s\n' "$(printf 'a%.0s' $(seq 1 36))" > "$OUTD/cred.txt"
head -c 1200000 /dev/zero | tr '\0' 'a' > "$OUTD/big.bin"
printf 'plain evidence line\n' > "$OUTD/clean.txt"
printf '%064d  nofile.txt\n' 0 > "$OUTD/sums.txt"
printf 'token = ghp_%s\n' "$(printf 'a%.0s' $(seq 1 36))" > "$OUTD/cred2.txt"
{ printf 'token = ghp_%s\n' "$(printf 'a%.0s' $(seq 1 36))"; head -c 900000 /dev/zero | tr '\0' 'x'; } > "$OUTD/credpipe-top-900k.txt"
{ printf 'token = ghp_%s\n' "$(printf 'a%.0s' $(seq 1 36))"; head -c 200000 /dev/zero | tr '\0' 'x'; } > "$OUTD/credpipe-top-200k.txt"
{ head -c 900000 /dev/zero | tr '\0' 'x'; printf '\ntoken = ghp_%s\n' "$(printf 'a%.0s' $(seq 1 36))"; } > "$OUTD/cred-end-900k.txt"
{ printf 'plain\n'; head -c 200000 /dev/zero | tr '\0' 'x'; } > "$OUTD/large-clean.txt"
printf '%s  notes.txt \n' "$(shasum -a 256 < "$OUTD/clean.txt" | cut -c1-64)" > "$OUTD/sums-trailing.txt"
check control-large-clean-file 0 0 "" "$EV/continuation-qual/large clean.txt" "$OUTD/large-clean.txt"
check credential-small-file-control 1 1 "HIT" "$EV/continuation-qual/small-cred.txt" "$OUTD/cred.txt"
check credpipe-token-at-top-900k 0 1 "HIT projects/pomar/evidence/pomar/continuation-qual/credpipe-top-900k.txt" "$EV/continuation-qual/credpipe-top-900k.txt" "$OUTD/credpipe-top-900k.txt"
check credpipe2-token-at-top-200k 0 1 "HIT projects/pomar/evidence/pomar/continuation-qual/credpipe-top-200k.txt" "$EV/continuation-qual/credpipe-top-200k.txt" "$OUTD/credpipe-top-200k.txt"
check cred-at-end-900k 1 1 "HIT" "$EV/continuation-qual/cred-end-900k.txt" "$OUTD/cred-end-900k.txt"
check sums-with-trailing-blank-name 1 0 "" "$EV/trailing-qual/SHA256SUMS" "$OUTD/sums-trailing.txt" "$EV/trailing-qual/notes.txt " "$OUTD/clean.txt"
echo "d2-check-v27 qualification: $ok ok, $bad FAIL"
[ $bad = 0 ]
