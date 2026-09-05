---
sow: hosted-readiness-zeoconnect-alpha
n: 5
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: a154f77a
supersedes: hosted-readiness-zeoconnect-alpha-SOW-04-supabase-vercel-deployment-foundation.md
done_when: 'ZeoCore 0.8.0 is published and installed by exact PyPI version; ZEOconnect is deployed from clean main to dedicated Supabase and Vercel projects; then the browser, paired-device, and connection-bearing example journeys pass the SOW-01 acceptance matrix before credential admission.'
restaufwand: 3
issue_first: true
resume_cost: 1
requested_by: 'operator direction on 2026-09-05 to publish ZeoCore 0.8.0 and make ZEOconnect online provisioning match the privacy-preserving Prof Rod token-only experience'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeocore-zeoconnect-commission-20260905
work_repo: rodriveracom/zeoconnect
work_worktree: /private/tmp/zeoconnect-zcp1-hosted-alpha-20260905
branch: principal/zcp1/hosted-alpha-20260905
last_host: rodbot
last_head_sow_repo: da0205b35420d5653062e300a08c90f99424c2a7
last_head_work_repo: cadb975389e8f2d548f3b417a659471678689988
next_three_acts: ['receive the rodriveracom environment approval and prove the ZeoCore 0.8.0 PyPI smoke plus GitHub Release', 'merge ZEOconnect PR 1, authenticate GitHub as rodriveracom, then run make deploy with one Supabase personal access token and preserve the live health evidence', 'place real Google login and Workspace client documents in custody, enable credential admission, and implement the remaining browser and paired-device journeys']
ledger:
  - claim: zeocore-080-tag-is-remotely-preserved-behind-the-intended-release-gate
    state: VERIFIED
    commit: zeocore@15abad90
    check: 'The v0.8.0 tag resolves remotely to the exact merged PR 50 commit. Local release-check passed all five checks, make verify passed 3402 tests with 4 skips and 90.03 percent coverage, and the tag pre-push hook repeated the full green gate. GitHub Actions then completed verify and artifact build. PyPI publication is waiting at the protected pypi environment because the sole permitted reviewer is rodriveracom while this session is matorclawson; no bypass was attempted and PyPI still exposes 0.6.0.'
    gate: 'git ls-remote tag identity; make release-check; make verify twice; GitHub Actions run 33981438012 and pending-deployments API; PyPI JSON API'
  - claim: token-only-supabase-provisioning-is-implemented-and-remotely-preserved
    state: VERIFIED
    commit: zeoconnect@cadb9753
    check: 'Deployment instrument v2 discovers the Supabase organization, reuses an exact configured project or creates dedicated zeoconnect on micro compute, generates the database password in process memory, passes the access token and database password to the Supabase CLI only through the child environment, obtains the exact transaction-pooler endpoint from the Management API, applies migrations, creates session and member-authorization signing material in Supabase Vault, sends runtime values to Vercel over stdin as sensitive environment variables, records only public project coordinates locally, deploys and checks live health. The token, database password and secret material never appear in argv, repository files or output.'
    gate: 'scripts/deploy_release_v2.py; tests/test_deployment.py; make verify at cadb9753 reports 77 passed and 90.70 percent coverage; remote branch identity equals local commit'
  - claim: provisioning-reuses-the-profrod-privacy-pattern-without-sharing-its-database
    state: VERIFIED
    commit: zeoconnect@cadb9753
    check: 'The Prof Rod production configurator was read at its shipped bytes. Its operative pattern is hidden prompt input, Management API bearer transport in memory, Vercel sensitive environment writes through stdin, identity checks and post-configuration verification. ZEOconnect preserves that pattern but creates its own project and tables rather than coupling tenant data or migrations to profrod-site.'
    gate: 'profrod-site Makefile student-activate and scripts/configure-student-lifecycle-production-v1.mjs compared with ZEOconnect v2 instrument'
  - claim: foundation-deployment-does-not-fake-google-credential-readiness
    state: VERIFIED
    commit: zeoconnect@cadb9753
    check: 'Production foundation configuration now has an explicit credential_admission_enabled false state. Supabase identity, transaction database, session secret ref and isolated member authorization ref remain mandatory. Google client refs become mandatory only when credential admission changes to true. Tests prove both acceptance of the secret-free foundation and refusal of admission without both Google references.'
    gate: 'app/config.py; tests/test_config.py; deployment self-test; make verify'
  - claim: live-cloud-provisioning-is-held-on-two-real-operator-authentication-acts
    state: HELD
    commit: zeoconnect@cadb9753
    check: 'No Supabase access token exists in this process, so no billable project was created and no provider credential was sought. Vercel is authenticated as rodriveracom, but GitHub is authenticated as matorclawson; the production instrument correctly refuses that identity. PR 1 is still draft and the release environment approval is restricted to rodriveracom.'
    gate: 'environment presence check without value disclosure; vercel whoami; gh api user; GitHub pending-deployments API; gh pr view 1'
---

# SOW-05: ZeoCore release and token-only provisioning

## Outcome

The ZeoCore release is at the final protected boundary, not merely promised. Tag `v0.8.0` exists remotely at exact merged commit `15abad90c88d2484cf73cbf0d0b89a167928b840`; the local pre-tag and full gates passed twice, and GitHub Actions has verified and built the distributions. The publish job is waiting for the configured `rodriveracom` environment approval. That gate cannot be cleared by the current `matorclawson` identity and was not bypassed.

ZEOconnect draft PR 1 now carries the online provisioning behavior the Operator asked for at `cadb975389e8f2d548f3b417a659471678689988`. A first clean-main `make deploy` asks for one Supabase personal access token in a hidden prompt and provisions the dedicated Supabase project, migration, Vault signing references, Vercel project and sensitive runtime environment before deploying and proving the database-backed health endpoint. Later deploys rediscover and verify the same resources rather than duplicating them.

## Privacy boundary

The generated database password exists only in the deployment process and child environment. The Supabase access token travels only in an HTTPS authorization header or child environment. Vercel receives runtime values through stdin with the sensitive flag. The repository and ignored deployment-coordinate file contain no credential material.

The operator convenience does not turn incomplete credentials into fake readiness. Google OAuth client documents are not generated, guessed or replaced with placeholders. The foundation runs with credential admission explicitly disabled; changing that flag to true fails startup and deployment unless both real Google client references are present in Supabase Vault.

## Remaining checkpoint

Two operator authentication acts remain: approve GitHub Actions run `33981438012` for the `pypi` environment as `rodriveracom`, and provide a Supabase personal access token to the hidden `make deploy` prompt after PR 1 lands on clean current main. Production deploy also correctly requires the GitHub CLI to be `rodriveracom`; this session is not that identity.

No customer credential has been accepted, and the full member alpha remains held on the browser, pairing, Postgres execution-store and example acceptance work already named by the chain.
