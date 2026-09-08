---
sow: integration-environments
n: 1
schema_rev: 17
project: zeocore
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: make verify and make build exit 0; every integration has isolated test
  and production tracks
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator all integration test and production directive 2026-09-08
---

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** DESIGN

# Explicit integration environments and complete account onboarding

Operator expands the charter to every Zeocore integration: clear credential acquisition and separate test/production instructions, including a logical test variant where no provider sandbox exists, usable for E2E work. This promotes environment selection to a shared first-class runtime concern. Authorized execution continues in the existing principal session worktree; no additional Zeocore worktree or branch is needed.

Latest issue608 reviews independently approve S1 at a483d1e1135ce2a0341e5e06b59ea6fa9a375999: Steward comment5590093141 and ZEOconnect Principal comment5590095984. The latter independently reran375marketing tests and verified229dossier records. No concrete marketing code finding remains; PR56 is still open with GitHub review required. Those approvals bind the S1 commit, not this new broader implementation. The new scope will be made explicit on the final PR/review artifact; no prior-head approval will be relabeled.

Ground: pyproject.toml declares16integration entry points: github, six Google services, pandoc, llms, ffmpeg, notion, supabase, hubspot.marketing, kit.marketing, jupytext and social.bluesky. Hosted ZEOconnect is a separate composition surface. database/sqlite and database/bigquery are empty placeholders, not supported services. Integrations currently read ordinary environment variables and some discover shared config/token files; changing an environment label alone would not isolate those. LLM initialization also silently falls back to other providers or a mock, which must not masquerade as a successful production/live-provider check.

Decision: provide one explicit test/production process-launch API/CLI with separate working, config and credential directories, selected prefixed credential variables only and no fallback to unprefixed/opposite-mode credentials. Keep provider client APIs unchanged. Wire managed config/token paths into actual base config discovery and Google/Bluesky stores. Application code remains responsible for explicit resource selection; this is operational separation, not an OS or provider authorization sandbox. Live test accounts can incur charges and send real messages. Offline fixture tests are distinctly documented and must not be counted as live validation. No fabricated universal provider sandbox or automatic production-to-mock success. Existing unmanaged APIs remain compatible, with explicit migration instructions to the managed launch track.

Each supported integration gets discoverable documentation covering account creation, exact credential dashboard/navigation, token versus OAuth/key distinctions, required permissions/scopes, test account or isolated resources, production setup, environment-variable/config examples, a harmless first check, a bounded E2E exercise and cleanup, troubleshooting, rotation/revocation, and authoritative sources verified now. Google shared OAuth instructions cover all six service scopes and separate token caches. LLM instructions cover OpenAI, Anthropic, Ollama and mock. Local converters require no cloud keys and use separated file roots. Hosted pairing uses separate test/production session custody; do not imply that all native providers are admitted to the hosted portfolio.

DoD: every shipped integration has an explicit runnable test/production track; behavior tests demonstrate no credential/config/cache fallback, no implicit LLM mock/provider substitution in managed live runs, real output separation and failure propagation. Inventory tests prevent undocumented integrations. Full make verify, package build and hosted gates pass. File updated append-only flat Markdown review evidence and link it in the issue; do not claim live provider acceptance without credentials/accounts/recipient.

Next acts: implement and verify shared runtime isolation; verify official provider onboarding and write complete service tracks; run full gates and publish reviewable code/docs/evidence. All decisions this session are filed in this SOW chain: yes.
