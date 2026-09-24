#!/bin/bash
# build-limit-merge.sh: ZEO-RT's build of #155's merge for org-worker-repin-1.sh (SOW-32).
# Waits for the merge and its deployable record, then builds it the way
# deploy-watch's HostBuilder would: StageSource from the controller's mirror,
# plan ci-deploy-build-20260923-v1, generation deploy1, extract over the pinned
# colima before retirement, prove the bytes against the signed log, stage them
# in the builder's layout, and fill org-worker-repin-1.sh. No signing.
set -u
Z=/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
R=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
PLAN=ci-deploy-build-20260923-v1
PLAN_SHA=7df20fae7abcb6111f9a2411bb04f67ef0699163e49d69832b69b3a33ab9db65
CHECKOUT=/Users/rodbot/.local/share/zeo/self-deploy-20260923/build-checkout
MIRROR=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/fleet-ci-mirror/531415d756bc257b3b4522f6019a6d67.git
DD=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-ci/deployable
STATE=/Users/rodbot/.local/share/zeo/self-deploy-20260923/state
COLIMA=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
COLIMA_SHA=55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf
HELPER=/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest
HELPER_SHA=7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455
PKG=/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-32
OUT=/Volumes/ZeoWork/tmp/zeo-rt/sow32/build
HEAD155=8dff1ee5d52e1dd03c93a8bb26a7b78bf2fff23a
PUBLISHER=/Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
say() { echo "$(date -u +%FT%TZ) $*"; }
sha() { shasum -a 256 "$1" | cut -d' ' -f1; }
die() { say "FAIL $*"; exit 1; }
mkdir -p "$OUT"

M=""
until [ -n "$M" ]; do
  st=$(gh pr view 155 -R rodriveracom/zero-employee --json state,mergeCommit,headRefOid -q '"\(.state) \(.mergeCommit.oid) \(.headRefOid)"' 2>/dev/null)
  set -- $st
  [ "${1:-}" = CLOSED ] && die "#155 closed unmerged"
  [ "${1:-}" = MERGED ] && [ "${3:-}" = "$HEAD155" ] && M=$2
  [ -n "$M" ] || sleep 60
done
say "#155 merged as $M"
# Merged without main CI (the org worker that runs it is the one being fixed), so
# there is no deployable record and the mirror may lack it: stage from the
# publisher checkout instead.
git -C "$PUBLISHER" fetch --quiet origin || die "publisher fetch failed"
[ "$(git -C "$PUBLISHER" rev-parse --verify --quiet "$M^{commit}")" = "$M" ] || die "publisher lacks $M"

[ "$(sha "$COLIMA")" = "$COLIMA_SHA" ] || die "pinned colima differs"
[ -z "$(git -C "$CHECKOUT" status --porcelain --untracked-files=all)" ] || die "build checkout not clean"
git -C "$CHECKOUT" -c core.hooksPath=/dev/null fetch --no-tags --no-write-fetch-head --quiet "$PUBLISHER" "$M" || die "source unavailable in the publisher checkout"
[ "$(git -C "$CHECKOUT" rev-parse --verify --quiet "$M^{commit}")" = "$M" ] || die "commit not fetched"
git -C "$CHECKOUT" -c core.hooksPath=/dev/null checkout --quiet --detach "$M" || die "checkout failed"
BASE=$(git -C "$CHECKOUT" rev-parse --verify --quiet "$M^1") || die "no base"
say "staged $M on base $BASE"

"$Z" ci local prepare --runtime-root "$R" --plan "$PLAN" --head "$M" --base "$BASE" --generation deploy1 > "$OUT/request.json" || die "prepare failed"
[ "$(jq -r .plan_digest "$OUT/request.json")" = "$PLAN_SHA" ] || die "plan digest differs"
ID=$(jq -r .id "$OUT/request.json")
say "request $ID; running"
"$Z" ci local run --runtime-root "$R" --id "$ID" > "$OUT/run-result.json" 2> "$OUT/run-stderr.log"
[ "$(jq -r .state "$OUT/run-result.json")" = PASSED ] || die "build not PASSED: $(jq -c . "$OUT/run-result.json" | cut -c1-300)"
LOG=$R/local-ci/requests/$ID/output.log
LOG_SHA=$(jq -r .log_digest "$OUT/run-result.json")
[ "$(sha "$LOG")" = "$LOG_SHA" ] || die "log digest differs"
U=$(grep -E '^\[[^]]*\] [0-9a-f]{64}  bin/zeo-darwin-arm64$' "$LOG" | tail -1 | awk '{print $2}')
[ -n "$U" ] || die "log records no build digest"
"$COLIMA" ssh --profile zeoci -- cat "/home/rodbot.guest/zeo-ci-jobs/$ID/work/bin/zeo-darwin-arm64" > "$OUT/zeo-darwin-arm64" || die "extract failed"
chmod 0700 "$OUT/zeo-darwin-arm64"
[ "$(sha "$OUT/zeo-darwin-arm64")" = "$U" ] || die "extracted bytes differ from the log ($U)"
[ "$(lipo -archs "$OUT/zeo-darwin-arm64")" = arm64 ] || die "not thin arm64"
go version -m "$OUT/zeo-darwin-arm64" > "$OUT/build-metadata.txt"
grep -q "vcs.revision=$M" "$OUT/build-metadata.txt" && grep -q 'vcs.modified=false' "$OUT/build-metadata.txt" || die "build metadata does not name $M clean"
say "extracted $U (log $LOG_SHA)"
"$Z" ci local retire --runtime-root "$R" --id "$ID" --retirement-helper-binary "$HELPER" --retirement-helper-sha256 "$HELPER_SHA" > "$OUT/retirement.json" 2> "$OUT/retire-stderr.log" || die "retire failed"

B=$STATE/builds/$M
mkdir -p "$B/unsigned" || die "cannot create $B"
[ -e "$B/unsigned/zeo-darwin-arm64" ] && die "$B/unsigned already exists"
cp "$OUT/zeo-darwin-arm64" "$B/unsigned/zeo-darwin-arm64.tmp" && chmod 0700 "$B/unsigned/zeo-darwin-arm64.tmp" && mv "$B/unsigned/zeo-darwin-arm64.tmp" "$B/unsigned/zeo-darwin-arm64" || die "staging failed"
printf '{"commit":"%s","request":"%s","sha256":"%s"}' "$M" "$ID" "$U" > "$B/unsigned.json"
mkdir -p "$PKG/unsigned"
cp "$OUT/zeo-darwin-arm64" "$PKG/unsigned/zeo-darwin-arm64" || die "package copy failed"
sed -i '' -e "s/^COMMIT=@COMMIT@/COMMIT=$M/" -e "s/^REQUEST=@REQUEST@/REQUEST=$ID/" -e "s/^UNSIGNED_SHA=@UNSIGNED_SHA@/UNSIGNED_SHA=$U/" -e "s/^LOG_SHA=@LOG_SHA@/LOG_SHA=$LOG_SHA/" "$PKG/org-worker-repin-1.sh"
grep -c '@' "$PKG/org-worker-repin-1.sh" | sed 's/^/placeholders-left-lines: /'
say "READY commit=$M request=$ID unsigned=$U log=$LOG_SHA"
