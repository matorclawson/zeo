#!/usr/bin/env bash
# Created 2026-09-12. Inactive v6; additionally disables Git replacement, lazy fetch and optional writes.
# The fixed hook still selects v3.
# The installed pin is independently reviewed. This script never installs a tool,
# downloads dependencies, runs source-checkout executables or falls back to uv.
set -euo pipefail

refuse() { printf 'PUSH BLOCKED: %s\n' "$1" >&2; exit 1; }
test "$#" -eq 2 || refuse 'expected Git remote name and destination arguments'
test -n "${HOME:-}" || refuse 'explicit home unavailable'
case "$HOME" in /*) ;; *) refuse 'home is not absolute';; esac
test "$(cd "$HOME" && pwd -P)" = "$HOME" || refuse 'home is not canonical'

case "$(uname -s)" in
  Darwin)
    owner() { /usr/bin/stat -f %u "$1"; }
    mode() { /usr/bin/stat -f %Lp "$1"; }
    digest() { /usr/bin/shasum -a 256 "$1"; }
    ;;
  Linux)
    owner() { /usr/bin/stat -c %u "$1"; }
    mode() { /usr/bin/stat -c %a "$1"; }
    digest() { /usr/bin/sha256sum "$1"; }
    ;;
  *) refuse 'unqualified platform';;
esac
test "$(owner "$HOME")" = "$(id -u)" || refuse 'home is not owned'
safe_path=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin
git_read() {
  /usr/bin/env -i HOME="$HOME" PATH="$safe_path" LC_ALL=C \
    GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0 \
    GIT_NO_REPLACE_OBJECTS=1 GIT_NO_LAZY_FETCH=1 GIT_OPTIONAL_LOCKS=0 \
    /usr/bin/git -c core.hooksPath=/dev/null -c core.fsmonitor=false "$@"
}

repo_root=$(git_read rev-parse --show-toplevel) || refuse 'repository unavailable'
cd "$repo_root"
repo_root=$(pwd -P)
head=$(git_read rev-parse --verify 'HEAD^{commit}') || refuse 'HEAD commit unavailable'
[[ "$head" =~ ^[a-f0-9]{40}$ ]] || refuse 'full SHA1 commit identity required'
status=$(git_read status --porcelain --untracked-files=all) || refuse 'checkout status unavailable'
test -z "$status" || refuse 'clean checkout required for exact committed-byte governance'

pin_root="$HOME/.local/share/zeo/org-governance-hook-v1"
test -d "$pin_root" && test ! -L "$pin_root" || refuse 'reviewed helper pin root absent'
test "$(cd "$pin_root" && pwd -P)" = "$pin_root" || refuse 'helper pin root is not canonical'
test "$(owner "$pin_root")" = "$(id -u)" || refuse 'helper pin root is not owned'
test "$(mode "$pin_root")" = 700 || refuse 'helper pin root is not private'
pin="$pin_root/pin-v1.txt"
test -f "$pin" && test ! -L "$pin" || refuse 'reviewed helper pin record absent'
test "$(owner "$pin")" = "$(id -u)" && test "$(mode "$pin")" = 600 || refuse 'helper pin record is not private and owned'
{
  IFS= read -r schema || refuse 'incomplete pin schema'
  IFS= read -r helper || refuse 'incomplete helper path'
  IFS= read -r helper_sha || refuse 'incomplete helper digest'
  IFS= read -r helper_revision || refuse 'incomplete helper source identity'
  IFS= read -r initial_base || refuse 'incomplete new-branch base identity'
  if IFS= read -r extra || test -n "${extra:-}"; then refuse 'extra pin record content'; fi
} < "$pin"
test "$schema" = zeo.org-governance-hook/v1 || refuse 'unknown helper pin schema'
[[ "$helper_sha" =~ ^[a-f0-9]{64}$ ]] || refuse 'invalid helper digest'
[[ "$helper_revision" =~ ^[a-f0-9]{40}$ ]] || refuse 'invalid helper source identity'
[[ "$initial_base" =~ ^[a-f0-9]{40}$ ]] || refuse 'invalid reviewed new-branch base'
test "$helper" = "$pin_root/bin/zeo-org-governance" || refuse 'helper is outside the fixed private pin installation'
test -d "$pin_root/bin" && test ! -L "$pin_root/bin" || refuse 'helper binary directory unavailable'
test "$(owner "$pin_root/bin")" = "$(id -u)" && test "$(mode "$pin_root/bin")" = 700 || refuse 'helper binary directory is not private and owned'
case "$helper" in "$repo_root"/*) refuse 'source-checkout helper execution is forbidden';; esac

verify_helper() {
  test -f "$helper" && test ! -L "$helper" && test -x "$helper" || refuse 'received Go helper is unavailable'
  test "$(owner "$helper")" = "$(id -u)" && test "$(mode "$helper")" = 700 || refuse 'received helper ownership or mode changed'
  observed=$(digest "$helper") || refuse 'helper digest unavailable'
  test "${observed%% *}" = "$helper_sha" || refuse 'received helper digest changed'
}
verify_helper

zero=0000000000000000000000000000000000000000
count=0
while :; do
  line=''
  if ! IFS= read -r line; then
    test -z "$line" || refuse 'unterminated pre-push ref record'
    break
  fi
  IFS=' ' read -r local_ref local_oid remote_ref remote_oid extra <<< "$line"
  test -n "$local_ref" && test -n "$remote_ref" && test -z "${extra:-}" || refuse 'malformed pre-push ref record'
  [[ "$local_oid" =~ ^[a-f0-9]{40}$ && "$remote_oid" =~ ^[a-f0-9]{40}$ ]] || refuse 'malformed pre-push commit identity'
  test "$local_oid" != "$zero" || refuse 'remote ref deletion is not an append-only governance update'
  case "$local_ref:$remote_ref" in refs/heads/*:refs/heads/*) ;; *) refuse 'only explicit branch updates are qualified';; esac
  test "$local_oid" = "$head" || refuse 'pushed ref differs from checked-out committed HEAD'
  base=$remote_oid
  if test "$base" = "$zero"; then base=$initial_base; fi
  git_read cat-file -e "$base^{commit}" || refuse 'reviewed remote/base commit unavailable locally'
  git_read merge-base --is-ancestor "$base" "$head" || refuse 'non-ancestor push requires separate qualification'
  verify_helper
  printf 'pre-push Go governance: base=%s head=%s helper-source=%s\n' "$base" "$head" "$helper_revision"
  /usr/bin/env -i HOME="$HOME" PATH="$safe_path" LC_ALL=C \
    GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0 \
    GIT_NO_REPLACE_OBJECTS=1 GIT_NO_LAZY_FETCH=1 GIT_OPTIONAL_LOCKS=0 \
    GIT_CONFIG_COUNT=2 GIT_CONFIG_KEY_0=core.hooksPath GIT_CONFIG_VALUE_0=/dev/null \
    GIT_CONFIG_KEY_1=core.fsmonitor GIT_CONFIG_VALUE_1=false \
    "$helper" --root "$repo_root" --base "$base" --head "$head" < /dev/null \
    || refuse 'required Go brief/range/governance gate failed'
  current_head=$(git_read rev-parse --verify 'HEAD^{commit}') || refuse 'HEAD recheck unavailable'
  test "$current_head" = "$head" || refuse 'HEAD changed during governance'
  status=$(git_read status --porcelain --untracked-files=all) || refuse 'checkout recheck unavailable'
  test -z "$status" || refuse 'checkout changed during governance'
  count=$((count + 1))
done
printf 'pre-push: exact Go governance passed for %s branch update(s)\n' "$count"
