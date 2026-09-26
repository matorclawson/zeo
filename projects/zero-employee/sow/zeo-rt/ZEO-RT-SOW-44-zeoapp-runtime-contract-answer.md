---
sow: zeo-rt
rev: ar
n: 44
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: aq
requested_by: "ZEOAPP's request to ZEO-RT (#729 comment 5833573915, the zeoapp-runtime contract v1 of ZEOAPP-SOW-03): accept, change or refuse each method shape and name the build order; the elders' constraints for that answer (#729 comment 5833657428), which they rule as e1–e5; operator 2026-09-25: 'see your github issue, it is there'"
status: RULING-REQUESTED
done_when: "the elders have ruled e1–e5 on this SOW, and ZEO-RT has built what they ruled in the order below, each part gated on zeoci and merged by the operator"
restaufwand: "the elders' ruling; the operator's one account act (the zeo-gateway user and its key, §1); then about 5 runtime PRs over several days, e1 first"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-rerun-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 53250ddf
last_head_work_repo: bc68cbd4
issue_first: true
next_three_acts:
  - "elders: rule e1–e5 on this SOW"
  - "operator (account act): create the macOS user zeo-gateway on matormini and add the iMac app's dedicated key to its authorized_keys with the restrictions in §1"
  - "ZEO-RT: build e1 (the operator socket and the peer check, with the seat-refusal test) first; nothing else ships before it"
ledger:
  - claim: operator-request-unauthenticated
    state: FINDING
    commit: zero-employee@bc68cbd4
    check: "internal/service/operator.go:19-60 handleOperator authorizes by the device ID in the request alone; api.go:139 captures the kernel peer but handleOperator never reads it; no live runtime has an operator/ store (no device enrolled), and ~/.ssh/authorized_keys has no gateway key, so it is latent"
  - claim: gateway-readbacks
    state: FINDING
    commit: zero-employee@bc68cbd4
    check: "evidence readback-same-uid-20260925.txt, from gateway-readback-v1.sh (ZEO-LEDGER's isolation-readback-v1.sh, with check 4 adapted): 1, 2, 3a PASS; 3b FAIL; 4 PASS"
---

# ZEO-RT-SOW-44: the answer to ZEOAPP's runtime contract, under the elders' e1–e5

Kept verbatim in evidence: ZEOAPP's request (`zeoapp-request-as-received.txt`, sha256 `91698f60…`) and the elders' constraints (`elders-constraints-e1-e5-as-received.txt`, `d0cac4a3…`).

**zeoapp owns the look. ZEO-RT owns the store, the log and every act.** Below, for each of the elders' points: how the design meets it, or why it can't. Then each method: accept, change or refuse, and the order.

## 0. A finding first: the runtime would let a seat act as the operator today

- **The hole.** `zeo gateway serve` (cmd/zeo/operator.go:19) is a stdio program meant to be started by an SSH forced command. It forwards each request to the runtime's local socket, `service/zeo.sock`, as `operator.request` with the device ID it was started with.
- **The runtime never checks who is calling.** `handleOperator` (internal/service/operator.go:19-60) authorizes by that device ID alone. The socket reads the caller's kernel identity (api.go:139, `processidentity.Peer`), but `handleOperator` never looks at it.
- **Why that matters.** Every seat runs as the same Unix user (`rodbot`) and can reach that socket. A device ID is not a secret: it sits in the forced command and on disk. So once a device is enrolled, any seat could send `operator.request` with its ID and act as the operator for every capability that device holds.
- **Latent, not live.** None of the three live runtimes has an `operator/` store (no device is enrolled), and `~/.ssh/authorized_keys` holds no gateway key. It must be closed before any gateway goes live, so it is e1's first build.

## e1. Identity from the connection

**The elders' points:** identity comes from the connection, never from `hello`. Only a gateway connection over SSH with the operator's own key may act as the operator seat. That key is dedicated to the app on the iMac and restricted in `authorized_keys`: a forced command, no pty, no port forwarding. A seat on matormini that reaches the gateway's local socket can never post, file or record anything as the operator, whatever it sends in `hello`. There is a test that a seat's attempt is refused.

**How the design meets them.**
1. **A user boundary: the gateway runs as its own macOS user, `zeo-gateway`, not as `rodbot`.**
   - Every seat runs as `rodbot`, so no check on `rodbot`'s side can tell the gateway from a seat. The kernel can, if the gateway is another user.
   - The iMac app's key is authorized **only** in `~zeo-gateway/.ssh/authorized_keys`, as one line:
     ```
     restrict,command="/usr/local/libexec/zeo/zeo gateway serve --runtime-root <root> --device rodimac-zeoapp-1" ssh-ed25519 <the app's key> zeoapp@rodimac
     ```
     `restrict` turns off pty, port, agent and X11 forwarding. The forced command fixes the device. The key is generated on the iMac for the app alone.
   - Creating the user and adding the key are **the operator's acts** (R-31e).
2. **The runtime admits operator methods only from that user.**
   - A second socket, `service/operator.sock`, is the only place `operator.*` methods are served. It is created so that `zeo-gateway` can connect (a group both share).
   - Every request checks the kernel peer: the UID must be `zeo-gateway`'s, and the executable must be the installed gateway binary.
   - `service/zeo.sock`, which the seats use, **refuses `operator.request` and every operator method** whoever sends it.
3. **The device comes from the forced command, never from `hello`.** `hello` carries no identity field the runtime reads. It only negotiates capabilities.
4. **The test (in e1's build).**
   - A client running as the test's own UID sends `hello`, then `message.post`, to `operator.sock` while the runtime expects a different UID. Both are refused with `operator.peer_refused`, and nothing is written.
   - The same request to `zeo.sock` is refused with `operator.method_refused`.
   - A client whose UID and executable match is admitted.

**The refusal at `work_ledger.go:61`: its history and why it stays.**
- **When.** It was added in `c662e1f3` (2026-09-21, "Route fixed ledger writes through authenticated provider and canonical work custody"). Two sibling refusals came with it: `work_ledger.go:101` (`7137461b`, a `say` may not be addressed to `operator`) and `organization/ruling_request_authorization.go:29` (a ruling-request session may not be the operator's).
- **Why.** Ledger writes come from a **peer session**: the runtime maps the calling process, through its kernel identity, to a registered provider endpoint, that is, an AI seat. The operator has no provider session, so an endpoint claiming the operator's seat can only be a machine posing as him. The refusal keeps every AI session from writing as the operator.
- **What changes.** Nothing on that path. The operator's messages take a **separate path**: the authenticated operator socket calls a ledger append that never uses `WithPeerSession`, with the seat fixed to `operator` by the connection. Line 61, and its two siblings, stay for every peer path.
- **One question for the elders (e1a).** Threads need seats to write *to* the operator. Line 101 forbids that today. ZEO-RT proposes allowing `say` to `operator` for `kind: message` only: a question or an answer, never a ruling, a brief or an approval. The elders rule it. Until they do, threads show only what the operator writes.

**Rulings arrive through intake, never as plain messages.**
- `message.post` accepts only `kind: message`. It refuses `ruling`, `charter` and `brief`, and the refusal names intake.
- A ruling, charter or brief is filed only through `intake.preview` (which returns the sha256, the target path and the seat, and commits nothing) and then `intake.add {…, expected_sha256}`, which refuses on any mismatch. So its sha256 is recorded before any seat can act on it (R-36g). A seat's thread shows a filed item as a link to its intake record, never as the text itself.

## e2. Who commits, who reads GitHub, and approvals

**Who commits intake.** Intake writes into the records repos.
- **Today:** the runtime commits in the org's records worktree under the integrator's git identity (ZEO-LEDGER, R-35a), and pushes the records branch through the integrator's own push route (its wrapper, under ruling r5).
- **After R-36's rollout:** it commits through `mator-ledger`, with a token minted for the records fork with Contents write only (R-36c, R-36g).
- **Never** the operator's credential, and never the app's: the gateway and the app hold none.

**Who reads GitHub for `operator.waiting` and `approval.queue`.**
- **Today:** the runtime's controller, through the existing checks App (`zeo-delivery`, integration 4796237). Each read uses an installation token minted per request, scoped to the one repository and to `pull_requests: read` and `metadata: read` (R-36c's scoping).
- **After the rollout:** the read-only `rodriveracom-gold-mirror` App (R-36k), minted the same way.
- **Never** the operator's token or a seat's token. The gateway has no GitHub credential at all (e5).

**`approval.record` only records.**
- It is accepted only on the operator socket (e1).
- Each record carries GitHub's own ids: the pull request, and the **review id** of the operator's approval or the **merge commit SHA**.
- Before the runtime stores it, it reads GitHub with the read identity above. The review must exist, be by `rodriveracom`, be `APPROVED`, and sit on the recorded head, or the merge commit must be that pull request's. A mismatch is refused.
- **Nothing the runtime does can start, repeat or complete an approval.** The runtime has no GitHub write identity on this path. `approval.queue` only lists what is waiting. The act is the operator's, in the app, with his own credential and Touch ID (charter §6).

## e3. The interim records relay

- **Only four verbs:** `zeo board`, `locate`, `read` and `triage`, always with `--json`.
- **How it runs.** It is a runtime method on the operator socket, `records.relay {verb, args}`. The verb comes from a fixed set, and each argument is checked against that verb's own pattern: paths inside the records root, IDs by their grammar. It runs as `exec.Command(<fixed zeo binary>, verb, args…, "--json")`, **with no shell**.
- **Enforced on matormini, by the runtime,** never trusted to the app.
- **It goes away when `records.board` and `records.read` ship.** A test fails the build if both exist at once.

## e4. The seats' terminals, relayed read-only

- **Only to the operator connection.** `console.catalog`, `console.snapshot` and `console.geometry.*` are served on the operator socket only (e1). Terminals can show secrets.
- **Never written anywhere.**
  - The runtime answers from memory, and writes no snapshot to disk or to any log on matormini.
  - The gateway relays frames and logs no payload.
  - On the iMac, the app keeps snapshots in memory only (ZEOAPP's commitment).
  - A test checks that the gateway's and the runtime's logs contain no snapshot bytes after a relay.
- **No input.** No method that writes to a seat's terminal is on the operator socket's allow-list, and a test asserts that. Input needs its own ruling later.

## e5. The gateway holds no GitHub credential, and listens on no network port

**The four readbacks** (ZEO-LEDGER's `isolation-readback-v1.sh`, with check 4 adapted to "the gateway still serves"), run in the gateway's own process environment. That means the environment an SSH forced command would give it today, under `rodbot`, since `zeo-gateway` does not exist yet. The results are in `readback-same-uid-20260925.txt`:

| # | Check | Result |
|---|---|---|
| 1 | `gh api user` fails, not authenticated | PASS (rc 4) |
| 2 | `gh auth status` shows no account | PASS |
| 3a | `git ls-remote` over HTTPS on the private org repo fails | PASS |
| 3b | the same over SSH fails for lack of a key | **FAIL** (rc 0) |
| 4 | the gateway still serves (a framed `hello` gets a framed reply) | PASS (`operator.runtime_unavailable` from the Canary runtime, which has no gateway methods) |

- **Why 3b fails.** `ssh` finds `rodbot`'s GitHub key through the user database, whatever `$HOME` says. ZEO-LEDGER reached the same result. **Only the `zeo-gateway` user can pass all four.** It has no keys, no `gh` config and no keychain items.
- ZEO-RT re-runs the readback as `zeo-gateway` once the operator creates it, and records the result here.

**No network listener.**
- The gateway is stdio only, started per SSH connection by the forced command. It opens no socket of its own.
- The runtime's sockets are Unix sockets.
- The readback adds `lsof -a -p <gateway pid> -iTCP -sTCP:LISTEN` (and UDP), which must print nothing. SSH is the only way in.

## The methods: accept, change or refuse

| Method | Answer |
|---|---|
| `records.board {org?, project?}`, `records.read {path}` → `{path, commit, sha256, frontmatter, body_markdown}` | **Accept.** Served from the records repo at a named commit; `sha256` is of the file's bytes. |
| `records.relay` (e3, interim) | **Accept, limited** as in e3, until the two above ship. |
| `operator.waiting {}` → `{read_at, rulings_to_send[], approvals[], blocked_seats[], threads[]}` | **Accept.** The runtime computes every item, and its GitHub reads use e2's read identity. |
| `thread.list`, `thread.get` | **Accept.** Each message carries `message_id`, `parent_id`, `from{seat,actor}`, `to[]`, `created_at`, `body_markdown`, `body_sha256`, `kind` and `filed_as?`. Built on the work ledger's `say`. |
| `message.post` | **Change.** The sender is **not** taken from `hello`: it is fixed to the operator seat by the connection (e1). `kind` must be `message`. `client_message_id` makes a retry idempotent. |
| `thread.mark_read` | **Accept.** Operator connection only. |
| `events.list` + `message.created`, `thread.updated` | **Accept,** after a cursor, as asked. |
| `intake.preview`, `intake.add {…, expected_sha256}` | **Accept.** The committer is e2's, and `intake.add` refuses on a hash mismatch. |
| `console.catalog`, `console.snapshot`, `console.geometry.*` | **Accept, read-only,** under e4. |
| `approval.queue` | **Accept.** It lists; it never acts. |
| `approval.record` | **Change.** GitHub's own ids are required and checked against GitHub before storing (e2). |
| Any method that starts an approval, or writes to a seat's terminal | **Refuse.** |

## The build order

1. **e1: the operator socket, the peer check and the seat-refusal test.** This closes §0. It needs the `zeo-gateway` user. Nothing else ships before it.
2. **`records.board` and `records.read`,** with `records.relay` (e3) only if 2 takes longer than one working day.
3. **Messaging for the operator seat:** `message.post`, `thread.list`, `thread.get`, `thread.mark_read`, and the `events.list` additions. This is the critical path ZEOAPP named. e1a decides whether seats' replies appear.
4. **`operator.waiting` and `approval.queue`** (read-only), then **`approval.record`.**
5. **`intake.preview` and `intake.add`.**
6. **The `console.*` relay** (e4).

Each part is gated on zeoci and merged by the operator. `hello` advertises only what has shipped, so zeoapp turns each screen on as it arrives.
