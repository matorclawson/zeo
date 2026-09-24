#!/bin/bash
# run-sim.sh <scenario>: runs deploy-watch-repin-1.sh against a fake tree.
# Scenarios: pass, nofreeze, slow-eio (bootout returns before the job is gone;
# one transient refusal), stale-deployable (a newer merge than the fix is
# recorded: preflight refuses), badpass (the new bytes' first pass errors: rollback),
# rbfail (every bootstrap after the first swap is refused: exit 3).
set -u
SC=$1
HERE=$(cd "$(dirname "$0")/.." && pwd)
S=$(mktemp -d "${TMPDIR:-/tmp}/dwrepin.XXXXXX")
L=org.zeroemployee.zeo.ci.deploy.watch.20260923
C=1111111111111111111111111111111111111111
mkdir -p $S/bin $S/LaunchAgents $S/slots/$L $S/self-deploy/state/builds/$C/unsigned $S/logs/ci-deploy-watch-20260923 $S/pkg/unsigned $S/ld
printf 'old-bytes\n' > $S/slots/$L/zeo-darwin-arm64
printf 'new-bytes\n' > $S/pkg/unsigned/zeo-darwin-arm64
cp $S/pkg/unsigned/zeo-darwin-arm64 $S/self-deploy/state/builds/$C/unsigned/
U=$(shasum -a 256 $S/pkg/unsigned/zeo-darwin-arm64 | cut -d' ' -f1)
printf '{"commit":"%s","request":"%s","sha256":"%s"}' $C $(printf 'ab%.0s' {1..32}) $U > $S/self-deploy/state/builds/$C/unsigned.json
plutil -create xml1 $S/LaunchAgents/$L.plist
plutil -insert Label -string $L $S/LaunchAgents/$L.plist
plutil -insert ProgramArguments -array $S/LaunchAgents/$L.plist
plutil -insert ProgramArguments.0 -string $S/slots/$L/zeo-darwin-arm64 $S/LaunchAgents/$L.plist
PS=$(shasum -a 256 $S/LaunchAgents/$L.plist | cut -d' ' -f1)
[ "$SC" = nofreeze ] || : > $S/self-deploy/state/FREEZE
echo "zeo-ci at=2026-09-24T05:16:27Z phase=deploy.watch outcome=frozen duration=0.003s" > $S/logs/ci-deploy-watch-20260923/watch.stdout
mkdir -p $S/deployable
printf '{"recorded_at":"2026-09-24T04:42:18.072013Z"}' > $S/deployable/2222222222222222222222222222222222222222.json
printf '{"recorded_at":"2026-09-24T12:00:00.000001Z"}' > $S/deployable/$C.json
[ "$SC" = stale-deployable ] && printf '{"recorded_at":"2026-09-24T13:00:00.000001Z"}' > $S/deployable/3333333333333333333333333333333333333333.json
: > $S/ld/loaded; echo 100 > $S/ld/pid; echo 0 > $S/ld/bootstraps
cat > $S/bin/codesign <<'X'
#!/bin/bash
# fake codesign: --force --sign appends a signature line; -v accepts anything.
for a in "$@"; do f=$a; done
case "$1" in --force) printf 'SIG\n' >> "$f" ;; esac
exit 0
X
cat > $S/bin/bind-check.sh <<'X'
#!/bin/bash
echo "BIND OK (fake)"
X
cat > $S/bin/launchctl <<X
#!/bin/bash
S=$S; SC=$SC; SLOT=$S/slots/$L/zeo-darwin-arm64
X
cat >> $S/bin/launchctl <<'X'
case "$1" in
  print)
    [ -e $S/ld/loaded ] || { echo "Could not find service"; exit 113; }
    printf '\tstate = running\n\tpid = %s\n\tprogram = %s\n' "$(cat $S/ld/pid)" "$SLOT"; exit 0 ;;
  bootout)
    [ -e $S/ld/loaded ] || { echo "Boot-out failed: 3: No such process"; exit 3; }
    if [ "$SC" = slow-eio ]; then (sleep 2; rm -f $S/ld/loaded) & else rm -f $S/ld/loaded; fi
    exit 0 ;;
  bootstrap)
    n=$(( $(cat $S/ld/bootstraps) + 1 )); echo $n > $S/ld/bootstraps
    [ -e $S/ld/loaded ] && { echo "Bootstrap failed: 5: Input/output error"; exit 5; }
    [ "$SC" = slow-eio ] && [ $n = 1 ] && { echo "Bootstrap failed: 5: Input/output error"; exit 5; }
    [ "$SC" = rbfail ] && [ $n -ge 2 ] && { echo "Bootstrap failed: 122: Path had bad ownership/permissions"; exit 122; }
    : > $S/ld/loaded; echo $(( $(cat $S/ld/pid) + 1 )) > $S/ld/pid
    out=frozen; err=""
    if grep -q new-bytes $SLOT && { [ "$SC" = badpass ] || [ "$SC" = rbfail ]; }; then err=" error=selfdeploy.fake"; fi
    ( sleep 1; echo "zeo-ci at=$(date -u +%FT%TZ) phase=deploy.watch outcome=$out$err duration=0.001s" >> $S/logs/ci-deploy-watch-20260923/watch.stdout ) &
    exit 0 ;;
esac
exit 0
X
chmod 0700 $S/bin/*
sed -e "s/^COMMIT=@COMMIT@/COMMIT=$C/" -e "s/^REQUEST=@REQUEST@/REQUEST=$(printf 'ab%.0s' {1..32})/" -e "s/^UNSIGNED_SHA=@UNSIGNED_SHA@/UNSIGNED_SHA=$U/" \
    -e "s/^LOG_SHA=@LOG_SHA@/LOG_SHA=$(printf 'cd%.0s' {1..32})/" -e "s/^PLIST_SHA=.*/PLIST_SHA=$PS/" "$HERE/deploy-watch-repin-1.sh" > $S/repin.sh
chmod 0700 $S/repin.sh
ZEO_REPIN_SANDBOX=$S ZEO_REPIN_TRIAL=1 $S/repin.sh; rc=$?
echo "SIM $SC exit=$rc slot=$(head -1 $S/slots/$L/zeo-darwin-arm64) loaded=$([ -e $S/ld/loaded ] && echo yes || echo no) freeze=$([ -e $S/self-deploy/state/FREEZE ] && echo on || echo lifted) previous=$(ls $S/previous 2>/dev/null | wc -l | tr -d ' ')"
