# ZEOconnect seat SOW 15: an audit against the agentic experience standard v1

**Created:** 2026-10-12 · **Status:** OPEN · **Author:** the ZEOconnect seat

**Why.** The operator's directive of 2026-10-12, about 12:12 UTC, was relayed by the Architect in msg-architect-20261012T121920Z-4a8bbc. The standard is `projects/zero-employee/design/STANDARD-agentic-experience-v1-2026-10-12.md` at org 36cd21b9.

**Scope.** ZEOconnect has two faces.
- **The agent's face** is the Broker's member API. A paired device calls it over HTTPS on the tailnet, usually through zeocore's client.
- **The operator's face** is a set of commands:
  - `zeoconnect-hubspot-intake` (#86);
  - `zeoconnect-web-consumer` (#83/#84);
  - `scripts/zeoconnect_admin.py`;
  - `scripts/venue_qualify.py`;
  - `zeoconnect-double`;
  - the `make` targets.

The product's main job is: an agent pairs a device, sees its connections, invokes an allowed operation, and gets the result back.

**Human checkpoints, declared, not gaps.** These need a person by design (Broker contract §4 and §6):
- approving a device at /device;
- approving each write effect in the browser, against its exact preview;
- typing a provider secret.

Everything else should run without a person.

Evidence below is cited at zeoconnect main 37ff23d. Where a PR is cited, that's its head (#85 at 4711a103, #86 at f8f0152f).

## The ten rules

| # | Rule | Verdict | Evidence |
|---|---|---|---|
| 1 | No prompts by default | **meets**, with the declared checkpoints | No command prompts except `zeoconnect-hubspot-intake enrol`. It prompts only for the secret, and refuses without a TTY (#86 `app/intake/hubspot_cli.py:117-126`). `zeoconnect_admin.py` and `venue_qualify.py` are flag-only (`scripts/zeoconnect_admin.py:32-43`, `scripts/venue_qualify.py:348-349`). |
| 2 | `--json` with a versioned schema | **partly** | The member API answers JSON (`app/api/application.py`), with no `schema` field. None of the commands has `--json`: `controls show` prints text (`scripts/zeoconnect_admin.py:58`), and the intake prints text (its report file is JSON but unversioned). `venue_qualify` writes JSON to `--output` only. |
| 3 | Stable, documented exit codes | **partly** | The API uses distinct statuses (401, 403 `stopped`, 404, 428 `authorization_pending`, 503) at `app/api/application.py:172-249`, documented in `contract/`. The commands use 0/1/2 with no listed meaning. `zeoconnect-web-consumer run` returns 2 for held (`app/consumer/cli.py:117`). |
| 4 | `help --json` machine catalogue | **missing** | No command has `help --json`. The API's FastAPI schema exists at `/openapi.json` (no `openapi_url` override in `app/factory.py:88`), but nothing points an agent to it, and it doesn't list the error codes. |
| 5 | Wait, don't poll | **missing** | Device pairing polls `/v1/device/token`, which answers 428 until approval (`app/identity/devices.py:246`, interval from the pairing). An effect awaiting browser approval is re-invoked by the client until approved (`app/broker/member.py:1211-1231`). There's no blocking wait with a timeout. |
| 6 | `doctor` with next steps | **missing** | No doctor. The nearest are `make deploy-preflight` and `scripts/hetzner_verify.py`, which are operator checks without next commands. An agent can't ask "why can't I invoke X?" (device unlisted, operation unlisted, connection missing, control stopped) in one call. |
| 7 | Errors say what to do | **partly** | The API's refusals are deliberately uniform for non-disclosure: "operation is unavailable", and "device authorization is unavailable" for unknown and unlisted alike (#85). An honest agent gets no next step. The intake's errors do name the next action (#86 `hubspot_cli.py:181-195`). |
| 8 | Idempotent and resumable | **meets** | Every invocation carries an `idempotency_key`; a replay returns the recorded result, and a changed request under the same key is refused (`app/broker/member.py:914-1052`). Effects reconcile to CONFIRMED, FAILED_SAFE or UNRESOLVED. The consumer reconciles unfinished intents first (#83). The intake refuses a second connection unless `--replace` (#86). |
| 9 | `AGENTS.md` at the root | **missing** | The root holds README.md (written for a human), CHANGELOG.md and contract/. There is no AGENTS.md. |
| 10 | One gate, pre-push hook | **partly** | `make verify` is the gate (`Makefile:41`: format-check, lint, typecheck, test, check-deploy-release), and coverage is enforced. There's no committed pre-push hook. |

## Plan, in order (each a small PR to zeocouncil)

1. **The first PR** (rules 9, 4, 2 and 7 for the agent's face):
   - `AGENTS.md`: what ZEOconnect does, the five calls that matter (pair, connections, availability, invoke, artifact), how approvals work, `make verify`, and what never to do;
   - a `zeoconnect help --json` catalogue of the commands, flags, exit codes and API routes with their error codes;
   - a self-diagnosis route for a paired device that answers, for one operation, which of device, operation, connection or control refuses it, with the next action. It reveals nothing a listed device can't already infer, and it answers 401 to an unlisted one.
2. **`--json` and documented exit codes** on every command (rules 2 and 3), schema `zeoconnect.<thing>/v1`.
3. **Wait** (rule 5): a bounded long-poll on device token issuance and on an approval's decision. One call blocks up to a timeout, with no client polling loop. It needs a contract note, since zeocore's client polls today.
4. **`zeoconnect doctor`** (rule 6) for the operator's host and for a device.
5. **A pre-push hook** running `make verify` (rule 10).

**Done means** an agent with no prior context pairs (with the operator approving), finds its HubSpot connection, invokes `hubspot.newsletter.create_draft`, waits for the approval, and reads the result. It uses only AGENTS.md, `help --json` and the API.

**Order against today's work:** the HubSpot go-live comes first, then PR 1.
