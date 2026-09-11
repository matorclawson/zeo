#!/bin/sh
# Created 2026-09-12. Revision 4: unique retained receiver per private proof directory.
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
case "$action" in prepare|observe|run|readback) ;; *) exit 2;; esac
test "$(uname -s)" = Linux
test "$(uname -m)" = aarch64
test "$(id -u):$(id -g)" = 501:1000
test "$HOME" = /home/rodbot.guest
case "$proof_root" in /home/rodbot.guest/.local/lib/zeo-clean-root-receiver-*) ;; *) exit 2;; esac
case "$proof_root" in *[!A-Za-z0-9_./-]*) exit 2;; esac
test -d "$proof_root" && test ! -L "$proof_root"
test "$(cd "$proof_root" && pwd -P)" = "$proof_root"
test "$(stat -c '%u:%g:%a' "$proof_root")" = 501:1000:700
proof_run=${proof_root##*/}
test "${#proof_run}" -le 96
case "$proof_run" in *[!A-Za-z0-9_-]*) exit 2;; esac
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
  docker_budget=20
  if test "$1" = build; then docker_budget=120; fi
  /usr/bin/timeout --signal=TERM --kill-after=5s "${docker_budget}s" \
    env -i HOME="$proof_root/docker-home" PATH="$proof_root/empty-path" LC_ALL=C \
    /proc/self/fd/8 --config "$proof_root/docker-config" --host unix:///var/run/docker.sock "$@"
}
test -x /usr/bin/timeout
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
  (set -C; docker_pinned create --name "zeo-clean-root-$source_rev-$proof_run" --label "zeo.qual.source=$source_rev" --label "zeo.qual.run=$proof_run" \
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
verify_container() {
  # Every observation must succeed; a failed inspect never means safe absence.
  # Docker serializes unset optional collections as null. Only those empty
  # collections normalize to zero; required security/tmpfs bindings stay strict.
  observed=$(docker_pinned inspect --format '{{.Id}}|{{.Name}}|{{.Image}}|{{.Config.User}}|{{.Config.Hostname}}|{{.HostConfig.NetworkMode}}|{{.HostConfig.ReadonlyRootfs}}|{{json .HostConfig.CapDrop}}|{{if eq (json .HostConfig.CapAdd) "null"}}0{{else}}{{len .HostConfig.CapAdd}}{{end}}|{{.HostConfig.Privileged}}|{{.HostConfig.PidMode}}|{{.HostConfig.RestartPolicy.Name}}|{{.HostConfig.PidsLimit}}|{{.HostConfig.Memory}}|{{.HostConfig.NanoCpus}}|{{index .Config.Labels "zeo.qual.source"}}|{{index .Config.Labels "zeo.qual.run"}}' "$container")
  test "$observed" = "$container|/zeo-clean-root-$source_rev-$proof_run|$image|65532:65532|zeo-clean-root|none|true|[\"ALL\"]|0|false||no|64|536870912|1000000000|$source_rev|$proof_run"
  observed=$(docker_pinned inspect --format '{{json .Config.Entrypoint}}|{{json .Config.Cmd}}' "$container")
  test "$observed" = "[\"/proof\"]|[\"--zeo-sha256\",\"$zeo_sha\",\"--proof-sha256\",\"$proof_sha\",\"--source\",\"$source_rev\",\"--proof-source-sha256\",\"$proof_source\"]"
  observed=$(docker_pinned inspect --format '{{range .Config.Env}}{{println .}}{{end}}' "$container")
  observed=$(printf '%s\n' "$observed" | LC_ALL=C /usr/bin/sort)
  expected=$(printf '%s\n' 'HOME=/work/home' 'LC_ALL=C' 'PATH=/' 'TMPDIR=/tmp' 'TZ=UTC')
  test "$observed" = "$expected"
  observed=$(docker_pinned inspect --format '{{if eq (len .HostConfig.SecurityOpt) 1}}{{index .HostConfig.SecurityOpt 0}}{{else}}INVALID{{end}}' "$container")
  case "$observed" in no-new-privileges=true|no-new-privileges:true|no-new-privileges) ;; *) exit 1;; esac
  observed=$(docker_pinned inspect --format '{{len .HostConfig.Tmpfs}}|{{index .HostConfig.Tmpfs "/work"}}|{{index .HostConfig.Tmpfs "/tmp"}}|{{if eq (json .HostConfig.Binds) "null"}}0{{else}}{{len .HostConfig.Binds}}{{end}}|{{if eq (json .HostConfig.VolumesFrom) "null"}}0{{else}}{{len .HostConfig.VolumesFrom}}{{end}}|{{if eq (json .HostConfig.Devices) "null"}}0{{else}}{{len .HostConfig.Devices}}{{end}}|{{if eq (json .HostConfig.DeviceRequests) "null"}}0{{else}}{{len .HostConfig.DeviceRequests}}{{end}}|{{if eq (json .HostConfig.PortBindings) "null"}}0{{else}}{{len .HostConfig.PortBindings}}{{end}}|{{if eq (json .HostConfig.Links) "null"}}0{{else}}{{len .HostConfig.Links}}{{end}}' "$container")
  test "$observed" = '2|rw,nosuid,nodev,noexec,size=64m,uid=65532,gid=65532,mode=0700|rw,nosuid,nodev,noexec,size=32m,uid=65532,gid=65532,mode=0700|0|0|0|0|0|0'
  # --tmpfs is reported in HostConfig on some Docker versions and also as
  # Mounts entries on others. Only the exact two writable anonymous tmpfs
  # destinations are permitted if present; no bind/source/volume is accepted.
  observed=$(docker_pinned inspect --format '{{if eq (json .Mounts) "null"}}HOSTCONFIG_ONLY{{else if eq (len .Mounts) 0}}HOSTCONFIG_ONLY{{else if eq (len .Mounts) 2}}{{range .Mounts}}{{if and (eq .Type "tmpfs") (eq .Source "") .RW (or (eq .Destination "/work") (eq .Destination "/tmp"))}}{{println .Destination}}{{else}}{{println "INVALID"}}{{end}}{{end}}{{else}}INVALID{{end}}' "$container")
  if test "$observed" != HOSTCONFIG_ONLY; then
    observed=$(printf '%s\n' "$observed" | LC_ALL=C /usr/bin/sort)
    test "$observed" = "$(printf '/tmp\n/work')"
  fi
}
preserve_observations() {
  docker_pinned inspect "$container"
  docker_pinned logs "$container"
}
stop_timed_out_container() {
  verify_container
  test "$(docker_pinned inspect --format '{{.State.StartedAt}}' "$container")" = "$started_at"
  running=$(docker_pinned inspect --format '{{.State.Running}}' "$container")
  case "$running" in
    true)
      stop_result=0
      docker_pinned stop --time 5 "$container" || stop_result=$?
      printf 'TIMEOUT_STOP_RESULT container=%s exit=%s\n' "$container" "$stop_result"
      ;;
    false) return 0;;
    *) exit 1;;
  esac
  running=$(docker_pinned inspect --format '{{.State.Running}}' "$container")
  case "$running" in
    true)
      # This escalation is authorized only for the same independently rechecked
      # proof container and start incarnation. Never target a host PID or name.
      verify_container
      test "$(docker_pinned inspect --format '{{.State.StartedAt}}' "$container")" = "$started_at"
      docker_pinned kill --signal KILL "$container"
      ;;
    false) ;;
    *) exit 1;;
  esac
  test "$(docker_pinned inspect --format '{{.State.Running}}' "$container")" = false
}
verify_container
docker_pinned inspect "$container"
case "$action" in
  prepare) printf 'PREPARED container=%s image=%s source=%s\n' "$container" "$image" "$source_rev" ;;
  observe)
    # Recover evidence from an already-created target without repeating prepare
    # or starting it. Full bindings were checked above, including Docker identity.
    test "$(docker_pinned inspect --format '{{.State.Status}}|{{.State.Running}}|{{.State.Pid}}|{{.State.StartedAt}}' "$container")" = 'created|false|0|0001-01-01T00:00:00Z'
    printf 'OBSERVED_CREATED container=%s image=%s source=%s\n' "$container" "$image" "$source_rev"
    ;;
  run)
    test "$(docker_pinned inspect --format '{{.State.Status}}' "$container")" = created
    # A failed observation cannot authorize a stop. Preserve the exact target
    # and whatever bounded Docker evidence remains available for reconciliation.
    trap 'result=$?; if test "$result" -ne 0; then printf "QUALIFICATION_FAILED container=%s exit=%s cleanup_must_be_verified=true\n" "$container" "$result"; docker_pinned inspect "$container" || :; docker_pinned logs "$container" || :; fi; exit "$result"' 0
    # No source/build tools or credentials enter this newly created container.
    # Trusted guest time/control bounds execution even when candidate code or
    # evidence I/O hangs. Every Docker call has its own independent timeout.
    started_seconds=$(cut -d . -f1 /proc/uptime)
    case "$started_seconds" in ''|*[!0-9]*) exit 1;; esac
    start_result=0
    docker_pinned start "$container" || start_result=$?
    started_at=$(docker_pinned inspect --format '{{.State.StartedAt}}' "$container")
    test -n "$started_at" && test "$started_at" != 0001-01-01T00:00:00Z
    timed_out=0
    while :; do
      observation_result=0
      running=$(docker_pinned inspect --format '{{.State.Running}}' "$container") || observation_result=$?
      if test "$observation_result" -ne 0; then
        timed_out=1
        printf 'STATE_OBSERVATION_FAILED container=%s exit=%s\n' "$container" "$observation_result"
        stop_timed_out_container
        break
      fi
      case "$running" in false) break;; true) ;; *) exit 1;; esac
      now_seconds=$(cut -d . -f1 /proc/uptime)
      case "$now_seconds" in ''|*[!0-9]*) exit 1;; esac
      if test "$start_result" -ne 0 || test "$((now_seconds - started_seconds))" -ge 180; then
        timed_out=1
        stop_timed_out_container
        break
      fi
      /bin/sleep 1
    done
    verify_container
    test "$(docker_pinned inspect --format '{{.State.StartedAt}}' "$container")" = "$started_at"
    preserve_observations
    test "$start_result" -eq 0 && test "$timed_out" -eq 0
    test "$(docker_pinned inspect --format '{{.State.Running}}|{{.State.ExitCode}}|{{.State.OOMKilled}}' "$container")" = 'false|0|false'
    ;;
  readback)
    test "$(docker_pinned inspect --format '{{.State.Running}}' "$container")" = false
    preserve_observations
    printf 'RETAINED container=%s image=%s source=%s exit=%s\n' "$container" "$image" "$source_rev" "$(docker_pinned inspect --format '{{.State.ExitCode}}' "$container")"
    ;;
esac
# Deliberately retain this exact stopped container, image, context and logs.
# Timeout cleanup is limited to this exact rechecked container. No removal,
# volume mutation, prune, arbitrary PID, candidate-selected target or force runs.
