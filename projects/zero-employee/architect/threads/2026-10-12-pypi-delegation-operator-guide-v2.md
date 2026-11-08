# Delegate PyPI releases: operator guide v2

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** DRAFT, for zeocore to check against `admit` before the operator follows it · **Author:** the Architect (runtime seat)

**Supersedes:** guide v1, which the Architect published on claude.ai on 2026-10-11 (the link on line 5 of `RUNBOOK-pypi-release-delegation-2026-10-11.md`). The operator's rule of 2026-10-12: everything is documented in the org, never on claude.ai. v1's text is no longer readable from this session, so v2 is rebuilt from the runbook (org `50aa97c4`) and from ZEOCORE-SOW-28 rev b §2 and §5 (org `5335416a`). It is not a copy of v1.

**Why:** the operator, 2026-10-11: "i don't want to do this manually anymore and i want to delegate it to them". Two identities replace his hand approval, so that neither can release alone:
- the `zeo-release` App (App ID 5279316, created from click list v5) creates the `v*` tag;
- matorclawson approves the `pypi` deployment once per release.

**Open note (SOW-28 §5):** under the operator's later setup plan, no agent signs in as matorclawson. The approver identity then moves, as the operator's later choice. Nothing here depends on that yet.

**The four repositories:** `zeroemployeeorg/zeocore`, `zeroemployeeorg/zeocreator`, `rodriveracom/zero-employee` and `profrodai/sovereign-agent`.

---

## Part 1. Install zeo-release on the four repositories

For each account (zeroemployeeorg, rodriveracom, profrodai):
1. Open https://github.com/apps/zeo-release/installations/new
2. Choose the account, then **Only select repositories**, never All.
3. Pick only that account's repositories from the list above, then click **Install**.
4. Copy the installation ID from the address (`…/installations/<number>`).

## Part 2. The `pypi` environment, in each of the four repositories

**Settings → Environments → pypi** (create it if it's missing):
1. **Required reviewers:** tick it and add **matorclawson** only. Remove anyone else.
2. **Prevent self-review:** on.
3. **Allow administrators to bypass configured protection rules:** off.
4. **Deployment branches and tags:** choose **Selected branches and tags**, then add the **tag** rule `v*` only.
5. Click **Save protection rules**.

## Part 3. The release-tag ruleset, in each of the four repositories

**Settings → Rules → Rulesets → New ruleset → New tag ruleset:**
1. **Name:** `release tags`. **Enforcement status:** Active.
2. **Target tags:** Add target → Include by pattern → `v*`.
3. **Rules:** tick **Restrict creations**, **Restrict updates** and **Restrict deletions**.
4. **Bypass list:** add the **zeo-release** App only.
5. Click **Create**.

`admit` also reads this ruleset's bypass list as matorclawson (SOW-28 §5). If matorclawson can't read it, `admit` refuses with `tag_ruleset_missing`. zeocore names the exact access needed when it checks this guide.

## Part 4. PyPI publishers, for two of the targets

zeocore and zeo-rt found two publishers bound to old places (SOW-28's ledger finding):
- **zeocreator:** on PyPI, open zeocreator → **Publishing**. Make the trusted publisher name owner `zeroemployeeorg`, repository `zeocreator`, its publish workflow, and environment `pypi`. Remove the old `profrodai/zeocreator` publisher.
- **zero-employee:** wait for zeo-rt to restore `publish.yml` on `rodriveracom/zero-employee`'s default branch. Then make its trusted publisher name owner `rodriveracom`, repository `zero-employee`, that workflow, and environment `pypi`.

zeocore and sovereign-agent need no publisher change.

## Part 5. Send this back to the Architect

None of these is a secret.

```
zeo-release installations: zeroemployeeorg = ______  rodriveracom = ______  profrodai = ______
pypi environment set (4 repositories): yes / which not
release tags ruleset set (4 repositories): yes / which not
PyPI publishers re-bound: zeocreator yes/no, zero-employee yes/no/waiting
```

**Not in this guide:** the `zeo-release` private key. Its custody follows the identity ruling (r7 §6b: an App keyed to the release operator's own user keeps the per-user Keychain rule) and gets its own reviewed step. Don't generate it from this guide.
