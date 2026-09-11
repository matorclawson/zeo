#!/bin/sh
# Reviewed daemon transition only. Requires explicit operator permission.
# No arguments; immutable version. Does not sign, launch seats, or change permissions.
set -eu
umask 077
PATH=/usr/bin:/bin:/usr/sbin:/sbin
export PATH
[ "$#" -eq 0 ] || exit 2
verify_digest() {
    actual=$(/usr/bin/shasum -a 256 "$1" | /usr/bin/cut -d ' ' -f 1)
    [ "$actual" = "$2" ] || { echo "Digest mismatch: $1" >&2; exit 2; }
}
verify_digest '/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/candidate-435adc9/scripts/phased-daemon-transition-v8.py' '4370aa3f610eca9fd0d0e17f334814f2f91b5decdf680391a0b635c3cbebd28d'
verify_digest '/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/coordinator-status-readback-v1.py' '5a1a446cff629d75d77579b5f5b02819c14ac5ba0394590f5502863fed61f02e'
verify_digest '/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-daemon-transition-preparation-v1/manifest.json' '1532326c043aa5b75a8ff58fcb06d73d3a2c0bbed7592ee021958c37ea2e27fd'
verify_digest '/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed' '0c904dfc7cd68a12b8316faf1fa9e1e8ebd07d8342544a1444837a4ae59772f7'
transition_log_dir=$(/usr/bin/mktemp -d '/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/v8-transition-execution-XXXXXX')
echo "Evidence directory: $transition_log_dir"
set +e
/usr/bin/python3 '/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/candidate-435adc9/scripts/phased-daemon-transition-v8.py' > "$transition_log_dir/transcript.log" 2>&1
transition_exit=$?
set -e
printf '%s\n' "$transition_exit" > "$transition_log_dir/exit-code.txt"
/bin/cat "$transition_log_dir/transcript.log"
echo "Transition exit code: $transition_exit"
exit "$transition_exit"
