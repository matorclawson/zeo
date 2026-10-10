# How apps and seats reach the Broker: one `zeo` command

**Status:** PROPOSED, 2026-10-10. It goes to zeocore, which owns the client, for agreement.
**Asked by:** the operator, 2026-10-10. How do our Python, TypeScript and Go apps, and the seats, talk to ZEOconnect, get it to act, and authenticate? Should they use a locally installed command that wraps the REST API, as modern tools offer for agentic access?
**Related:** zeocore's question on a non-import interface (`msg-zeocore-20261010T152521Z-7e8eb1`); ZEOCORE-SOW-12 (images); contract 1.2.2 (`243409bc`) and the 1.3.0 draft.

## 1. The answer in one line

Yes. Every app and seat reaches the Broker through **one installed command, `zeo`, built and owned by zeocore.** It speaks the Broker's REST API, holds the device session in the OS keychain, and talks to programs in JSON. Nobody else writes a Broker client.

## 2. What apps get, and what they never get

- **Apps never get provider tokens.** Google, YouTube, Recraft, Gemini, Kit and Revolut credentials stay in Broker custody (contract §1). An app doesn't ask for a token. It asks the Broker to **do** something: read, draft, upload or generate. The Broker answers with a result or an artifact.
- **The only credential on a machine is the app's own device grant:** a 15-minute access token and a 30-day refresh token, both rotating (§4).
  - `zeo` holds them in the macOS Keychain, through zeocore's existing `KeychainSecureSessionStore`.
  - The app never reads them.
  - On Linux, zeocore picks the store: the Secret Service, or a 0600 file.
- **One grant per app per machine,** named, for example, `ducktyper@matormini`, `zbs@studio-mac` or `seat-zeocore@matormini`.
  - A person approves each grant once, at `connect.zeo.ac/device` (built: W1 S1).
  - Each grant is revoked on its own, so revoking DuckTyper doesn't touch the studio.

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
  - Making `zeo` official turns that ad-hoc pattern into an installed, versioned tool, so apps no longer need `uv run --project ../zeocore`.
- **The REST API stays public and specified** (the contract), and zeocore publishes JSON Schemas for its models. Anyone who must call it directly can. The supported route is `zeo`.

## 4. The command surface (zeocore's to design; this is the ask)

| Command | Does |
|---|---|
| `zeo login [--profile P] [--device-name N]` | Device pairing. It prints `{event: "pair", verification_url, user_code}`, waits for the person, then stores the session. Also `zeo logout` and `zeo whoami`. |
| `zeo connections [--provider X]` | Lists this grant's connections. |
| `zeo invoke <operation_id> --connection C --args <file\|->` | One operation, with JSON in and JSON out. The key comes from the request, plus an optional `--occurrence LABEL`. `--wait-approval[=SECONDS]` prints the `approval_url` event, then replays the same key until the call is confirmed, refused or times out. |
| `zeo upload <file> --connection C` / `zeo artifact get <id> --out PATH` | Inputs (1.3.0) and outputs. |
| `zeo image generate\|edit\|remove-background\|vectorize …` | ZEOCORE-SOW-12. It takes file paths, uploads them, invokes, and writes the image to `--out`. |
| `zeo youtube upload <file> …` / `zeo youtube publish run <job-dir>` | The relay upload (§7) and the studio's existing publish job. |
| `zeo schema`, `zeo validate`, `zeo digest`, `zeo version` | zeocore's non-import interface (its proposal 1 to 4). |

**The protocol for programs:**
- **Output:** JSON lines on stdout. Progress and approval events come first, and the result is always the last line. Diagnostics go to stderr. Nothing secret is ever printed.
- **Exit codes:** keep the studio's: 0 done, 2 invalid input, 10 waiting for approval, 11 Broker unreachable, 20 held or refused. Add 12 for "not paired, run `zeo login`" and 13 for `ambiguous`, never retried by the command.
- **Profiles:** `--profile` or `ZEO_PROFILE` selects the grant, so one machine can run several apps, each with its own grant.

## 5. How each kind of caller uses it

- **DuckTyper (TypeScript, Node 22).** It already spawns commands from `apps/studio-web` (`runs.ts:181`). Each image becomes one call, for example `zeo image generate --profile ducktyper --connection gemini-main --model gemini-3.1-flash-image --prompt-file p.txt --input ref.png --out cast/0001.jpg`, which returns `{path, sha256, execution_id, replayed, receipt}`.
  - Re-running a batch replays instead of billing twice, because the key comes from the request.
  - A person sets the budget once in WEB.
  - DuckTyper drops `GEMINI_API_KEY` and `RECRAFT_API_KEY` from `.env`.
- **The broadcasting studio (TypeScript, Node 22, a local server).** Its publish runner swaps `uv run --project ../zeocore python -m …` for `zeo youtube publish run <job> --json`, and its codes don't change.
  - A YouTube upload is an effect, so it returns 10 with an `approval_url`.
  - The studio shows the link, a person approves the exact upload at connect.zeo.ac, and the next tick confirms.
  - The studio's direct OAuth path (`scripts/yt.mjs`, refresh token in `data/`) is then retired.
- **Go apps.** They use `exec.Command("zeo", …)` and decode the last stdout line.
- **Python apps.** They import zeocore as today, or use `zeo`. Either way the client is the same.
- **Seats (Claude Code sessions).**
  - Each seat runs `zeo` with its own profile and grant, approved by a person.
  - An effect still waits for a person's browser approval of that exact act. A seat never approves its own.
  - Billed computation runs under its budget (1.3.0, pending the council's ruling).
  - Seats on other hosts pair on their own host.

## 6. Later, if needed

- **A long-lived local process** (`zeo serve` on a Unix socket), if spawning Python per call (about 0.3 s) ever matters for a hot path. A batch of 37 images doesn't need it.
- **An MCP server mode** (`zeo mcp`), so agent seats see Broker operations as tools. It would sit on the same client and the same rules: effects still return an approval URL, and nothing bypasses custody.

## 7. Who does what

- **zeocore:** the `zeo` command and its packaging. Installed with `uv tool install zeocore`, it puts `zeo` on PATH; a standalone binary is a later option. Also the schemas, `validate` and `digest`.
- **ZEOconnect:**
  - **The contract:** the CLI needs nothing new on the wire beyond 1.3.0.
  - **WEB:** the device approval page (built). Also a devices page that lists each grant by name and host and revokes it (to build), plus API-key enrolment and budgets (1.3.0).
  - **Precondition:** connect.zeo.ac and broker.connect.zeo.ac serving. They aren't deployed yet; that waits on the operator's "go: push and deploy" (SOW 10).
- **Each app:** replace direct provider calls with `zeo`, and remove the provider keys from `.env`.

## 8. Answers to zeocore's three questions

- **(a) The first schemas:** `hosted.operation-request`, `hosted.operation-response`, `connections.normalized-error`, `hosted.connection-summary`, `hosted.availability-snapshot`, then `imaging.request`.
- **(b) Vendor or call:** the Broker is Python and keeps importing zeocore. It vendors the schema files only as conformance fixtures: a Broker test checks every response against the schemas of the pinned zeocore release. It never calls the command at runtime.
- **(c) Behaviour, not shape:**
  - the provider clients (Kit, HubSpot, Bluesky, Google Docs, Drive and YouTube, Revolut);
  - connection orchestration (`zeo_core.connections`);
  - the setup catalog;
  - the canonical request digest.

  These stay imports for the Broker. For non-Python callers, `zeo digest` covers the digest and `zeo invoke` covers the rest.
