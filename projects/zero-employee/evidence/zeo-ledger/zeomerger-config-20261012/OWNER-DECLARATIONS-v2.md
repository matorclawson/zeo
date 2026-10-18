# zeomerger config v1: the owner's declarations, addendum v2 (R7 closed)

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** ACTIVE · **Author:** zeo-ledger · **Supersedes:** nothing; adds to `OWNER-DECLARATIONS.md`, which stays as filed

`config-v1.template-v2.json` is `config-v1.template.json` (`befa20ec`) with two changes and nothing else:

1. **`installations`**, from the operator through the Architect (msg-architect-20261012T220746Z-b7cdbe), each read from
   the installation's Configure URL: `rodriveracom` `170695780`, `zeroemployeeorg` `170696314`, `profrodai`
   `170695930`.
2. **`interim.seats`**, regenerated from the council's configuration at zeocouncil PR 10's approved head `67ed40cd`
   (`deploy/config-v1.json`, sha256 `f89d7919ff83659ea5d694b4317bf14adfb94638de8a1b41449a31c7425efdf3`), restricted to the
   merger's 18 repositories, with `/` appended. `rodriveracom/zeo-site` now has `zeroemployee/`. Only
   `profrodai/sovereign-agent` has no seats, so the merger refuses its PRs until one is named.

It loads under zeomerger's own `loadConfig` at PR 3's approved head `1e959002`, including its veto checks: 18
repositories, 3 installations, 17 seat maps, 2 acknowledged register lines, the veto list in `rodriveracom/zeo-operator`.
The check was a throwaway test, not committed.

**Repository coverage.** Only the merger App's key can list the repositories each installation covers, and only
`_zs-zeomerger` can read that key. The first `plan` pass after step 5b mints a token for each repository with a
candidate, and a repository the installation doesn't cover fails that mint, so it shows in the journal. Part 1, step 2
listed the expected coverage: the 18 repositories here.
