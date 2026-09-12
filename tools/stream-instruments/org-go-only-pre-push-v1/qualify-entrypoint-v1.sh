#!/usr/bin/env bash
# PROVES: exact proposed kernel shebang startup and installed-wrapper selection.
# PAID-FAILURE: sanitation after ordinary Bash startup is too late for BASH_ENV.
# proven-at: PENDING isolated execution and separate Darwin receiving admission.
set -euo pipefail
umask 077
test "$#" -eq 6
entrypoint=$1
wrapper=$2
artifact=$3
artifact_sha=$4
artifact_revision=$5
output=$6
test "$(uname -s)" = Linux
test -f /.dockerenv
test ! -e /Users
test ! -e /var/run/docker.sock
test -z "${SSH_AUTH_SOCK:-}${GH_TOKEN:-}${GITHUB_TOKEN:-}"
[[ "$artifact_sha" =~ ^[a-f0-9]{64}$ && "$artifact_revision" =~ ^[a-f0-9]{40}$ ]]
for file in "$entrypoint" "$wrapper" "$artifact"; do test -f "$file" && test ! -L "$file"; done
test "$(sha256sum "$entrypoint" | cut -d ' ' -f1)" = e7c7c20d82c91894810b81f47d0c6b9e3c6bb6eb818354bf7362ed17af8536b3
test "$(sha256sum "$wrapper" | cut -d ' ' -f1)" = 6e6922466fe72284a704bb342df4f8f87d56309fda6b3f878ca7e609d0ddc8c2
test "$(sha256sum "$artifact" | cut -d ' ' -f1)" = "$artifact_sha"
case "$output" in /*) ;; *) exit 2;; esac
test "$(cd "$(dirname "$output")" && pwd -P)/$(basename "$output")" = "$output"
mkdir -m 700 "$output"
fixture_git() {
  /usr/bin/env -i HOME="$fixture_home" PATH=/usr/bin:/bin LC_ALL=C \
    GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0 \
    GIT_NO_REPLACE_OBJECTS=1 GIT_NO_LAZY_FETCH=1 GIT_OPTIONAL_LOCKS=0 \
    GIT_AUTHOR_NAME=Qualification GIT_AUTHOR_EMAIL=qualification@example.invalid \
    GIT_COMMITTER_NAME=Qualification GIT_COMMITTER_EMAIL=qualification@example.invalid \
    /usr/bin/git -C "$fixture_repo" -c core.hooksPath=/dev/null -c core.fsmonitor=false "$@"
}
commit_fixture() {
  fixture_git add --all
  fixture_git commit -m 'entrypoint qualification fixture' > /dev/null
  fixture_git rev-parse HEAD
}
cases=(clean bash-env env imported-exec hostile-path all-hostile wrapper-drift wrapper-symlink missing-wrapper helper-drift source-checkout-wrapper)
for scenario in "${cases[@]}"; do
  case_root="$output/$scenario"
  mkdir -m 700 "$case_root"
  fixture_home="$case_root/home"
  fixture_repo="$case_root/repo"
  mkdir -m 700 "$fixture_home"
  if test "$scenario" = source-checkout-wrapper; then fixture_repo=$fixture_home; else mkdir -m 700 "$fixture_repo"; fi
  fixture_git init -b main > /dev/null
  mkdir "$fixture_repo/claude-md"
  printf '# CLAUDE.md (Rev 17)\n' > "$fixture_repo/claude-md/CLAUDE.md"
  printf '.local/\n' > "$fixture_repo/.gitignore"
  base=$(commit_fixture)
  mkdir "$fixture_repo/ruling"
  printf '%s\n' '---' 'genre: ruling' "ruling: '301'" 'status: ACTIVE' "landing_commit: 'self'" 'requested_by: operator fixture 2026-09-12' '---' > "$fixture_repo/ruling/RULING-301-example.md"
  head=$(commit_fixture)
  pin_root="$fixture_home/.local/share/zeo/org-governance-hook-v1"
  mkdir -p -m 700 "$pin_root/bin" "$pin_root/wrappers"
  cp "$artifact" "$pin_root/bin/zeo-org-governance"
  cp "$wrapper" "$pin_root/wrappers/pre-push-batch-v7.sh"
  chmod 700 "$pin_root/bin/zeo-org-governance" "$pin_root/wrappers/pre-push-batch-v7.sh"
  printf '%s\n' zeo.org-governance-hook/v1 "$pin_root/bin/zeo-org-governance" "$artifact_sha" "$artifact_revision" "$base" > "$pin_root/pin-v1.txt"
  chmod 600 "$pin_root/pin-v1.txt"
  cp "$entrypoint" "$case_root/proposed-pre-push"
  chmod 700 "$case_root/proposed-pre-push"
  printf 'refs/heads/main %s refs/heads/main %s\n' "$head" "$base" > "$case_root/input"
  marker="$case_root/startup-ran"
  printf '#!/bin/sh\nprintf touched > "%s"\nexit 71\n' "$marker" > "$case_root/startup.sh"
  chmod 700 "$case_root/startup.sh"
  mkdir "$case_root/hostile-path"
  for name in bash env git stat uname id shasum sha256sum; do cp "$case_root/startup.sh" "$case_root/hostile-path/$name"; done
  startup_env=(HOME="$fixture_home" PATH=/usr/bin:/bin LC_ALL=C)
  expected=0
  wanted='exact Go governance passed for 1 branch update(s)'
  case "$scenario" in
    bash-env) startup_env+=(BASH_ENV="$case_root/startup.sh");;
    env) startup_env+=(ENV="$case_root/startup.sh");;
    imported-exec) startup_env+=("BASH_FUNC_exec%%=() { /bin/sh $case_root/startup.sh; }");;
    hostile-path) startup_env+=(PATH="$case_root/hostile-path");;
    all-hostile) startup_env+=(BASH_ENV="$case_root/startup.sh" ENV="$case_root/startup.sh" "BASH_FUNC_exec%%=() { /bin/sh $case_root/startup.sh; }" PATH="$case_root/hostile-path");;
    wrapper-drift)
      printf '\n# drift\n' >> "$pin_root/wrappers/pre-push-batch-v7.sh"
      expected=1; wanted='installed wrapper differs from reviewed v7 bytes';;
    wrapper-symlink)
      rm "$pin_root/wrappers/pre-push-batch-v7.sh"
      ln -s "$wrapper" "$pin_root/wrappers/pre-push-batch-v7.sh"
      expected=1; wanted='installed wrapper unavailable';;
    missing-wrapper)
      rm "$pin_root/wrappers/pre-push-batch-v7.sh"
      expected=1; wanted='installed wrapper unavailable';;
    helper-drift)
      printf '\n' >> "$pin_root/bin/zeo-org-governance"
      expected=1; wanted='received helper digest changed';;
    source-checkout-wrapper) expected=1; wanted='source-checkout wrapper execution is forbidden';;
  esac
  index_file=$(fixture_git rev-parse --git-path index)
  case "$index_file" in /*) ;; *) index_file="$fixture_repo/$index_file";; esac
  sha256sum "$index_file" > "$case_root/index-before.sha256"
  set +e
  # Invoke the executable directly so the kernel applies its exact -p shebang.
  (cd "$fixture_repo" && /usr/bin/env -i "${startup_env[@]}" "$case_root/proposed-pre-push" origin qualification.invalid < "$case_root/input") > "$case_root/output.log" 2>&1
  result=$?
  set -e
  printf '%s\n' "$result" > "$case_root/exit-code"
  sha256sum "$index_file" > "$case_root/index-after.sha256"
  cmp "$case_root/index-before.sha256" "$case_root/index-after.sha256"
  test ! -e "$marker"
  test "$result" -eq "$expected"
  grep -F "$wanted" "$case_root/output.log" > /dev/null
  test "$(fixture_git rev-parse HEAD)" = "$head"
  printf 'PASS %s exit=%s\n' "$scenario" "$result"
done
printf 'QUALIFIED %s exact proposed entrypoint cases\n' "${#cases[@]}"
