# Read-only administrator operation and access provisioning

The discovered deployment API credential authenticates as profrod-principal,
Woodpecker user1, administrator. Independent matorclawson session did not use it
beyond the identity check. Its administrator/credential holder may run this
operation under their own authority; Rod need not guess a filename or paste any
secret. This is not permission for this independent session to borrow that seat.

The existing diagnostic helper is committed in zeoapp PR1 at32025bec089f536e94ed7128844f60076238f9a0.
Verify/review its source, then the credential holder can run:

```sh
python3 /Users/rodbot/code/zeroemployeeorg/zeoapp-extraction-review-20260918/scripts/ci/woodpecker-diagnostics.py \
  --expect-login profrod-principal \
  --token-file /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token \
  --pipelines 4 5 6 8 \
  --output /Users/rodbot/code/zeroemployeeorg/zeoapp-extraction-artifacts-20260918/credential-discovery-20260919/admin-diagnostics.json
```

It reads fixed-server GET endpoints only, verifies caller identity and repository,
and returns allowlisted fields for approval, workflow steps, assignments, agents
and queue tasks. Tokens, environment maps, raw configs and raw logs are excluded.
Only send the sanitized output. Do not source any .env or enable shell tracing.
Do not send raw /agents JSON; it may contain registration tokens.

This operation makes no worker/policy/service/ruleset changes, and approves or
restarts no pipeline. If API endpoints refuse access, retain the HTTP statuses;
those are not a pending-job diagnosis. For an observed failed step, the holder
should separately inspect its logs and return a credential-redacted excerpt plus
step identity/log digest; do not send a raw log or environment dump.

Alternatively provision the independent route:

- Admit/authenticate GitHub identity matorclawson through the existing Woodpecker
  OAuth flow, without changing shared GitHub account configuration.
- Provide its own API credential or existing broker operation for repository20
  read diagnostics (repository permissions, pipelines, workflow states and logs).
  Store it in a private user-owned file outside all repositories; give this
  session only the location. Never use an agent or OAuth-client secret for API access.
- Verify GET /api/user identifies matorclawson and GET /api/repos/20/permissions
  grants the needed repository read access. Do not assert token-level read-only
  scopes if this deployment only provides account-level authorization.
- Keep global worker/queue administration with the administrator and return the
  sanitized report, unless an existing authorized read-only broker supports it.
  No administrator role or worker mutation capability is needed by candidate CI.

Expected report must distinguish approval/blocked state, queue paused state,
waiting_on_deps, required labels, agent scope/labels/no_schedule/live contact and
available capacity, assignment/start, and terminal step failures. A GitHub PENDING
check alone proves none of these causes. Native qualification remains separate.
