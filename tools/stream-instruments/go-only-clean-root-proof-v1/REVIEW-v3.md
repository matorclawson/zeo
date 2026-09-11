**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD

# Nullable Docker collections and prepared-container observation

This revision replaces the transport script from REVIEW-v2.md with
`clean-root-daemon-guest-v3.sh`, SHA-256
`1a0ead5d0ded3dcb8b46d0fd9fff891db271e3b8c8358bff2abd6f5f4d659ad9`.
Earlier scripts, reviews, Go sources and source archive are retained unchanged.
No host candidate or guest execution occurred while authoring this revision.
Shell syntax and static diff checks passed. Actual guest validation is pending.

The admitted v2 prepare created the image and container, then failed evaluating
`len .HostConfig.CapAdd` because Docker returned null. The complete prepare log
at the private CI root's `clean-root-execution-v1/prepare.log` has SHA-256
`64dec3ac6ab3b0019c6d7f84927dfd0960dc79a24cf5a5ed0a256a6b0bf8579d`.
The independently received `prepared-container-inspect.json` has SHA-256
`e4b65239aa4b93186ad7ee9aa6b84fd81e746382e5d067247b4df20af4545682`.
Both files were read in full. Inspection identifies:

- Container `f77fc1711f3f124b66cb1c0dd0ea827ead29a5b1338762c4a66805f3ba9cf8db`.
- Image `sha256:6ed078a86db9f6640363a299c1aa5d755a93b43441b73bd88d5830ea9a911d39`.
- State created, Running false, PID zero and StartedAt zero. No daemon run occurred.
- Null CapAdd, Binds, VolumesFrom, DeviceRequests and Links; empty-array Devices
  and Mounts; empty-object PortBindings. Required tmpfs, security options,
  source/artifact arguments and execution constraints match the prepared packet.

The diagnosis predicts that explicit null-to-zero handling on optional empty
collections permits this observation without changing the expected tuple. A
nonempty collection must still produce a nonzero length and fail. An inspect
failure still aborts; required CapDrop, SecurityOpt and Tmpfs remain strict.
The explicit JSON-null branch is applied only to CapAdd, Binds, VolumesFrom,
Devices, DeviceRequests, PortBindings, Links and the optional Mounts report.
Mounts still permits only empty reporting or the exact two anonymous tmpfs
destinations, with exact HostConfig options required in either representation.
This is a representation repair, not a new mount or capability allowance.

New action `observe` takes the same six arguments as the other actions. It reads
the existing binding/image/container files, checks pinned Docker identity and the
complete container tuple, emits full inspect data, and requires created/false/PID0/
zero StartedAt before emitting OBSERVED_CREATED. It creates, starts, stops and
changes nothing. Use it against the exact retained target; do not replay prepare,
delete evidence or create a replacement container. Once admitted observation
passes, the existing `run` action revalidates the complete tuple and starts the
still-created exact target once. Deadlines, scoped timeout cleanup and failure
semantics from v2 remain unchanged.

The next decisive evidence is successful execution of v3 observe through the
admitted transport and then the retained actual run/readback outputs. Static
review does not establish Docker template execution or G05 daemon behavior.
The private source/archive and product fb92 bindings, exclusions for Linux
service-manager qualification and G20 independent receipt, and the absence of
final release acceptance remain as recorded in REVIEW-v1.md and REVIEW-v2.md.
