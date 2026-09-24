#!/bin/bash
# Simulation harness for repin-2-v1.sh. It relocates every path into a
# sandbox, and replaces launchctl, security, ps and codesign's identity
# signing with fakes that model the jobs. Then it runs one scenario.
# Everything else is real: the package's plans and policies are installed
# by the real zeo binary (the proof build of main a53c7767, request
# 4d311d93…), and the binding check strips and compares a real ad-hoc
# signature. It never calls the real launchctl, and never touches files
# outside the sandbox.
set -eu
SCENARIO=$1
HERE=$(cd "$(dirname "$0")" && pwd)
SRC=$HERE/../${REPIN_SCRIPT:-repin-2-v2.sh}
REPIN2=$HERE/..
S=$(mktemp -d "$HERE/sandbox.$SCENARIO.XXXX")
mkdir -p "$S/bin" "$S/launchd" "$S/runs"
rel() { sed -e "s#/Users/rodbot#$S/home#g" -e "s#/Volumes/ZeoWork/runtime#$S/runtime#g"; }
sh256() { shasum -a 256 "$1" | cut -d' ' -f1; }

COMMIT=${SIM_COMMIT:-a53c7767978003ccbee04b3e9a2ba36db62a4fad}
REQUEST=${SIM_REQUEST:-4d311d93f145dd5ce0e044a2297c43d4573c0fc9d4d1b6c7ebd7e0d8f0a440c1}
REALREQ=/Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/requests/$REQUEST

# Package: the real files, with paths relocated where the script or the
# engine reads them as paths. Plans and policies stay byte-identical, since
# their digests are pinned.
P=$S/pkg; mkdir -p "$P/unsigned" "$P/org-server" "$P/config" "$P/plists"
cp "${SIM_BIN:-$REPIN2/build/proof-extract/zeo-darwin-arm64}" "$P/unsigned/zeo-darwin-arm64"
cp "$REPIN2/org-server/"{template-plan.json,publisher-policy.json,server-policy.json} "$P/org-server/"
cp "$REPIN2/config/controller-policy-v2.json" "$P/config/"
rel <"$REPIN2/config/deploy.json" >"$P/config/deploy.json"
rel <"$REPIN2/config/supervisor.json" >"$P/config/supervisor.json"
for f in "$REPIN2"/plists/*.plist; do rel <"$f" >"$P/plists/$(basename "$f")"; done
cp "$REPIN2/bind-check.sh" "$P/"
mkdir -p "$P/proof"; cp "$REPIN2/build/proof-extract/zeo-darwin-arm64" "$P/proof/"
(cd "$P" && shasum -a 256 unsigned/zeo-darwin-arm64 proof/zeo-darwin-arm64 org-server/*.json config/*.json plists/*.plist bind-check.sh >SHA256SUMS)
[ "$SCENARIO" = preflight-mismatch ] && echo '<!-- tampered -->' >>"$P/plists/org.zeroemployee.zeo.ci.controller.org.20260920.plist"

H=$S/home; L=$H/.local/share/zeo
# The signed build log and the installed build plan.
mkdir -p "$L/go-only-migration-20260911/local-ci/requests/$REQUEST" "$L/go-only-migration-20260911/local-ci/plans"
cp "$REALREQ/output.log" "$L/go-only-migration-20260911/local-ci/requests/$REQUEST/"
PROOFREQ=4d311d93f145dd5ce0e044a2297c43d4573c0fc9d4d1b6c7ebd7e0d8f0a440c1
mkdir -p "$L/go-only-migration-20260911/local-ci/requests/$PROOFREQ"
cp "/Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/requests/$PROOFREQ/output.log" "$L/go-only-migration-20260911/local-ci/requests/$PROOFREQ/"
cp /Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/plans/ci-deploy-build-20260923-v1.json "$L/go-only-migration-20260911/local-ci/plans/"
# The controller's root holds its plan and publisher policy, which v2 pins.
CR=$L/zero-employee-ci-gate-20260919/server-runtime
mkdir -p "$CR/local-ci/plans" "$CR/delivery-authority/policies" "$CR/server-ci/policies"
chmod 700 "$CR" "$CR/local-ci" "$CR/local-ci/plans" "$CR/delivery-authority" "$CR/delivery-authority/policies" "$CR/server-ci" "$CR/server-ci/policies"
REALCR=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime
cp $REALCR/local-ci/plans/org-runtime-server-20260920-v1.json "$CR/local-ci/plans/"
cp $REALCR/delivery-authority/policies/org-runtime-publisher-20260920-v1.json "$CR/delivery-authority/policies/"
cp $REALCR/server-ci/policies/org-runtime-production-20260920-v1.json "$CR/server-ci/policies/"
# Re-pin 1's binary (a stand-in with the real digest is not possible, so the
# sandbox pins the stand-in's), and the four live plists, relocated.
OLDB=$L/bin/zeo-standing-main-e0892043-20260923/zeo-darwin-arm64
mkdir -p "$(dirname "$OLDB")"; echo "re-pin 1 stand-in" >"$OLDB"
LA=$H/Library/LaunchAgents; mkdir -p "$LA"
for l in org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.controller.org.20260920 org.zeroemployee.zeo.ci.worker.ducktyper.20260919 org.zeroemployee.zeo.ci.server.ducktyper.20260919 org.zeroemployee.zeo.ci.server.org.20260914 org.zeroemployee.zeo.ci.worker.canary.20260914; do
  rel <"/Users/rodbot/Library/LaunchAgents/$l.plist" >"$LA/$l.plist"
done
OW=$L/org-runtime-worker-20260920/local-ci/workers/org-runtime-worker-20260920-v3
DW=$L/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/ducktyper-worker-20260919-v2
mkdir -p "$OW/observations" "$DW/observations" "$S/runtime/ducktyper-ci-migration-20260919/server-runtime/server-ci/held" "$H/Library/Logs/zeo"
: >"$OW/observations/$(date +%s)000000000-ENABLED.json"; : >"$DW/observations/$(date +%s)000000000-ENABLED.json"

# The script, relocated, with short windows and sleeps and the sandbox's
# digests where the sandbox's bytes differ from the real ones.
sed -e "s#/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21#$P#g" \
    -e "s#/Volumes/ZeoWork/tmp/zeo-rt/repin-2/runs#$S/runs#g" \
    -e "s#/Users/rodbot#$H#g" -e "s#/Volumes/ZeoWork/runtime#$S/runtime#g" \
    -e 's/^SERVER_WINDOW=1200/SERVER_WINDOW=12/' -e 's/^WORKER_WINDOW=1200/WORKER_WINDOW=12/' \
    -e 's/^SUP_WINDOW=600/SUP_WINDOW=12/' -e 's/^WATCH_WINDOW=600/WATCH_WINDOW=12/' -e 's/^OLD_WINDOW=180/OLD_WINDOW=8/' \
    -e 's/^PROOF_WINDOW=300/PROOF_WINDOW=12/' \
    -e 's/^TUNNEL_AGE=900/TUNNEL_AGE=2/' -e 's/^TUNNEL_MIN=840/TUNNEL_MIN=1/' \
    -e 's/sleep 30/sleep 1/' -e 's/sleep 60/sleep 1/' -e 's/sleep 10/sleep 1/' \
    -e "s/^COMMIT=PENDING/COMMIT=$COMMIT/" -e "s/^REQUEST=PENDING/REQUEST=$REQUEST/" \
    -e "s/^UNSIGNED_SHA=PENDING/UNSIGNED_SHA=$(sh256 "$P/unsigned/zeo-darwin-arm64")/" \
    -e "s/^LOG_SHA=PENDING/LOG_SHA=$(sh256 "$REALREQ/output.log")/" \
    -e "s/^OLD_BIN_SHA=.*/OLD_BIN_SHA=$(sh256 "$OLDB")/" \
    -e "s/5f6e3562b3eef3ac31ce415ff64db40ab431529e1558e2ae65b8d5206564d90e/$(sh256 "$LA/org.zeroemployee.zeo.ci.worker.org.20260920.v3.plist")/" \
    -e "s/b916e37b0100dcc51d3dcc75a3e785470c7227159297057e74d2947b5b700c46/$(sh256 "$LA/org.zeroemployee.zeo.ci.controller.org.20260920.plist")/" \
    -e "s/876ac4755207780437863af067575425ff861c3979ca64ae485b358cc5ddf72d/$(sh256 "$LA/org.zeroemployee.zeo.ci.worker.ducktyper.20260919.plist")/" \
    -e "s/635b839037da8de2b97dfb286662693135a6d1f3af49031c7f38e4c95792e749/$(sh256 "$LA/org.zeroemployee.zeo.ci.server.ducktyper.20260919.plist")/" \
    -e "s/6504668debf438133ccae38e527ca47b285c5225cfdee83b355a2161b73dd602/$(sh256 "$LA/org.zeroemployee.zeo.ci.server.org.20260914.plist")/g" \
    -e "s/15f0fb4e83958340a9a100878e9fa67c02b9069b93929671608c761a3af9652c/$(sh256 "$LA/org.zeroemployee.zeo.ci.worker.canary.20260914.plist")/g" \
    "$SRC" >"$S/repin.sh"
chmod +x "$S/repin.sh"

# Fakes.
cat >"$S/bin/security" <<'EOF'
#!/bin/bash
echo '  1) 0123456789ABCDEF0123456789ABCDEF01234567 "ZEO Runtime Code Signing"'
echo '     1 valid identities found'
EOF
cat >"$S/bin/codesign" <<'EOF'
#!/bin/bash
# Identity signing becomes an ad-hoc signature; a requirement check becomes
# a plain signature check. Everything else is the real codesign.
args=(); req=0
while [ $# -gt 0 ]; do
  case "$1" in
    --sign) args+=(--sign -); shift 2; continue ;;
    -R=*) req=1; shift; continue ;;
  esac
  args+=("$1"); shift
done
exec /usr/bin/codesign "${args[@]}"
EOF
cat >"$S/bin/ps" <<EOF
#!/bin/bash
# Two long-lived ssh children for every running worker.
for l in org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.worker.ducktyper.20260919; do
  [ -f $S/launchd/\$l/pid ] || continue
  [ "\$(cat $S/launchd/\$l/new 2>/dev/null)" = 1 ] || continue
  p=\$(cat $S/launchd/\$l/pid); echo "\$p 15:00 /usr/bin/ssh"; echo "\$p 15:00 /usr/bin/ssh"
done
EOF
cat >"$S/bin/launchctl" <<EOF
#!/bin/bash
S=$S; H=$H; L=$L; SCENARIO=$SCENARIO
echo "\$(date -u +%T) launchctl \$*" >>\$S/launchctl.calls
obsdir() { case "\$1" in *worker.org.20260920.v3) echo $OW/observations;; *worker.ducktyper*) echo $DW/observations;; esac; }
hb() { case "\$1" in
  *worker.org.20260920.v3) echo $OW/heartbeat.json;;
  *worker.ducktyper*) echo $DW/heartbeat.json;;
  *controller.org.20260920) echo $CR/server-ci/heartbeat/org-runtime-production-20260920-v2.json;;
  *server.ducktyper*) echo $S/runtime/ducktyper-ci-migration-20260919/server-runtime/server-ci/heartbeat/ducktyper-production-20260919-v2.json;;
  *server.orgrepo*) echo $L/org-repo-server-20260923/server-runtime/server-ci/heartbeat/org-repo-production-20260923-v1.json;;
  *supervise*) echo $L/supervisor-20260923/state/heartbeat.json;;
esac; }
obs() { d=\$(obsdir "\$1"); [ -n "\$d" ] || return 0; c=\$(( \$(cat \$S/seq 2>/dev/null || echo 0) + 1 )); echo \$c >\$S/seq; : >"\$d/\$(date +%s)\$(printf %09d \$c)-\$2.json"; }
beat() { f=\$(hb "\$1"); [ -n "\$f" ] || return 0; mkdir -p "\$(dirname "\$f")"; printf '{"at":"%s.123Z","cycle":1,"pid":%s,"state":"%s"}' "\$(date -u +%Y-%m-%dT%H:%M:%S)" "\$2" "\$3" >"\$f"; }
case "\$1" in
  managername) echo Aqua ;;
  kickstart)
    l=\${3##*/}; [ -f \$S/launchd/\$l/path ] || exit 113
    pid=\$((2000 + RANDOM)); echo \$pid >\$S/launchd/\$l/pid
    out=\$(plutil -extract StandardOutPath raw -o - "\$(cat \$S/launchd/\$l/path)")
    inproof=0; ls \$S/runs/*/proof/in-slot >/dev/null 2>&1 && inproof=1
    if [ \$inproof = 1 ] && [ "\$SCENARIO" = keychain-fail ]; then exit 0; fi
    if [ \$inproof = 1 ] && [ "\$SCENARIO" = keychain-held ]; then mkdir -p \$L/org-repo-server-20260923/server-runtime/server-ci/held; echo '{"reason":"delivery.secret_source_failed","state":"BLOCKED"}' >\$L/org-repo-server-20260923/server-runtime/server-ci/held/org-repo-production-20260923-v1.json; echo "zeo-ci HELD policy=org-repo-production-20260923-v1 class=credentials reason=delivery.secret_source_failed clear=..." >>"\$out"; exit 0; fi
    beat \$l \$pid serving; echo "zeo-ci at=\$(date -u +%FT%TZ) phase=cycle policy=p candidates=0 outcome=ok duration=1.0s" >>"\$out" ;;
  print)
    l=\${2##*/}; [ -f \$S/launchd/\$l/path ] || { echo "Could not find service \"\$l\""; exit 113; }
    p=\$(cat \$S/launchd/\$l/path)
    if [ -e \$S/launchd/\$l/stopped ]; then printf '\tpath = %s\n\tstate = not running\n\tprogram = %s\n' "\$p" "\$(plutil -extract ProgramArguments.0 raw -o - "\$p")"; else printf '\tpath = %s\n\tstate = running\n\tprogram = %s\n\tpid = %s\n' "\$p" "\$(plutil -extract ProgramArguments.0 raw -o - "\$p")" "\$(cat \$S/launchd/\$l/pid)"; fi ;;
  bootout)
    l=\${2##*/}; [ -f \$S/launchd/\$l/path ] || { echo "Boot-out failed: 3: No such process"; exit 3; }
    mv \$S/launchd/\$l \$S/gone-\$l-\$RANDOM
    case "\$l" in *worker.org.20260920.v3|*worker.ducktyper*)
      if [ "\$SCENARIO" = block-worker ] && [ ! -e \$S/blocked-once ]; then touch \$S/blocked-once; obs \$l BLOCKED; else obs \$l STOPPED; fi ;; esac ;;
  bootstrap)
    p=\$3; l=\$(plutil -extract Label raw -o - "\$p"); prog=\$(plutil -extract ProgramArguments.0 raw -o - "\$p")
    [ -f \$S/launchd/\$l/path ] && { echo "Bootstrap failed: 5: Input/output error"; exit 5; }
    mkdir -p \$S/launchd/\$l; echo "\$p" >\$S/launchd/\$l/path; pid=\$((2000 + RANDOM)); echo \$pid >\$S/launchd/\$l/pid
    out=\$(plutil -extract StandardOutPath raw -o - "\$p" 2>/dev/null || true); mkdir -p "\$(dirname "\$out")"
    new=0; case "\$prog" in */bin/slots/*) new=1 ;; esac; echo \$new >\$S/launchd/\$l/new
    [ \$new = 1 ] || { case "\$l" in *worker*) sleep 1; obs \$l ENABLED;; esac; exit 0; }
    case "\$SCENARIO:\$l" in
      fail-controller:*controller.org*) exit 0 ;;
      hold-server:*server.ducktyper*) mkdir -p \$S/runtime/ducktyper-ci-migration-20260919/server-runtime/server-ci/held; echo '{}' >\$S/runtime/ducktyper-ci-migration-20260919/server-runtime/server-ci/held/ducktyper-production-20260919-v2.json; exit 0 ;;
      fail-supervisor:*supervise*) exit 0 ;;
    esac
    at=\$(date -u +%FT%TZ)
    case "\$l" in
      *worker*) sleep 1; obs \$l PREPARING; obs \$l ENABLED; beat \$l \$pid serving; echo "zeo-ci at=\$at phase=worker.enable outcome=ok duration=0.1s" >>"\$out" ;;
      *supervise*) beat \$l \$pid supervising; echo "zeo-ci at=\$at phase=supervise.pass jobs=5 restarted=0 duration=0.2s" >>"\$out" ;;
      *deploy.watch*) echo "zeo-ci at=\$at phase=deploy.watch outcome=current duration=0.1s" >>"\$out" ;;
      *) beat \$l \$pid serving; echo "zeo-ci at=\$at phase=cycle policy=p candidates=0 outcome=ok duration=1.0s" >>"\$out" ;;
    esac ;;
esac
EOF
chmod +x "$S/bin/"*
# The six re-pin 1 era jobs start loaded from their current plists; the
# stale two are loaded but not running.
for l in org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.controller.org.20260920 org.zeroemployee.zeo.ci.worker.ducktyper.20260919 org.zeroemployee.zeo.ci.server.ducktyper.20260919 org.zeroemployee.zeo.ci.server.org.20260914 org.zeroemployee.zeo.ci.worker.canary.20260914; do
  mkdir -p "$S/launchd/$l"; echo "$LA/$l.plist" >"$S/launchd/$l/path"; echo 1$RANDOM >"$S/launchd/$l/pid"
done
: >"$S/launchd/org.zeroemployee.zeo.ci.server.org.20260914/stopped"; : >"$S/launchd/org.zeroemployee.zeo.ci.worker.canary.20260914/stopped"

set +e
PATH="$S/bin:$PATH" "$S/repin.sh" ${SIMARGS:-} >"$S/out.txt" 2>&1
echo "exit=$?"
set -e
grep -E 'RESULT|PREFLIGHT FAILED|PREFLIGHT PASSED|ROLLBACK|REMOVE|restored|PASS |BIND|SCREEN|signed sha256|FAIL|failed|differs' "$S/out.txt" | sed "s#$S#S#g"
echo "-- loaded now:"; for d in "$S"/launchd/*/; do l=$(basename "$d"); echo "   $l <- $(sed "s#$S#S#" "$d/path")"; done
echo "-- LaunchAgents:"; ls "$LA" | sed 's/^/   /'
echo "sandbox=$S"
