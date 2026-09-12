set -euo pipefail
umask 077
test "$(id -u)" -ne 0
test ! -e /var/run/docker.sock
test ! -e /Users
test -z "${SSH_AUTH_SOCK:-}${GH_TOKEN:-}${GITHUB_TOKEN:-}${DOCKER_AUTH_CONFIG:-}${DOCKER_HOST:-}"
test "$(go version)" = 'go version go1.27.0 linux/arm64'
test "$PWD" = /woodpecker/src
test "$(git rev-parse HEAD)" = 0b868f6d98c7d4af4982e715d7a774e5324cdd5b
test -z "$(git status --porcelain --untracked-files=all)"
printf '%s  %s\n' 246892a99912d87af8d0555e1fe5941fc44b3b6c00663f3f7f6330d6a4dbdc2f /tmp/zeo-appendix-export-v1/inputs.sha256 | sha256sum --check --strict
sha256sum --check --strict /tmp/zeo-appendix-export-v1/inputs.sha256
source_root="$PWD"
input="$source_root/.archive-appendix-input-v1"
work=/tmp/zeo-appendix-export-v1
test ! -e "$work/scopes"
mkdir "$work/scopes"
test ! -e "$source_root/build/archive-appendix-export-v1"
mkdir -p "$source_root/build/archive-appendix-export-v1"
artifact="$source_root/build/archive-appendix-export-v1"
export GOTOOLCHAIN=local GOPROXY=off GOSUMDB=off
(cd "$input/instrument" && CGO_ENABLED=0 go build -trimpath -buildvcs=false -o "$artifact/archive-appendix-v1" .)
printf '%s  %s\n' cc688a1e2763fa4b894c00077cc1f6272145cbac124ff95d1838ab8b8607e4b4 "$artifact/archive-appendix-v1" | sha256sum --check --strict
go version -m "$artifact/archive-appendix-v1"

git_inert() {
  /usr/bin/env -i PATH=/usr/bin:/bin HOME=/nonexistent LC_ALL=C GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0 GIT_NO_REPLACE_OBJECTS=1 /usr/bin/git -c core.hooksPath=/dev/null -c core.fsmonitor=false -c protocol.allow=never "$@"
}

cat > "$work/runtime.refs" <<'RUNTIME_REFS'
refs/heads/python-final-20260911 a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8
refs/heads/archive/filing-zero-employee-go-execution-briefs a2f3e2ac1b77576025ed26b4ee5d66f0406c2c15
refs/heads/master/zam1/zeo-app-playground-a0p-20260902 634abc75c4977cf0396e9a9b9fba5d854df39163
refs/heads/master/zeo-internal-operations-20260910 7d9e7532b10facf1814ddaa656f44285aae8e312
refs/heads/release/v0.8.0 5c3894bb436934761435d3a51c1930e12d690fa3
refs/heads/sparring/zes2/zeo-release-v0.12.0-20260831 f61fe7b5ba4fceaeb0964e90616ff1d7ebbc4489
refs/heads/sparring/zes7/commit-check-batch-20260906 1087451d5662b6266738c5a016e40068a7447b2f
refs/heads/stream/zeo-app-vs0/sow-01 af435d78fb29a135a8e737507666c2a320caa40f
RUNTIME_REFS
cat > "$work/accepted.refs" <<'ACCEPTED_REFS'
refs/heads/archive-info a1f04734e569d4eb7aee0ba7049e776003b74bc3
refs/heads/python-final-20260911 320291acafd9a8c73c89ebfaa84ee8a842d8f4bf
ACCEPTED_REFS
cat > "$work/org.refs" <<'ORG_REFS'
refs/heads/appendix-org-input-v1 6a765e0420431c318b9cd3775c0ac18e19edc126
ORG_REFS

reconstruct_scope() {
  local scope="$1" expected="$2"
  local target="$work/scopes/$scope.git"
  git_inert init --bare --object-format=sha1 --initial-branch=archive-input "$target"
  cut -d ' ' -f 2 "$work/$scope.refs" > "$work/$scope.roots"
  git_inert -C "$source_root" pack-objects --revs --stdout --no-reuse-delta --no-reuse-object < "$work/$scope.roots" > "$work/$scope.pack"
  git_inert --git-dir="$target" index-pack --stdin < "$work/$scope.pack"
  while IFS=' ' read -r name oid; do
    git_inert --git-dir="$target" update-ref "$name" "$oid"
  done < "$work/$scope.refs"
  local first_ref first_oid
  read -r first_ref first_oid < "$work/$scope.refs"
  git_inert --git-dir="$target" symbolic-ref HEAD "$first_ref"
  git_inert --git-dir="$target" fsck --strict --full --no-reflogs
  local stored reachable
  stored="$(git_inert --git-dir="$target" cat-file --batch-all-objects --batch-check='%(objectname)' | wc -l)"
  reachable="$(git_inert --git-dir="$target" rev-list --objects --all | wc -l)"
  test "$stored" -eq "$expected"
  test "$reachable" -eq "$expected"
  printf 'scope=%s stored=%s reachable=%s\n' "$scope" "$stored" "$reachable"
}
reconstruct_scope runtime 7330
reconstruct_scope accepted 6969
reconstruct_scope org 23

"$artifact/archive-appendix-v1" export \
  --runtime "$work/scopes/runtime.git" \
  --accepted "$work/scopes/accepted.git" \
  --org "$work/scopes/org.git" \
  --org-provenance "$input/org-provenance.json" \
  --accepted-mapping "$input/accepted-mapping.json" \
  --spec "$input/specification.json" \
  --spec-sha256 7205af4e5b6820f8767aa3f4e663e01f365ff68be8136b547bfafb337c7c1c48 \
  --disclosure "$input/disclosure-review.md" \
  --plan-sha256 838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152 \
  --output "$artifact/export"
test -d "$artifact/export/repository.git"
test -f "$artifact/export/manifest.json"
test -f "$artifact/export/COMPLETE"
test ! -e "$artifact/export/INCOMPLETE"
test "$(cat "$artifact/export/COMPLETE")" = 838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152
printf '%s  %s\n' 838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152 "$artifact/export/manifest.json" | sha256sum --check --strict
# Package only the completed output. Never package input scopes or the source envelope.
test "$(find "$artifact/export" -mindepth 1 -maxdepth 1 | wc -l)" -eq 3
test -z "$(find "$artifact/export" -type l -print -quit)"
test -z "$(find "$artifact/export" ! -type f ! -type d -print -quit)"
tar --format=ustar --sort=name --owner=0 --group=0 --numeric-owner -czf "$artifact/export-envelope.tar.gz" -C "$artifact/export" repository.git manifest.json COMPLETE
test "$(stat -c %s "$artifact/export-envelope.tar.gz")" -le 67108864
sha256sum "$artifact/export/manifest.json" "$artifact/export/COMPLETE" "$artifact/export-envelope.tar.gz"
wc -c "$artifact/export/manifest.json" "$artifact/export/COMPLETE" "$artifact/export-envelope.tar.gz"
test -z "$(git status --porcelain --untracked-files=all)"
printf '%s\n' ARCHIVE_APPENDIX_LOCAL_EXPORT_COMPLETED_NO_REMOTE
