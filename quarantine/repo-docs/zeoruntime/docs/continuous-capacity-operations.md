# Continuous account capacity and delivery operations

> Superseded behavior, 2026-09-09: see docs/continuous-capacity-corrections-v1.md. Unattended daemon delivery and automatic work resumption are disabled pending durable authority. Original descriptions below are historical.
Created: 2026-09-08. Status: implementation and behavioral verification in progress.

The standing runtime can watch explicitly mapped account capacity, request durable
handovers from every affected managed actor, expose one account-level attention
item, continue a prepared handover through reviewed succession, and carry compiled
GitHub App transactions independently of an actor's lifetime. Configuration and
quota telemetry do not authenticate a human or grant organizational authority.

The commands below use the native runtime binary (`bin/zeo`, or the pinned
`zeo-runtime` in a managed console). The separate Python `zeo` doctrine command
retains its existing name and behavior.

## Account observation and early preparation

Create one immutable policy per shared account and credential epoch. Bind every
affected managed endpoint by its exact generation and provider session. Account
aliases are operator configuration; the current telemetry cannot prove that an
alias identifies the logged-in human. Policy IDs use lowercase letters, digits,
hyphens or underscores. Times are RFC3339; duration fields are nanoseconds.

```json
{
  "policy_id": "claude-primary-epoch1",
  "account": "operator-primary",
  "provider": "claude-code",
  "epoch": 1,
  "bindings": [{"endpoint_id": "<registered endpoint>", "generation": 1,
                "session_id": "<exact provider session>"}],
  "authority_ref": "<existing operational authority>",
  "lead_time": 7200000000000,
  "max_age": 1800000000000,
  "minimum_span": 300000000000,
  "reserve_percent": 10,
  "prepare_handovers": true,
  "created_at": "<current RFC3339 time>"
}
```

`bin/zeo capacity create --runtime-root <root> --file <policy.json>`
admits the policy through the private daemon socket. Two active policies cannot
claim the same account/provider or the same endpoint. A superseding policy names
the old policy, advances the epoch and requires fresh provider sessions.

Managed Codex app-server `account/rateLimits/updated` events flow directly into
the controller. `account/updated` invalidates the entire shared policy; subsequent
quota events cannot silently relabel a different account as the previous one.
There is no scraping of undocumented account endpoints or global logout loop.

For Claude, compose the following explicit ingestion command with the existing
statusline callback, supplying its original JSON on stdin. Do not replace a
user's global statusline, and redirect the ingestion acknowledgment away from
the rendered statusline. Limit the surrounding hook's execution time so a slow
daemon cannot stall terminal rendering. This command does not install a hook.

```sh
bin/zeo capacity observe --runtime-root <root> \
  --policy claude-primary-epoch1 --epoch 1 \
  --endpoint <endpoint> --generation 1 --session <session> \
  --provider claude
```

The CLI and socket both check the Claude payload's session ID. The bridge retains
only normalized quota windows, source, session binding and observation time.
Tokens, email, transcript content and other payload fields are discarded.
Codex JSON import accepts the result/params object containing `rateLimits` or
`rateLimitsByLimitId`, not a complete JSON-RPC envelope.

Provider references checked 2026-09-08:
[Claude statusline](https://code.claude.com/docs/en/statusline) and
[Codex app server](https://learn.chatgpt.com/docs/app-server). Installed provider
versions and authentication modes determine which fields actually appear.
Claude subscription windows and Codex ChatGPT quota windows are supported;
API billing, context tokens and CI minutes are different resources. An absent
window supplies no capacity evidence. Unsupported telemetry remains UNKNOWN.

`bin/zeo capacity status --runtime-root <root>` returns account state and the
trend estimate. A two-hour policy requests preparation when observed reserve is
low or a positive consumption trend estimates exhaustion inside two hours.
It cannot guarantee advance notice of sudden quota changes. It never sums the
same account percentage across actors. Counter decreases, window resets,
credential epochs, stale observations and insufficient sampling break a trend.
Observations are bounded to 512 entries, normally at most two per minute.
Discontinuities are retained. Missing actuals are not replaced by zero.

The normal daemon tick records an immutable batch before issuing any handover
command. The existing lifecycle owner checks bindings and validates remote
handover artifacts. The same batch and command IDs survive restart. Prepared
handover evidence is shown as `AWAITING_CREDENTIAL_ACTION`, not successful login.
The existing `autonomy attention` API includes these account-level requests.

## Credential ceremony and continued commissions

Complete provider authorization through the provider's own interface. Do not
paste tokens into tasks, issues, JSON policies or handover artifacts. This
implementation does not silently switch accounts, bypass provider quotas, infer
identity from a successful login command, or stop existing actors on a forecast.
The operator must configure authorized account/session mappings explicitly.

The existing `actor rotation create --file <plan.json>` accepts two additional
fields: `prepared_handover_command_id` and `resume_instruction`. The first reuses
an existing binding-matched HANDOVER_READY command and re-verifies its artifact.
The independent review, provisional successor orientation and authority cutover
still run. The second queues the commission's exact continuation after the
successor is active and the predecessor is retired. It must include the durable
outcome, acceptance criteria and reconciliation instructions for pending effects.

Review/orientation/continuation commands are persisted before issuing them.
Intermediate HANDOVER_READY, REVIEW_ACCEPTED and PREDECESSOR_STOPPED states have
recovery paths. A completed rotation reports transfer and queued continuation;
it does not claim the commissioned outcome has been accepted. Actual provider
login, successor turn and organizational admission require live evidence.

## GitHub App work independent of actor lifetime

```sh
bin/zeo delivery enqueue --runtime-root <root> --file <compiled-v2-transaction.json>
bin/zeo delivery queue --runtime-root <root>
```

The daemon consumes compiled candidates through the same executor as
`delivery integrate`. Enqueue validates candidate binding before credential
access. A fresh execution rechecks current authority, source/head, checks and
provider identities. The existing effect journal records the submission
boundary. A restarted submitted effect is reconciled without a second merge;
post-merge certification still verifies the result before CERTIFIED is shown.

The queue cannot mint a Principal release, manufacture independent approval,
discover new authorized work by itself or bypass a protected branch. GitHub App
installation and Keychain provisioning remain the documented credential setup.
Failures become durable HELD items rather than repeated authentication attempts.
After resolving a hold, `delivery retry --runtime-root <root> --id <id>` explicitly
requests a new attempt; all still-applicable authority is rechecked. Shutdown
leaves interrupted work recoverable. One held candidate does not block another.

## Operating variance

`bin/zeo operations status --runtime-root <root>` combines the existing durable
sources: planned quota lead time, observed exhaustion lead time and variance,
handover latency, affected and prepared actors, delivery states and attempts,
scheduled occurrence states, and recorded operator minutes over seven days.

Actual lead time becomes available only after reported exhaustion is observed;
handover latency only after every batch handover is ready. Execution receipts
and technical merge certification are kept distinct from accepted business
outcomes. Business acceptance is null until an authoritative acceptance source
is wired. This report measures the implemented operating loop; it is not a
claim that every organization or account is already managed unattended.
