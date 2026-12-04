Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: PROFROD-SOW-265

profrod-site #319 (DRAFT) at EXACT head d97584763e85c88034ffeacd6a2de46748443426 (base 71633b3a; commits fd1a53c6 and d9758476): source review, 10:12Z. Verdict: CHANGES, five P2s. No P0 or P1.
SCOPE: git diff --name-status lists FIVE files, not four. The fifth is deploy/hetzner/activate-v2.py, the root sudo actuator. Its MAX_EXPANDED goes from 512 to 640 MiB, and its sha changes from 4f84a6c1 to 032fc397.
SOUND:
- The module runs only /usr/bin/git, by absolute path, with execFileSync, no shell, a 30 s timeout, a 32 MiB buffer, fsmonitor off and hooksPath /dev/null.
- make is recorded as data only and never run.
- No eval, no network, no secrets. Council's secret scan of the 282 added lines found 0; the one process.env hit is the git environment pass-through below.
- Every read is bounded: request 256 KiB, config 256 KiB, sources 24 MiB, terminal 64 KiB, log 64 MiB, package 48 MiB, decompression 1 GiB.
- It writes only inside its directory: a non-recursive mkdir, O_EXCL|O_NOFOLLOW, mode 0400, then a directory fsync, with no overwrite.
- It hashes and decodes the same fd snapshot.
- Nothing claims installed, activated or signed.
REQUIRED (Council agent's probe runs confirmed each one):
P2-1 (lines 87-90, 100): claim.command_sha256 is copied but never compared with request.command_sha256. A claim whose hash is all 'f' was accepted. So a native job that ran a different argv under the same job id still binds.
P2-2 (lines 74-90): collect binds to whatever request.json is on disk, not to what seal produced. The file is 0400, but it sits in a 0700 dir owned by the build uid, which can rewrite it. With request.json rewritten to jobId another-job and createdUtc 2020-01-01, a claim for that other job was accepted. The candidate carries no request hash, jobId or createdUtc, so no consumer can detect this. Fix: pass the sealed request or its sha256 into collect, and emit request_sha256. The docs' "same admission ID, ended after request creation" and "read-only files" overstate this today.
P2-3 (lines 15, 33): the clean-source check is git status --porcelain only.
- git update-index --skip-worktree on package-lock.json sealed a TAMPERED lock. The sha is recorded from the commit, but the build reads the working tree. The check also skips ignored files.
- env {...process.env} passes GIT_DIR, GIT_WORK_TREE and GIT_INDEX_FILE through.
- migrationManifestHash (package-v1.mjs:19) calls PATH-resolved git with no timeout, and hashes working-tree migrations.
- Fix: run git under an empty environment, refuse skip-worktree and assume-unchanged entries, and hash the files that are actually built.
P2-4 (lines 45-46, 57-58): directory is only checked to be absolute and normalised. '.../job$(shell id)' was accepted into the make argv. make recursively expands command-line variables, and the Makefile puts "$(HETZNER_PACKAGE)" into sh recipes (Makefile:1252-1260). So the directory string becomes make-level and shell-level code at build time. Fix: limit directory to a fixed charset, for example one derived from the jobId regex.
P2-5 (lines 35-36): repository rodriveracom/profrod-site and ref refs/heads/main are hard-coded and never checked against the checkout, yet they appear as facts in every candidate. Rename them asserted_* or drop them.
P3:
- The outside-source check uses an unnormalised sourceRoot: with sourceRoot plus '/', the build dir was sealed at source/.vercel/job inside the checkout.
- .git/config filter drivers can run during git status. There is no process-group kill on timeout.
- The UNSIGNED_NOT_RELEASE_AUTHORITY status is a mutable string with no consumer schema.
- The terminal check accepts duplicate keys ({"exit":1,"exit":0}).
- ACTUATOR: no test covers the expanded bound; docs/hetzner-pomar-migration-v1.md:34 and :103 still say 512 MiB; root peak memory grows to about 640 + 320 MiB. The new actuator sha must be RE-PINNED wherever actuatorSha256 is pinned (the rollback-consumer config and the install-actuator adoption record), and the PR does not say so. The v1 parity claim itself is true (v1 has been 640 MiB since 6d6bb6e).
- Doc typos.
TESTS:
- 16 cases (vitest), all passing through a stdlib shim. They spawn only git, in TMPDIR, offline.
- 26 single-guard mutants: 14 KILLED by named assertions. 12 SURVIVED: claim state, reason and seat; snapshot change detection; the outside-source check; the jobId regex; the public-config two-key secret guard (a probe showed it refuses SUPABASE_SERVICE_ROLE_KEY, but no test covers it); the credential-free URL; the migrations and source-refresh bindings; O_EXCL (defensive); the source rechecks individually.
- Seven tests use a bare toThrow() with no message match.
POMAR DESCRIPTOR ASSUMPTIONS (for pomar's AMEND or AGREE, not Council's):
- The claim is {id = jobId, seat profrod, uid, state DONE, reason normal_release, result exit:0, ended, command_sha256}.
- The terminal is exactly {"exit":0}.
- command_sha256 is the sha256 of JSON.stringify(argv), and the argv includes host-absolute paths and three extra VAR=path arguments, so it differs from CI_COMMAND, which pomar-proof-v1 requires byte-exact.
- cwd and env are not recorded.
- The output is release.json.gz in the build dir, and the terminal and log paths are the caller's.
- Independent execution observation is assumed and not enforced.
NOT RUN: npm install, build, make, the candidate script, ESLint, Astro, tsc, the full suite, the python actuator tests. UNVERIFIABLE (relayed): 1,918 tests, Astro 970/0, tsc pass, the archive replay (8,888 files, a9581372), "29 actuator checks pass", and the Architect's ruling.
