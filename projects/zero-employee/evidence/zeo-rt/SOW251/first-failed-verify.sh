#!/bin/bash
set -euo pipefail
umask 077
root=/Users/zeobuild/zeo-rt-recovery-20261005/target-roles-20261012-v1
head=0c46ec5c81a57964ac1259b8ef89d4293081d564
base=113d7cc1fb408b0ed6bb1d5663b5b1e153cfc288
trap 'native_result=$?; printf "%s\n" "$native_result" > "$root/native.exit"' EXIT
git=/Library/Developer/CommandLineTools/usr/bin/git
go=/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go
node=/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node
test "$(/usr/bin/id -u)" = 504
test "$(/usr/sbin/scutil --get LocalHostName)" = ENG-UK-0006
test "$(/usr/bin/shasum -a 256 "$git" | /usr/bin/awk '{print $1}')" = 74afa4161aea7b0ae08ccdf22deb908438427c59d97a902ef3a2cf37589da1ad
test "$(/usr/bin/shasum -a 256 "$go" | /usr/bin/awk '{print $1}')" = 71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702
test "$(/usr/bin/shasum -a 256 "$node" | /usr/bin/awk '{print $1}')" = 27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1
test "$(/usr/bin/shasum -a 256 "$root/source.bundle" | /usr/bin/awk '{print $1}')" = 1f47dc4d17d8401bfd0975d329c7baed6e6ef0a2d98e2358fc90326ee355cf5a
"$node" -e 'const os=require("os"),fs=require("fs");const v=JSON.parse(fs.readFileSync("/tmp/ducktyper-host-lock/owner.json","utf8"));if(v.job!=="zeo-rt-target-roles-20261012-v1"||!Number.isInteger(v.pid)||os.loadavg()[1]/os.cpus().length>0.67)process.exit(1);console.log(JSON.stringify({at:new Date().toISOString(),job:v.job,owner_pid:v.pid,load:os.loadavg(),cores:os.cpus().length}));' > "$root/admitted.json"
/bin/df -Pk /System/Volumes/Data > "$root/disk-before.txt"
/usr/bin/awk 'NR==2{gsub(/%/,"",$5);if($5>=85 || $4<8*1024*1024)exit 1}' "$root/disk-before.txt"
export GIT_OPTIONAL_LOCKS=0 GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
export PATH=/Users/zeobuild/zeo-rt-recovery-20261005/native-git-tools:/Users/zeobuild/zeo-rt-recovery-20261005/tools:/opt/homebrew/Cellar/go/1.27.0/bin:/usr/bin:/bin:/usr/sbin:/sbin
rt_test_temp=/Users/zeobuild/tr1
mkdir -m 0700 "$rt_test_temp"
export TMPDIR="$rt_test_temp" GOTMPDIR="$rt_test_temp"
export GOCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/go GOMODCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/modules
export GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOFLAGS=-p=2 GOMAXPROCS=2 GOMEMLIMIT=2GiB
test "$("$git" -C /Users/zeobuild/zeo-rt-recovery-20261005/goal-independent-20261012-v2/checkout rev-parse HEAD)" = 113d7cc1fb408b0ed6bb1d5663b5b1e153cfc288
"$git" clone --quiet --no-hardlinks /Users/zeobuild/zeo-rt-recovery-20261005/goal-independent-20261012-v2/checkout "$root/checkout"
"$git" -C "$root/checkout" fetch --quiet --no-tags "$root/source.bundle" HEAD
"$git" -C "$root/checkout" checkout --quiet --detach "$head"
"$git" -C "$root/checkout" update-ref refs/heads/qualified-predecessor "$base"
test "$("$git" -C "$root/checkout" rev-parse HEAD)" = "$head"
test -z "$("$git" -C "$root/checkout" status --porcelain)"
cd "$root/checkout"
printf 'focused\n' > "$root/phase"
"$go" test -race -count=1 -timeout=8m -v ./internal/orgseatregistry > "$root/focused.log" 2>&1
printf '0\n' > "$root/focused.exit"
printf 'repository_gate\n'  > "$root/phase"
make verify-publish RELEASE_BASE=qualified-predecessor > "$root/runtime-gate.log" 2>&1
printf '0\n' > "$root/runtime-gate.exit"
./bin/zeo org-tools registry target-roles --from-file docs/examples/actors-target-roles.proposal.yaml > "$root/role-projection.json"
"$node" - "$root/role-projection.json" <<'JS'
const fs=require("fs");const p=JSON.parse(fs.readFileSync(process.argv[2],"utf8"));if(p.spec!=="actors-target-role-projection/v1"||p.assignments.length!==1||p.assignments[0].seat!=="zeo-rt"||p.assignments[0].target!=="zero-employee"||p.assignments[0].role!=="producer"||!p.qualification.startsWith("Offline proposed"))process.exit(1);
JS

test -z "$("$git" status --porcelain)"
/bin/df -Pk /System/Volumes/Data > "$root/disk-after.txt"
"$node" - "$root" "$head" "$base" <<'JS' > "$root/native-completion.json"
const fs=require("fs"),crypto=require("crypto");const [root,head,base]=process.argv.slice(2);
const digest=p=>crypto.createHash("sha256").update(fs.readFileSync(root+"/"+p)).digest("hex");
console.log(JSON.stringify({head,base,host:"ENG-UK-0006",uid:504,completed_at:new Date().toISOString(),focused:0,verify_publish:0,full_suite:"not_requested; changed-package race tests and publication gate",log_sha256:{focused:digest("focused.log"),runtime_gate:digest("runtime-gate.log")},source_clean:true,publication:false,deployment:false,runtime_admission:false},null,2));
JS
printf 'completed\n' > "$root/phase"
/bin/cat "$root/native-completion.json"
