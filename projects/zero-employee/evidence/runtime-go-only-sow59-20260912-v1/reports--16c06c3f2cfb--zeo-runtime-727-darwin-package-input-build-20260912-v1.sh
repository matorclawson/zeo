#!/bin/bash
# Exact727 Darwin arm64 package-input build, derived from publish.yml general archive body.
# Prepared only. No version tag, publication, host candidate execution or signing.
set -euo pipefail
cd /woodpecker/src
[[ "$(git rev-parse HEAD)" = '727ac7cb32e70bfea4220a7c90a38fa6f324ae2c' ]]
test -z "$(git status --porcelain --untracked-files=all)"
if git ls-files | awk '/\.py$/ {found=1} END {exit !found}'; then echo 'Python source in runtime input' >&2; exit 1; fi
mkdir -p bin
CGO_ENABLED=0 go build -trimpath -buildvcs=true -o bin/zeo ./cmd/zeo
CGO_ENABLED=0 go build -trimpath -buildvcs=true -o "$RUNNER_TEMP/zeo-release-support-linux" ./cmd/zeo-release-support
VERSION="0.13.0"
SOURCE_SHA="$(git rev-parse HEAD)"
SOURCE_DATE_EPOCH="$(git show -s --format=%ct HEAD)"
BUILD_HOST_OS="$(go env GOHOSTOS)"
BUILD_HOST_ARCH="$(go env GOHOSTARCH)"
case "$BUILD_HOST_OS/$BUILD_HOST_ARCH" in
  linux/amd64|linux/arm64) ;;
  *) echo "unsupported packaging worker: $BUILD_HOST_OS/$BUILD_HOST_ARCH" >&2; exit 1 ;;
esac
mkdir -p dist
# Build both Linux helpers before either Darwin archive is inspected.
for platform in darwin/arm64; do
  TARGET_OS="${platform%/*}"
  TARGET_ARCH="${platform#*/}"
  NAME="zeo_${VERSION}_${TARGET_OS}_${TARGET_ARCH}"
  STAGE="$RUNNER_TEMP/$NAME"
  test ! -e "$STAGE"
  mkdir "$STAGE"
  COMMANDS=(zeo zeo-bootstrap zeo-cutover zeo-repo-check zeo-app-support zeo-release-support zeo-archive-audit zeo-org-governance)
  if [ "$TARGET_OS" = linux ]; then
    COMMANDS+=(zeo-ci-guest)
  else
    COMMANDS+=(zeo-native-runner)
  fi
  COMPANIONS='[]'
  mkdir "$STAGE/build-metadata"
  for COMMAND in "${COMMANDS[@]}"; do
    LINK_FLAGS=()
    if [ "$COMMAND" = zeo ]; then
      LINK_FLAGS=(-ldflags "-X main.productVersion=$VERSION")
    fi
    CGO_ENABLED=0 GOOS="$TARGET_OS" GOARCH="$TARGET_ARCH" \
      go build -trimpath -buildvcs=true "${LINK_FLAGS[@]}" \
      -o "$STAGE/$COMMAND" "./cmd/$COMMAND"
    METADATA="$STAGE/build-metadata/$COMMAND.txt"
    go version -m "$STAGE/$COMMAND" > "$METADATA"
    awk -v expected="vcs.revision=$SOURCE_SHA" \
      '$1 == "build" && $2 == expected { found++ } END { exit found != 1 }' "$METADATA"
    awk '$1 == "build" && $2 == "vcs.modified=false" { found++ } END { exit found != 1 }' "$METADATA"
    awk -v expected="GOOS=$TARGET_OS" \
      '$1 == "build" && $2 == expected { found++ } END { exit found != 1 }' "$METADATA"
    awk -v expected="GOARCH=$TARGET_ARCH" \
      '$1 == "build" && $2 == expected { found++ } END { exit found != 1 }' "$METADATA"
    COMMAND_SHA="$(sha256sum "$STAGE/$COMMAND" | cut -d ' ' -f 1)"
    METADATA_SHA="$(sha256sum "$METADATA" | cut -d ' ' -f 1)"
    if [ "$COMMAND" = zeo ]; then
      BINARY_SHA="$COMMAND_SHA"
      MAIN_METADATA_SHA="$METADATA_SHA"
      cp "$METADATA" "$STAGE/build-identity.txt"
    else
      COMPANIONS="$(jq -cn --argjson previous "$COMPANIONS" \
        --arg name "$COMMAND" --arg sha "$COMMAND_SHA" --arg source "$SOURCE_SHA" \
        --arg os "$TARGET_OS" --arg arch "$TARGET_ARCH" --arg metadata "build-metadata/$COMMAND.txt" \
        --arg metadata_sha "$METADATA_SHA" \
        '$previous + [{name:$name,binary_sha256:$sha,source_commit:$source,goos:$os,goarch:$arch,build_metadata:$metadata,build_metadata_sha256:$metadata_sha}]')"
    fi
  done
  ln -s zeo "$STAGE/sow-lint"
  jq -n --arg source "$SOURCE_SHA" --arg sha "$BINARY_SHA" --arg version "$VERSION" \
    --arg os "$TARGET_OS" --arg arch "$TARGET_ARCH" --argjson companions "$COMPANIONS" \
    --arg metadata_sha "$MAIN_METADATA_SHA" \
    '{schema_version:1,source_commit:$source,binary_sha256:$sha,version:$version,goos:$os,goarch:$arch,build_metadata:"build-metadata/zeo.txt",build_metadata_sha256:$metadata_sha,companions:$companions,aliases:[{name:"sow-lint",target:"zeo"}]}' \
    > "$STAGE/build-manifest.json"
  cp LICENSE README.md "$STAGE/"
  cp docs/runtime-release-distribution-2026-09-12-REV-5.md "$STAGE/DISTRIBUTION.md"
  tar --sort=name --mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 --numeric-owner \
    -cf - -C "$STAGE" . | gzip -n > "dist/$NAME.tar.gz"
  ./bin/zeo check inspect-artifact --file "dist/$NAME.tar.gz"
done
STAGE="$RUNNER_TEMP/zeo_${VERSION}_darwin_arm64"
"$RUNNER_TEMP/zeo-release-support-linux" package-input "$STAGE/build-manifest.json" "$STAGE/zeo" "$VERSION" arm64 > "$RUNNER_TEMP/package-input-names.txt"
printf '%s\n' zeo zeo-bootstrap zeo-cutover zeo-repo-check zeo-app-support zeo-native-runner zeo-release-support zeo-archive-audit zeo-org-governance > "$RUNNER_TEMP/expected-names.txt"
cmp "$RUNNER_TEMP/expected-names.txt" "$RUNNER_TEMP/package-input-names.txt"
test -z "$(git status --porcelain --untracked-files=all)"
printf '%s\n' "$SOURCE_SHA" > dist/SOURCE_COMMIT
printf '%s\n' "$VERSION" > dist/QUALIFICATION_VERSION
cp "$RUNNER_TEMP/package-input-names.txt" dist/package-input-names.txt
cp "$STAGE/build-manifest.json" dist/unsigned-build-manifest.json
(cd dist && sha256sum zeo_0.13.0_darwin_arm64.tar.gz SOURCE_COMMIT QUALIFICATION_VERSION package-input-names.txt unsigned-build-manifest.json > SHA256SUMS)
cat dist/SHA256SUMS
cat dist/unsigned-build-manifest.json
