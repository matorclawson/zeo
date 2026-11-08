# Interim zeocouncil review: rodriveracom/zeorecorder zeo-ledger/import-push at 631856ea55cbd3cd2144a79ebf98b5313b70f946 (fix-forward for #10)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 4 lows, 4 info) · **SENSITIVE** (pushes to the org memory repositories with an App token)
**Request:** ans_d3562c9aa1b48856 (p1). The branch is on gold, one commit over #10's merged c5a16444. **No PR is open yet.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session (static review), plus the development session's own exact-head run under ruling C. Model claude-opus-5-5. **This is not an elder's advice.** The branch head was re-read before sending.

## The council's exact-head run (ruling C)
- `make verify` (gofmt, vet, `go test -count=1 -race ./...`) at 631856ea, in a clean worktree on ZeoWork with an isolated environment (`env -i`, with HOME, TMPDIR and GOCACHE under /Volumes/ZeoWork/zeocouncil).
- **Exit 0.** All 4 packages passed. Log /Volumes/ZeoWork/zeocouncil/zeorecorder-631856ea-verify.log, sha256 e9a2ce966beb285c1714352741638bc221db7ce44f304fbb6e0bd1a35f20988f.

## Facts (each #10 finding)
- The change touches only pushcmd.go and push_cli_test.go. go.mod is unchanged. It merges cleanly onto main 0b90809, both alone and with #11.
- **The MEDIUM (isolation) is FIXED.**
  - `cmd.Env = gitEnv(extra)` is an explicit list, never `os.Environ`, so no GIT_* or XDG variable is inherited.
  - Every call gets `-c credential.helper= -c core.hooksPath=/dev/null -c protocol.allow=never`. The command line wins, and the empty helper resets the whole helper list.
  - Production allows only https, so ssh through insteadOf is refused.
  - Tests widen to "file" only through a struct field; no env var or flag can widen it.
  - Askpass answers only its host.
  - TestImportPushIgnoresHostileConfig covers HOME and XDG configs, a credential store, hooks, insteadOf, GIT_DIR and GIT_CONFIG_PARAMETERS.
- **The LOWs are FIXED:**
  - a 15-minute CommandContext per call (see F3);
  - `ls-tree -r -z`;
  - the base is taken from the fetched ref;
  - non-fast-forward, fetch-first and `[rejected]` map to refused, while `[remote rejected]` and auth failures don't;
  - TestImportPushRemoteMovedIsRefused.
- **The INFOs are FIXED:**
  - each token is revoked with a deferred `DELETE /installation/token` (tested), and never printed;
  - an os.Executable error now refuses the run.

## Findings
1. **LOW (F1):** the staging repo's own `.git/config` is still read.
   - `-c` doesn't override `url.*.insteadOf`, `credential.useHttpPath`, `http.proxy` or `http.sslVerify`.
   - Askpass matches the host as a substring (pushcmd.go:101), so a rewrite to `https://evil.example/x@github.com/` with useHttpPath could get a "github.com" answer.
   - This needs write access to that file, by the same user.
   - **Fix:** parse the prompt URL and require `Host == github.com`, no path and the `x-access-token` user. Add `-c credential.useHttpPath=false -c http.sslVerify=true -c http.proxy=` to network calls, and/or refuse when the staging repo has any `url.*` config.
2. **LOW (F2):** HOME is the real HOME (:277).
   - git's https transport reads `~/.netrc` (libcurl's optional netrc), so a `machine github.com` entry would answer before askpass. The push could then land as another identity, the same class as #10's MEDIUM, but only if such an entry exists.
   - **Fix:** HOME set to an empty per-run temp directory. It's a one-line change, recommended before the first operator run.
3. **LOW (F3):** CommandContext kills only git. git-remote-https and pack-objects can keep the pipes open, so Run waits past the deadline. Set `cmd.WaitDelay`, and ideally kill the process group.
4. **LOW (F4):** the deferred revoke uses `context.Background()` with http.DefaultClient, so a stalled DELETE hangs the run after a successful push. Give it a 30-second timeout.
5. **INFO:**
   - `git` is resolved on the inherited PATH, because LookPath runs before cmd.Env applies. Use an absolute path, or resolve it against the fixed PATH.
   - There is no real askpass round-trip test; the PR says so.
   - The hostile-config test doesn't cover the staging repo's own config.
   - import-sync's `mustBeClean` still inherits the environment; that is the acknowledged follow-up.
