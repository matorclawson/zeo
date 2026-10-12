#!/bin/bash
set -euo pipefail
umask 077
root=/Users/zeobuild/zeo-rt-recovery-20261005/architect-ci-reader-20261012-v1
trap 'rt_code=$?; printf "%s\n" "$rt_code" > "$root/native.exit"' EXIT
test "$(/usr/bin/id -u)" = 504
test "$(/usr/sbin/scutil --get LocalHostName)" = ENG-UK-0006
test "$(/usr/bin/shasum -a 256 "$root/gh-architect-v7-readonly-ci-20261012.sh" | /usr/bin/awk '{print $1}')" = 8512ef72d3abc6fbefbb1758d8306ee64ee3402f18ce43d4206669388cede3d6
test "$(/usr/bin/shasum -a 256 "$root/wrapper-fixture.py" | /usr/bin/awk '{print $1}')" = e79d72a8ebed9e2939559a8883f21e2cf570b65ea42c9e41c0cf04fbc3d9159e
/usr/bin/python3 "$root/wrapper-fixture.py" "$root" > "$root/wrapper-fixture.log" 2>&1
/bin/cat "$root/wrapper-fixture.log"
