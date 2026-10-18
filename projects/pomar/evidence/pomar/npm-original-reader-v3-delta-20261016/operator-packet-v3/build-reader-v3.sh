#!/bin/bash
set -euo pipefail
C=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation
D=$C/tmp/continuation-20261016/npm-production-diagnosis
export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
export GO111MODULE=off GOTOOLCHAIN=local GOMAXPROCS=1 CGO_ENABLED=1 CC=/usr/bin/clang
export TMPDIR="$D/native-tmp/" GOCACHE="$C/tmp/ops-go-cache"
export GOPROXY=off GOSUMDB=off
mkdir "$D/reader-v3"
/usr/bin/tar -xf "$D/reader-v3-source.tar" -C "$D/reader-v3"
cd "$D/reader-v3"
/bin/ls -la > "$D/reader-v3-source-directory-at-build.txt"
/usr/bin/shasum -a 256 * > "$D/reader-v3-source-at-build.sha256"
/opt/homebrew/bin/go test -count=1 -timeout=90s -v . > "$D/reader-tests-v3.log" 2>&1
/opt/homebrew/bin/go vet .
/opt/homebrew/bin/go build -trimpath -buildvcs=false -o "$D/npm-f32d-trace-v3" .
/usr/bin/shasum -a 256 -c "$D/reader-v3-source-at-build.sha256"
cp "$D/npm-f32d-trace-v3" "$D/npm-f32d-trace-v3.first-build"
cd "$D"
mv "$D/reader-v3" "$D/reader-v3-first-archived-tree"
mkdir "$D/reader-v3"
/usr/bin/tar -xf "$D/reader-v3-source.tar" -C "$D/reader-v3"
cd "$D/reader-v3"
/usr/bin/shasum -a 256 -c "$D/reader-v3-source-at-build.sha256"
/opt/homebrew/bin/go build -trimpath -buildvcs=false -o "$D/npm-f32d-trace-v3" .
/usr/bin/cmp "$D/npm-f32d-trace-v3.first-build" "$D/npm-f32d-trace-v3"
/usr/bin/shasum -a 256 "$D/npm-f32d-trace-v3"
/opt/homebrew/bin/go version -m "$D/npm-f32d-trace-v3" > "$D/reader-build-info-v3.txt"
/usr/bin/clang --version >> "$D/reader-build-info-v3.txt"
/usr/bin/otool -L "$D/npm-f32d-trace-v3"
/opt/homebrew/bin/go list -deps . > "$D/reader-deps-v3.txt"
