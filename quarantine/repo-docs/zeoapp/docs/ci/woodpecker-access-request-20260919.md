# Scoped observability request

Requested identity: the explicitly configured GitHub developer **matorclawson**.
Repository: **rodriveracom/zeoapp**, existing Woodpecker repository20.
Purpose: read pipelines4–5 (and their exact-head successors), workflow states,
agent assignment, labels, capacity, approval settings and queue dependencies.
No secret, repository mutation, approval, restart, signing or release access is
requested. Existing server is https://mac-mini.tail29b7b0.ts.net:8443.

No assigned developer Woodpecker CLI context or token location was discovered.
Do not use another session/seat's token. Standard Woodpecker bearer authentication
is distinct from GitHub authentication; the existing Runtime observer additionally
binds its token file to an installed plan. That signing observer is not a generic
inspection CLI and is not used to probe arbitrary policies.

Administrator alternatives:

1. Provide the supported existing scoped-access route for **matorclawson** with
   read access to repository20. Supply only the protected credential **location**
   or supported broker command, never token text in chat. Do not claim token-level
   scope enforcement unless the installed access mechanism actually enforces it.
2. Keep administrator credentials under administrator custody and run the command
   below using your own Woodpecker identity. Return only the resulting sanitized
   JSON. Worker/queue endpoints may require administrator access; the developer
   does not need those credentials.

```sh
python3 scripts/ci/woodpecker-diagnostics.py \
  --expect-login rodriveracom \
  --token-file /ABSOLUTE/ADMINISTRATOR_OWN_PRIVATE_WOODPECKER_TOKEN \
  --pipelines 4 5 \
  --output /ABSOLUTE/NEW/zeoapp-pipelines-4-5-sanitized.json
```

Run from the reviewed zeoapp checkout; substitute your actual administrator login
if it differs. The file must already belong to the invoking user and be mode0600
or stricter. This command uses fixed-server GETs only, refuses redirects and
identity mismatch, preserves TLS checking, bounds requests/responses and writes a
new private report. It excludes token fields, environments, raw configs and raw
logs. Do not send a token or an unsanitized `GET /agents` response: upstream agent
objects can contain token fields. Do not enable shell tracing.

Interpret observations independently:

- HTTP401/403: caller access failure, no scheduling diagnosis.
- `require_approval`, reviewed state and blocked pipeline: approval requirement.
- Queue `waiting_on_deps`: dependency wait, inspect dependency IDs/status.
- Queue `pending`: compare required labels, org scope, no_schedule, live contact,
  available capacity and queue pause. A registered agent alone is not live capacity.
- Workflow agent_id + started timestamp: assignment/execution evidence.
- Terminal workflow/step failure: execution failure, request separately sanitized
  failure logs from the assigned worker. This helper intentionally omits raw logs.

Supported endpoints and field definitions: Woodpecker3.18.1 `server/api/queue.go`,
`server/model/{pipeline,workflow,agent,task}.go` at
https://github.com/woodpecker-ci/woodpecker/tree/v3.18.1/server;
https://woodpecker-ci.org/api. No queue cause is inferred from GitHub PENDING.

Administrator GitHub check-enforcement diagnostics (read-only):

```sh
gh api repos/rodriveracom/zeoapp/rules/branches/main
gh api repos/rodriveracom/zeoapp/rulesets/23681818 --jq '{id,name,enforcement,conditions,rules,bypass_actors}'
```

Observed ruleset is disabled with no required status checks. Review the separate
required-checks proposal before any activation; static success cannot substitute
for the native context. No publisher integration ID or native success is invented.
