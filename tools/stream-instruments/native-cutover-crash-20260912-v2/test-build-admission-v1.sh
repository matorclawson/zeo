#!/bin/sh
# PROVES: the actual v2 build script refuses nonzero empty Git status at both boundaries.
# PAID-FAILURE: command substitution inside test -z hid Git failure and reported a clean tree.
# proven-at: UNPROVEN; isolated Linux only; tools below are inert fixtures, not a build qualification.
set -eu
umask 077
test "$#" -eq 1
test "$(uname -s)" = Linux
admission_script=$1
test -f "$admission_script"
admission_tmp=$(mktemp -d)
trap 'rm -rf "$admission_tmp"' EXIT HUP INT TERM
mkdir "$admission_tmp/bin" "$admission_tmp/runtime" "$admission_tmp/instrument"
for admission_file in main.go main_test.go darwin.go other.go; do
  printf '%s\n' 'package main' > "$admission_tmp/instrument/$admission_file"
done
cp "$admission_script" "$admission_tmp/instrument/build-instrument-v2.sh"
cat > "$admission_tmp/bin/git" <<'FIXTURE_GIT'
#!/bin/sh
set -eu
if [ "$1" = -C ]; then shift 2; fi
case "$1" in
 rev-parse) printf '%s\n' "$ZEO_ADMISSION_SHA" ;;
 status)
  count=$(cat "$ZEO_ADMISSION_COUNTER")
  count=$((count + 1))
  printf '%s\n' "$count" > "$ZEO_ADMISSION_COUNTER"
  if [ "$count" -eq "$ZEO_ADMISSION_FAIL_AT" ]; then exit 23; fi
  ;;
 archive) tar -cf - --files-from /dev/null ;;
 *) exit 97 ;;
esac
FIXTURE_GIT
cat > "$admission_tmp/bin/go" <<'FIXTURE_GO'
#!/bin/sh
set -eu
case "$1" in
 env) printf '%s\n' arm64 ;;
 version) printf '%s\n' 'go version go1.27.0 linux/arm64' ;;
 test) exit 0 ;;
 build)
  shift
  while [ "$#" -gt 0 ]; do
    if [ "$1" = -o ]; then shift; : > "$1"; exit 0; fi
    shift
  done
  exit 96 ;;
 *) exit 98 ;;
esac
FIXTURE_GO
chmod 700 "$admission_tmp/bin/git" "$admission_tmp/bin/go"
ZEO_ADMISSION_SHA=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
ZEO_ADMISSION_COUNTER=$admission_tmp/count
export ZEO_ADMISSION_SHA ZEO_ADMISSION_COUNTER
for admission_case in 1 2 0; do
  printf '%s\n' 0 > "$ZEO_ADMISSION_COUNTER"
  ZEO_ADMISSION_FAIL_AT=$admission_case
  export ZEO_ADMISSION_FAIL_AT
  admission_rc=0
  PATH="$admission_tmp/bin:$PATH" /bin/sh "$admission_script" "$admission_tmp/runtime" "$ZEO_ADMISSION_SHA" "$admission_tmp/instrument" "$admission_tmp/output-$admission_case" > "$admission_tmp/log-$admission_case" 2>&1 || admission_rc=$?
  cat "$admission_tmp/log-$admission_case"
  if [ "$admission_case" -eq 0 ]; then
    test "$admission_rc" -eq 0
    test -f "$admission_tmp/output-0/disposition.txt"
  else
    test "$admission_rc" -eq 2
    test ! -e "$admission_tmp/output-$admission_case/disposition.txt"
    if [ "$admission_case" -eq 1 ]; then test ! -e "$admission_tmp/output-1"; fi
  fi
  printf 'STATUS_BOUNDARY_CASE_%s_OK\n' "$admission_case"
done
