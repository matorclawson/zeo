#!/usr/bin/env bash
# Version 1, 2026-09-12. Isolated Linux producer; never a credentialed host tool.
# Reuses publish.yml clean-source Go flags and releasesupport.CopyBinary custody.
set -euo pipefail
umask 077
if [ "$#" -ne 3 ]; then
  echo 'usage: ci-policy-release-v1.sh EXACT_SOURCE_SHA NEW_WORK_DIR RELEASE_BASE' >&2
  exit 2
fi
SOURCE_SHA="$1"
WORK="$2"
RELEASE_BASE="$3"
[[ "$SOURCE_SHA" =~ ^[0-9a-f]{40}$ ]]
[[ "$WORK" = /* ]]
test ! -e "$WORK"
ACTUAL_SHA="$(git rev-parse --verify HEAD)"
test "$ACTUAL_SHA" = "$SOURCE_SHA"
SOURCE_STATUS="$(git status --porcelain --untracked-files=all)"
test -z "$SOURCE_STATUS"
HOST_PLATFORM="$(go env GOHOSTOS)/$(go env GOHOSTARCH)"
test "$HOST_PLATFORM" = linux/amd64
mkdir -m 700 "$WORK"
mkdir -m 700 "$WORK/evidence" "$WORK/build" "$WORK/recipient-home"
# Locked existing modules may be fetched in this credential-free worker.
export GOWORK=off GOFLAGS=-mod=readonly
go mod download
make verify RELEASE_BASE="$RELEASE_BASE" 2>&1 | tee "$WORK/evidence/full-gate.log"
SOURCE_STATUS="$(git status --porcelain --untracked-files=all)"
test -z "$SOURCE_STATUS"
for COMMAND in zeo zeo-org-governance zeo-ci-policy-release; do
  CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -buildvcs=true \
    -o "$WORK/build/$COMMAND" "./cmd/$COMMAND"
done
SOURCE_STATUS="$(git status --porcelain --untracked-files=all)"
test -z "$SOURCE_STATUS"
VENDOR_URL="$("$WORK/build/zeo-ci-policy-release" vendor-url)"
curl -q --proto '=https' --proto-redir '=https' --fail --silent --show-error \
  --location --max-time 120 --max-filesize 134217728 \
  --output "$WORK/gh.tar.gz" "$VENDOR_URL"
"$WORK/build/zeo-ci-policy-release" repack "$SOURCE_SHA" "$WORK/build/zeo" \
  "$WORK/build/zeo-org-governance" "$WORK/gh.tar.gz" "$WORK/payload" \
  > "$WORK/evidence/repack.json"
(
  cd "$WORK/payload"
  sha256sum --check SHA256SUMS
  env -i HOME="$WORK/recipient-home" PATH=/usr/bin:/bin ./zeo --version
  env -i HOME="$WORK/recipient-home" PATH=/usr/bin:/bin ./zeo-org-governance --help
  env -i HOME="$WORK/recipient-home" PATH=/usr/bin:/bin ./gh --version
) > "$WORK/evidence/producer-smoke.log" 2>&1
SOURCE_STATUS="$(git status --porcelain --untracked-files=all)"
test -z "$SOURCE_STATUS"
printf '%s\n' "$SOURCE_SHA" > "$WORK/evidence/SOURCE_COMMIT"
sha256sum "$WORK/payload/SHA256SUMS" > "$WORK/evidence/payload-manifest.sha256"
