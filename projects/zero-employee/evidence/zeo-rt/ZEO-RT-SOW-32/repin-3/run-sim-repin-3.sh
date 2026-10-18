#!/bin/bash
# run-sim-repin-3.sh <scenario>: repin-3.sh against a fake tree.
# pass 0; working (org worker admitting work) 2; orphan (reconcile refuses
# owned_execution_active twice, then succeeds: the orphan was cancelled) 0;
# worker-nostart 3; watch-nostart 1; watch-badpass 1.
set -u
SC=$1
HERE=$(cd "$(dirname "$0")/.." && pwd)
S=$(mktemp -d "${TMPDIR:-/tmp}/repin3.XXXXXX")
W=org.zeroemployee.zeo.ci.worker.org.20260920.v3
D=org.zeroemployee.zeo.ci.deploy.watch.20260923
PLAN=org-runtime-worker-20260920-v4
C=1111111111111111111111111111111111111111
O=$S/worker/local-ci/workers/$PLAN/observations
WS=$S/logs/ci-deploy-watch-20260923/watch.stdout
mkdir -p $S/bin $S/LaunchAgents $S/slots/$W $S/slots/$D $S/self-deploy/state/builds/$C/unsigned $S/pkg/unsigned $S/ld/$W $S/ld/$D $O $(dirname $WS)
for l in $W $D; do printf '#!/bin/bash\necho old-bytes\n' > $S/slots/$l/zeo-darwin-arm64; chmod 0700 $S/slots/$l/zeo-darwin-arm64; done
cat > $S/pkg/unsigned/zeo-darwin-arm64 <<X
#!/bin/bash
# new-bytes
[ "\$1 \$2 \$3" = "ci worker reconcile" ] || exit 0
n=\$(( \$(cat $S/ld/reconciles 2>/dev/null || echo 0) + 1 )); echo \$n > $S/ld/reconciles
if [ "$SC" = orphan ] && [ \$n -le 2 ]; then echo "zeo: ci.worker_reconciliation_refused: ci.worker_owned_execution_active"; exit 1; fi
: > $S/ld/reconciled; exit 0
X
chmod 0700 $S/pkg/unsigned/zeo-darwin-arm64
cp $S/pkg/unsigned/zeo-darwin-arm64 $S/self-deploy/state/builds/$C/unsigned/
U=$(shasum -a 256 $S/pkg/unsigned/zeo-darwin-arm64 | cut -d' ' -f1)
printf '{"commit":"%s","request":"%s","sha256":"%s"}' $C $(printf 'ab%.0s' {1..32}) $U > $S/self-deploy/state/builds/$C/unsigned.json
for l in $W $D; do
  plutil -create xml1 $S/LaunchAgents/$l.plist; plutil -insert Label -string $l $S/LaunchAgents/$l.plist
  plutil -insert ProgramArguments -array $S/LaunchAgents/$l.plist; plutil -insert ProgramArguments.0 -string $S/slots/$l/zeo-darwin-arm64 $S/LaunchAgents/$l.plist
  : > $S/ld/$l/loaded; echo 100 > $S/ld/$l/pid
done
WPS=$(shasum -a 256 $S/LaunchAgents/$W.plist | cut -d' ' -f1); DPS=$(shasum -a 256 $S/LaunchAgents/$D.plist | cut -d' ' -f1)
if [ "$SC" = working ]; then echo '{"state":"ENABLED"}' > $O/1790000000000000000-ENABLED.json
else echo '{"state":"BLOCKED","reason":"ci.worker_provider_response_invalid"}' > $O/1790000000000000000-BLOCKED.json; fi
echo "zeo-ci at=2026-09-24T16:00:00Z phase=deploy.watch outcome=stopped duration=0.001s" > $WS
printf '#!/bin/bash\n[ "$1" = --force ] && { for a; do f=$a; done; printf "#sig\\n" >> "$f"; }\nexit 0\n' > $S/bin/codesign
printf '#!/bin/bash\necho "BIND OK (fake)"\n' > $S/bin/bind-check.sh
cat > $S/bin/launchctl <<X
#!/bin/bash
S=$S; SC=$SC; W=$W; D=$D; O=$O; WS=$WS
X
cat >> $S/bin/launchctl <<'X'
target=${2##*/}; [ "$1" = bootstrap ] && target=$(basename "$3" .plist)
L=$S/ld/$target; SLOT=$S/slots/$target/zeo-darwin-arm64
case "$1" in
  print) [ -e $L/loaded ] || { echo "Could not find service"; exit 113; }
    printf '\tstate = running\n\tpid = %s\n\tprogram = %s\n' "$(cat $L/pid)" "$SLOT"; exit 0 ;;
  bootout) [ -e $L/loaded ] || { echo "Boot-out failed: 3: No such process"; exit 3; }; rm -f $L/loaded; exit 0 ;;
  bootstrap)
    [ -e $L/loaded ] && { echo "Bootstrap failed: 5: Input/output error"; exit 5; }
    if grep -q new-bytes $SLOT; then
      { [ "$SC" = worker-nostart ] && [ $target = $W ]; } && { echo "Bootstrap failed: 122: bad"; exit 122; }
      { [ "$SC" = watch-nostart ] && [ $target = $D ]; } && { echo "Bootstrap failed: 122: bad"; exit 122; }
    fi
    : > $L/loaded; echo $(( $(cat $L/pid) + 1 )) > $L/pid
    if [ $target = $W ]; then
      ( for i in $(seq 1 12); do sleep 1; [ -e $S/ld/reconciled ] && { echo '{"state":"ENABLED"}' > $O/$(date +%s)000000001-ENABLED.json; exit; }; done ) >/dev/null 2>&1 &
    else
      err=""; { [ "$SC" = watch-badpass ] && grep -q new-bytes $SLOT; } && err=" error=selfdeploy.fake"
      ( sleep 1; echo "zeo-ci at=$(date -u +%FT%TZ) phase=deploy.watch outcome=stopped$err duration=0.001s" >> $WS ) >/dev/null 2>&1 &
    fi
    exit 0 ;;
esac
exit 0
X
chmod 0700 $S/bin/*
sed -e "s/^COMMIT=@COMMIT@/COMMIT=$C/" -e "s/^REQUEST=@REQUEST@/REQUEST=$(printf 'ab%.0s' {1..32})/" -e "s/^UNSIGNED_SHA=@UNSIGNED_SHA@/UNSIGNED_SHA=$U/" \
    -e "s/^LOG_SHA=@LOG_SHA@/LOG_SHA=$(printf 'cd%.0s' {1..32})/" -e "s/^WORKER_PLIST_SHA=.*/WORKER_PLIST_SHA=$WPS/" -e "s/^WATCH_PLIST_SHA=.*/WATCH_PLIST_SHA=$DPS/" "$HERE/repin-3.sh" > $S/repin.sh
chmod 0700 $S/repin.sh
ZEO_REPIN_SANDBOX=$S $S/repin.sh; rc=$?
s() { grep -q new-bytes $S/slots/$1/zeo-darwin-arm64 && echo new || echo old; }
echo "SIM $SC exit=$rc worker=$(s $W) watch=$(s $D) enabled=$(ls $O | grep -c ENABLED) reconciles=$(cat $S/ld/reconciles 2>/dev/null || echo 0)"
