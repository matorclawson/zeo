#!/bin/bash
# Step 1, part B of the org memory cutover (ZEO-LEDGER SOW-185). v3: the work folder is the account's custody home by its
# path, not $HOME: macOS -roleAccount ignored -home and left NFSHomeDirectory at /var/empty (the Architect's measurement,
# relayed by zeo-rt), so sudo -H would give $HOME=/var/empty. Otherwise v2.
# push the twelve bundles from part A as the Recorder,
# running as the role account that alone can read the App key. The operator runs it once:
#   sudo -u _zs-zeorecorder /bin/bash step1b-push-as-recorder-v3.sh /Users/Shared/zeo-orgmem-bundles-YYYYMMDD [--dry-run]
# It clones each bundle into its own home, checks the clone's head and tree against part A's HEADS, and runs
# zeo-recorder import-push per org. A second run finds every remote at its tree and pushes nothing.
set -euo pipefail
ZR=/usr/local/libexec/zeorecorder/zeo-recorder
IN=${1:?usage: step1b-push-as-recorder-v2.sh BUNDLE_DIR [--dry-run]}
DRY=""
case "${2:-}" in "") ;; --dry-run) DRY=-dry-run ;; *) echo "usage: $0 BUNDLE_DIR [--dry-run]" >&2; exit 2 ;; esac
[ "$(id -un)" = _zs-zeorecorder ] || { echo "REFUSE: run as _zs-zeorecorder, through sudo -u _zs-zeorecorder" >&2; exit 1; }
[ -x "$ZR" ] && "$ZR" help | grep -q '"import-push"' || { echo "REFUSE: $ZR is missing or has no import-push" >&2; exit 1; }
AUTHOR='zeo-recorder[bot] <340296912+zeo-recorder[bot]@users.noreply.github.com>'
CUSTODY=/private/var/db/zeo-service-users/_zs-zeorecorder
[ -d "$CUSTODY" ] && [ ! -L "$CUSTODY" ] && [ "$(stat -f %u "$CUSTODY")" = "$(id -u)" ] || { echo "REFUSE: $CUSTODY is not this account's own folder" >&2; exit 1; }
WORK="$CUSTODY/orgmem-work"
mkdir -p -m 0700 "$WORK"
# git and import-push need a writable HOME for nothing they read; point it at the work folder, not /var/empty.
export HOME="$WORK"
for org in zeroemployeeorg profrodai rasahq ducktyperai; do
  echo "== $org"
  for kind in mem tools art; do
    r="$kind-$org"
    read -r _ head tree < <(grep "^$r " "$IN/HEADS")
    [ -d "$WORK/$r/.git" ] || git clone -q "$IN/$r.bundle" "$WORK/$r"
    git -C "$WORK/$r" fetch -q "$IN/$r.bundle" "+main:refs/zeo-recorder/bundle"
    git -C "$WORK/$r" checkout -q -B main refs/zeo-recorder/bundle
    [ "$(git -C "$WORK/$r" rev-parse HEAD)" = "$head" ] && [ "$(git -C "$WORK/$r" rev-parse 'HEAD^{tree}')" = "$tree" ] || {
      echo "REFUSE: $r does not match part A's HEADS" >&2; exit 1; }
  done
  "$ZR" import-push -org "$org" -mem "$WORK/mem-$org" -tools "$WORK/tools-$org" -art "$WORK/art-$org" -author "$AUTHOR" $DRY
done
echo "PART B DONE${DRY:+ (dry run: nothing pushed)}"
