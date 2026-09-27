#!/bin/bash
# verify-imports-on-main-v1.sh - every row of every branch-import manifest on <main>: a "landed" row's file is on main with
# the recorded sha256; a "binary" row's file is at its zeo-evidence path with the recorded sha256. Usage: <main-sha>
set -uo pipefail
M=$1; cd /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
n=0; nbin=0; bad=0; nb=0
for man in $(git ls-tree -r --name-only "$M" projects/zero-employee/imported/branches projects/zero-employee/imported/ops/zeo-rt/ops-branch | grep '/MANIFEST.tsv$'); do
  root=${man%/MANIFEST.tsv}; nb=$((nb+1))
  while IFS=$'\t' read -r b h p st sz sha disp; do
    case "$disp" in
      "landed byte-identical") n=$((n+1)); d="$root/$p"; case "$(basename "$p")" in RULING-[0-9]*-*|*-SOW-[0-9]*) d="$d.txt";; esac
        got=$(git cat-file blob "$M:$d" 2>/dev/null | shasum -a 256 | cut -c1-64); [ "$got" = "$sha" ] || { bad=$((bad+1)); echo "MISSING $d"; };;
      binary:*) nbin=$((nbin+1)); ev=${disp#binary: stored outside the repo at }; ev=${ev% (R-30e)}
        got=$(shasum -a 256 < "$ev" 2>/dev/null | cut -c1-64); [ "$got" = "$sha" ] || { bad=$((bad+1)); echo "EVIDENCE MISSING $ev"; };;
    esac
  done < <(git show "$M:$man" | tail -n +2)
done
echo "manifests on main: $nb; landed rows on main: $n; binary rows in zeo-evidence: $nbin; problems: $bad"
[ $bad = 0 ]
