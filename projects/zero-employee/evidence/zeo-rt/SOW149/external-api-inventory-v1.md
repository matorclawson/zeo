# RT credentialled API inventory — 2026-10-10

This is a source-backed inventory for zeocore's operator-routed request msg-zeocore-20261010T160525Z-0e9e71. Repository: rodriveracom/zero-employee; Go; exact inspected candidate 51a0c83be30680b1a3684844fa0590b7a3159d49, on base b57a16b25e442f822d2f42d2da49dbb5dc707c17. The candidate is local and awaiting qualification. Source availability is not proof of deployment, active credentials or live traffic. Daily volumes, account scopes and live service configuration were not measured. source-manifest-v1.json pins the inspected public files. No credential store, .env file, private key or environment value was read. No provider call was made to build this inventory.

## 1. Anthropic token counting — direct provider migration candidate

- Endpoint: POST https://api.anthropic.com/v1/messages/count_tokens. JSON model plus one user message with content=text. Headers x-api-key and anthropic-version 2023-06-01. Response input_tokens is consumed.
- Classification: token measurement with prompt egress; neither generation nor publication. Charging was not established here; do not assume it is free or safe to disclose arbitrary corpus text.
- Auth names: ANTHROPIC_API_KEY by default, or explicitly selected --api-key-env NAME; internal callers can supply a key. This does not use a Claude CLI subscription credential automatically.
- Paths: internal/tooling/cost.go (AnthropicCount, CalibratedEstimator), internal/tooling/cli.go, internal/corpus/cost.go. Local token counting is the default; remote calibration/counting is optional.
- Limits: 30-second deadline, response read limited to 1 MiB. Calibration's sample collector selects at most five samples, each truncated to 8,000 runes, then makes sequential calls for nonempty samples. AnthropicCount itself has no equivalent request-byte cap. Daily use unknown.
- Dependencies: no streaming, webhook or asynchronous job; no explicit application retry. A Broker operation needs adopted prompt-disclosure and input/output/cost caps before switching. Keep existing custody unchanged until the replacement is qualified and the consumer is switched.

## 2. GitHub forge observation — reads, including read-only GraphQL POST

- Base: https://api.github.com. Required GET families include /repos/{owner}/{repo}; /git/ref/{ref} (heads and tags), /git/tags/{sha}, /git/commits/{sha}, /git/trees/{sha}?recursive=1; /commits/main; /compare/{source}...{main}; /pulls/{n}, /pulls/{n}/reviews/{id}, /pulls/{n}/reviews and /pulls/{n}/files with per_page=100&page={p}; /commits/{sha}/check-runs with check_name and per_page=100; /issues/{pr}/comments and /issues/comments/{id}; /contents/{path}?ref={sha}; /actions/runs/{id}, /actions/artifacts/{id}, /actions/artifacts/{id}/zip; release/tag/asset metadata, immutable-release settings, environments and deployment-branch policies.
- POST /graphql is a read when the admitted payload is a query. The CI policy gate refuses mutations; HTTP method alone does not classify an effect.
- Inputs consumed: exact owner/repository, branch/ref/commit, pull/review/check/attempt/App identifiers, complete paginated changed-file and review evidence, policy digest and artifact size/digest. Remote comments here are source-review evidence, not permission to resume GitHub peer communication.
- Auth: scoped GitHub App installation bearer tokens or the existing trusted gh observation route. GH_TOKEN is explicitly forwarded by governance's gh runner. CI configuration names include ZEO_POLICY_READER_TOKEN, ZEO_POLICY_PROOF_TOKEN, SOURCE_READER_TOKEN and generated workflow GITHUB_TOKEN references. Reader/proof identities and private owner-side files are separate. Actual credentials/scopes were not inspected. Required read permissions vary by metadata, contents, Actions, checks, pull requests and settings operation; do not collapse them into a shared all-powerful actor token.
- Paths: internal/delivery/github_client.go, review_github.go, review_github_transport.go; internal/governance/github.go; internal/cipolicygate/{http,hosted_install}.go; cmd/zeo/ci_policy_gate.go; internal/cipolicymirror/program.go; internal/runtimepublication/github.go.
- Limits vary by component: common delivery JSON 2 MiB/15 seconds; policy HTTP 8 MiB/30 seconds; runtime publication JSON 1 MiB/90 seconds. Review transport bounds include 20 pages of 100 rows, 64 requests and 16 MiB total. Artifact bodies have separate admitted bounds. Per-run demand follows the review/qualification transaction; daily use unknown. No streaming requirement. Full pagination and exact source/check-issuer binding must survive migration; truncation is refusal, not approval.

## 3. GitHub authority and forge writes — scoped effects, not generic API-key forwarding

- POST /app/installations/{installation_id}/access_tokens: App JWT; payload selected repositories and permissions. This delegates authority, not a read or generation. internal/delivery/github_client.go exchanges with a 15-second deadline and bounded JSON. Keep minting in protected owner custody; do not make it a general actor-callable Broker operation.
- POST /repos/{repo}/check-runs and PATCH /check-runs/{id}: name, exact head_sha, external_id, status/conclusion, details_url, digest-bound output. Existing check identity/App/head is reconciled before updating.
- PUT /repos/{repo}/pulls/{n}/merge: sha=head, merge_method=merge, commit title/message. Head-only GitHub CAS does not atomically enforce base, policy or approval-withdrawal constraints; those remain protected-operation requirements. The future merger is owned by Ledger; its adoption/cutover is not granted by this inventory.
- POST /repos/{repo}/issues/{pr}/comments: reviewed receipt body, bounded identity. Existing source support is not fresh peer-channel authority.
- Documentation publication uses POST /git/refs (ref, sha), PUT /contents/{path} (message, base64 content, branch, prior blob sha), then POST /pulls (title, head, base, body). Preserve exact intended branch/content and read-only reconciliation after ambiguous replies.
- Git fetch/push also exist through trusted publishing code and gh credential helper/App token or SSH identity. Git is a separate transport, not a REST endpoint. No identity/key was inspected here.
- Auth: short-lived selected-repository GitHub App installation tokens; permission families contents:write, pull_requests:write and checks:write vary by operation. Generated CI publisher name ZEO_CI_POLICY_PUBLISHER_TOKEN exists. No reusable actor-held owner key is a proposed migration requirement.
- Paths: internal/delivery/{github_client,pull_request_github,review_github,review_github_transport,app_git,fleet_freeze}.go and internal/publish/publish.go. Go.
- Dependencies: one durably identified effect at a time, exact source/work ownership and issuer/check bindings, separate proof/check-writer custody, current policy/admission, immutable receipt replay. Lost replies require read-only reconciliation of the original effect; do not introduce general write retries, new request IDs to evade uncertainty, or a new permission grant. Daily volumes unknown; per-operation reads are bounded as in item 2. No streaming/webhook dependency in these client paths.

## 4. GitHub runtime release publication — present source, not authorised here

- API base as above; upload base https://uploads.github.com.
- POST /repos/{repo}/releases: draft=true, tag, target commit, name, plan-digest-bound body, make_latest=false. POST /repos/{repo}/releases/{id}/assets?name={name}: exact binary bytes. PATCH /repos/{repo}/releases/{id}: publish the completed draft. GET original release/tag/assets for reconciliation. Downloads allow a credential-stripped redirect only to release-assets.githubusercontent.com.
- Classification: publication effects and readback. Env names ZEO_RUNTIME_PUBLICATION_TOKEN and ZEO_RUNTIME_PUBLICATION_SETTINGS_TOKEN; separate bearer/settings-read custody. Paths internal/runtimepublication/{github,publication,plan}.go.
- Limits: 90-second requests, JSON 1 MiB, admitted asset maximum 2 GiB, serial assets from a fixed plan. Actual current plan asset count/daily use unknown.
- Dependencies: durable intent before each write, exact asset/name/size/digest, immutable-completeness checks and uncertain outcome reconciliation. No automatic re-upload/regeneration after uncertainty. This inventory authorises no release, signing, installation or deployment.

## 5. Woodpecker private CI control plane — credentialled service operations

- Configured private server URL; bearer obtained by the implementation from pinned CredentialFile/TokenFile. No fixed credential env name was established. We did not open those files or live configuration.
- GET /api/repos/{id}; /api/repos/{id}/pipelines (per_page=50&page=1 or worker perPage=50&page={p}); /pipelines/{number}; /pipelines/{number}/config; /logs/{number}/{step}/download; /api/agents/{id}.
- POST /api/repos/{id}/pipelines: branch, message, variables including ZEO_GOVERNANCE_BASE. PATCH /api/agents/{id}: no_schedule. POST /api/repos/{id}/pipelines/{number}/cancel. Creating a job, pausing scheduling and cancelling an original attempt are execution/control effects; metadata/log readback is read.
- Paths: internal/localci/{server_inventory,server_observer,worker_admission_host,worker_orphan}.go. Go.
- Limits: generally 10-second worker/30-second server deadlines, bounded inventories and metadata; log cap is selected by the admitted plan (generic bounded downloader refuses limits above 1 GiB). Actual selected live log cap and daily pipeline count not measured.
- Dependencies: asynchronous job IDs/terminal facts, signed CI receipts, durable trigger intent before creation, owner/attempt checks and readback for scheduling changes. Preserve host/resource admission and policy custody. No blind retry of an uncertain trigger or cancellation. Private execution control should not become an unconstrained public provider operation.

## 6. Credentialled local inference — loopback compute, not a cloud provider

- POST /v1/chat/completions, /apply-template and /tokenize on a literal owned loopback HTTP endpoint only (127.0.0.1 or ::1). Private bearer from an owned regular 0600 single-link key file; no fixed env variable. No credential file was read during this assessment.
- Typed messages, fixed experimental model zeo-qwen3-8b-experiment, sampling, max_tokens, optional typed response format; stream=false and cache_prompt=false. Template/token measurement must match the generation budget.
- Paths: internal/inferenceadapter/{adapter,token_budget}.go, lifecycle evidence-worker wiring. Go.
- Limits: 128 KiB request, 256 KiB response, one connection per host; 1–32 messages, content bounded to 65,536 bytes; output 1–1,536 tokens, prompt budget 6,144. Generation timeout 120 seconds, token measurement 10 seconds. Daily use unknown.
- Classification/dependencies: admitted local compute, bounded prompt disclosure and predecessor/injection fencing; no application retry. Broker migration must not silently turn this into cloud egress or duplicate provider execution.

## 7. Broker confidential runtime introspection — source adapter, live binding unavailable

- POST exact configured HTTPS /v1/runtime/introspect. Form token, client_id, client_assertion_type and fresh client_assertion. EdDSA/ES256 assertion has runtime client iss/sub, endpoint aud, random jti and 60-second expiry.
- Classification: credential/identity verification; sensitive authority operation, not publication or generation. Auth comes through a protected assertion callback; no ambient env/key lookup in this adapter. No established live endpoint/registration/custody is claimed.
- Path internal/operator/broker_issuer.go. Default timeout 5 seconds (maximum 30), 64 KiB request bound, 1 MiB response, one request per validation, no redirects/proxy/cache or application retry; 429 cooldown 30 seconds.
- Dependency: confidential runtime proof and issuer registration must remain independent of the actor grant being validated; routing through that same grant would be circular. This source adapter is not proof of live admission or a replacement issuer.

## Exclusions and near-term plan

Pomar agent and CI APIs in internal/pomaragent/client.go and internal/pomarci/client.go use owner-verified AF_UNIX sockets, not cloud API keys. They carry real execution/stop effects and retain runtime/transport generation and resource fences. Do not migrate them merely because their paths begin /v1.

Claude/Codex actor CLIs in internal/lifecycle/{claude,codex}.go have provider traffic owned by the CLI/Pomar. This repository does not encode their remote SDK endpoints or credential scopes; do not infer them or inspect their authentication stores. Pomar should inventory those owner-side integrations separately.

Local Ollama /api/generate in internal/tooling/ollama.go and internal/corpusmutation/migrate.go has no credential in these adapters (loopback default, stream=false, 180-second deadline and 16 MiB response bound). Public pinned downloads, anonymous public image pulls and health probes are not distributed .env key consumers.

No direct .env loader was identified in the inspected credentialled HTTP adapters. Env-name support is not proof of where a live key was loaded. No direct OpenAI/Anthropic generation HTTP integration, payments or TTS was found in these Runtime call sites. RT has no new cloud provider API integration committed for the next few weeks; priorities remain supervision, actor lifecycle, generation fencing, resource admission and protected-operation recovery. The scoped records loader and navigation work are separate from credential migration. Do not remove any key/change account before an adopted, qualified replacement and consumer switch.
