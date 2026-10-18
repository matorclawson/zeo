#!/usr/bin/env bash
cd /Volumes/ZeoWork/zeo-ledger/d2-v27-20261015 || exit 2
M=e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa; mkdir aa
for pair in "pomar e285995c9dd2a21e31abf72d39a08d8583f12f83" "zeroemployee e9171cbfe9c2068a296fa407c48f22e19cc274f7" "zeo-rt c73b2b7c0d182276ec80e7229ddb8aeabc1d5d32" "zeo-rt 8b62f29898eb38ad31bf28279c9bdae5dbfedbab"; do set -- $pair; s=$1; h=$2; t=$s-${h:0:8}
  bash /Volumes/ZeoWork/tmp/zeo-ledger/d2-check-v26.sh $s $h $M $PWD/aa/$t-v26 > aa/$t-v26.out 2>&1; r1=$?
  bash $PWD/v27-work.sh $s $h $M $PWD/aa/$t-v27 > aa/$t-v27.out 2>&1; r2=$?
  if cmp -s aa/$t-v26/checks-$s.txt aa/$t-v27/checks-$s.txt; then echo "AA $t: exit $r1/$r2, checks IDENTICAL"; else echo "AA $t: exit $r1/$r2 DIFFER"; diff aa/$t-v26/checks-$s.txt aa/$t-v27/checks-$s.txt | head -5 | cut -c1-160; fi
done
bash qualify-d2v27.sh /Volumes/ZeoWork/tmp/zeo-ledger/d2-check-v26.sh $PWD/v27-work.sh $PWD/qual1
