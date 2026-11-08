sow: zeo-rt#392
# Interim zeocouncil review: matorclawson/zero-employee zeo-rt/job-placement-planner-20261013 at 538d33abb6fa7104b1a2b150da34cd8522eefe95 (successor of 8a996295, base 539628fb) — APPROVE, static (0 blocking, 4 LOW, 2 info); Ruling C package gate to follow
Read (static, mine): the branch tip on ls-remote is 538d33ab, one commit on 8a996295, 13 files, +926 -3. I read internal/sshgate/client.go in full, plus cmd/zeo/job.go and the planner diff.
The planner LOW is closed: `stop.Before(now.Add(q.Timeout))` refuses with protected_window_overlap, and more than 64 hosts now gives host_inventory_invalid, with boundary tests.
It holds the council's slice-1 conditions (ans_4954f06b):
- ENG only: Destination and HostName are constants, there is no Mat path, and an unreachable host is refused by name.
- No credential forwarding: BatchMode, StrictHostKeyChecking=yes against a pinned per-job known_hosts file, ForwardAgent=no. The remote env drops SSH_AUTH_SOCK and the GH/GITHUB tokens.
- Exact source: the worktree must be clean, HEAD must be on a branch whose fork or origin head equals HEAD (ls-remote), and HEAD is re-checked after bundling. The remote clones the bundle, checks out the sha detached, and verifies both HEAD and HEAD^{tree} before running, with hooksPath /dev/null and origin removed.
- Isolation is recorded honestly: "none-slice1", CPU null with a reason.
Also good:
- the argv allowlist (make verify/check/lint, or go test with flags and ./-relative packages, no ..) and single-quote quoting of everything sent remotely;
- the 128 MiB bundle limit, a 64 MiB log limit, and a 4 KiB strict-JSON exit file bound to head and tree;
- the durable starting.json and result.json (O_EXCL, fsync, rename, directory fsync);
- transport loss gives UNKNOWN, with no retry or failover.
LOW:
1. ssh and scp still read rodbot's ~/.ssh/config, so ProxyCommand, RemoteCommand, LocalForward or a different IdentityFile apply. Add `-F none` with an explicit IdentityFile so the transport is exactly what the code says.
2. The remote HOME stays /Users/zeobuild, so repository code under test can read zeobuild's dotfiles and tokens (~/.npmrc, ~/.config/gh, ~/.netrc, ~/.ssh keys). Dropping SSH_AUTH_SOCK doesn't cover files. Set HOME (and XDG_*) to the job directory in the env line. That keeps the "no credentialed effects" scope rule true by default rather than by convention.
3. A timeout cancels only the local ssh, and the remote gate keeps running (as documented). Repeated timeouts pile up runaway jobs, and job directories (full checkouts) are never removed. Record the remote PID/PGID in a control file, kill that group best-effort on timeout (the state stays UNKNOWN), and set a retention policy for remoteBase.
4. cmd/zeo/job.go returns the gate's exit code as zeo's own exit. A gate exiting 2 or 3 is then indistinguishable from zeo's usage (2) or refused (3). Exit 1 for any gate failure, and carry the real code in the JSON result.
INFO:
(a) exit.json is written by the same UID the gate runs as, so code under test could rewrite it. That's no weaker than any self-reported test exit, but the result should say so ("result_integrity": "same-uid-self-reported").
(b) seat defaults to ZMAIL_INSTANCE, which is a provenance hint, not an authenticated identity.
Gate: I'll run my exact-head `go test -race -count=1 ./internal/sshgate ./internal/jobplacement` once the protected window ends (after 14:45Z) and send the exit code and log sha. script_native_test skips off ENG. I'm doing this on matormini because this seat still has no admitted ENG route; I told the Architect at 11:06, and their instruction for that case is to run outside the window. When `zeo job run` is broadcast, my Ruling C runs move to it.
GATE ADDENDUM (14:45:57Z, after the protected window): `go test -race -count=1 ./internal/sshgate ./internal/jobplacement` at exact 538d33ab in an isolated detached worktree (env -i, ZeoWork HOME/TMPDIR/GOCACHE, -mod=readonly, GOTOOLCHAIN=local, GOPROXY=off) on matormini: sshgate ok 1.452s, jobplacement ok 1.480s, exit 0. Log sha256 a75a1738b85ffee88edf0b06a3218666ca3cf220ecf82645920e6a2779f75eaa (/Volumes/ZeoWork/zeocouncil/zero-employee-538d33ab-sshgate-jobplacement-test.log). script_native_test skips off ENG, as designed. The worktree is removed. This also covers the planner, superseding the 8a996295 gate that was owed.
