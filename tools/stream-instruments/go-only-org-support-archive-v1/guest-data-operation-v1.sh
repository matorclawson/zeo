#!/bin/bash
# PROVES: Exact admitted input closures and binary/spec pins precede local plan/export.
# PAID-FAILURE: Whole-envelope clones silently include unadmitted original object scopes.
# proven-at: UNQUALIFIED packet; root must admit exact script and arguments in isolated CI.
set -euo pipefail
umask 077
test "$#" -eq 5
mode="$1"
tool_sha="$2"
spec_sha="$3"
envelope_head="$4"
plan_sha="$5"
case "$mode" in plan|export) ;; *) exit 2 ;; esac
case "$tool_sha$spec_sha$envelope_head$plan_sha" in *[!0-9a-f]*) exit 2 ;; esac
test "${#tool_sha}" -eq 64
test "${#spec_sha}" -eq 64
test "${#envelope_head}" -eq 40
if test "$mode" = plan; then test -z "$plan_sha"; else test "${#plan_sha}" -eq 64; fi
source_root=/woodpecker/src
input="$source_root/.org-support-archive-input-v1"
work="/tmp/zeo-org-support-data-$mode-v1"
artifact="$source_root/build/org-support-data-$mode-v1"
test ! -e "$work"
test ! -e "$artifact"
mkdir -m 700 "$work"
mkdir -p "$artifact"
export HOME="$work" GOCACHE="$work/cache" GOMODCACHE="$work/mod" GOPROXY=off GOTOOLCHAIN=local

git_inert() {
  env -i PATH=/usr/bin:/bin HOME=/nonexistent-zeo-archive-home LANG=C LC_ALL=C \
    GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_NO_REPLACE_OBJECTS=1 \
    GIT_NO_LAZY_FETCH=1 GIT_TERMINAL_PROMPT=0 \
    /usr/bin/git --no-replace-objects -c core.hooksPath=/dev/null \
    -c core.fsmonitor=false -c protocol.allow=never "$@"
}
test "$(git_inert -C "$source_root" rev-parse HEAD)" = "$envelope_head"
test -z "$(git_inert -C "$source_root" status --porcelain --untracked-files=all)"
printf '%s  %s\n' "$spec_sha" "$input/specification.json" | sha256sum --check --strict
printf '%s  %s\n' 838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152 "$input/accepted-manifest.json" | sha256sum --check --strict
printf '%s  %s\n' cd89c599d031f1e82322d0f75aa55fa74fcac12f03588781c6d2abd0f40a01a4 "$input/source-map.json" | sha256sum --check --strict
printf '%s  %s\n' f60a7ccf5577b54c04fdb7eb6e8573a85c929329a4b0ee62a7c1eda239343e09 "$input/provenance.json" | sha256sum --check --strict
cd "$input/instrument"
CGO_ENABLED=0 go build -trimpath -buildvcs=false -o "$artifact/org-support-archive" .
printf '%s  %s\n' "$tool_sha" "$artifact/org-support-archive" | sha256sum --check --strict

# The pinned accepted manifest is the exact old ref authority; no source/provider
# response may append refs to this reconstruction list.
jq -r '(.accepted_refs[] | [.name,.oid]), (.runtime_refs[] | [.name,.filtered]), ([.org_snapshot.name,.org_snapshot.oid]), ([.information.name,.information.oid]) | join(" ")' "$input/accepted-manifest.json" > "$work/accepted.refs"
test "$(wc -l < "$work/accepted.refs")" -eq 11
printf '%s\n' 'refs/heads/org-support-input-v1 2a6445fea788a771cbbe7eb94eb54bc231686695' > "$work/input.refs"
reconstruct() {
  local scope="$1" count="$2"
  local target="$work/$scope.git"
  git_inert init --bare --object-format=sha1 --initial-branch=archive-input "$target"
  cut -d ' ' -f 2 "$work/$scope.refs" > "$work/$scope.roots"
  git_inert -C "$source_root" pack-objects --revs --stdout --no-reuse-delta --no-reuse-object < "$work/$scope.roots" > "$work/$scope.pack"
  git_inert --git-dir="$target" index-pack --stdin < "$work/$scope.pack"
  while IFS=' ' read -r name oid; do
    git_inert --git-dir="$target" update-ref "$name" "$oid" 0000000000000000000000000000000000000000
  done < "$work/$scope.refs"
  local first_ref first_oid
  read -r first_ref first_oid < "$work/$scope.refs"
  git_inert --git-dir="$target" symbolic-ref HEAD "$first_ref"
  git_inert --git-dir="$target" fsck --strict --full --no-reflogs
  test "$(git_inert --git-dir="$target" cat-file --batch-all-objects --batch-check='%(objectname)' | wc -l)" -eq "$count"
  test "$(git_inert --git-dir="$target" rev-list --objects --all | wc -l)" -eq "$count"
}
reconstruct accepted 7404
reconstruct input 96
output="$artifact/manifest.json"
extra=()
if test "$mode" = export; then output="$artifact/output"; extra=(--plan-sha256 "$plan_sha"); fi
"$artifact/org-support-archive" "$mode" \
  --accepted "$work/accepted.git" --accepted-manifest "$input/accepted-manifest.json" \
  --input "$work/input.git" --source-map "$input/source-map.json" \
  --provenance "$input/provenance.json" --spec "$input/specification.json" \
  --spec-sha256 "$spec_sha" --disclosure "$input/disclosure-review.md" \
  --output "$output" "${extra[@]}"
if test "$mode" = export; then
  test -f "$output/COMPLETE"
  test ! -e "$output/INCOMPLETE"
  printf '%s  %s\n' "$plan_sha" "$output/manifest.json" | sha256sum --check --strict
  test "$(cat "$output/COMPLETE")" = "$plan_sha"
else
  sha256sum "$output"
  wc -c "$output"
fi
test -z "$(git_inert -C "$source_root" status --porcelain --untracked-files=all)"
printf 'ORG_SUPPORT_%s_COMPLETED\n' "$mode"
