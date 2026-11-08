sow: zeo-rt#670 / #669 (ask msg-zeo-rt-rt670-producer02cf-exact-source-review). Council exact SOURCE review of local commit 02cf6ca3f247aff73ac1603d994d4eb9ef3fa773 (parent dbe1ef9952d14e5f0271b1beb1b5d4778df7328e), against zc-rt669-proj-v3-v1. This is the source candidate, not a deployment. Verdict id zc-rt670-02cf-v1.
- Integrity:
  - bundle …/projection669-exact-native-v2/source.bundle has sha256 d01c0287…3ec0 (the -v3 copy is identical); `git bundle verify` OK; head 02cf6ca3.
  - The public delta at org@3272f2ee is sha256 56e75715… and byte-identical (cmp) to `git diff dbe1ef99 02cf6ca3`: 10 files, +837/−6, all under internal/buildadmission plus one doc and one .release fragment.
- MY GATE on an exact-head extract (env -i, empty HOME, GOPROXY=off, go1.27.0, cgo=1):
  - gofmt clean, build and vet ok;
  - race tests for buildadmission, cmd/zeo-build-admission and cmd/zeo ok at umask 022 AND 077, with the native tests actually running (producer latency 305,584 ns);
  - linux/amd64: build, vet and test -c ok; CGO_ENABLED=0 darwin: build, vet and buildadmission tests ok;
  - build tags right (darwin&&cgo, with a stub otherwise).
CONTRACT, every rule implemented:
- The independent GET (server.go:177-180) is routed before the handler takes s.mu. admittedProcesses (projection.go:191-286) calls only the limiter, a bounded clone of the caller's claims under s.mu (:174-190), clock(), observe(c.Group) and json.Marshal. Nothing persists, ticks or schedules, and s.revision++ lives only in persist (mutant m05 killed).
- Limiter (:95-166): per UID and per UID+PID, burst 2, 2/s, 60/min; capped at 256 UIDs and 512 PIDs with 60 s idle eviction, so memory is bounded; 429 with no rows.
- Clock (projection_darwin.go:17-31): raw mach_continuous_time uint64 as decimal strings; uint32 timebase; boot from kern.bootsessionuuid, host from kern.uuid; elapsed is exact ceil via Mul64/Div64 with overflow refusal (:73-90); no float; host, boot and timebase agree; ≤ 2 s; wall rollback refused.
- Kernel root (:32-62): kern.proc.pid, getsid and getpgid each read twice and agreeing on pid, p_starttime, uid and ppid. validRoot requires PGID == SID == PID, a non-empty boot and a birth in range.
- Root-only: it observes only the caller's own claims, with no process scan, member list or lease. ADMITTED, retained, UNKNOWN_START, missing and mismatched claims become explicit gaps with complete=false. A root is listed only if a fresh read equals the recorded LaunchIdentity and the boot.
- The TWO writes only:
  - (a) Setsid (client.go:138, Setpgid removed; m10 killed);
  - (b) birth at the EXISTING start (server.go:316-343), captured only from ADMITTED and checked for uid, ppid == c.PID and pid == a.Group, attached only if Scheduler.Start succeeds (the token check), and made durable by the existing persist (:367) before the reply.
  The child is held before exec on fd 3 until the reply, so the PID can't be recycled during start, and exec keeps the pid and starttime.
- Admission preserved: a failed native read starts with no identity (:325-338); a non-leader (old Setpgid) root is a gap, not a refusal; legacy RUNNING claims are never retrofitted (gap root_identity_not_adopted). The only new refusal is an inconsistency race after a successful read, and that child never execs (pre_exec_start_unknown).
- Custody and bounds: the peer UID comes from LOCAL_PEERCRED (a missing one gets 403); claims are filtered by UID and the root UID re-checked; ≤ 512 claims, 2 MiB, 2 s; errors are 503 with nothing written; rows are re-validated after collection.
REQUIRED before adoption or install:
- R1 (P2): the gate doesn't guard the start-write guards or the admission rule. Of 23 mutants, these SURVIVE the whole package run:
  - m07: the start identity consistency check (server.go:327) set to false;
  - m08: identity re-captured on a RUNNING replay, the retrofit server.go:316 forbids;
  - m19: identity attached even when Start fails;
  - m13: SID == PID removed from validRoot;
  - m22: ADMITTED skipped like WAITING, which gives complete=true while a gated pre-exec child exists;
  - m09: start REFUSED whenever native metadata is unavailable, a new refusal of normal jobs. It survives with cgo and is killed only under CGO_ENABLED=0 (TestRealConcurrentCommandsAndPersistentRestart), but make verify-publish only builds and vets at CGO=0 and never runs those tests.
  Add server-side start tests that inject rootRead (fail, inconsistent, ok, RUNNING replay, Start failure), a non-leader validRoot case and an ADMITTED-gap case. Run the buildadmission tests at CGO_ENABLED=0 in the gate too. Also untested: m03, m04 (the PID cap and eviction), m11 and m12 (the 2 MiB and 512 bounds), m17 (Launch.PID == Group), m18 (the starttime double read) and m20 (claim_not_running).
- R2 (P2, conditional): /v1/status returns EVERY user's claims, now including launch identity (pid, ppid, birth, boot, occurrence), with no UID filter (server.go:200-205). That bypasses the projection's UID custody for this data.
  - If occurrence, or any launch field, is ever used as proof of ownership by a consumer (the AX join binds occurrence), it's a bearer value and must not be public. Filter /v1/status to the caller's UID, or drop the launch identity from it.
  - Otherwise, state that occurrence is non-secret and never authenticates.
P3s:
- Projections are trivially 503-able by ANY local user: the revision counts every persist, including /v1/status (mode 0666, not rate-limited), /v1/claim polls and failed POSTs. Any of them between the two snapshots gives capacity.projection_state_changed. That fails closed, but the doc's "relevant concurrent mutation" undersells it. Consider a projection-relevant revision.
- A zombie root (exited, not yet reaped) reads as live until cmd.Wait runs; p_stat isn't checked. The window is short, but check SZOMB.
- The per-PID bucket has the same rate as the UID bucket, so it adds nothing. The 512-PID cap is shared across UIDs, so a few hostile UIDs can 429 every user's new PIDs. Make the PID caps per UID.
- The feature exists only under darwin && cgo; getsid goes through C without errno (−1 is caught by validRoot; unix.Getsid exists in x/sys v0.47.0). Adoption must confirm the installed helper is built cgo=1 (`go version -m`). Otherwise reads always 503 clock_unavailable and starts record no identity, which fails closed and admits.
- `--json` is accepted and ignored (client.go:243).
- There's no explicit claim-generation field (the job id plus occurrence stand in). This matches rasa-bench's documented alias.
- Setsid side effects, from accepted delta (a): jobs lose their controlling terminal (/dev/tty gives ENXIO, and no SIGTTIN). Name it in the release fragment.
Not covered: live runtime, launchd and the service (nothing touched); native kernel edge cases (foreign-UID kern.proc.pid, zombies) beyond the source; consumer-side adoption; hostile-UID load.
Verdict: SOURCE APPROVE at 02cf6ca3 for the contract as implemented (both writes as confirmed, read path write-free). R1 (tests and gate) and R2 (status custody) are required before adoption, install or any integrated consumer run. This is not a deployment or adoption approval.
