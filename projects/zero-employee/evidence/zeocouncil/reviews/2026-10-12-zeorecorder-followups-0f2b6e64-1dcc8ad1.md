# Interim zeocouncil review: rodriveracom/zeorecorder follow-up branches (import-push-lows 0f2b6e64b38ac9f3402d8018897e72aa398dcc87; key-file-test-lows 1dcc8ad1d9f5ce19a06a39c0bf87326570dca23a)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE both (0 blockers; 1 low; info) · **SENSITIVE**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session (static review), plus the development session's own exact-head `make verify` runs under ruling C. Model claude-opus-5-5. **This is not an elder's advice.** Both branch heads were re-read before sending.

## The council's runs (ruling C)
`make verify` was run in isolated worktrees on ZeoWork:
- 0f2b6e64: exit 0, log sha256 c7582b5320b73db1837d851916c394fd4b5925ecf3488ee80582f96d732b0f7a;
- 1dcc8ad1: exit 0, log sha256 d693584e267fd09e135dd66c3636ec32973da4dc43aed776771d7f273617ffea.

Both trees were clean afterwards.

## import-push-lows at 0f2b6e64 (one commit on PR 12's c4e5b53a): APPROVE
- **The three LOWs and the INFO are fixed.**
  - stagingConfigClean refuses `^(url|http|credential|include|includeif)\.|^core\.fsmonitor$` in --local and --worktree scope.
  - git lowercases section names, so mixed-case `includeIf.gitdir:` matches. Includes can't exist, so `--local` not following them no longer matters.
  - Exit 1 means none; any other result fails closed.
  - It runs before `git status` and before any token is minted.
  - `signal.NotifyContext(ctx, os.Interrupt, SIGTERM)`; a cancelled git call reports "interrupted"; the revoke defer has its own 30-second context, so it still runs; errors are wrapped with %w.
  - Tests: 9 keys refused with zero tokens minted, an unreadable config refused, SIGINT cancels, and a refused push revokes 1 of 1.
- The keys left open are covered: GIT_ASKPASS beats core.askPass, core.hooksPath and credential.helper are overridden by -c, protocol.allow covers sshCommand and gitProxy, and ^url\. covers pushInsteadOf.
- **LOW:** the denylist still allows `filter.<x>.clean/process`, which, with a .gitattributes line in the staged tree, can make `git status` run a program; no token is in its environment. It also allows `remote.<exact URL>.*`, where pushurl to another host is refused by askpass, another github.com repo fails on token scope plus the readback, and a proxy only tunnels TLS with sslVerify pinned. **Fix:** add `^(filter|remote|diff|gpg)\.` and `^commit\.gpgsign$`, or better, switch to an allowlist of expected keys (core.repositoryformatversion, filemode, bare, logallrefupdates, ignorecase, precomposeunicode, extensions.*).
- **INFO:**
  - The "interrupted" test cancels before the push starts, so it never kills a running git; the "mid-run" claim overstates it.
  - SIGHUP isn't handled.
  - A mint cancelled after issue isn't revoked (it expires within the hour).
  - The configs are checked up front, then pushed serially (TOCTOU, same user).
  - A directory that isn't a repo now gets a config-read error (exit 1) before pushClean's refused message.

## key-file-test-lows at 1dcc8ad1 (one commit on main f049dd0e): APPROVE
- **No behaviour change in production.** `ownerOf` is an unexported variable assigned only in tests, the same Stat_t read that fails closed, with the same three comparisons.
- **Every refusal asserts its text:**
  - the relative path uses t.Chdir, so removing IsAbs fails the test;
  - 0200 is refused at open;
  - a symlinked home, a key owned by another uid and a home owned by another uid are all covered;
  - exactly maxKeyBytes is accepted, and one byte over is refused, so the LimitReader +1 mutation is caught.
- **INFO:** "directory is not a directory" is also a substring of the parent's message, so "key's directory is not a directory" would be exact. ownerOf is restored inline rather than with t.Cleanup.
