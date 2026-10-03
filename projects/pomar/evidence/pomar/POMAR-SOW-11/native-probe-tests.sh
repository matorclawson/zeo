#!/bin/bash
set -eu
cd "$(dirname "$0")"
umask 077
[ "$(id -u)" != 0 ] || { echo 'Refuse root: permission fixture needs ordinary ownership'; exit 1; }
mkdir fixtures-v2
cd fixtures-v2
# Like the operator script, classification must inspect the nonzero open result.
set +e
mkdir fixtures
printf 'synthetic fixture only\n' > fixtures/readable
cp fixtures/readable fixtures/denied
chmod 000 fixtures/denied
trap 'chmod 600 fixtures/denied' EXIT
# Extract the actual reviewed probe and denial classifier, without running CI-4.
sed -n '/^denied() {/,/^}/p' ../opCI4-v6.sh > fixtures/classifier.sh
printf '%s\n' 'as_ci() { "$@"; }' 'say() { printf "%s %s\n" "$1" "$2"; }' 'bad() { FAILED=1; say FAIL "$1"; }' >> fixtures/classifier.sh
sed -n '/^    denied "open the signing key"/p' ../opCI4-v6.sh > fixtures/probe.sh
cp fixtures/readable fixtures/result-signing.key
DATA=$PWD/fixtures
mkdir fixtures/keys
mv fixtures/result-signing.key fixtures/keys/
U=synthetic-current-user
source fixtures/classifier.sh
FAILED=0
source fixtures/probe.sh > fixtures/readable.out
[ "$FAILED" = 1 ] && rg -q '^FAIL .* can open the signing key$' fixtures/readable.out || exit 1
echo 'PASS readable target is rejected as an access boundary'
FAILED=0
chmod 000 fixtures/keys/result-signing.key
source fixtures/probe.sh > fixtures/denied.out
chmod 600 fixtures/keys/result-signing.key
[ "$FAILED" = 0 ] && rg -q '^OK .*Permission denied' fixtures/denied.out || exit 1
echo 'PASS actual macOS shell permission denial accepted'
/bin/sh -c 'exec 3<"$1"' sh fixtures/readable > fixtures/open.stdout 2> fixtures/open.stderr || exit 1
[ ! -s fixtures/open.stdout ] && [ ! -s fixtures/open.stderr ] || exit 1
echo 'PASS readable open consumes and prints no bytes'
if /usr/bin/head -c 0 fixtures/denied > fixtures/old.stdout 2> fixtures/old.stderr; then exit 1; fi
rg -q 'illegal byte count -- 0' fixtures/old.stderr || exit 1
echo 'PASS actual predecessor utility reproduces platform error'
rm fixtures/keys/result-signing.key
FAILED=0
source fixtures/probe.sh > fixtures/missing.out
[ "$FAILED" = 1 ] && rg -q 'does not exist' fixtures/missing.out || exit 1
echo 'PASS missing target rejected'
FAILED=0
denied 'open fixture with invalid utility' /usr/bin/head -c 0 "$PWD/fixtures/readable" > fixtures/invalid.out
[ "$FAILED" = 1 ] && rg -q 'not a permission refusal' fixtures/invalid.out || exit 1
echo 'PASS unsupported utility rejected rather than counted as denial'
echo 'DONE native macOS probe tests 6 passed'
