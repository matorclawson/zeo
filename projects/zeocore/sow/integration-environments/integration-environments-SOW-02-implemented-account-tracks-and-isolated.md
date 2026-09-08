---
sow: integration-environments
n: 2
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator all integration test and production directive 2026-09-08
---

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HELD

# All integration environments implemented and documented

Advances integration-environments-SOW-01-explicit-test-and-production-integration.md. Operator requested complete implementation, exact key acquisition instructions, test and production accounts, and logically separate test tracks for every integration. The implementation and documentation are complete at Zeocore e7a20a9f17da3c98500acde2b2f31925508fc428; protected integration and live provider qualification remain external gates. This is a resting handover, not a claim of release or live delivery.

## Implementation and data flow

The new IntegrationEnvironment API and python -m zeo_core.integrations.environments CLI launch one trusted application process per explicit mode. Selected ZEO_TEST or ZEO_PRODUCTION variables become only that integration's provider inputs. Ambient, opposite-mode and unrelated provider credentials are stripped. Parent environment is unchanged. Same secret values across namespaces are rejected. Secure prompts do not persist or print credentials and fail on empty values, absent commands or terminals that cannot hide input.

Actual config loading is wired in BaseConfigProvider to the selected private config file. Credential/config overrides cannot resolve outside the selected state directory. Google and Bluesky credential paths use that mode's private storage and skip legacy migration. Hosted Keychain load/save/delete use a namespace including mode and state-path digest. Child CWD and temporary paths are separate, fixture state has its own tree, and child exit status propagates. Both existing LLMIntegration import routes invoke the shared managed initializer; real mode never silently changes provider or substitutes mock. Unmanaged clients retain historical behavior and need launcher adoption for these guarantees.

This is operational separation, not an OS sandbox. Arbitrary trusted application code can open outside paths or hardcode credentials. Distinct tokens may still refer to the same account; operators must provision the separate provider accounts/resources described in the guides. Fixture mode requires explicit fixtures and does not intercept arbitrary network syscalls. No universal vendor sandbox or fabricated success is claimed.

## Documentation coverage

Twelve new Markdown files in docs/integrations cover environment setup and the full catalog: GitHub, six Google services, Kit, HubSpot marketing, Notion, Supabase, Bluesky, LLM providers OpenAI/Anthropic/Ollama/mock, Pandoc/FFmpeg/Jupytext, plus hosted ZEOconnect. Guides supply verified dashboard URLs/navigation, credential type, scope/permission choices, dedicated test provisioning, distinct production provisioning, complete first-check scripts, bounded E2E/cleanup and rotation. Existing tutorials, docs index and root README link to them. Google covers separate client JSON and per-service user token files. Supabase supplies a fresh test-project RLS fixture and rejects empty results. HubSpot explains developer-test-account recipients must be account users. Local tools need no API account. Hosted pairing is not a claim that all native providers are hosted.

Provider setup sources were checked against official documentation on 2026-09-08, including OpenAI's official quickstart/production docs under the openai-docs skill. Catalog tests compare exact shipped entry points and require setup tracks; public link checks include all new guides and ignore fenced code, correcting a false link match on Python subscripts.

## Proof and candidate

make verify and normal pre-push both pass: 3,905 tests, four skips, 17 warnings, 90.46 percent coverage. Focused environment/documentation checks: 59 pass. make build succeeds and packaged launcher bytes match source. All new Python documentation blocks parse. Copyable Pandoc, FFmpeg and Jupytext examples run real tools in both modes; Kit and HubSpot examples run explicitly simulated under fixture mode. Pandoc's initial sample was rejected for incomplete HTML and then minimum output size; the corrected complete sample passes unchanged validation. No validation threshold was relaxed. Principal authorized installation of the already-supported Pandoc executable from official Homebrew formula 3.11 plus gmp6.3.0 for this check; no Python dependency/lockfile or package version changed.

Code PR56 https://github.com/profrodai/zeocore/pull/56 is updated to the final broader scope at e7a20a9f17da3c98500acde2b2f31925508fc428. All three hosted checks are green on this exact head: CI run34268768713 and zeo run34268768734. Latest independent elder approvals in issue608 comments5590093141 and5590095984 close all concrete marketing findings at a483d1e1 only. They do not approve this expanded candidate; request new scoped review without relabeling old approvals.

Flat downloadable review artifact: projects/zeocore/reviews/integration-environments-code-review-e7a20a9f-v1-20260908.md. It contains 793 records, 8599500 bytes, SHA256 d3f4fef4a91d9ef07e384bd7eb560b97b665368d72879cfd9723023d15639144. Complete current public Python source/tests and relevant docs/tools/config, complete PR and new-scope diffs, both issue-comment snapshots, full gate/build/push/example logs and charter are inline. All records round-trip against source bytes/hashes; all changed paths are present. No ZIP. Verify the committed remote Git blob via base64, then publish the commit-pinned download in issues621 and608. This SOW is filed after artifact generation and is its handover pointer, not an embedded record.

## Workspace drift and remaining external gates

At boot Zeocore had only main and the principal session. During this turn principal/ducktyper-images-20260908 appeared at e2b55aa6 with uncommitted src/zeo_core/integrations/gemini work and an untracked venv. This is direct evidence of another active actor despite the earlier sole-worker assumption. Preserve it; do not merge unreviewed Gemini bytes or delete that worktree. The new catalog test will require any subsequently registered Gemini integration to supply its own modes/guide. Our existing session branch/worktree remains the only one created for this task and is clean after the commit. Org has other active worktrees, also preserved.

No cloud credentials or designated marketing recipient were supplied. Standing live checks remain Kit K1/K2 send semantics, K3 partial PUT, HubSpot real-response tolerance/MANUAL beta/entitlements and delivery/render, then the per-provider test account checks. Docs now provide the exact acquisition and provisioning instructions. Marketing host admission/consent/attempt ledger and Master F2/F8 questions remain their documented separate responsibilities. No CRM or sales-Sequences scope was added. Package stays0.9.0; no release.

Next: publish the verified flat artifact and org PR636 receipt; obtain independent GitHub approval through normal protected integration; qualify provisioned test accounts before production use. No self-approval/admin bypass. All decisions this session are filed in this SOW chain: yes.
