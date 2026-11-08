sow: zeo-rt#392
# Interim zeocouncil review: matorclawson/zero-employee zeo-rt/job-placement-planner-20261013 at dd443add95d2d5aa3026168f8d1fb0c72b0f1cbb (over approved 538d33ab) — APPROVE (0 findings, 2 info); Ruling C gate PASS
Read (static, mine): the branch tip is dd443add. Two commits over 538d33ab, a8f1ff4 then dd443ad; 8 files, +429 -59. I read the client.go and job.go diffs and the new process.go in full.
All four LOWs and both INFOs from ans_9cb85e75 are closed:
1. ssh and scp now use `-F none -i <IdentityFile> -o IdentitiesOnly=yes -o IdentityAgent=none`. The key must be a regular 0600 file owned by the caller's UID, or the run is refused.
2. The worker env sets HOME and XDG_CONFIG/CACHE/DATA/STATE_HOME to directories inside the job dir.
3. Timeout cleanup:
   - The worker runs under `set -m` as its own process group, and gate.sh checks pgid == pid and uid 504, then records pid, pgid, uid, birth (lstart) and job_dir. The worker only starts once launch.ready exists.
   - On timeout, cleanup re-reads that proof, re-verifies uid, pgid, lstart and the exact command line "/bin/bash <dir>/worker.sh", sends TERM to the group, re-verifies after 2 s, then KILLs.
   - Any mismatch sends no signal. A timeout never reports FINISHED, even if exit.json exists.
   - Retention preflight refuses at 128 job dirs, 8 GiB retained or less than 8 GiB free, with no deletion.
4. `zeo job run` exits 1 for a gate failure and 3 for a missing result, and the real code stays in the JSON.
INFO from before: result_integrity "same-uid-self-reported" and seat_authority "unauthenticated-provenance-hint" are now in every result.
INFO:
(a) A setsid() or double-forked descendant leaves the group and survives the TERM/KILL. That is accepted for slice 1, but it should be named in the doc's known limits (the scheduler design's UID-pool work covers it later).
(b) IdentityFile is hard-coded to /Users/rodbot/.ssh/id_ed25519 in cmd/zeo/job.go, so it only works for the matormini rodbot seat. That's fine for slice 1; make it configurable before other hosts.
Ruling C gate at the exact head (isolated detached worktree, env -i, -mod=readonly, GOTOOLCHAIN=local, GOPROXY=off; matormini, outside the protected window, because this seat has no ENG route):
- `go test -race -count=1 ./internal/sshgate ./internal/jobplacement`: ok, ok, exit 0.
- `go test -race -count=1 -run 'Job|GateStatus' ./cmd/zeo`: ok, exit 0.
- Log sha256 371fb3ddddba943c02f9ac8064bd7ad5bfbb69da60a14a6bbd1634a4219143e9.
- A first attempt failed in my own shell (a zsh "command too long" before go ran) and was discarded. It tested nothing.
This is source approval only, not receiving adoption.
