#!/bin/bash
# v2: records the check's own exit status (v1 printed the status of a later command substitution).
# v3: injects a missing diff file into the unchanged check through BASH_ENV.
# Full run of a records check script on ENG-UK. usage: INJECT_MODE=move|noop run-full-eng-uk-v5-inject.sh <stage> <script> <label> <head40> <main40>
set -uo pipefail
S=$1; SC=$2; L=$3; H=$4; M=$5; V=$S/v121; R=$V/out/$L
[ ! -e "$R" ] || { echo "REFUSE: $R exists"; exit 3; }
mkdir -p $R/tmp $R/out
git -C $S/org fetch -q $V/in/v121full.bundle 'refs/zl/*:refs/zl/*'
git clone -q --no-checkout --no-hardlinks $S/org $R/org || exit 4
git -C $R/org fetch -q $S/org 'refs/zl/*:refs/zl/*' || exit 4
git -C $R/org worktree add -q --detach $R/gov-wt $M || exit 4
export HOME=$V/home TMPDIR=$R/tmp
D2_REPO=org-zeroemployeeorg D2_GIT_DIR=$R/org GOV_WT=$R/gov-wt D2_RECON_LIST=$V/in/PINNED-LIST-95-20261108.tsv D2_EXACT_LIST=$V/in/EXACT-PINS-v104-CANDIDATE-r2.tsv D2_GOLD_BASES=$V/in/GOLD-BASES-v101.tsv D2_ERP2194_ROWS=$V/in/ERP2194-EXACT-ROWS-v1.tsv D2_TOOLS=$R/no-tools \
  BASH_ENV=$V/inject-missing-diff-v3.bashenv INJECT_LOG=$R/inject.log INJECT_MODE=${INJECT_MODE:?} bash $SC zeo-ledger $H $M $R/out > $R/stdout.txt 2> $R/stderr.txt
rc=$?
echo "label $L host $(hostname) $(date -u +%FT%TZ) script $(shasum -a 256 < $SC | cut -c1-64) head $H main $M exit $rc"
