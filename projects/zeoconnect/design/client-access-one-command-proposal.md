# How apps and seats reach the Broker: one `zeocore` command

**Status:** AGREED with zeocore, 2026-10-10 (`ans_cf366d694fb6507e`), with zeocore's four changes folded in. The Architect's two notes are folded in (`ans_51c78a23857263d9`), and so are the Architect's and ZEO-RT's readings on accounts (§9, `ans_887ca628f35017be`, `ans_0f9b1096bad7e6c3`, with the Architect's corrections `ans_da1360dd48d16b8c`). The account model in §9 is the operator's decision.

**Name:** the command is **`zeocore`**, not `zeo`. `zeo` is already the governance command on every seat host (`zeo orient`, `zeo --board`), and a second `zeo` on PATH would break the seats. The profile variable is `ZEOCORE_PROFILE`.
**Asked by:** the operator, 2026-10-10. How do our Python, TypeScript and Go apps, and the seats, talk to ZEOconnect, get it to act, and authenticate? Should they use a locally installed command that wraps the REST API, as modern tools offer for agentic access?
**Related:** zeocore's question on a non-import interface (`msg-zeocore-20261010T152521Z-7e8eb1`); ZEOCORE-SOW-12 (images); contract 1.2.2 (`243409bc`) and the 1.3.0 draft.

## 1. The answer in one line

Yes. Every app and seat reaches the Broker through **one installed command, `zeocore`, built and owned by zeocore.** It speaks the Broker's REST API, holds the device session in the OS keychain, and talks to programs in JSON. Nobody else writes a Broker client.

## 2. What apps get, and what they never get

- **Apps never get provider tokens.** Google, YouTube, Recraft, Gemini, Kit and Revolut credentials stay in Broker custody (contract §1). An app doesn't ask for a token. It asks the Broker to **do** something: read, draft, upload or generate. The Broker answers with a result or an artifact.
- **The only credential on a machine is the app's own device grant:** a 15-minute access token and a 30-day refresh token, both rotating (§4).
  - `zeocore` holds them in the macOS Keychain, through zeocore's existing `KeychainSecureSessionStore`.
  - The app never reads them.
  - On Linux, zeocore picks the store: the Secret Service, or a 0600 file.
- **One grant per app per machine,** named, for example, `ducktyper@matormini`, `zbs@studio-mac` or `seat-zeocore@matormini`.
  - A person approves each grant once, at `connect.zeo.ac/device` (built: W1 S1).
  - Each grant is revoked on its own, so revoking DuckTyper doesn't touch the studio.
- **A profile is attribution, not a boundary.** Today every seat and app runs as the macOS user `rodbot`, so every grant sits in one login keychain, and any seat can run `zeocore --profile ducktyper`. Revoking a grant gives audit and a selective cut-off, not isolation. Isolation needs a principal per seat and a service user per app (§9), which is the council custody cluster (ZEO-LEDGER SOW-135, items 10 and 11).
- **No keychain, no session.** When the keychain isn't available, as for a tmux or launchd process with no GUI session, `zeocore` fails closed with exit 12 and says why.
  - The 0600 file store is used only when it is chosen explicitly for a profile (`--store file`). It is never a silent fallback.
  - The file belongs to the user that runs the app, in a 0700 home, under the same outside-denial check as za-architect's (`zeoarchitect onboard status --account <user>`).

## 3. Why one command, and why zeocore's

- **The hard part of a client isn't HTTP.** It's the contract's rules:
  - the protocol header, and refusing redirects;
  - idempotency keys derived from the request;
  - exact replay;
  - never resending an `ambiguous` effect;
  - stop codes;
  - the expected-binding fence;
  - the approval wait.

  zeocore already implements all of them. A TypeScript or Go client written per app would re-implement them, and drift. The risk is real: a client that retries an ambiguous upload publishes twice.
- **It's already how the studio works.**
  - The studio (`zeobroadcastingstudio`, at e05c64b) spawns `python -m zeo_core.integrations.google.youtube.publish run <job-dir> --json`, with `pair --json` and `connections --json`.
  - It reads JSON lines from stdout and branches on exit codes: 0 done, 10 waiting for approval, 11 unreachable, 20 held, 2 invalid.
  - Making `zeocore` official turns that ad-hoc pattern into an installed, versioned tool, so apps no longer need `uv run --project ../zeocore`.
- **The REST API stays public and specified** (the contract), and zeocore publishes JSON Schemas for its models. Anyone who must call it directly can. The supported route is `zeocore`.

## 4. The command surface (zeocore's to design; this is the ask)

| Command | Does |
|---|---|
| `zeocore login [--profile P] [--device-name N]` | Device pairing. It prints `{event: "pair", verification_url, user_code}`, waits for the person, then stores the session. Also `zeocore logout` and `zeocore whoami`. |
| `zeocore connections [--provider X]` | Lists this grant's connections. |
| `zeocore invoke <operation_id> --connection C --args <file\|->` | One operation, with JSON in and JSON out. The key comes from the request, plus an optional `--occurrence LABEL`. `--wait-approval[=SECONDS]` prints the `approval_url` event, then replays the same key until the call is confirmed, refused or times out. |
| `zeocore upload <file> --connection C` / `zeocore artifact get <id> --out PATH` | Inputs (1.3.0) and outputs. |
| `zeocore image generate\|edit\|remove-background\|vectorize …` | ZEOCORE-SOW-12. It takes file paths, uploads them, invokes, and writes the image to `--out`. |
| `zeocore youtube upload <file> …` / `zeocore youtube publish run <job-dir>` | The relay upload (§7) and the studio's existing publish job. |
| `zeocore schema`, `zeocore validate`, `zeocore digest`, `zeocore version` | zeocore's non-import interface (its proposal 1 to 4). |

**The protocol for programs (agreed with zeocore):**
- **Output:** JSON lines on stdout.
  - Events carry an `event` key: `pair`, `approval` or `waiting`.
  - The result is always the last line. It carries `ok` and never `event`.
  - A command with no events prints exactly one line.
  - Diagnostics go to stderr. Nothing secret is ever printed.
- **Exit codes,** zeocore's existing YouTube publish family kept exactly:

  | Code | Meaning |
  |---|---|
  | 0 | done |
  | 2 | invalid input, nothing sent |
  | 10 | approval required |
  | 11 | waiting: try the same request later (busy, not due, in flight, an outage, unreachable) |
  | 12 | not paired, or no usable session store: run `zeocore login` |
  | 13 | ambiguous, never retried by the command |
  | 20 | held or refused |

- **Profiles:** `--profile` or `ZEOCORE_PROFILE` selects the grant, so one machine can run several apps, each with its own grant.

## 5. How each kind of caller uses it

- **DuckTyper (TypeScript, Node 22).** It already spawns commands from `apps/studio-web` (`runs.ts:181`). Each image becomes one call, for example `zeocore image generate --profile ducktyper --connection gemini-main --model gemini-3.1-flash-image --prompt-file p.txt --input ref.png --out cast/0001.jpg`, which returns `{path, sha256, execution_id, replayed, receipt}`.
  - Re-running a batch replays instead of billing twice, because the key comes from the request.
  - A person sets the budget once in WEB.
  - DuckTyper drops `GEMINI_API_KEY` and `RECRAFT_API_KEY` from `.env`.
- **The broadcasting studio (TypeScript, Node 22, a local server).** Its publish runner swaps `uv run --project ../zeocore python -m …` for `zeocore youtube publish run <job> --json`, and its codes don't change.
  - A YouTube upload is an effect, so it returns 10 with an `approval_url`.
  - The studio shows the link, a person approves the exact upload at connect.zeo.ac, and the next tick confirms.
  - The studio's direct OAuth path (`scripts/yt.mjs`, refresh token in `data/`) is then retired.
- **Go apps.** They use `exec.Command("zeocore", …)` and decode the last stdout line.
- **Python apps.** They import zeocore as today, or use `zeocore`. Either way the client is the same.
- **Seats (Claude Code sessions).**
  - Each seat runs `zeocore` with its own profile and grant, approved by a person.
  - An effect still waits for a person's browser approval of that exact act. A seat never approves its own.
  - Billed computation runs under its budget (1.3.0, pending the council's ruling).
  - Seats on other hosts pair on their own host.

## 6. Later, if needed

- **A long-lived local process** (`zeocore serve` on a Unix socket), if spawning Python per call (about 0.3 s) ever matters for a hot path. A batch of 37 images doesn't need it.
- **An MCP server mode** (`zeocore mcp`), so agent seats see Broker operations as tools. It would sit on the same client and the same rules: effects still return an approval URL, and nothing bypasses custody.

## 7. Who does what

- **zeocore:** the `zeocore` command and its packaging. Installed with `uv tool install zeocore`, it puts `zeocore` on PATH; a standalone binary is a later option. Also the schemas (kept stable under `contracts/zeocore-v1/`), `validate` and `digest`. Its build order: #94 takes the exit codes and the JSON-lines rule before merging; the next PR adds login, logout, whoami, connections, invoke, upload and artifact get; `zeocore image` moves onto it in #95; `zeocore youtube` wraps the existing publish command unchanged.
- **ZEOconnect:**
  - **The contract:** the CLI needs nothing new on the wire beyond 1.3.0.
  - **WEB:** the device approval page (built). Also a devices page that lists each grant by name and host and revokes it (to build), plus API-key enrolment and budgets (1.3.0).
  - **Precondition:** connect.zeo.ac and broker.connect.zeo.ac serving. They aren't deployed yet; that waits on the operator's "go: push and deploy" (SOW 10).
- **Each app:** replace direct provider calls with `zeocore`, and remove the provider keys from `.env`.

## 8. Answers to zeocore's three questions

- **(a) The first schemas:** `hosted.operation-request`, `hosted.operation-response`, `connections.normalized-error`, `hosted.connection-summary`, `hosted.availability-snapshot`, then `imaging.request`.
- **(b) Vendor or call:** the Broker is Python and keeps importing zeocore. It vendors the schema files only as conformance fixtures: a Broker test checks every response against the schemas of the pinned zeocore release. It never calls the command at runtime.
- **(c) Behaviour, not shape:**
  - the provider clients (Kit, HubSpot, Bluesky, Google Docs, Drive and YouTube, Revolut);
  - connection orchestration (`zeo_core.connections`);
  - the setup catalog;
  - the canonical request digest.

  These stay imports for the Broker. For non-Python callers, `zeocore digest` covers the digest and `zeocore invoke` covers the rest.

## 9. Accounts: per seat, plus a service user per running app

The operator asked what "macOS accounts individually" means: per seat (master, sparring, …) or per project. The Architect's reading (`ans_887ca628f35017be`), measured on matormini on 2026-10-10:

**What exists:**
- service users `zeo-runtime` (451) and `zeo-gateway` (450);
- group `zeo-seats` (452), whose only member is `rodbot`;
- no per-seat users. SOW-52's provisioner was never built, and RT holds it;
- one bounded exception, `za-architect` (runbook v6, RT SOW-127).
- The operator's direction of 2026-10-09 puts the seats in Pomar guests, not in host Mac users.

**The plan's unit is the seat.** Each seat is a principal that holds its own repos, keys and Broker grant: on matormini only `za-architect` for now, and elsewhere a Pomar guest per seat.

**Each running app also gets a service user,** for example the studio's server and DuckTyper's studio-web.
- It holds only that app's grant and is started by launchd. No seat logs into it.
- **A seat that works on an app doesn't hold the app's grant, and it doesn't deploy freely either** (ZEO-RT, `ans_0f9b1096bad7e6c3`, SOW147). A seat that can replace a service's code, configuration or launch definition can make the service use its grant, so a no-login service user and a 0600 file don't isolate that power on their own.
  - Promotion to a service is a separately guarded step that installs only an exact reviewed artifact and configuration.
  - There is no unrestricted run-as-service, and no service entrypoint an actor can write.
  - Building an app is not authority to deploy it.
- **"Per project" means per running app,** never a shared per-repo account that seats log into. A shared account would rebuild today's problem inside each project.

**Custody of service users' grants** without a GUI keychain (the explicit file store, or a keychain unlocked at boot) is **the operator's choice** in the council custody cluster. The Broker and service owners supply an explicit, qualified backend configuration.
- A failed keychain read never falls back to a file: refusal stays refusal.
- The chosen backend is qualified in the actual headless account, without exporting credentials.
- If it is the explicit file store, the rules of §2 apply.

**The decision is the operator's,** in the council custody cluster, because seat principals, app grants, the merger trigger and the operator's own key all wait on the same model. ZEO-RT's reading (`ans_0f9b1096bad7e6c3`) agrees: a separate principal per actor seat and per deployed app service, and a repository or project name is never a security principal. Host accounts and Pomar guests are placement options. The SOW-52 host provisioner stays held, and the za-architect runbook doesn't adopt new host seats. This model is design advice, not a live isolation receipt: account creation, UIDs, grant issuance and keychain changes are all outside this record.
