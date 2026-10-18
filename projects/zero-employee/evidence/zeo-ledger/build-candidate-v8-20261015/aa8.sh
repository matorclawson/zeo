#!/bin/bash
cd /Volumes/ZeoWork/zeo-ledger/cand-v8-20261015 || exit 2
bash /Volumes/ZeoWork/zeo-ledger/cand-v7-20261015/qualify-v7.sh $PWD/build-candidate-v8.sh $PWD/qual-regress2 > regress2.result 2>&1
M=e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
for x in zeo-rt=c73b2b7c zeo-rt=8b62f298 pomar=e285995c zeroemployee=e9171cbf; do
  n=${x%%=*}; s=${x#*=}; h=$(git -C /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate rev-parse "$s^{commit}") || continue
  for v in 7 8; do
    if [ $v = 7 ]; then SC=/Volumes/ZeoWork/zeo-ledger/cand-v7-20261015/v7-work.sh; else SC=$PWD/build-candidate-v8.sh; fi
    bash $SC $PWD/aa-$n-$s-v$v $M $n=$h > aa-$n-$s-v$v.out 2>&1; echo "exit $?" >> aa-$n-$s-v$v.out
  done
  if diff <(sed "s#aa-$n-$s-v[78]#X#g" aa-$n-$s-v7.out) <(sed "s#aa-$n-$s-v[78]#X#g" aa-$n-$s-v8.out) > /dev/null; then echo "AA $n-$s: IDENTICAL ($(tail -1 aa-$n-$s-v8.out))"; else echo "AA $n-$s: DIFFERENT"; fi
done
echo DONE
