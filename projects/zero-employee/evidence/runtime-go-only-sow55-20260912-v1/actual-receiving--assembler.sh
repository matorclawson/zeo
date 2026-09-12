#!/bin/bash
# PREPARED ONLY. Runs inside the admitted credential-free ba9 image, never on host.
# /input is the read-only retained v27 bin directory; stdout is a USTAR stream.
set -euo pipefail
umask 0077
test "$(id -u)" -ne 0
test ! -e /var/run/docker.sock
test ! -e /Users
test -z "${SSH_AUTH_SOCK:-}${GH_TOKEN:-}${GITHUB_TOKEN:-}${DOCKER_AUTH_CONFIG:-}"
test "$(go version)" = 'go version go1.27.0 linux/arm64'
source_sha=407d7a757454fee1c608723a26c8783a1247620d
request_id=6c7628568f49b02192b4d1eb4c7045ffa05b5d625ac927efe2e53f619cac728a
out=/tmp/zeo-runtime-407-darwin-signing-input-v1
test ! -e "$out"
mkdir -m 0700 "$out"
mkdir -m 0700 "$out/build-metadata"
for command in zeo zeo-bootstrap zeo-cutover; do
  case "$command" in
    zeo) expected=0fb62817cb60b1e66438d888ff75370959df6ef369c5c428e5766ced590a7354 ;;
    zeo-bootstrap) expected=a9333de30c1cfb4b696e49b674151ed18e2054fd07ab2dd1fbbbe171fb57cd56 ;;
    zeo-cutover) expected=dc7e184ddc393fb72b3ed922679fb764d388b76d71dcc91371f05595f946e1bd ;;
  esac
  input="/input/$command-darwin-arm64"
  test -f "$input"
  test ! -L "$input"
  printf '%s  %s\n' "$expected" "$input" | sha256sum -c - >&2
  cp -- "$input" "$out/$command"
  chmod 0600 "$out/$command"
  printf '%s  %s\n' "$expected" "$out/$command" | sha256sum -c - >&2
  metadata="$out/build-metadata/$command.txt"
  go version -m "$out/$command" > "$metadata"
  awk -v expected="github.com/zeroemployeeorg/zero-employee/cmd/$command" '$1=="path" && $2==expected {n++} END {exit n!=1}' "$metadata"
  for setting in "vcs.revision=$source_sha" vcs.modified=false GOOS=darwin GOARCH=arm64 CGO_ENABLED=0 -trimpath=true; do
    awk -v expected="$setting" '$1=="build" && $2==expected {n++} END {exit n!=1}' "$metadata"
  done
  test "$(head -n 1 "$metadata" | awk '{print $NF}')" = go1.27.0
  printf '%s  %s\n' "$expected" "$input" | sha256sum -c - >&2
done
companions='[]'
for command in zeo-bootstrap zeo-cutover; do
  digest=$(sha256sum "$out/$command" | cut -d ' ' -f 1)
  metadata_digest=$(sha256sum "$out/build-metadata/$command.txt" | cut -d ' ' -f 1)
  companions=$(jq -cn --argjson previous "$companions" --arg name "$command" --arg digest "$digest" --arg source "$source_sha" --arg metadata "build-metadata/$command.txt" --arg metadata_digest "$metadata_digest" '$previous + [{name:$name,binary_sha256:$digest,source_commit:$source,goos:"darwin",goarch:"arm64",build_metadata:$metadata,build_metadata_sha256:$metadata_digest}]')
done
metadata_digest=$(sha256sum "$out/build-metadata/zeo.txt" | cut -d ' ' -f 1)
jq -n --arg source "$source_sha" --arg metadata_digest "$metadata_digest" --argjson companions "$companions" '{schema_version:1,distribution:"runtime",primary_name:"zeo",source_commit:$source,binary_sha256:"0fb62817cb60b1e66438d888ff75370959df6ef369c5c428e5766ced590a7354",version:"0.13.0",goos:"darwin",goarch:"arm64",build_metadata:"build-metadata/zeo.txt",build_metadata_sha256:$metadata_digest,companions:$companions,aliases:[]}' > "$out/build-manifest.json"
jq -n --arg request "$request_id" --arg source "$source_sha" '{schema:"zeo.migration-signing-input-provenance/v1",scope:"standalone runtime pin candidate, not full distribution",source_commit:$source,qualification_request:$request,qualification_log_sha256:"2f0c04ca78ed90dd8853f830c3b426771f3a88f3fd643cffbebe6205096bf1a0",qualification_receipt_file_sha256:"c3b5c76daa4674ab67dc059d7e62fd4b65c4b02103ad506fe0d0d73a0da0295a",version_source:"cmd/zeo/migrated.go productVersion default; v27 build has no ldflags override",candidate_execution:false,build_performed:false}' > "$out/producer-binding.json"
cd "$out"
sha256sum zeo zeo-bootstrap zeo-cutover build-metadata/zeo.txt build-metadata/zeo-bootstrap.txt build-metadata/zeo-cutover.txt build-manifest.json producer-binding.json > SHA256SUMS.txt
cat SHA256SUMS.txt >&2
tar --format=ustar --sort=name --mtime=@0 --owner=0 --group=0 --numeric-owner -cf - -- zeo zeo-bootstrap zeo-cutover build-metadata/zeo.txt build-metadata/zeo-bootstrap.txt build-metadata/zeo-cutover.txt build-manifest.json producer-binding.json SHA256SUMS.txt
