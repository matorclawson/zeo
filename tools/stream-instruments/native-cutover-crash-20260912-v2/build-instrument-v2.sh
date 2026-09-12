#!/bin/sh
# PROVES: isolated pure test and Darwin artifact construction from two exact source sets.
# PAID-FAILURE: independent v1 review found empty failed Git status was accepted; R435/437 forbid host builds.
# proven-at: UNPROVEN; no real guest syscall or service action is run by this build.
set -eu
umask 077
test "$#" -eq 4 || { echo 'usage: build-instrument-v2.sh RUNTIME_CHECKOUT EXACT_RUNTIME_SHA INSTRUMENT_DIRECTORY NEW_OUTPUT_DIRECTORY' >&2; exit 2; }
cutover_runtime=$1
cutover_sha=$2
cutover_instrument=$3
cutover_output=$4
test "$(uname -s)" = Linux
case "$cutover_sha" in *[!0-9a-f]*|'') exit 2 ;; esac
test "${#cutover_sha}" -eq 40
test "$(git -C "$cutover_runtime" rev-parse HEAD)" = "$cutover_sha"
cutover_status=$(git -C "$cutover_runtime" status --porcelain) || { echo 'initial git status failed' >&2; exit 2; }
test -z "$cutover_status"
test ! -e "$cutover_output"
mkdir -m 700 "$cutover_output"
cutover_output=$(cd "$cutover_output" && pwd -P)
mkdir -m 700 "$cutover_output/module" "$cutover_output/artifacts"
git -C "$cutover_runtime" archive --format=tar "$cutover_sha" > "$cutover_output/runtime-source.tar"
tar -xf "$cutover_output/runtime-source.tar" -C "$cutover_output/module"
mkdir -m 700 "$cutover_output/module/private-native-cutover-crash-v2"
for cutover_file in main.go main_test.go darwin.go other.go; do
  cp "$cutover_instrument/$cutover_file" "$cutover_output/module/private-native-cutover-crash-v2/$cutover_file"
done
(
  cd "$cutover_instrument"
  sha256sum main.go main_test.go darwin.go other.go
) > "$cutover_output/instrument-source.sha256"
(
  cd "$cutover_output/module/private-native-cutover-crash-v2"
  sha256sum main.go main_test.go darwin.go other.go
) > "$cutover_output/staged-source.sha256"
cmp "$cutover_output/instrument-source.sha256" "$cutover_output/staged-source.sha256"
sha256sum "$cutover_instrument/build-instrument-v2.sh" > "$cutover_output/build-script.sha256"
printf '%s\n' "$cutover_sha" > "$cutover_output/runtime-source.commit"
sha256sum "$cutover_output/runtime-source.tar" > "$cutover_output/runtime-source.tar.sha256"
export GOTOOLCHAIN=local GOPROXY=off GOSUMDB=off GOWORK=off GOFLAGS=-mod=readonly
export GOOS=linux
GOARCH=$(go env GOHOSTARCH)
export GOARCH
go version > "$cutover_output/go-version.txt"
case "$(cat "$cutover_output/go-version.txt")" in 'go version go1.27.0 linux/'*) ;; *) exit 2 ;; esac
cd "$cutover_output/module"
# Pure tests do not invoke the Darwin fixture or any service command.
CGO_ENABLED=1 go test -race ./private-native-cutover-crash-v2 > "$cutover_output/test.log" 2>&1
CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -buildvcs=false -trimpath -o "$cutover_output/artifacts/native-cutover-crash-darwin-arm64" ./private-native-cutover-crash-v2
# Build the separate public CLI from the exact clean checkout, retaining VCS metadata.
cd "$cutover_runtime"
CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -buildvcs=true -trimpath -o "$cutover_output/artifacts/zeo-cutover-darwin-arm64" ./cmd/zeo-cutover
cutover_status=$(git status --porcelain) || { echo 'final git status failed' >&2; exit 2; }
test -z "$cutover_status"
for cutover_artifact in native-cutover-crash-darwin-arm64 zeo-cutover-darwin-arm64; do
  go version -m "$cutover_output/artifacts/$cutover_artifact" > "$cutover_output/artifacts/$cutover_artifact.build-metadata.txt"
done
(
  cd "$cutover_output/artifacts"
  sha256sum native-cutover-crash-darwin-arm64 zeo-cutover-darwin-arm64 *.build-metadata.txt
) > "$cutover_output/artifacts.sha256"
printf '%s\n' 'BUILT_AND_TESTED_ONLY; actual native crash and recovery remain UNPROVEN' > "$cutover_output/disposition.txt"
