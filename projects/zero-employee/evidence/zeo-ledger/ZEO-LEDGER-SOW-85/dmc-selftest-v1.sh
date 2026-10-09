#!/bin/bash
# dmc-selftest-v1.sh - self-test of deletion-manifest-check-v1.sh on a throwaway fixture repository (no real content)
set -u
Z=/Volumes/ZeoWork/tmp/zeo-ledger; F=$(mktemp -d $Z/dmc-fixture.XXXXXX); cd "$F"
git init -q r; cd r; git config user.email t@t; git config user.name t
mkdir -p a s; echo one > a/x.txt; echo two > a/y.txt; git add .; git commit -qm base; B0=$(git rev-parse HEAD)
echo notice > s/x.removed.md; git add s; git commit -qm successor; P=$(git rev-parse HEAD)
git rm -q a/x.txt; git commit -qm del; C=$(git rev-parse HEAD)
XB=$(git rev-parse "${P}:a/x.txt"); YB=$(git rev-parse "${P}:a/y.txt"); cd ..
H=$'path\tblob_id\tintroduced_commit\tclassification\tclassified_by\towner_seat\tsuccessor_path\treason'
row() { printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$@"; }
{ echo "$H"; row a/x.txt $XB $B0 protected ZEO-RT zeo-rt s/x.removed.md credential-shaped; } > good.tsv
{ echo "$H"; row a/x.txt $YB $B0 protected ZEO-RT zeo-rt s/x.removed.md r; } > wrongblob.tsv
{ echo "$H"; row a/x.txt $XB $B0 protected ZEO-RT zeo-rt s/x.removed.md r; row a/y.txt $YB $B0 protected ZEO-RT zeo-rt s/x.removed.md r; } > extrarow.tsv
{ echo "$H"; row a/x.txt $XB $B0 protected ZEO-RT zeo-rt s/missing.md r; } > nosucc.tsv
{ echo "$H"; row a/x.txt $XB $B0 secret ZEO-RT zeo-rt s/x.removed.md r; } > badclass.tsv
{ printf 'path\tblob\n'; printf 'a/x.txt\t%s\n' $XB; } > badheader.tsv
for m in good wrongblob extrarow nosucc badclass badheader; do echo "### $m"; bash $Z/deletion-manifest-check-v1.sh r $P $C $m.tsv; echo "rc=$?"; done
