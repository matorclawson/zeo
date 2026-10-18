NR==2 { print "# build-candidate-v9.sh - (v9, a fix of an instrument bug found 2026-10-17 on a chained candidate: the added-file list collected one diff per head, so a file added by an earlier head of a chain was listed once per later head; the validator counts a file once, so the strict graded-equals-listed check refused a clean candidate (zeroemployee chain: 700 lines, 176 distinct files, 176 graded). v9 de-duplicates the list with sort -u before linting; nothing else changes from v8.)"; print; c1++; next }
index($0, "FT=$(git rev-parse \"$TIP^{tree}\"); echo \"final tree $FT\"")==1 { print "sort -u \"$D/added-md.txt\" -o \"$D/added-md.txt\""; print; c2++; next }
{ print }
END { if (c1!=1||c2!=1) { print "EDIT COUNT WRONG " c1 c2 > "/dev/stderr"; exit 1 } }
