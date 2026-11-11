# Make one more GitHub App: step by step (v6)

**This adds one App, `zeo-services-read`, to v5.** You've already made the other eight, and they're correct.

**Time:** about 5 minutes. **No key and no installation in this step.**

---

## Make `zeo-services-read`

1. Sign in as **rodriveracom**.
2. Open **https://github.com/settings/apps/new**.
3. Fill in:

| Field | Enter |
|---|---|
| GitHub App name | `zeo-services-read` (if it's taken, `zeo-services-read-zeo`, and write down that you did) |
| Description | `Read-only App for ZEO services (first: the Newsroom intake). Reads pull requests, commits and checks on named masthead repositories. Never writes.` |
| Homepage URL | `https://github.com/rodriveracom` |
| Callback URL | empty |
| Request user authorization (OAuth) during installation | **not ticked** |
| Enable Device Flow | **not ticked** |
| Setup URL | empty |
| Redirect on update | **not ticked** |
| Webhook: Active | **untick it** |
| Where can this GitHub App be installed? | **Any account** |

4. **Repository permissions.** Set only these five, all **Read-only**. Everything else stays at **No access**, including every Organization and Account permission.

| Permission | Set to |
|---|---|
| Contents | **Read-only** |
| Metadata | Read-only |
| Pull requests | **Read-only** |
| Checks | Read-only |
| Commit statuses | Read-only |

**Nothing on this App is ever write.** If even one permission were write, the App would be refused at every use.

5. Click **Create GitHub App**.
6. Write down its **App ID**, **Client ID** and **slug**.
7. **Don't click "Generate a private key".**

## Send this back to POMAR-CC

```
zeo-services-read: name used = ______  App ID = ______  Client ID = ______
```

Not a secret.

---

## The App from v5 that had an open point

The Architect confirmed `mator-merger`'s **Administration: Read-only**, so it can read the branch rules before it merges, and never write. You set it that way, so **nothing to change**. No other App has any Administration access.
