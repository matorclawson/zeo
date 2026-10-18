#!/bin/bash
# Step 1 of the org memory cutover (ZEO-LEDGER SOW-184): bring the twelve staged repositories up to today's legacy
# mains, verify them, and push them as the Recorder App, then read every main back.
# Run by ZEO-LEDGER on matormini after the operator's acts: the eight art- and tools- repositories exist, empty, and the
# zeo-recorder App is installed on all twelve with contents read and write.
# ZEO_RECORDER is the zeo-recorder built from zeorecorder main with PR 10 (import-push) merged.
# Usage: ZEO_RECORDER=/path/to/zeo-recorder bash step1-orgmem-push-v1.sh [--dry-run]
# Refuse-or-idempotent: a second run finds each remote at its tree and pushes nothing.
set -euo pipefail
ZR=${ZEO_RECORDER:?set ZEO_RECORDER to the zeo-recorder binary built with import-push}
ORGMEM=/Volumes/AIPEMedia1/code/zeroemployeeorg/orgmem
LEGACY=/Volumes/ZeoWork/zeo-ledger/legacy
# The operator's decision of 2026-10-12: import commits carry the zeo-recorder App's bot noreply address.
AUTHOR='zeo-recorder[bot] <340296912+zeo-recorder[bot]@users.noreply.github.com>'
DRY=""
case "${1:-}" in
  "") ;;
  --dry-run) DRY=-dry-run ;;
  *) echo "usage: ZEO_RECORDER=PATH bash $0 [--dry-run]" >&2; exit 2 ;;
esac
"$ZR" help | grep -q '"import-push"' || { echo "REFUSE: $ZR has no import-push; build it from zeorecorder main with PR 10" >&2; exit 1; }
mkdir -p "$LEGACY"

# org, ID prefix, legacy repository: the mapping of ZEO-LEDGER SOW-140.
while read -r org prefix legacy; do
  [ -n "$org" ] || continue
  echo "== $org"
  bare="$LEGACY/${legacy#*/}.git"
  [ -d "$bare" ] || git clone -q --bare "https://github.com/$legacy.git" "$bare"
  git -C "$bare" fetch -q origin '+refs/heads/main:refs/heads/main'
  main=$(git -C "$bare" rev-parse main)
  echo "$legacy main $main"
  for kind in mem tools art; do
    [ -d "$ORGMEM/$kind-$org/.git" ] || { echo "REFUSE: $ORGMEM/$kind-$org is not a staged working tree" >&2; exit 1; }
  done
  "$ZR" import-sync -repo "$bare" -ref "$main" -org "$org" -prefix "$prefix" -legacy-repo "$legacy" \
    -mem "$ORGMEM/mem-$org" -tools "$ORGMEM/tools-$org"
  # import-sync leaves its changes for a reviewable commit; only the resulting tree is pushed, not this local commit.
  for kind in mem tools; do
    d="$ORGMEM/$kind-$org"
    if [ -n "$(git -C "$d" status --porcelain)" ]; then
      git -C "$d" add -A
      git -C "$d" commit -q -m "$kind-$org: synced by ZEO-LEDGER with zeo-recorder import-sync to $legacy ${main:0:12}; existing IDs kept"
    fi
  done
  "$ZR" import-verify -repo "$bare" -ref "$main" -org "$org" -prefix "$prefix" -mem "$ORGMEM/mem-$org"
  "$ZR" import-push -org "$org" -mem "$ORGMEM/mem-$org" -tools "$ORGMEM/tools-$org" -art "$ORGMEM/art-$org" \
    -author "$AUTHOR" $DRY
done <<'EOF'
zeroemployeeorg ZEO rodriveracom/org-zeroemployeeorg
profrodai PROFROD rodriveracom/org-profrodai
rasahq RASA rodriveracom/org-rasahq
ducktyperai DT rodriveracom/org-ducktyper-ai
EOF
echo "STEP 1 DONE${DRY:+ (dry run: nothing pushed)}"
