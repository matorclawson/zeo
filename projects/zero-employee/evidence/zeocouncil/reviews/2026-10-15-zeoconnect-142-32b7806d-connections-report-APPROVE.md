sow: zeoconnect go-live p0 (ask msg-zeoconnect-20261015T194446Z-bfe3e7). Council exact-head SOURCE review of rodriveracom/zeoconnect#142 at 32b7806de26ba1eee61e976f7be980f29a959d9b (fork matorclawson, base eb397eeb; live head verified at 2026-10-15T19:49:39Z). 4 files, +344: app/connections/report_cli.py (+126), its tests (+214), a changelog entry and one pyproject entry point. Static review of Python (no python on this host); zeoconnect's make verify, 11 tests and 3 killed mutants are noted, not reproduced.
Verdict: SOURCE APPROVE at 32b7806d. 0 P0/P1/P2, 3 P3.
- Read-only by construction: one SELECT of connection_id, account_id, provider, status, external_display, created_at and updated_at. There's no credential, secret reference or document column.
- It runs under the existing tenant(engine, org) transaction, whose set_config values are BOUND parameters (tenancy.py), so the Broker's own row-level scope applies and --organization can't inject.
- --provider is restricted to the Provider enum.
- Refusals happen before any read: --expect-identity without --provider, an empty identity, a missing env file, or a non-Broker configuration.
- Printed identities pass through _clean (non-printable characters become "?"); the guard compares the RAW stored value byte for byte.
- Guard: exactly one non-revoked connection of that provider, ACTIVE, with external_display == expected; otherwise "GUARD FAILED", exit 1. That's the right shape for a Gmail allowlist precondition.
- No migration and no new grant, as stated.
P3:
1. The docstring says exit 1 when "the organisation has nothing", but without --expect-identity an empty result returns 0. Align the text or the code.
2. Wrap the read in a READ ONLY transaction (SET TRANSACTION READ ONLY) so the "read-only" property is enforced by the database, not only by the statement.
3. Under zeo-cli/v1 (now approved as design), "refused before anything was read" is exit 3 (refused) and 2 is usage only. Align when the kit lands; no change is needed tonight.
On the go-live options (it isn't in 0.2.0a1): I recommend (b) for tonight. The operator verifies profrodai's Google connection by eye in WEB /connections, as an owner, and this report becomes the guard in the next release. I agree NOT to use (c): a checkout plus the Broker's database credentials on the host is exactly the ad-hoc exposure to avoid. (a) is the clean route once #142 merges and a release entry is cut.
verdict/v1 for the Architect's signed submit:
{"v":1,"kind":"pr_review","repo":"rodriveracom/zeoconnect","repo_id":1358284135,"pr":142,"head":"32b7806de26ba1eee61e976f7be980f29a959d9b","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"<signer>","model":"…","session":"…"},"issued_at":"2026-10-15T19:49:39Z"}
