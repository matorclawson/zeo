set -eu
umask 077
node -e 'if(Object.keys(process.env).some(k=>k.startsWith("ZEO_BUILD_")))process.exit(97); console.log("CLAIM_CONTEXT_SCRUBBED=true")'
node --version
npm --version
/usr/bin/git --version
python3 --version
uv --version
/usr/bin/chromium --version
uname -s
report() {
 code=$?
 trap - EXIT
 node -e 'const fs=require("node:fs"); const names=["install","focused","units"]; const stages={}; for(const n of names){try{stages[n]=Number(fs.readFileSync("/tmp/pf-"+n+".exit","utf8"))}catch{stages[n]="NOT_RUN"}} fs.writeFileSync("/pomar/outputs/preflight.json",JSON.stringify({schema:"pomar.development-unit-preflight/v1",source:"5565ad55d66124964585dc21097812de77ed611e",unsigned:true,stages},null,2)+"\n")'
 exit "$code"
}
trap report EXIT
stage() {
 name=$1
 shift
 echo "PREFLIGHT_STAGE=$name START"
 set +e
 "$@"
 code=$?
 set -e
 printf '%s\n' "$code" > "/tmp/pf-$name.exit"
 echo "PREFLIGHT_STAGE=$name EXIT=$code"
 [ "$code" -eq 0 ] || exit "$code"
}
stage install make --no-print-directory install-clean
stage focused npm test -- --maxWorkers=1 --no-file-parallelism scripts/content-tools/git-read-set-v1.test.mjs scripts/content-tools/installed-math-controller.test.mjs scripts/content-tools/render-one-note.test.mjs
stage units npm test -- --maxWorkers=1 --no-file-parallelism
