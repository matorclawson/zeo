#!/bin/bash
# Simulation harness for repin-2-v4.sh (R-34b: both workers change plan).
# It relocates every path into a sandbox (home, the DuckTyper runtime, and both
# venue volumes), and replaces launchctl, security, ps, codesign's identity
# signing, and two zeo subcommands with fakes that model the jobs:
#   - ci worker install  (the real one checks real volume UUIDs);
#   - ci worker reconcile (the real one would touch the real venues).
# Everything else is real: the org-repo and controller plans and policies
# are installed by the real signed binary, and the binding check strips and
# compares a real ad-hoc signature. It never calls the real launchctl and
# never touches files outside the sandbox.
set -eu
SCENARIO=$1
HERE=$(cd "$(dirname "$0")" && pwd)
SRC=$HERE/../${REPIN_SCRIPT:-repin-2-v5.sh}
REPIN2=$HERE/..
S=$(mktemp -d "$HERE/sandbox4.$SCENARIO.XXXX")
mkdir -p "$S/bin" "$S/launchd" "$S/runs"
rel() { sed -e "s#/Users/rodbot#$S/home#g" -e "s#/Volumes/ZeoWork/runtime#$S/runtime#g" -e "s#/Volumes/ZeoOrg20260920#$S/zeoorg#g" -e "s#/Volumes/ZeoCI20260914#$S/zeoci#g"; }
sh256() { shasum -a 256 "$1" | cut -d' ' -f1; }

COMMIT=${SIM_COMMIT:-259676026202e032be12652eff79badb9d1ff7f7}
REQUEST=${SIM_REQUEST:-fd9440a9c467e18cb10fcf3ac01c28092c500a8d91b7ec049502020a31397472}
REALREQ=/Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/requests/$REQUEST

# Package: the real files; paths relocated where they are read as paths.
# Plans and policies with pinned digests stay byte-identical. The worker
# policies point their storage at the internal disk (small real reserves),
# so the preflight's storage rule runs for real.
P=$S/pkg; mkdir -p "$P/unsigned" "$P/org-server" "$P/config" "$P/plists" "$P/workers" "$P/proof"
cp "${SIM_BIN:-$REPIN2/build/repin2-extract/zeo-darwin-arm64}" "$P/unsigned/zeo-darwin-arm64"
cp "$REPIN2/build/proof-extract/zeo-darwin-arm64" "$P/proof/"
cp "$REPIN2/org-server/"{template-plan.json,publisher-policy.json,server-policy.json} "$P/org-server/"
cp "$REPIN2/config/controller-policy-v2.json" "$P/config/"
rel <"$REPIN2/config/deploy.json" >"$P/config/deploy.json"
rel <"$REPIN2/config/supervisor.json" >"$P/config/supervisor.json"
for f in "$REPIN2"/plists/*.plist; do rel <"$f" >"$P/plists/$(basename "$f")"; done
for f in "$REPIN2"/workers/*.json; do
  big=0; [ "$SCENARIO" = storage-refused ] && case "$f" in *ducktyper*) big=1 ;; esac
  if [ $big = 1 ]; then r=1099511627776; else r=$(jq .storage.reserved_bytes "$f"); fi
  jq -c --arg m /Users/rodbot --argjson r "$r" '.storage.mount_point=$m | .storage.parent_mount_point=$m | .storage.reserved_bytes=$r | .storage.parent_reserved_bytes=$r' "$f" >"$P/workers/$(basename "$f")"
done
cp "$REPIN2/bind-check.sh" "$P/"
(cd "$P" && shasum -a 256 unsigned/zeo-darwin-arm64 proof/zeo-darwin-arm64 org-server/*.json config/*.json plists/*.plist workers/*.json bind-check.sh >SHA256SUMS)
[ "$SCENARIO" = preflight-mismatch ] && echo '<!-- tampered -->' >>"$P/plists/org.zeroemployee.zeo.ci.controller.org.20260920.plist"

H=$S/home; L=$H/.local/share/zeo
BR=$L/go-only-migration-20260911/local-ci
mkdir -p "$BR/requests/$REQUEST" "$BR/plans"
cp "$REALREQ/output.log" "$BR/requests/$REQUEST/"
PROOFREQ=4d311d93f145dd5ce0e044a2297c43d4573c0fc9d4d1b6c7ebd7e0d8f0a440c1
mkdir -p "$BR/requests/$PROOFREQ"; cp "/Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/requests/$PROOFREQ/output.log" "$BR/requests/$PROOFREQ/"
cp /Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/plans/ci-deploy-build-20260923-v1.json "$BR/plans/"
CR=$L/zero-employee-ci-gate-20260919/server-runtime
mkdir -p "$CR/local-ci/plans" "$CR/delivery-authority/policies" "$CR/server-ci/policies"
chmod 700 "$CR" "$CR/local-ci" "$CR/local-ci/plans" "$CR/delivery-authority" "$CR/delivery-authority/policies" "$CR/server-ci" "$CR/server-ci/policies"
REALCR=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime
cp $REALCR/local-ci/plans/org-runtime-server-20260920-v1.json "$CR/local-ci/plans/"
cp $REALCR/delivery-authority/policies/org-runtime-publisher-20260920-v1.json "$CR/delivery-authority/policies/"
cp $REALCR/server-ci/policies/org-runtime-production-20260920-v1.json "$CR/server-ci/policies/"
OLDB=$L/bin/zeo-standing-main-e0892043-20260923/zeo-darwin-arm64
mkdir -p "$(dirname "$OLDB")"; echo "re-pin 1 stand-in" >"$OLDB"
LA=$H/Library/LaunchAgents; mkdir -p "$LA"
for l in org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.controller.org.20260920 org.zeroemployee.zeo.ci.worker.ducktyper.20260919 org.zeroemployee.zeo.ci.server.ducktyper.20260919 org.zeroemployee.zeo.ci.server.org.20260914 org.zeroemployee.zeo.ci.worker.canary.20260914; do
  rel <"/Users/rodbot/Library/LaunchAgents/$l.plist" >"$LA/$l.plist"
done
# Worker roots with their current plans' real policies (real digests), and
# venues whose owner records name those digests, as on matormini.
OWR=$L/org-runtime-worker-20260920; DWR=$L/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1
mkdir -p "$OWR/local-ci/workers/org-runtime-worker-20260920-v3/observations" "$DWR/local-ci/workers/ducktyper-worker-20260919-v2/observations"
cp /Users/rodbot/.local/share/zeo/org-runtime-worker-20260920/local-ci/workers/org-runtime-worker-20260920-v3/policy.json "$OWR/local-ci/workers/org-runtime-worker-20260920-v3/"
cp /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/ducktyper-worker-20260919-v2/policy.json "$DWR/local-ci/workers/ducktyper-worker-20260919-v2/"
mkdir -p "$S/zeoorg/runtime-ci/colima" "$S/zeoci/runtime-ci/colima"
own() { printf '{"schema":"zeo.worker-admission-owner/v1","root":"%s","policy_digest":"%s"}' "$1" "$2" >"$3/.zeo-worker-admission-owner.json"; }
own "$OWR" 5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4 "$S/zeoorg/runtime-ci/colima"
own "$DWR" 928e22eca25d8e8cd159192be72dcf7212040dec66ae6863a62a3c66ba0ad449 "$S/zeoci/runtime-ci/colima"
t=$(date +%s)
: >"$OWR/local-ci/workers/org-runtime-worker-20260920-v3/observations/${t}000000000-ENABLED.json"
# The DuckTyper worker is blocked on a claim that needs reconciling, as live.
printf '{"state":"BLOCKED","reason":"ci.worker_prior_execution_requires_reconciliation"}' >"$DWR/local-ci/workers/ducktyper-worker-20260919-v2/observations/${t}000000000-BLOCKED.json"
[ "$SCENARIO" = worker-blocked ] && printf '{"state":"BLOCKED","reason":"ci.storage_capacity_refused"}' >"$OWR/local-ci/workers/org-runtime-worker-20260920-v3/observations/$((t + 1))000000000-BLOCKED.json"
mkdir -p "$S/runtime/ducktyper-ci-migration-20260919/server-runtime/server-ci/held" "$H/Library/Logs/zeo"
# Files an earlier run left (v5): SOW-21's original configs (their real bytes,
# so their real digests), and a signed build of this commit archived by digest,
# with its record, in the builds directory and in all seven slots.
case "$SCENARIO" in leftovers|leftovers-untraceable)
  ORG=/Users/rodbot/code/zeroemployeeorg/org-zeo-rt/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-21/package/config
  mkdir -p "$L/supervisor-20260923" "$L/self-deploy-20260923/state/builds/$COMMIT/signed"
  cp "$ORG/supervisor.json" "$L/supervisor-20260923/"; cp "$ORG/deploy.json" "$L/self-deploy-20260923/"
  printf 'earlier signed build\n' >"$S/old-signed"; os=$(sh256 "$S/old-signed")
  mkdir -p "$L/self-deploy-20260923/bin/zeo-${COMMIT:0:12}-${os:0:12}"; cp "$S/old-signed" "$L/self-deploy-20260923/bin/zeo-${COMMIT:0:12}-${os:0:12}/zeo-darwin-arm64"
  cp "$S/old-signed" "$L/self-deploy-20260923/state/builds/$COMMIT/signed/zeo-darwin-arm64"
  printf '{"commit":"%s","signed_sha256":"%s"}' "$COMMIT" "$os" >"$L/self-deploy-20260923/state/builds/$COMMIT/signing.json"
  for l in org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.controller.org.20260920 org.zeroemployee.zeo.ci.worker.ducktyper.20260919 org.zeroemployee.zeo.ci.server.ducktyper.20260919 org.zeroemployee.zeo.ci.server.orgrepo.20260923 org.zeroemployee.zeo.ci.supervise.20260923 org.zeroemployee.zeo.ci.deploy.watch.20260923; do
    mkdir -p "$L/bin/slots/$l"; cp "$S/old-signed" "$L/bin/slots/$l/zeo-darwin-arm64"
  done
  [ "$SCENARIO" = leftovers-untraceable ] && printf 'unknown bytes\n' >"$L/bin/slots/org.zeroemployee.zeo.ci.supervise.20260923/zeo-darwin-arm64"
  ;;
esac

sed -e "s#/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21#$P#g" \
    -e "s#/Volumes/ZeoWork/tmp/zeo-rt/repin-2/runs#$S/runs#g" \
    -e "s#/Users/rodbot#$H#g" -e "s#/Volumes/ZeoWork/runtime#$S/runtime#g" \
    -e "s#/Volumes/ZeoOrg20260920#$S/zeoorg#g" -e "s#/Volumes/ZeoCI20260914#$S/zeoci#g" \
    -e 's/^SERVER_WINDOW=1200/SERVER_WINDOW=12/' -e 's/^WORKER_WINDOW=1200/WORKER_WINDOW=12/' \
    -e 's/^SUP_WINDOW=600/SUP_WINDOW=12/' -e 's/^WATCH_WINDOW=600/WATCH_WINDOW=12/' -e 's/^OLD_WINDOW=180/OLD_WINDOW=8/' \
    -e 's/^PROOF_WINDOW=300/PROOF_WINDOW=12/' -e 's/^TUNNEL_AGE=900/TUNNEL_AGE=2/' -e 's/^TUNNEL_MIN=840/TUNNEL_MIN=1/' \
    -e 's/sleep 30/sleep 1/' -e 's/sleep 60/sleep 1/' -e 's/sleep 10/sleep 1/' \
    -e "s/^COMMIT=PENDING/COMMIT=$COMMIT/" -e "s/^REQUEST=PENDING/REQUEST=$REQUEST/" \
    -e "s/^UNSIGNED_SHA=PENDING/UNSIGNED_SHA=$(sh256 "$P/unsigned/zeo-darwin-arm64")/" \
    -e "s/^LOG_SHA=PENDING/LOG_SHA=$(sh256 "$REALREQ/output.log")/" \
    -e "s/^OLD_BIN_SHA=.*/OLD_BIN_SHA=$(sh256 "$OLDB")/" \
    -e "s/3d4295ef0cd0ecf6cac534421a793d3d00d72a1af90fa5784cf7bdba2821361f/$(sh256 "$P/workers/org-runtime-worker-20260920-v4.json")/" \
    -e "s/0ea0a97f5ff62ae44d94cb2e2e4a0c83e3f028197f94d60acb4593ea1cdc6cb9/$(sh256 "$P/workers/ducktyper-worker-20260919-v3.json")/" \
    -e "s/5f6e3562b3eef3ac31ce415ff64db40ab431529e1558e2ae65b8d5206564d90e/$(sh256 "$LA/org.zeroemployee.zeo.ci.worker.org.20260920.v3.plist")/" \
    -e "s/b916e37b0100dcc51d3dcc75a3e785470c7227159297057e74d2947b5b700c46/$(sh256 "$LA/org.zeroemployee.zeo.ci.controller.org.20260920.plist")/" \
    -e "s/876ac4755207780437863af067575425ff861c3979ca64ae485b358cc5ddf72d/$(sh256 "$LA/org.zeroemployee.zeo.ci.worker.ducktyper.20260919.plist")/" \
    -e "s/635b839037da8de2b97dfb286662693135a6d1f3af49031c7f38e4c95792e749/$(sh256 "$LA/org.zeroemployee.zeo.ci.server.ducktyper.20260919.plist")/" \
    -e "s/6504668debf438133ccae38e527ca47b285c5225cfdee83b355a2161b73dd602/$(sh256 "$LA/org.zeroemployee.zeo.ci.server.org.20260914.plist")/g" \
    -e "s/15f0fb4e83958340a9a100878e9fa67c02b9069b93929671608c761a3af9652c/$(sh256 "$LA/org.zeroemployee.zeo.ci.worker.canary.20260914.plist")/g" \
    -e "s#\"\$SIGNED\" \"\$@\" >>\"\$RUN/installs.txt\"#\"$S/bin/zeo-wrap\" \"\$SIGNED\" \"\$@\" >>\"\$RUN/installs.txt\"#" \
    -e "s#out=\$(\"\$SIGNED\" ci worker reconcile#out=\$(\"$S/bin/zeo-wrap\" \"\$SIGNED\" ci worker reconcile#" \
    "$SRC" >"$S/repin.sh"
chmod +x "$S/repin.sh"
grep -q "$S/bin/zeo-wrap\" \"\$SIGNED\" ci worker reconcile" "$S/repin.sh" && grep -q "$S/bin/zeo-wrap\" \"\$SIGNED\" \"\$@\"" "$S/repin.sh" || { echo "harness: wrapper not wired"; exit 9; }

cat >"$S/bin/security" <<'EOF'
#!/bin/bash
echo '  1) 0123456789ABCDEF0123456789ABCDEF01234567 "ZEO Runtime Code Signing"'
echo '     1 valid identities found'
EOF
cat >"$S/bin/codesign" <<'EOF'
#!/bin/bash
args=()
while [ $# -gt 0 ]; do
  case "$1" in --sign) args+=(--sign -); shift 2; continue ;; -R=*) shift; continue ;; esac
  args+=("$1"); shift
done
exec /usr/bin/codesign "${args[@]}"
EOF
cat >"$S/bin/ps" <<EOF
#!/bin/bash
for l in org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.worker.ducktyper.20260919; do
  [ -f $S/launchd/\$l/pid ] && [ "\$(cat $S/launchd/\$l/new 2>/dev/null)" = 1 ] || continue
  p=\$(cat $S/launchd/\$l/pid); echo "\$p 15:00 /usr/bin/ssh"; echo "\$p 15:00 /usr/bin/ssh"
done
EOF
# Shared worker model: the plan comes from the plist; the venue from the root.
cat >"$S/bin/workermodel" <<EOF
S=$S; SCENARIO=$SCENARIO
venue_of() { case "\$1" in *org-runtime-worker*) echo $S/zeoorg/runtime-ci/colima;; *) echo $S/zeoci/runtime-ci/colima;; esac; }
obs_to() { mkdir -p "\$1"; c=\$(( \$(cat \$S/seq 2>/dev/null || echo 0) + 1 )); echo \$c >\$S/seq; if [ -n "\${3:-}" ]; then printf '{"state":"%s","reason":"%s"}' "\$2" "\$3" >"\$1/\$(date +%s)\$(printf %09d \$c)-\$2.json"; else : >"\$1/\$(date +%s)\$(printf %09d \$c)-\$2.json"; fi; }
EOF
cat >"$S/bin/zeo-wrap" <<EOF
#!/bin/bash
. $S/bin/workermodel
bin=\$1; shift  # the real binary
if [ "\$1 \$2 \$3" = "ci worker install" ]; then
  root=\$5; file=\$7; id=\$(jq -r .id "\$file"); mkdir -p "\$root/local-ci/workers/\$id"; cp "\$file" "\$root/local-ci/workers/\$id/policy.json"
  echo "{\"id\":\"\$id\",\"state\":\"CONFIGURED\"}"; exit 0
fi
if [ "\$1 \$2 \$3" = "ci worker reconcile" ]; then
  root=\$5; plan=\$7; v=\$(venue_of "\$root"); own=\$v/.zeo-worker-admission-owner.json
  if [ "\$SCENARIO" = readmit-refused ] && [ "\$plan" = ducktyper-worker-20260919-v2 ]; then echo "zeo: ci.worker_reconciliation_refused: ci.worker_provider_execution_unresolved"; exit 1; fi
  if [ "\$SCENARIO" = org-reconcile-refused ] && [ "\$plan" = org-runtime-worker-20260920-v3 ]; then echo "zeo: ci.worker_reconciliation_refused: ci.worker_provider_execution_unresolved"; exit 1; fi
  [ -e "\$own" ] || { echo "zeo: ci.worker_no_prior_ownership"; exit 1; }
  [ "\$(jq -r .policy_digest "\$own")" = "\$(shasum -a 256 "\$root/local-ci/workers/\$plan/policy.json" | cut -d' ' -f1)" ] || { echo "zeo: ci.worker_foreign_ownership"; exit 1; }
  rm "\$own"; obs_to "\$root/local-ci/workers/\$plan/observations" RECONCILED; exit 0
fi
exec "\$bin" "\$@"
EOF
cat >"$S/bin/launchctl" <<EOF
#!/bin/bash
. $S/bin/workermodel
L=$L; CR=$CR
echo "\$(date -u +%T) launchctl \$*" >>\$S/launchctl.calls
arg() { plutil -extract ProgramArguments.\$2 raw -o - "\$1" 2>/dev/null; }
wdir() { echo "\$(arg "\$1" 5)/local-ci/workers/\$(arg "\$1" 7)"; }
hb() { case "\$1" in
  *worker*) echo "\$(wdir "\$2")/heartbeat.json";;
  *controller.org.20260920) echo \$CR/server-ci/heartbeat/org-runtime-production-20260920-v2.json;;
  *server.ducktyper*) echo \$S/runtime/ducktyper-ci-migration-20260919/server-runtime/server-ci/heartbeat/ducktyper-production-20260919-v2.json;;
  *server.orgrepo*) echo \$L/org-repo-server-20260923/server-runtime/server-ci/heartbeat/org-repo-production-20260923-v1.json;;
  *supervise*) echo \$L/supervisor-20260923/state/heartbeat.json;;
esac; }
beat() { f=\$(hb "\$1" "\$2"); [ -n "\$f" ] || return 0; mkdir -p "\$(dirname "\$f")"; printf '{"at":"%s.123Z","cycle":1,"pid":%s,"state":"%s"}' "\$(date -u +%Y-%m-%dT%H:%M:%S)" "\$3" "\$4" >"\$f"; }
case "\$1" in
  managername) echo Aqua ;;
  kickstart)
    l=\${3##*/}; [ -f \$S/launchd/\$l/path ] || exit 113
    p=\$(cat \$S/launchd/\$l/path); pid=\$((2000 + RANDOM)); echo \$pid >\$S/launchd/\$l/pid
    out=\$(plutil -extract StandardOutPath raw -o - "\$p")
    beat \$l "\$p" \$pid serving; echo "zeo-ci at=\$(date -u +%FT%TZ) phase=cycle policy=p candidates=0 outcome=ok duration=1.0s" >>"\$out" ;;
  print)
    l=\${2##*/}; [ -f \$S/launchd/\$l/path ] || { echo "Could not find service \"\$l\""; exit 113; }
    p=\$(cat \$S/launchd/\$l/path)
    printf '\tpath = %s\n\tstate = running\n\tprogram = %s\n\tpid = %s\n' "\$p" "\$(arg "\$p" 0)" "\$(cat \$S/launchd/\$l/pid)" ;;
  bootout)
    l=\${2##*/}; [ -f \$S/launchd/\$l/path ] || { echo "Boot-out failed: 3: No such process"; exit 3; }
    p=\$(cat \$S/launchd/\$l/path); mv \$S/launchd/\$l \$S/gone-\$l-\$RANDOM
    case "\$l" in *worker.org.20260920.v3|*worker.ducktyper*)
      # A blocked worker writes nothing on bootout; a serving one records STOPPED.
      newest=\$(ls "\$(wdir "\$p")/observations" 2>/dev/null | tail -1)
      case "\$newest" in *BLOCKED*) ;; *) obs_to "\$(wdir "\$p")/observations" STOPPED ;; esac ;;
    esac ;;
  bootstrap)
    p=\$3; l=\$(plutil -extract Label raw -o - "\$p"); prog=\$(arg "\$p" 0)
    [ -f \$S/launchd/\$l/path ] && { echo "Bootstrap failed: 5: Input/output error"; exit 5; }
    mkdir -p \$S/launchd/\$l; echo "\$p" >\$S/launchd/\$l/path; pid=\$((2000 + RANDOM)); echo \$pid >\$S/launchd/\$l/pid
    out=\$(plutil -extract StandardOutPath raw -o - "\$p" 2>/dev/null || true); mkdir -p "\$(dirname "\$out")"
    new=0; case "\$prog" in */bin/slots/*) new=1 ;; esac; echo \$new >\$S/launchd/\$l/new
    at=\$(date -u +%FT%TZ)
    case "\$l" in
      *worker*)
        d=\$(wdir "\$p"); v=\$(venue_of "\$(arg "\$p" 5)"); own=\$v/.zeo-worker-admission-owner.json
        dig=\$(shasum -a 256 "\$d/policy.json" | cut -d' ' -f1)
        # Serve: a claim by another plan refuses; otherwise claim and enable.
        if [ -e "\$own" ] && [ "\$(jq -r .policy_digest "\$own")" != "\$dig" ]; then sleep 1; obs_to "\$d/observations" BLOCKED ci.worker_foreign_ownership; exit 0; fi
        if [ \$new = 1 ] && [ "\$SCENARIO" = dt-new-fails ] && [ "\${l#*ducktyper}" != "\$l" ]; then
          printf '{"schema":"zeo.worker-admission-owner/v1","root":"%s","policy_digest":"%s"}' "\$(arg "\$p" 5)" "\$dig" >"\$own"; exit 0; fi
        printf '{"schema":"zeo.worker-admission-owner/v1","root":"%s","policy_digest":"%s"}' "\$(arg "\$p" 5)" "\$dig" >"\$own"
        sleep 1; obs_to "\$d/observations" PREPARING; obs_to "\$d/observations" ENABLED; beat \$l "\$p" \$pid serving
        [ \$new = 1 ] && echo "zeo-ci at=\$at phase=worker.enable outcome=ok duration=0.1s" >>"\$out"; exit 0 ;;
      *)
        [ \$new = 1 ] || exit 0
        case "\$SCENARIO:\$l" in fail-controller:*controller.org*) exit 0 ;; esac
        case "\$l" in
          *supervise*) beat \$l "\$p" \$pid supervising; echo "zeo-ci at=\$at phase=supervise.pass jobs=5 restarted=0 duration=0.2s" >>"\$out" ;;
          *deploy.watch*) echo "zeo-ci at=\$at phase=deploy.watch outcome=current duration=0.1s" >>"\$out" ;;
          *) beat \$l "\$p" \$pid serving; echo "zeo-ci at=\$at phase=cycle policy=p candidates=0 outcome=ok duration=1.0s" >>"\$out" ;;
        esac ;;
    esac ;;
esac
EOF
chmod +x "$S/bin/"*
for l in org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.controller.org.20260920 org.zeroemployee.zeo.ci.worker.ducktyper.20260919 org.zeroemployee.zeo.ci.server.ducktyper.20260919 org.zeroemployee.zeo.ci.server.org.20260914 org.zeroemployee.zeo.ci.worker.canary.20260914; do
  mkdir -p "$S/launchd/$l"; echo "$LA/$l.plist" >"$S/launchd/$l/path"; echo 1$RANDOM >"$S/launchd/$l/pid"
done

set +e
PATH="$S/bin:$PATH" "$S/repin.sh" ${SIMARGS:-} >"$S/out.txt" 2>&1
echo "exit=$?"
set -e
grep -E 'RESULT|READMIT|reconcile|PREFLIGHT (PASSED|FAILED)|venue owner|ROLLBACK|REMOVE|restored|NEXT:' "$S/out.txt" | sed "s#$S#S#g" | cut -c1-230
echo "-- owners:"; for v in zeoorg zeoci; do printf '   %s: %s\n' $v "$(jq -r .policy_digest $S/$v/runtime-ci/colima/.zeo-worker-admission-owner.json 2>/dev/null | cut -c1-12)"; done
echo "-- loaded:"; for d in "$S"/launchd/*/; do l=$(basename "$d"); echo "   $l <- $(plutil -extract ProgramArguments.7 raw -o - "$(cat $d/path)" 2>/dev/null)"; done
echo "sandbox=$S"
