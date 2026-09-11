#!/bin/sh
# Created 2026-09-11. Finite G05 foreground service proof; no G20 recipient claim.
# PROVES: reviewed scratch-container venue and preserved foreground proof outputs.
# PAID-FAILURE: no procfs in the original chroot left actual daemon behavior unproved.
# proven-at: UNPROVEN; exact received artifact and guest execution evidence required.
# Principal must admit this exact script and the received artifacts before use.
# Runs ONLY in the existing zeoci guest through its pinned Colima transport.
set -eu
umask 077
test "$#" -eq 6
action=$1
proof_root=$2
zeo_sha=$3
proof_sha=$4
source_rev=$5
proof_source=$6
case "$action" in prepare|run|readback) ;; *) exit 2;; esac
test "$(uname -s)" = Linux
test "$(uname -m)" = aarch64
test "$(id -u):$(id -g)" = 501:1000
test "$HOME" = /home/rodbot.guest
case "$proof_root" in /home/rodbot.guest/.local/lib/zeo-clean-root-receiver-*) ;; *) exit 2;; esac
case "$proof_root" in *[!A-Za-z0-9_./-]*) exit 2;; esac
test -d "$proof_root" && test ! -L "$proof_root"
test "$(cd "$proof_root" && pwd -P)" = "$proof_root"
test "$(stat -c '%u:%g:%a' "$proof_root")" = 501:1000:700
for digest in "$zeo_sha" "$proof_sha" "$proof_source"; do
  test "${#digest}" -eq 64
  case "$digest" in *[!a-f0-9]*) exit 2;; esac
done
test "${#source_rev}" -eq 40
case "$source_rev" in *[!a-f0-9]*) exit 2;; esac
for executable in zeo proof; do
  test -f "$proof_root/$executable" && test ! -L "$proof_root/$executable"
  test "$(stat -c %s "$proof_root/$executable")" -gt 0
  test "$(stat -c %s "$proof_root/$executable")" -le 268435456
done
test "$(sha256sum "$proof_root/zeo" | cut -d ' ' -f1)" = "$zeo_sha"
test "$(sha256sum "$proof_root/proof" | cut -d ' ' -f1)" = "$proof_sha"
test -f /usr/bin/docker && test ! -L /usr/bin/docker
exec 8</usr/bin/docker
test "$(sha256sum /proc/self/fd/8 | cut -d ' ' -f1)" = 9d8163c26d97f7a12c1fcd091204aa9528f82aab395a9a49ba6f533e8380218e
daemon_hash=$(sudo -n sha256sum /proc/1677/exe)
test "${daemon_hash%% *}" = eb4bf018da78f7b9d01d69209d0944d1fe995869ac3caefa5c93e4552e181301
docker_pinned() {
  env -i HOME="$proof_root/docker-home" PATH="$proof_root/empty-path" LC_ALL=C \
    /proc/self/fd/8 --config "$proof_root/docker-config" --host unix:///var/run/docker.sock "$@"
}
if test "$action" = prepare; then
  test ! -e "$proof_root/binding.txt"
  for name in docker-home empty-path docker-config context; do mkdir -m 700 "$proof_root/$name"; done
  (set -C; printf '{}\n' > "$proof_root/docker-config/config.json")
  (set -C; printf '%s\n%s\n%s\n%s\n' "$zeo_sha" "$proof_sha" "$source_rev" "$proof_source" > "$proof_root/binding.txt")
else
  test -f "$proof_root/binding.txt" && test ! -L "$proof_root/binding.txt"
  test "$(cat "$proof_root/binding.txt")" = "$(printf '%s\n%s\n%s\n%s' "$zeo_sha" "$proof_sha" "$source_rev" "$proof_source")"
fi
test "$(docker_pinned info --format '{{.ID}}')" = 56b05758-89a0-4109-9726-698b96c0d5ee
if test "$action" = prepare; then
  cp "$proof_root/zeo" "$proof_root/context/zeo"
  cp "$proof_root/proof" "$proof_root/context/proof"
  chmod 555 "$proof_root/context/zeo" "$proof_root/context/proof"
  (set -C; printf '%s\n' 'FROM scratch' 'COPY zeo /zeo' 'COPY proof /proof' 'USER 65532:65532' 'ENTRYPOINT ["/proof"]' > "$proof_root/context/Dockerfile")
  docker_pinned build --network none --iidfile "$proof_root/image-id" "$proof_root/context"
fi
test -f "$proof_root/image-id" && test ! -L "$proof_root/image-id"
image=$(cat "$proof_root/image-id")
test "${#image}" -eq 71
case "$image" in sha256:*) ;; *) exit 2;; esac
case "${image#sha256:}" in *[!a-f0-9]*) exit 2;; esac
test "$(docker_pinned image inspect --format '{{.Id}}' "$image")" = "$image"
if test "$action" = prepare; then
  (set -C; docker_pinned create --name "zeo-clean-root-$source_rev" --label "zeo.qual.source=$source_rev" \
    --network none --read-only --cap-drop ALL --security-opt no-new-privileges=true \
    --pids-limit 64 --memory 512m --cpus 1 --user 65532:65532 --hostname zeo-clean-root \
    --tmpfs /work:rw,nosuid,nodev,noexec,size=64m,uid=65532,gid=65532,mode=0700 \
    --tmpfs /tmp:rw,nosuid,nodev,noexec,size=32m,uid=65532,gid=65532,mode=0700 \
    --env HOME=/work/home --env PATH=/ --env TMPDIR=/tmp --env LC_ALL=C --env TZ=UTC \
    "$image" --zeo-sha256 "$zeo_sha" --proof-sha256 "$proof_sha" --source "$source_rev" --proof-source-sha256 "$proof_source" > "$proof_root/container-id")
fi
test -f "$proof_root/container-id" && test ! -L "$proof_root/container-id"
container=$(cat "$proof_root/container-id")
test "${#container}" -eq 64
case "$container" in *[!a-f0-9]*) exit 2;; esac
observed=$(docker_pinned inspect --format '{{.Image}}|{{.Config.User}}|{{.HostConfig.NetworkMode}}|{{.HostConfig.ReadonlyRootfs}}|{{json .HostConfig.CapDrop}}|{{index .Config.Labels "zeo.qual.source"}}|{{len .Mounts}}' "$container")
test "$observed" = "$image|65532:65532|none|true|[\"ALL\"]|$source_rev|0"
docker_pinned inspect "$container"
case "$action" in
  prepare) printf 'PREPARED container=%s image=%s source=%s\n' "$container" "$image" "$source_rev" ;;
  run)
    test "$(docker_pinned inspect --format '{{.State.Status}}' "$container")" = created
    # No source/build tools or credentials enter this newly created container.
    # Actual process lifetime is bounded by the Go proof's per-step deadlines.
    docker_pinned start --attach "$container"
    test "$(docker_pinned inspect --format '{{.State.Running}}|{{.State.ExitCode}}' "$container")" = 'false|0'
    ;;
  readback)
    test "$(docker_pinned inspect --format '{{.State.Running}}' "$container")" = false
    docker_pinned logs "$container"
    printf 'RETAINED container=%s image=%s source=%s exit=%s\n' "$container" "$image" "$source_rev" "$(docker_pinned inspect --format '{{.State.ExitCode}}' "$container")"
    ;;
esac
# Deliberately retain this exact stopped container, image, context and logs.
# This script contains no cleanup, volume, prune, stop or broad process command.
