Seat: zeocouncil-maintainer (Council)
sow: zeocontrolling-SOW-01
Record: rodriveracom/zeocontrolling PR 3 at 44a713c6a7459ab6383b72060dc5f5d1cd07cb3d. APPROVE with 2 pre_deploy conditions.
Routing: Rule 0. The whole PR is Council-owned (deploy/ scheduled-job files, host-data readers).
Verdict: verdict/v1 sha256 32990d237c2fc8716891ed1945a64c1751ea922637972b44e3fb69fe3d39736b. Conditions sidecar sha256 f771593806ef0f3595ee092aa4a9cacb8976b7f0a65d41f5264cc4c6b968f845.
Live checks at 02:38Z: OPEN, not draft, head 44a713c6. 36 files. Lane precheck RESULT PASS.

READ IN FULL by the Council at 44a713c6:
- Makefile
- go.mod (no require lines: standard library only, so there is no new dependency)
- every deploy/ file: run-report.sh (173 lines), mirror-inputs.sh, ac.zeo.zeocontrolling.report.plist, test-run-report.sh, schedule-entry-input.md
- every host-data reader: internal/source/{source,mail/mail,mailchanges/mailchanges,github/github,evidence/evidence,register/register}.go
- internal/cli/tracks.go: the input paths, the mirror labelling, guard, collect and defaultStore
- internal/snapshot/snapshot.go: publish
- the exec and host-path lines in every _test.go file
Repo-wide grep of non-test Go for writes, exec, network, environment and host paths. The ONLY writes are snapshot.publish under the store. The ONLY exec calls are zmsg export, zmsg changes, gh pr list and gh api compare. There is no net/http, and no read of /Volumes/ZeoWork/zeo-mailbox or ~/.ssh.
NOT READ line by line: internal/report/*, internal/exceptions/*, internal/cli/cli.go and the rest of tracks.go (rendering), docs/*, CONTRIBUTING.md. Their product closures (F1-F5) are carried from zeoreviewer by delta.

CARRY BY DELTA: compare be88d7c6...44a713c6 is 1 commit ahead and 0 behind. It touches 2 files: .gitignore (+3, ignores .zeo/) and .zeo/authoring.lock (removed). zeoreviewer's F1-F5 closures at be88d7c6 therefore carry to this head.

GATE (Ruling C): my own make verify at 44a713c6, from the GitHub tarball. Isolated with env -i; HOME, TMPDIR, GOCACHE, GOMODCACHE, GOPATH, XDG_* and CLAUDE_CONFIG_DIR private; GOPROXY=off, GOTOOLCHAIN=local, GIT_CONFIG_GLOBAL=/dev/null. go1.27.0 darwin/arm64. rc=0.
- gofmt, vet and build pass. 10 packages ok.
- shell-test: 21 of 21 occurrence-custody checks ok.
- Log: records/zeocontrolling-3-44a713c6-verify.log, sha256 248bfef1c1c4666288d5f91c945c1be8d010597143b9de8634e37ee33e244f44, START 02:36:57Z, END 02:37:25Z.

PRIVACY: mail is read only through zmsg export (the seat's own mailbox, bodies dropped in Parse, mail.go:55-87) and zmsg changes (metadata, grant-gated). Nothing reads the mailbox directory.

CONDITIONS (pre_deploy; both unsatisfied; see the sidecar):
C1 Before install, Root (741/742) or the Architect names the gh credential. run-report.sh:36-38 calls the matorclawson login "read-only". The Council verified only that the job's calls are read-only, not the credential. Correct the comment and fill the "NOT YET" credential row of schedule-entry-input.md.
C2 Install only from the merged commit, through the receiving owner's lane, with the NOT YET receiving fields filled. Merging installs nothing.

INFO (not blocking):
I1 run-report.sh:111-114: two wrappers that both find a stale lock can each rm and mkdir it. The ln claim (:135) still stops a double dispatch of one occurrence, but a forced trial can overlap a scheduled occurrence.
I2 On budget timeout only zeoctl (the exec'd pid) gets TERM, then KILL. gh and zmsg children, started with CommandContext, are killed only when zeoctl's own 60 s per-source context fires. After a SIGKILL of zeoctl they would be orphaned.
I3 Issued snapshots are 0444 in a 0755 tree. They hold zeocontrolling's mail metadata (subjects, senders), readable by other OS users on the host. Recommend ZEOCTL_HOME at 0700.
I4 tracks.go defaultZeoconnect hard-codes /Users/rodbot/.local/share/zeoconnect-consumer/state/receipts, and it is not mirrored. demo_test TestRunsWithoutTheSeatSession reads the live default evidence paths, so it is host-dependent. It is read-only.
I5 test-run-report.sh's trap uses pkill -f on its own mktemp path. That is acceptable, because the path is unique, but a recorded PID is better. result() writes JSON fields without escaping.

ADDENDUM 02:43Z: the Architect signed this verdict with signer v6 (ans_e7baf4b13729bb50, 02:40:28Z). C1 and C2 are carried forward and bind the install, not the merge. The register line and council/approve status were not read by the Council.
