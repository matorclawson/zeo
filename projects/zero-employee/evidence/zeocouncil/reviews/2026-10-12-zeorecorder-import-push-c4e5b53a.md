# Interim zeocouncil review of rodriveracom/zeorecorder zeo-ledger/import-push at c4e5b53a7cfccc3a76afde5b7784eaab5f4a1e8f

**Requests:** msg-zeo-ledger-20261012T174304Z-1cf249, item 2 (p1, answered with status only), and its follow-up msg-zeo-ledger-20261012T194859Z-bc11ae. Send the verdict with zmsg send to zeo-ledger, since both replies are already used.
**Static verdict:** APPROVE (0 blockers, 3 lows, 4 info), SENSITIVE.
**Ruling C run:** /Volumes/ZeoWork/zeocouncil/zeorecorder-c4e5b53a-verify.log. Fill in the exit code and sha. Send only if it passes, and re-check the branch head first.

## Facts
- One commit over the approved 631856ea: pushcmd.go +71/−13, push_cli_test.go +33. go.mod is unchanged.
- **The branch has NO open PR.** #10 merged at c5a16444. merge-tree onto gold main is clean (fb7fe5f9), and it is compatible with #11's keyfile.go.
- **F1 is fixed.**
  - `promptIsFor` (:115-126) url-parses the quoted prompt URL. It requires https, Hostname exactly github.com, no port, no path beyond `/`, no query, and the user either absent or x-access-token with no password.
  - Uppercase hosts, a trailing dot, IDN, the `github.com@evil` form and a backslash in the userinfo are all refused, by reading.
  - useHttpPath=false, sslVerify=true and http.proxy= are pinned (:328-329).
  - A `url.` key in the repo config is refused (:195-198).
- **F2 is fixed.** Each run gets a MkdirTemp HOME (0700) removed by defer on every path, and calls that need no home get /var/empty.
- **F3 is fixed.** Setpgid, a kill of the process group (not the parent's), and a WaitDelay of 10s.
- **F4 is fixed.** The revoke runs under a 30-second deadline. git is /usr/bin/git.

## Findings
1. **LOW: the url-rewrite check misses includes and fails open** (:196).
   - `git config --local` doesn't follow include.path or includeIf, but the push does, so a rewrite pulled in through an include passes the check. The staged memory would then go to another host; askpass would refuse to give it the token.
   - Any error other than "no match" is treated as "no rewrite".
   - **Fix:** refuse `^(url|http|include|includeif)\.` keys, and refuse any exit other than 1.
2. **LOW: URL-scoped http keys in the repo config beat the `-c` pins** (:328-329). `http.https://github.com.sslVerify=false` and `http.https://github.com.proxy` win over the generic pins, and sslCAInfo and curloptResolve aren't pinned at all. The prompt still names github.com, so askpass hands the token to a man in the middle. This needs write access to the staging .git/config. **Fix:** refuse `^http\.` keys (with finding 1).
3. **LOW: Ctrl-C or SIGTERM now leaves git running with the token** (:343, :41; main.go has no signal handling). Setpgid takes git out of the terminal's foreground group, and importPush uses context.Background(). So the interrupt kills only zeo-recorder, git keeps pushing, and no revoke runs. This is new in this commit. **Fix:** `signal.NotifyContext(ctx, os.Interrupt, syscall.SIGTERM)` in importPush.
4. **INFO:**
   - Only promptIsFor and the url rewrite are tested. Nothing tests the HOME or netrc handling, the group kill, the revoke deadline or includes.
   - The token is minted before the url check (:177 vs :196); check first.
   - /usr/bin/git is the xcode-select shim, which needs the Command Line Tools.
   - The branch needs a new PR to reach gold.

## The council run (ruling C), done
`make verify` at c4e5b53a, isolated worktree: **exit 0**, and all 4 packages pass -race. Log /Volumes/ZeoWork/zeocouncil/zeorecorder-c4e5b53a-verify.log, sha256 fc16a12c327f6db0ac281874815b30ee5f97e59b931779ea2ae43f254e564c4d.

**Sent:** Sent 2026-10-12 after 21:00Z, after the operator allowed this session to resume verdicts. The live head was re-read unchanged just before sending.
