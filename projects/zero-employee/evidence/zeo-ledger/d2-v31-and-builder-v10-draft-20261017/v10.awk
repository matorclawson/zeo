NR==2 { print "# build-candidate-v10.sh - (v10, on the council review of v9, zc-ldg-builder-v9-cd14-v1: ADEQUATE with P3s; v9 is not edited. v10 makes the de-duplication host-independent: LC_ALL=C sort -u. Nothing else changes from v9.)"; print; c1++; next }
index($0, "sort -u \"$D/added-md.txt\" -o \"$D/added-md.txt\"")==1 { print "LC_ALL=C sort -u \"$D/added-md.txt\" -o \"$D/added-md.txt\""; c2++; next }
{ print }
END { if (c1!=1||c2!=1) { print "EDIT COUNT WRONG " c1 c2 > "/dev/stderr"; exit 1 } }
