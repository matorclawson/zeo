set -euo pipefail
test "$(id -u)" -ne 0
test ! -e /var/run/docker.sock
test ! -e /Users
test -z "${SSH_AUTH_SOCK:-}${GH_TOKEN:-}${GITHUB_TOKEN:-}${DOCKER_AUTH_CONFIG:-}${DOCKER_HOST:-}"
test "$(go version)" = 'go version go1.27.0 linux/arm64'
test "$(git rev-parse HEAD)" = 129d107e8040deba2ef50dcaa5c6d3871e25ed81
test -z "$(git status --porcelain --untracked-files=all)"
test "$(sha256sum /tmp/zeo-hosted-bootstrap-build-v1/overlay.go | cut -d ' ' -f 1)" = 471721f62efc9001b5bc6019b5e8687850e52779cfa87a064212142871cd0e76
export GOTOOLCHAIN=local GOWORK=off GOFLAGS=-mod=readonly CGO_ENABLED=0 GOOS=linux GOARCH=arm64
artifact_dir="$PWD/build/hosted-bootstrap-qualification"
test ! -e "$artifact_dir"
mkdir -p "$artifact_dir"
git check-ignore -q build/hosted-bootstrap-qualification/overlay.json
test ! -e internal/cipolicygate/zz_hosted_bootstrap_20260912_v1_test.go
jq -n --arg target "$PWD/internal/cipolicygate/zz_hosted_bootstrap_20260912_v1_test.go" --arg overlay /tmp/zeo-hosted-bootstrap-build-v1/overlay.go '{Replace:{($target):$overlay}}' > "$artifact_dir/overlay.json"
go build -trimpath -buildvcs=true -o "$artifact_dir/zeo" ./cmd/zeo
go test -c -trimpath -buildvcs=true -overlay "$artifact_dir/overlay.json" -o "$artifact_dir/cipolicygate-fixture.test" ./internal/cipolicygate
go version -m "$artifact_dir/zeo" > "$artifact_dir/zeo-buildinfo.txt"
grep -F 'vcs.revision=129d107e8040deba2ef50dcaa5c6d3871e25ed81' "$artifact_dir/zeo-buildinfo.txt"
grep -F 'vcs.modified=false' "$artifact_dir/zeo-buildinfo.txt"
grep -F 'GOOS=linux' "$artifact_dir/zeo-buildinfo.txt"
grep -F 'GOARCH=arm64' "$artifact_dir/zeo-buildinfo.txt"
test -z "$(git status --porcelain --untracked-files=all)"

# A shallow self-contained Git clone carries the exact original commit identity
# and tracked tree without transferring unrelated historical credential bytes.
# No alternates, shared object database, worktree .git pointer or remote access.
git -c protocol.file.allow=always clone --no-local --no-hardlinks --depth 1 --no-checkout "file://$PWD" "$artifact_dir/source"
git -C "$artifact_dir/source" checkout --detach 129d107e8040deba2ef50dcaa5c6d3871e25ed81
git -C "$artifact_dir/source" remote remove origin
test -d "$artifact_dir/source/.git"
test ! -e "$artifact_dir/source/.git/objects/info/alternates"
test "$(git -C "$artifact_dir/source" rev-parse HEAD)" = 129d107e8040deba2ef50dcaa5c6d3871e25ed81
test -z "$(git -C "$artifact_dir/source" status --porcelain --untracked-files=all)"
test "$(git -C "$artifact_dir/source" rev-list --all --count)" = 1
git -C "$artifact_dir/source" fsck --full --strict
tar --sort=name --mtime=@0 --owner=0 --group=0 --numeric-owner -czf "$artifact_dir/source-checkout.tar.gz" -C "$artifact_dir" source

zeo_sha=$(sha256sum "$artifact_dir/zeo" | cut -d ' ' -f 1)
test_sha=$(sha256sum "$artifact_dir/cipolicygate-fixture.test" | cut -d ' ' -f 1)
source_tar_sha=$(sha256sum "$artifact_dir/source-checkout.tar.gz" | cut -d ' ' -f 1)
build_script_sha=$(sha256sum /tmp/zeo-hosted-bootstrap-build-v1/build.sh | cut -d ' ' -f 1)
jq -n --arg source 129d107e8040deba2ef50dcaa5c6d3871e25ed81 --arg instrument b243eae69b13f92ef37da7c01e6391dea1dc5a23 --arg overlay 471721f62efc9001b5bc6019b5e8687850e52779cfa87a064212142871cd0e76 --arg zeo "$zeo_sha" --arg fixture "$test_sha" --arg checkout "$source_tar_sha" --arg build_script "$build_script_sha" '{schema:"zeo-hosted-bootstrap-build/v1",source:$source,instrument_commit:$instrument,overlay_sha256:$overlay,build_script_sha256:$build_script,goos:"linux",goarch:"arm64",cgo_enabled:false,files:{zeo:$zeo,"cipolicygate-fixture.test":$fixture,"source-checkout.tar.gz":$checkout},fixture_execution:"NOT_RUN",source_history:"exact commit and tracked tree in a self-contained depth-one Git clone"}' > "$artifact_dir/build-manifest.json"
tar --sort=name --mtime=@0 --owner=0 --group=0 --numeric-owner -czf "$artifact_dir/hosted-bootstrap-payload.tar.gz" -C "$artifact_dir" zeo cipolicygate-fixture.test source-checkout.tar.gz zeo-buildinfo.txt build-manifest.json
sha256sum "$artifact_dir/zeo" "$artifact_dir/cipolicygate-fixture.test" "$artifact_dir/source-checkout.tar.gz" "$artifact_dir/build-manifest.json" "$artifact_dir/hosted-bootstrap-payload.tar.gz"
test -z "$(git status --porcelain --untracked-files=all)"
printf '%s\n' HOSTED_BOOTSTRAP_BUILD_ONLY_PASSED_FIXTURE_NOT_EXECUTED
