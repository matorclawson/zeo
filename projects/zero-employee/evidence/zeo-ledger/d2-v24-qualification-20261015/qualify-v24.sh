#!/usr/bin/env bash
# qualify-v24.sh - negative and positive qualification of d2-check-v24 on LOCAL synthetic heads (nothing pushed).
# Usage: qualify-v24.sh <d2-check-v24.sh path> <out-dir (new, absolute)>
# Each case replaces ONE marker of the 13 in a copy of zeo-rt 063af884 + the 13 markers and expects a REFUSE
# whose report names the stated reason, except the control, which must PASS.
set -uo pipefail
SC=$1; OUTD=$2; mkdir "$OUTD" || exit 2
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; cd "$GD" || exit 2
H=063af884b0504f0820fb89258d8c56df94e14535; M=e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
W=/Volumes/ZeoWork/zeo-ledger/d2-v24-20261015/markers
RUL=projects/zero-employee/evidence/zeo-rt/sow576-20261015/architect-exact-ruling.txt
D537=projects/zero-employee/evidence/zeo-rt/sow537-20261014; M537=SUPERSEDES-SHA256SUMS-31fe7fdfa347.tsv
D536=projects/zero-employee/evidence/zeo-rt/sow536-20261014; M536=SUPERSEDES-SHA256SUMS-392527874ef0.tsv
D546=projects/zero-employee/evidence/zeo-rt/sow546-20261015
mk() { # mk <case> <folder> <markername> <file with replacement content or "-" for no change>  -> prints head
  local case=$1 d=$2 name=$3 rep=$4 f C T oid
  export GIT_INDEX_FILE="$OUTD/idx-$case"
  git read-tree "$H"
  for f in "$W"/*; do b=${f##*/}; base=${b%%.tsv.*}.tsv; dd=$(echo "${b#*.tsv.}" | tr _ /); dd=${dd//zero\/employee/zero-employee}; oid=$(git hash-object -w "$f"); git update-index --add --cacheinfo 100644,$oid,$dd/$base; done
  if [ "$rep" = DELETE ]; then git update-index --force-remove "$d/$name"; elif [ "$rep" != "-" ]; then oid=$(git hash-object -w "$rep"); git update-index --add --cacheinfo 100644,$oid,$d/$name; fi
  T=$(git write-tree); C=$(printf 'qualification %s\n' "$case" | GIT_AUTHOR_DATE="1700000000 +0000" GIT_COMMITTER_DATE="1700000000 +0000" git commit-tree "$T" -p "$H"); unset GIT_INDEX_FILE; echo "$C"
}
orig() { cat "$W/$1".*"$2"*; }
pass=0; failc=0
run() { # run <case> <expect: PASS or substring> <d> <name> <replacement-file>
  local case=$1 want=$2 head rc rep
  head=$(mk "$case" "$3" "$4" "$5")
  bash "$SC" zeo-rt "$head" "$M" "$OUTD/out-$case" > "$OUTD/$case.stdout" 2>&1; rc=$?
  rep="$OUTD/out-$case/checks-zeo-rt.txt"
  if [ "$want" = PASS ]; then
    if [ $rc = 0 ]; then echo "ok   $case: PASS as expected"; pass=$((pass+1)); else echo "FAIL $case: expected PASS, got exit $rc"; failc=$((failc+1)); fi
  else
    if [ $rc = 1 ] && grep -qF "successor refused: $want" "$rep"; then echo "ok   $case: REFUSE with '$want'"; pass=$((pass+1)); else echo "FAIL $case: expected REFUSE '$want', exit $rc: $(grep 'successor refused' "$rep" | head -2 | tr '\n' ' ')"; failc=$((failc+1)); fi
  fi
}
T=$OUTD/t; mkdir "$T"
C537=$(orig SUPERSEDES-SHA256SUMS-31fe7fdfa347 sow537)
C536=$(orig SUPERSEDES-SHA256SUMS-392527874ef0 sow536)
HDR537=$(printf '%s\n' "$C537" | sed -n 1p); ROW537=$(printf '%s\n' "$C537" | sed -n 2p)
HDR536=$(printf '%s\n' "$C536" | sed -n 1p); ROW536=$(printf '%s\n' "$C536" | sed -n 2p)
TAB=$(printf '\t')
w() { printf '%s\n' "$2" > "$T/$1"; echo "$T/$1"; }
run control PASS "$D537" "$M537" -
run no-marker "no successor marker" "$D537" "$M537" DELETE
run header-wrong "header is not" "$D537" "$M537" "$(w h1 "$(printf 'supersedes-sha256 %064d\n%s' 0 "$ROW537")")"
run row-line-not-failing "is not a failing line" "$D537" "$M537" "$(w r1 "$(printf '%s\n%s' "$HDR537" "$(printf '%s' "$ROW537" | awk -F'\t' 'BEGIN{OFS="\t"}{$2=99;print}')")")"
run row-duplicated "listed twice" "$D537" "$M537" "$(w r2 "$(printf '%s\n%s\n%s' "$HDR537" "$ROW537" "$ROW537")")"
run row-sha-flipped "is not the original line" "$D537" "$M537" "$(w r3 "$(printf '%s\n%s' "$HDR537" "$(printf '%s' "$ROW537" | awk -F'\t' 'BEGIN{OFS="\t"}{$3=substr($3,1,63) ((substr($3,64,1)=="a")?"b":"a");print}')")")"
run path-dotdot "unsafe repo path" "$D537" "$M537" "$(w r4 "$(printf '%s\n%s' "$HDR537" "$(printf '%s' "$ROW537" | awk -F'\t' 'BEGIN{OFS="\t"}{$4="projects/../projects/zero-employee/evidence/zeo-rt/sow537-20261014/OPERATOR-PAGE-v8-DRAFT.md";print}')")")"
run path-absolute "unsafe repo path" "$D537" "$M537" "$(w r5 "$(printf '%s\n%s' "$HDR537" "$(printf '%s' "$ROW537" | awk -F'\t' 'BEGIN{OFS="\t"}{$4="/etc/hosts";print}')")")"
run path-directory "is not a regular tracked object" "$D537" "$M537" "$(w r6 "$(printf '%s\n%s' "$HDR537" "$(printf '%s' "$ROW537" | awk -F'\t' 'BEGIN{OFS="\t"}{$4="projects/zero-employee/evidence/zeo-rt/sow537-20261014";print}')")")"
run path-missing "is not a regular tracked object" "$D537" "$M537" "$(w r7 "$(printf '%s\n%s' "$HDR537" "$(printf '%s' "$ROW537" | awk -F'\t' 'BEGIN{OFS="\t"}{$4="projects/zero-employee/evidence/zeo-rt/sow537-20261014/NOPE.md";print}')")")"
run path-other-file "does not hash to the row sha256" "$D537" "$M537" "$(w r8 "$(printf '%s\n%s' "$HDR537" "$(printf '%s' "$ROW537" | awk -F'\t' 'BEGIN{OFS="\t"}{$4="projects/zero-employee/evidence/zeo-rt/sow537-20261014/SHA256SUMS";print}')")")"
run tracked-extra-field "tracked needs exactly 4 fields" "$D537" "$M537" "$(w r9 "$(printf '%s\n%s%sextra' "$HDR537" "$ROW537" "$TAB")")"
run unknown-kind "unknown row kind" "$D537" "$M537" "$(w r10 "$(printf '%s\n%s' "$HDR537" "$(printf '%s' "$ROW537" | sed 's/^tracked/skipped/')")")"
run blank-line "line number not numeric" "$D537" "$M537" "$(w r11 "$(printf '%s\n\n%s' "$HDR537" "$ROW537")")"
run incomplete-no-rows "incomplete" "$D537" "$M537" "$(w r12 "$HDR537")"
run omitted-note-sha-wrong "note missing or does not hash" "$D536" "$M536" "$(w o1 "$(printf '%s\n%s' "$HDR536" "$(printf '%s' "$ROW536" | awk -F'\t' 'BEGIN{OFS="\t"}{$6="0000000000000000000000000000000000000000000000000000000000000000";print}')")")"
run omitted-claim-wrong "claimed path is not the original" "$D536" "$M536" "$(w o2 "$(printf '%s\n%s' "$HDR536" "$(printf '%s' "$ROW536" | awk -F'\t' 'BEGIN{OFS="\t"}{$4="native535/OTHER.tar.gz";print}')")")"
NOTE_TAR=projects/zero-employee/evidence/zeo-rt/sow574-20261015/PROPOSED-OMISSION-EXTERNAL-TAR.json
NSHA=$(git show "$H:$NOTE_TAR" | shasum -a 256 | cut -c1-64)
run omitted-wrong-note "note does not name the original manifest" "$D536" "$M536" "$(w o3 "$(printf '%s\n%s' "$HDR536" "$(printf '%s' "$ROW536" | awk -F'\t' -v n="$NOTE_TAR" -v s="$NSHA" 'BEGIN{OFS="\t"}{$5=n;$6=s;print}')")")"
RULX=projects/zero-employee/evidence/zeo-rt/sow574-20261015/RULING-REQUEST-D2-APPEND-ONLY.md
RSHX=$(git show "$H:$RULX" | shasum -a 256 | cut -c1-64)
run omitted-ruling-not-architect "ruling lacks a" "$D536" "$M536" "$(w o4 "$(printf '%s\n%s' "$HDR536" "$(printf '%s' "$ROW536" | awk -F'\t' -v n="$RULX" -v s="$RSHX" 'BEGIN{OFS="\t"}{$7=n;$8=s;print}')")")"
run omitted-ruling-sha-wrong "ruling missing or does not hash" "$D536" "$M536" "$(w o5 "$(printf '%s\n%s' "$HDR536" "$(printf '%s' "$ROW536" | awk -F'\t' 'BEGIN{OFS="\t"}{$8="1111111111111111111111111111111111111111111111111111111111111111";print}')")")"
run omitted-as-tracked "tracked needs exactly 4 fields" "$D536" "$M536" "$(w o6 "$(printf '%s\n%s' "$HDR536" "$(printf '%s' "$ROW536" | sed 's/^omitted/tracked/')")")"
run omitted-missing-fields "omitted needs exactly 8 fields" "$D536" "$M536" "$(w o7 "$(printf '%s\n%s' "$HDR536" "$(printf '%s' "$ROW536" | awk -F'\t' 'BEGIN{OFS="\t"}{print $1,$2,$3,$4,$5}')")")"
echo "qualification: $pass ok, $failc FAIL"
[ $failc = 0 ]
