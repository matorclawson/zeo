#!/bin/bash -p
# Proposed fixed entrypoint data. Not selected or installed.
# Privileged startup ignores BASH_ENV, ENV, imported functions and SHELLOPTS.
# The first external program is absolute env; no ambient PATH lookup occurs.
exec /usr/bin/env -i HOME="${HOME:?explicit invoking home required}" PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C /bin/bash --noprofile --norc -p -c '
set -euo pipefail
refuse() { printf "PUSH BLOCKED: %s\n" "$1" >&2; exit 1; }
test "$#" -eq 2 || refuse "expected Git remote name and destination"
test "$EUID" -eq "$UID" || refuse "different effective identity is not admitted"
case "$HOME" in /*) ;; *) refuse "invoking home must be absolute";; esac
actual_home=$(cd "$HOME" && pwd -P) || refuse "invoking home unavailable"
test "$actual_home" = "$HOME" || refuse "invoking home must be canonical"
uid=$(/usr/bin/id -u) || refuse "invoking identity unavailable"
platform=$(/usr/bin/uname -s) || refuse "platform unavailable"
case "$platform" in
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
  *) refuse "unqualified platform";;
esac
test "$(owner "$HOME")" = "$uid" || refuse "invoking home is not owned"
pin_root="$HOME/.local/share/zeo/org-governance-hook-v1"
wrapper_dir="$pin_root/wrappers"
wrapper="$wrapper_dir/pre-push-batch-v7.sh"
for directory in "$pin_root" "$wrapper_dir"; do
  test -d "$directory" && test ! -L "$directory" || refuse "installed wrapper directory unavailable"
  canonical=$(cd "$directory" && pwd -P) || refuse "installed wrapper directory unreadable"
  test "$canonical" = "$directory" || refuse "installed wrapper directory is not canonical"
  test "$(owner "$directory")" = "$uid" && test "$(mode "$directory")" = 700 || refuse "installed wrapper directory must be private and owned"
done
test -f "$wrapper" && test ! -L "$wrapper" && test -x "$wrapper" || refuse "installed wrapper unavailable"
test "$(owner "$wrapper")" = "$uid" && test "$(mode "$wrapper")" = 700 || refuse "installed wrapper must be private and owned"
observed=$(digest "$wrapper") || refuse "installed wrapper digest unavailable"
test "${observed%% *}" = 6e6922466fe72284a704bb342df4f8f87d56309fda6b3f878ca7e609d0ddc8c2 || refuse "installed wrapper differs from reviewed v7 bytes"
repo_root=$(GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_NO_REPLACE_OBJECTS=1 GIT_NO_LAZY_FETCH=1 GIT_OPTIONAL_LOCKS=0 GIT_TERMINAL_PROMPT=0 /usr/bin/git -c core.hooksPath=/dev/null -c core.fsmonitor=false rev-parse --show-toplevel) || refuse "checkout unavailable"
case "$wrapper" in "$repo_root"/*) refuse "source-checkout wrapper execution is forbidden";; esac
exec /bin/bash --noprofile --norc -p "$wrapper" "$@"
' zeo-org-pre-push "$@"
