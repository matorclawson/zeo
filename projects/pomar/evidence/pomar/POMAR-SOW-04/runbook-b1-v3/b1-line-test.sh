#!/bin/bash
# Tests runbook B1 v3's one-line blocks with their real guards, in zsh and bash.
# Stubs (scratchpad only): scutil (fake host), id (fake account), pbpaste
# (fake clipboard), and recorders for scp/ssh/sudo. Nothing leaves the scratchpad.
set -u
R=$HOME/zeo/tmp/pomar/runbook-b1-v3
S=$HOME/zeo/tmp/pomar/runbook-b1
C=$R/issue-728-comment-38.md
T=$(cd "$(dirname "$0")" && pwd)/b1t
F='```'
{ cat $R/head.md; echo "$F"; cat $S/opB1-vztest.sh; echo "$F"; cat $R/mid.md; echo "$F"; cat $S/opB1-cleanup.sh; echo "$F"; cat $R/tail.md; } > $C
echo "comment: tabs=$(grep -c $'\t' $C) bytes=$(wc -c <$C)"
awk -v f="$F" '$0==f{inb=!inb; next} inb && /^\[ "\$\(scutil/' $C > $R/lines.txt
echo "one-line blocks: $(wc -l < $R/lines.txt)"
mkdir -p $T/bin
printf '#!/bin/bash\necho "$FAKEHOST"\n' > $T/bin/scutil
printf '#!/bin/bash\n[ "$1" = -un ] && { echo riverar; exit; }; /usr/bin/id "$@"\n' > $T/bin/id
printf '#!/bin/bash\ncat "$CLIPFILE"\n' > $T/bin/pbpaste
for c in scp ssh sudo; do printf '#!/bin/bash\necho "STUB %s $*" >> "$STUBLOG"\n' $c > $T/bin/$c; done
chmod +x $T/bin/*
run() { # shell host clipfile lineno
  env -i PATH=$T/bin:/usr/bin:/bin HOME=$T/home FAKEHOST=$2 CLIPFILE=$3 STUBLOG=$T/stub.log $1 -c "$(sed -n ${4}p $R/lines.txt | sed 's/-lt 300/-lt 3/')" 2>&1 | tail -3
  [ -f $T/stub.log ] && { sed 's/^/    /' $T/stub.log; rm -f $T/stub.log; }
}
# the clipboard as GitHub's copy button gives it: no final newline
n=$(($(wc -c <$S/opB1-vztest.sh)-1)); head -c $n $S/opB1-vztest.sh > $T/clipA
n=$(($(wc -c <$S/opB1-cleanup.sh)-1)); head -c $n $S/opB1-cleanup.sh > $T/clipB
echo "not the script" > $T/clipX
printf '#%sbin/bash\nmangled\n' '!/' > $T/clipM
for sh in "zsh -f" bash; do
  rm -rf $T/home; mkdir -p $T/home; echo "##### $sh"
  echo "-- 1 on MacBook (refuse):"; run "$sh" ENG-UK-0006 $T/clipA 1; ls -A $T/home
  echo "-- 1:"; run "$sh" IMAC $T/clipA 1
  echo "-- 2 wrong clip:"; run "$sh" IMAC $T/clipX 2; ls -A $T/home/pomar-b1
  echo "-- 2 mangled script clip:"; run "$sh" IMAC $T/clipM 2
  echo "-- 2 good:"; run "$sh" IMAC $T/clipA 2
  echo "-- 3 good:"; run "$sh" IMAC $T/clipB 3
  echo "-- 4:"; run "$sh" IMAC $T/clipB 4
  echo "-- 5 on MacBook (refuse):"; run "$sh" ENG-UK-0006 $T/clipB 5
  echo "-- 6 on iMac (refuse):"; run "$sh" IMAC $T/clipB 6
  echo "-- 6:"; run "$sh" ENG-UK-0006 $T/clipB 6
  echo "-- 7:"; run "$sh" ENG-UK-0006 $T/clipB 7
  echo "-- 8 cleanup:"; run "$sh" ENG-UK-0006 $T/clipB 8
  echo "-- 9 on iMac (refuse):"; run "$sh" IMAC $T/clipB 9
  echo "-- files:"; ls -A $T/home/pomar-b1; (cd $T/home/pomar-b1 && shasum -a 256 opB1-*.sh | cut -c1-16)
done
