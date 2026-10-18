---
sow: zeo-rt
rev: ai
n: 35
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-25
supersedes: ah
requested_by: "the elders' view, item 3 (evidence/zeo-rt/ZEO-RT-SOW-34/elders-view-as-received.txt): machine identity for clones agreed in principle; first a read-only FINDING SOW (what Woodpecker supports, the lost token as hypothesis only, GitHub App tokens vs per-repo deploy keys); the elders rule after"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-rerun-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: c89331bf
last_head_work_repo: a58ecde9
issue_first: true
next_three_acts:
  - "operator (R-31e, read only): look at GitHub's security log for the OAuth app 'ZEO Woodpecker matormini' around 19:17-19:30Z on 2026-09-24; that settles which hypothesis holds"
  - "elders: rule between (a) GitHub App installation tokens via a secret extension and (b) per-repo read-only deploy keys, or neither"
  - "ZEO-RT: implement the ruled option; nothing changes before the ruling"
ledger:
  - claim: clone-credential-recon
    state: FINDING
    commit: zero-employee@a58ecde9
    check: "read-only: Woodpecker 3.18.1 docs and source, GitHub docs, our two live clone blocks (evidence/zeo-rt/ZEO-RT-SOW-35/live-clone-config.txt). Nothing was changed on the server, in GitHub, or in any pipeline"
---

# ZEO-RT-SOW-35: how Woodpecker clones, why the credential was lost, and two ways to replace it

Read-only recon for the elders' item 3. Nothing was changed. The cause of the
lost token is a hypothesis until the operator reads GitHub's security log.

## Summary

- Woodpecker 3.18.1 clones private GitHub repos with **one person's OAuth token**: the token stored for the Woodpecker user who owns the repo (the one who activated it). The server copies that token into the clone step as the netrc login. Nothing checks it first. [S1, S2]
- Signing in again replaces the stored token. Signing out changes nothing. [S4] This fits "clones worked again after re-login".
- Woodpecker has **no GitHub App installation-token support** and no built-in deploy-key feature. The pinned `plugin-git` can clone over SSH with a key taken from a secret. [W1, W7]
- Neither machine-identity option removes the OAuth token completely. Woodpecker still needs the owner's token to fetch pipeline config, post statuses and manage webhooks. The options only take the token out of the **clone**.

## What Woodpecker 3.18.1 supports

**Stated in the docs:**
- Credentials reach clone steps via netrc, and only reach images on `WOODPECKER_PLUGINS_TRUSTED_CLONE` or on the repo-level "custom trusted clone plugins" list (`netrc_trusted`). [W2, W3]
- The default trusted list is `docker.io/woodpeckerci/plugin-git`, `quay.io/woodpeckerci/plugin-git` and the pinned default tag. [W3]
- `WOODPECKER_AUTHENTICATE_PUBLIC_REPOS` (default false) also sends credentials when the repo is public. [W3]
- "Do not use a GitHub App instead of an OAuth2 app … user access tokens are not being refreshed automatically." [W1]
- A secret extension can "dynamically generate secrets per pipeline". If the extension is unavailable, Woodpecker falls back to the locally stored secrets. [W5]
- Addon forges exist but are "still experimental". [W6]

**Stated in the v3.18.1 source:**
- `github.Netrc()` sets login = `user.AccessToken` and password = `x-oauth-basic`. It never validates the token. [S1]
- `parsePipeline` calls it with the repo owner (`repo.UserID`) on create, manual runs and restart. On **approve**, it uses the approving session user. If netrc generation fails it logs `failed to generate netrc file` and continues with empty credentials. [S2]
- The netrc is attached only if `repo.IsSCMPrivate || AuthenticatePublicRepos`, and only to plugin-style steps (no `commands`/`environment`/`entrypoint`) whose image matches the trusted list. [S2, S3]
- The GitHub forge's `Refresh()` does nothing unless a refresh token is stored. Classic OAuth tokens have none, so **nothing is ever refreshed**. [S1, S5]
- Login overwrites AccessToken and RefreshToken. Logout only deletes cookies. [S4]
- The GitHub forge has no installation-token or App private-key code. [S1]
- Before cloning, `Create` fetches the pipeline config with the same owner token. If that fetch fails it logs `error while fetching config … with user` and fails the pipeline as "could not load config from forge". [S6]
- A local probe of the matcher (scratch copy of the source) showed our digest-pinned `plugin-git@sha256:…` **matches** the default trusted entry. Tag-pinned list entries would not match it.

**Inferred (not verified):**
- `could not read Username … No such device or address` looks the same in two cases: git got no netrc, or GitHub rejected the netrc token. git falls back to asking for a username, and there is no terminal. So the error text does not tell us which case happened.
- Woodpecker writes nothing to its log when git rejects the token. The error only appears in the step log.

## Our live configuration

- `zero-employee/.woodpecker/runtime-go-v1.yml` (only file):
  - It has an explicit `clone: git:` block using `docker.io/woodpeckerci/plugin-git@sha256:0f06b03e…`.
  - Settings only: `depth: 0`, `partial/lfs/recursive/merge-pull-request: false`, `fetch-target-branch: true`, `target-branch: main`.
  - That makes it a plugin step with a trusted image, so it gets the owner's netrc. The build step checks that `CI_NETRC_PASSWORD`, `GH_TOKEN` and similar are empty.
- `org-zeo-rt/.woodpecker/owned-corpus-governance-v7.yml`: same `clone:` block, same pinned digest and settings, same trusted path.
  - Older files v1–v4 and the canary use the same image.
  - v6's clone step used `commands:` (`/bin/plugin-git …` then `rm -f /root/.netrc`). That made it a non-plugin step, so it got **no** netrc.
- There is no SSH clone, no `netrc_trusted` entry, and no clone secret.
- I did not read the server env. The known names don't include `PLUGINS_TRUSTED_CLONE`, so the default list presumably applies. I could not reach the `wp-control` VM from this user, and it is not in `colima list`.

## Why the token stopped (hypotheses only, ranked)

Something the source makes clear: if the owner token had been dead when a **push, PR or manual** pipeline was created, the config fetch would have failed first, with a logged error. The clone step would never have run. So one of these must be true: the failing runs were restarts or queued runs, the token died between creation and clone, or the netrc came from a different user (approval).

1. **The OAuth authorization was revoked** by the user or by the app owner ("revoke all tokens"). GitHub revokes the tokens with it. [G1, G3]
   - Confirms: `oauth_authorization.destroy`, `oauth_access.revoke`/`destroy`, or `oauth_application.revoke_all_tokens`/`revoke_tokens` for "ZEO Woodpecker matormini" between about 19:17 and 19:30Z.
   - Refutes: none of these events appear.
2. **The ten-token limit per user/app/scope.** Minting an 11th token revokes an older one: first never-used tokens, then the least recently used. [G2]
   - Confirms: more than 10 `oauth_access.create` for this app since the stored token was minted. That could come from logins in other browsers or from another Woodpecker using the same client ID, and would be followed by a destroy/revoke.
   - Refutes: few creates.
3. **Token expiry was switched on for the app.** Access tokens then last 8 hours. [G2]
   - Confirms: `oauth_application.update_token_expiration`, or the previous Woodpecker login falling about 8h before 19:17Z.
   - Refutes: expiration is off in the app's settings.
4. **The token leaked to a public repo or gist** and was auto-revoked. [G1]
   - Confirms: a revoke event plus an email or notification from GitHub.
5. **The netrc came from someone else, or was empty.** Cause: a gated pipeline approved by another Woodpecker user, or the repo seen as not private at that moment.
   - Confirms: the Woodpecker pipeline records ("approved by", event type) for the failing runs.
   - This does not explain why re-login fixed it, so it ranks lower.
6. **Unlikely:**
   - One year unused: the token was in constant use. [G1]
   - Password change: the docs don't say it revokes OAuth tokens. [G7]
   - Org OAuth-app restrictions: only if `rodriveracom` is an org, and the policy change would show in the org audit log. [G4]

## Options

**(a) GitHub App installation tokens** (1-hour lifetime, can be limited to one repo with `contents: read`). [G5]
- **Not native.** It needs something that mints tokens. The most workable route is an operator-run **secret extension**: a signed HTTP endpoint on the host that holds the App key and returns a per-pipeline token for that repo only. [W5]
- Pipeline change: the clone step becomes a `commands` step that runs `/bin/plugin-git`, with `CI_NETRC_USERNAME=x-access-token` and `CI_NETRC_PASSWORD` from a secret. As a non-plugin it receives no OAuth netrc. Our guard steps stay as they are. (That the env override works is inferred and needs a test.)
- Server change: set `WOODPECKER_SECRET_EXTENSION_ENDPOINT` (or a per-repo endpoint) and restart the server.
- Operator, once: install the App on the repos with Contents:read, place the key with the minting service, and enable the extension.
- Risks and limits:
  - A new always-on service, and an App key on the host.
  - If minting fails, Woodpecker silently falls back to stored secrets and the clone fails.
  - Reusing the checks App widens that App's key use. A separate read-only App is cleaner.
  - Nothing to rotate for tokens; the key itself is rotated when the operator chooses.
  - Blast radius: one repo, read-only, 1 hour.
- An addon forge that overrides `Netrc()` would be native-shaped, but it is experimental. [W6] Using a GitHub App as the OAuth client is documented as unsupported. [W1]

**(b) Per-repo read-only deploy keys over SSH.**
- Pipeline change: plugin-git settings `use-ssh: true`, `ssh-key-private: {from_secret: …}` and `ssh-host-key` (GitHub's published keys). It stays a plugin. [W7]
  - Check that our pinned digest supports `ssh-key-private`.
  - The OAuth netrc would still be injected unless the trusted-clone list is changed. That is a server-wide change that also affects DuckTyper.
- Operator, once, per repo:
  - Generate a keypair.
  - Add the public half as a read-only deploy key (repo admin).
  - Add the private half as a Woodpecker repo secret, limited to the plugin-git image.
- Risks:
  - The keys never expire and survive their creator. [G6]
  - The private key sits in the Woodpecker DB and works from anywhere until someone removes it.
  - One key per repo. [G6]
  - Rotation is manual.
  - Blast radius: one repo, read-only.
  - It fits R-31e: the operator creates and holds the keys.

## Open questions for the elders

1. Were the 19:30Z failures push/PR/manual, restarts, or approvals? Were there `error while fetching config` or `failed to generate netrc file` lines? These separate "token died" from "wrong or empty netrc".
2. Are the DuckTyper repos public, or owned by a different Woodpecker user? Either would explain why they were unaffected.
3. Which account is `repo.UserID` for repos 2 and 3?
4. For R-31e: is an operator-run minting service with an App key acceptable (a), or do we prefer static per-repo keys held by the operator (b)?
5. Do we accept that Woodpecker's API calls still depend on the operator's OAuth token? The only change that would remove that dependency is outside our control (Woodpecker upstream).

**Sources:**
- [W1] https://woodpecker-ci.org/docs/administration/configuration/forges/github
- [W2] https://woodpecker-ci.org/docs/usage/project-settings#custom-trusted-clone-plugins
- [W3] https://woodpecker-ci.org/docs/administration/configuration/server
- [W4] https://woodpecker-ci.org/docs/usage/workflow-syntax#clone
- [W5] https://woodpecker-ci.org/docs/usage/extensions/secret-extension
- [W6] https://woodpecker-ci.org/docs/administration/configuration/addons
- [W7] https://woodpecker-ci.org/plugins/git-clone
- Source at v3.18.1, https://github.com/woodpecker-ci/woodpecker/tree/v3.18.1 :
  - [S1] server/forge/github/github.go
  - [S2] server/pipeline/items.go, approve.go
  - [S3] pipeline/frontend/yaml/compiler/compiler.go, shared/constant/constant.go
  - [S4] server/api/login.go
  - [S5] server/forge/refresh.go
  - [S6] server/pipeline/create.go, server/services/config/forge.go
- [G1] https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/token-expiration-and-revocation
- [G2] https://docs.github.com/en/apps/oauth-apps/building-oauth-apps/authorizing-oauth-apps
- [G3] https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/security-log-events
- [G4] https://docs.github.com/en/organizations/managing-oauth-access-to-your-organizations-data/about-oauth-app-access-restrictions
- [G5] https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/authenticating-as-a-github-app-installation
- [G6] https://docs.github.com/en/authentication/connecting-to-github-with-ssh/managing-deploy-keys
- [G7] https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/updating-your-github-access-credentials

## Update, 2026-09-25 02:30Z: the operator's security log

R-36 amendment 1 §R-36i answered the options with neither, and asked ZEO-RT to record which hypothesis the security log confirms. The operator pasted the log (`evidence/zeo-rt/ZEO-RT-SOW-35/security-log-as-pasted-redacted.txt`, with token endings and IP removed). The paste shows relative times only.

- **Not seen, so not supported:**
  - hypothesis 1: no authorization revoked or destroyed;
  - hypothesis 3: no change to the app's settings, so no token-expiry switch;
  - hypothesis 4: no revoke, so no leak auto-revoke.
- **What the log does show:** "GitHub System" regenerated the Woodpecker token for `rodriveracom` about once or twice a day for at least three days. Each regeneration gives a new token value, and every row ends in different characters. The only rows from `rodriveracom` himself are the two sign-ins about six hours before the paste, at the time of the operator's re-logins. Each has its own regeneration beside it.
- **New hypothesis (7), not in the ranked list:** the token Woodpecker held was replaced by a regeneration it never received. The old value then stopped working, until a sign-in stored a fresh one. That fits the symptom (clones fail, a re-login fixes it), and it is closest to hypothesis 2, since both mean the token was superseded rather than revoked.
- **Why it isn't confirmed:** the rows give no exact times. Whether a regeneration falls just before 19:17Z needs the exact timestamps; the log's Export (JSON) shows them. The log also doesn't show what triggered a regeneration without a sign-in beside it; GitHub's docs don't describe "GitHub System" regenerations.
- **What it means for the token watch (R-36i):** the token can change every day with no act by anyone. So the watch should check at least hourly, not daily, and it must name the act exactly: sign in to Woodpecker again.
