#!/bin/sh
# PROVES: isolated test and artifact provenance for the two private native proof commands.
# PAID-FAILURE: RULING-435/437 prohibit candidate compilation/execution on the credentialed host.
# proven-at: UNPROVEN; this script has not executed. Linux guard is not an isolation attestation.
set -eu
umask 077

if [ "$#" -ne 4 ]; then
  echo 'usage: build-instruments-v1.sh RUNTIME_CHECKOUT EXACT_RUNTIME_SHA INSTRUMENT_DIRECTORY NEW_OUTPUT_DIRECTORY' >&2
  exit 2
fi
runtime_checkout=$1
runtime_sha=$2
instrument_directory=$3
output_directory=$4
test "$(uname -s)" = Linux || { echo 'isolated Linux builder required' >&2; exit 2; }
case "$runtime_sha" in *[!0-9a-f]*|'') exit 2 ;; esac
test "${#runtime_sha}" -eq 40
test "$(git -C "$runtime_checkout" rev-parse HEAD)" = "$runtime_sha"
test -z "$(git -C "$runtime_checkout" status --porcelain)"
test -f "$instrument_directory/control-codec/main.go"
test -f "$instrument_directory/guest-probe/probe_darwin.go"
test ! -e "$output_directory"
mkdir -m 700 "$output_directory"
output_directory=$(cd "$output_directory" && pwd -P)
mkdir -m 700 "$output_directory/module" "$output_directory/artifacts"

# Materialize a private isolated module snapshot. This is not a public checkout;
# neither the public source tree nor its index is changed.
git -C "$runtime_checkout" archive --format=tar "$runtime_sha" > "$output_directory/runtime-source.tar"
tar -xf "$output_directory/runtime-source.tar" -C "$output_directory/module"
mkdir -m 700 "$output_directory/module/private-native-qualification-v1"
mkdir -m 700 "$output_directory/module/private-native-qualification-v1/control-codec" "$output_directory/module/private-native-qualification-v1/guest-probe"
for source_file in control-codec/main.go control-codec/main_test.go guest-probe/main.go guest-probe/main_test.go guest-probe/probe_darwin.go guest-probe/probe_other.go; do
  cp "$instrument_directory/$source_file" "$output_directory/module/private-native-qualification-v1/$source_file"
done
(
  cd "$instrument_directory"
  sha256sum build-instruments-v1.sh control-codec/main.go control-codec/main_test.go guest-probe/main.go guest-probe/main_test.go guest-probe/probe_darwin.go guest-probe/probe_other.go
) > "$output_directory/instrument-source.sha256"
(
  cd "$output_directory/module/private-native-qualification-v1"
  sha256sum control-codec/main.go control-codec/main_test.go guest-probe/main.go guest-probe/main_test.go guest-probe/probe_darwin.go guest-probe/probe_other.go
) > "$output_directory/staged-source.sha256"
tail -n 6 "$output_directory/instrument-source.sha256" > "$output_directory/expected-staged-source.sha256"
cmp "$output_directory/expected-staged-source.sha256" "$output_directory/staged-source.sha256"
printf '%s\n' "$runtime_sha" > "$output_directory/runtime-source.commit"
sha256sum "$output_directory/runtime-source.tar" > "$output_directory/runtime-source.tar.sha256"

cd "$output_directory/module"
export GOTOOLCHAIN=local GOPROXY=off GOSUMDB=off GOWORK=off GOFLAGS=-mod=readonly
GOARCH=$(go env GOHOSTARCH)
export GOOS=linux GOARCH
go version > "$output_directory/go-version.txt"
case "$(cat "$output_directory/go-version.txt")" in 'go version go1.27.0 linux/'*) ;; *) echo 'pinned Go1.27.0 required' >&2; exit 2 ;; esac
# Unit tests are pure: no probe execute call, syscall, network, sudo or credential changes.
CGO_ENABLED=1 go test -race ./private-native-qualification-v1/control-codec ./private-native-qualification-v1/guest-probe > "$output_directory/test.log" 2>&1
CGO_ENABLED=0 go build -buildvcs=false -trimpath -o "$output_directory/artifacts/control-codec-linux" ./private-native-qualification-v1/control-codec
CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -buildvcs=false -trimpath -o "$output_directory/artifacts/control-codec-darwin-arm64" ./private-native-qualification-v1/control-codec
CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -buildvcs=false -trimpath -o "$output_directory/artifacts/guest-probe-darwin-arm64" ./private-native-qualification-v1/guest-probe
for artifact in control-codec-linux control-codec-darwin-arm64 guest-probe-darwin-arm64; do
  go version -m "$output_directory/artifacts/$artifact" > "$output_directory/artifacts/$artifact.build-metadata.txt"
done
(
  cd "$output_directory/artifacts"
  sha256sum control-codec-linux control-codec-darwin-arm64 guest-probe-darwin-arm64 *.build-metadata.txt
) > "$output_directory/artifacts.sha256"
printf '%s\n' 'BUILT_AND_TESTED_ONLY: no real Darwin custody proof; preserve controller-signed builder receipt separately' > "$output_directory/disposition.txt"
