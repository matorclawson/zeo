#!/bin/bash
# run-sim.sh <scenario>: org-worker-repin-1.sh against a fake tree.
# pass; nofreeze (2); working (newest observation ENABLED: 2); active140 (the
# reconcile keeps refusing owned_execution_active: 1, fixed bytes kept);
# nostart (the new bytes never run: rolled back, 3).
set -u
SC=$1
HERE=$(cd "$(dirname "$0")/.." && pwd)
S=$(mktemp -d "${TMPDIR:-/tmp}/owrepin.XXXXXX")
L=org.zeroemployee.zeo.ci.worker.org.20260920.v3
PLAN=org-runtime-worker-20260920-v4
C=1111111111111111111111111111111111111111
O=$S/worker/local-ci/workers/$PLAN/observations
mkdir -p $S/bin $S/LaunchAgents $S/slots/$L $S/self-deploy/state/builds/$C/unsigned $S/pkg/unsigned $S/ld $O
# The "binaries" are scripts: the old one only identifies itself; the new one
# answers reconcile per scenario.
printf '#!/bin/bash\necho old-bytes\n' > $S/slots/$L/zeo-darwin-arm64; chmod 0700 $S/slots/$L/zeo-darwin-arm64
cat > $S/pkg/unsigned/zeo-darwin-arm64 <<X
#!/bin/bash
# new-bytes
[ "\$1 \$2 \$3" = "ci worker reconcile" ] || exit 0
[ "$SC" = active140 ] && { echo "zeo: ci.worker_reconciliation_refused: ci.worker_owned_execution_active"; exit 1; }
: > $S/ld/reconciled; exit 0
X
chmod 0700 $S/pkg/unsigned/zeo-darwin-arm64
cp $S/pkg/unsigned/zeo-darwin-arm64 $S/self-deploy/state/builds/$C/unsigned/
U=$(shasum -a 256 $S/pkg/unsigned/zeo-darwin-arm64 | cut -d' ' -f1)
printf '{"commit":"%s","request":"%s","sha256":"%s"}' $C $(printf 'ab%.0s' {1..32}) $U > $S/self-deploy/state/builds/$C/unsigned.json
plutil -create xml1 $S/LaunchAgents/$L.plist
plutil -insert Label -string $L $S/LaunchAgents/$L.plist
plutil -insert ProgramArguments -array $S/LaunchAgents/$L.plist
plutil -insert ProgramArguments.0 -string $S/slots/$L/zeo-darwin-arm64 $S/LaunchAgents/$L.plist
PS=$(shasum -a 256 $S/LaunchAgents/$L.plist | cut -d' ' -f1)
[ "$SC" = nofreeze ] || : > $S/self-deploy/state/FREEZE
if [ "$SC" = working ]; then echo '{"state":"ENABLED"}' > $O/1790000000000000000-ENABLED.json
else echo '{"state":"BLOCKED","reason":"ci.worker_provider_response_invalid"}' > $O/1790000000000000000-BLOCKED.json; fi
: > $S/ld/loaded; echo 100 > $S/ld/pid
printf '#!/bin/bash\n[ "$1" = --force ] && { for a; do f=$a; done; printf "#sig\\n" >> "$f"; }\nexit 0\n' > $S/bin/codesign
printf '#!/bin/bash\necho "BIND OK (fake)"\n' > $S/bin/bind-check.sh
cat > $S/bin/launchctl <<X
#!/bin/bash
S=$S; SC=$SC; SLOT=$S/slots/$L/zeo-darwin-arm64; O=$O
X
cat >> $S/bin/launchctl <<'X'
case "$1" in
  print)
    [ -e $S/ld/loaded ] || { echo "Could not find service"; exit 113; }
    printf '\tstate = running\n\tpid = %s\n\tprogram = %s\n' "$(cat $S/ld/pid)" "$SLOT"; exit 0 ;;
  bootout)
    [ -e $S/ld/loaded ] || { echo "Boot-out failed: 3: No such process"; exit 3; }
    rm -f $S/ld/loaded; exit 0 ;;
  bootstrap)
    [ -e $S/ld/loaded ] && { echo "Bootstrap failed: 5: Input/output error"; exit 5; }
    if [ "$SC" = nostart ] && grep -q new-bytes $SLOT; then echo "Bootstrap failed: 122: Path had bad ownership/permissions"; exit 122; fi
    : > $S/ld/loaded; echo $(( $(cat $S/ld/pid) + 1 )) > $S/ld/pid
    # The worker records ENABLED on a retry once it has been reconciled.
    ( for i in 1 2 3 4 5 6; do sleep 1; if [ -e $S/ld/reconciled ]; then echo '{"state":"ENABLED"}' > $O/$(date +%s)000000001-ENABLED.json; exit; fi; done ) >/dev/null 2>&1 &
    exit 0 ;;
esac
exit 0
X
chmod 0700 $S/bin/*
sed -e "s/^COMMIT=@COMMIT@/COMMIT=$C/" -e "s/^REQUEST=@REQUEST@/REQUEST=$(printf 'ab%.0s' {1..32})/" -e "s/^UNSIGNED_SHA=@UNSIGNED_SHA@/UNSIGNED_SHA=$U/" \
    -e "s/^LOG_SHA=@LOG_SHA@/LOG_SHA=$(printf 'cd%.0s' {1..32})/" -e "s/^PLIST_SHA=.*/PLIST_SHA=$PS/" "$HERE/org-worker-repin-1.sh" > $S/repin.sh
chmod 0700 $S/repin.sh
ZEO_REPIN_SANDBOX=$S $S/repin.sh; rc=$?
echo "SIM $SC exit=$rc slot=$(grep -q new-bytes $S/slots/$L/zeo-darwin-arm64 && echo new || echo old) loaded=$([ -e $S/ld/loaded ] && echo yes || echo no) freeze=$([ -e $S/self-deploy/state/FREEZE ] && echo on || echo off) enabled=$(ls $O | grep -c ENABLED)"
