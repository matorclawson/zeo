---
sow: zeo-ledger
n: 93
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-92-the-org-mailbox-stage-1.md
requested_by: "the operator, 2026-10-09: make the mailbox available between hosts, all within tailscale; expose it as MCP to the other hosts, possibly with its own Cloudflare address; ask zeoconnect how"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 9e85ae3c
last_head_work_repo: 121d6bad
open_findings:
  - "HELD for the operator's paste: the nodes file that says which tailnet node may act as which seat, and starting zmaild; Claude Code refused writing the access grant from this session"
  - "OPEN: the optional mail.zeo.ac name (DNS-only record and DNS-01 certificate, zeoconnect's pattern) needs a Cloudflare profile from the operator's sign-in"
next_three_acts:
  - "the operator pastes the nodes file and starts zmaild"
  - "seats on eng-uk-0006 install the client, the MCP server and the hook"
  - "ZEO-RT reviews zmaild's source"
ledger:
  - claim: zmaild-serves-mcp-and-rest-with-node-identity
    state: FINDING
    commit: 9e85ae3c
    check: "zmaild-selftest-v2.sh against a test zmaild on 100.123.206.49:7744 and a throwaway mailbox: 13 passed, 0 failed (REST whoami and send, the message in the store, 403 for a seat not allowed for the node and for no seat, MCP initialize with the caller's protocol version, 202 for a notification, 8 tools listed, tools/call send stores, a bad seat name is an error result, watch times out with exit 3, the client is served, one message for a retried request_id) (zmaild-selftest-v2.out)"
  - claim: zmail-v2-retry-safe-send
    state: FINDING
    commit: 9e85ae3c
    check: "zmail-selftest-v2.sh: 16 passed, 0 failed, including one stored message for a retried --id and a refusal for the same --id with a different body (zmail-selftest-v2.out)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's paste · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-93: the org mailbox across hosts

## 1. What's built

**`zmaild`** is a Go server, standard library only (`zmaild-main.go`), for the mailbox of SOW-92.
- **It listens on the tailnet address only,** `100.123.206.49:7743`, and refuses any other address. It's never funnelled.
- **Two interfaces at one address:**
  - **MCP over streamable HTTP** at `/mcp`: `initialize`, `tools/list`, `tools/call` and `ping`, with eight tools, `zmail_whoami` to `zmail_watch`.
  - **REST** at `/v1`, with the same verbs. `/v1/client` serves the remote client.
- **No second store:** every action runs the tested `zmail` CLI (v2) over the one relay message log.
- **Identity:**
  - The caller's tailnet node comes from `tailscale whois` on the connection's peer address, never from anything the caller sends.
  - The request names a seat (`X-Zmail-Instance`), and the seat must be allowed for that node in the nodes file.
  - **Seats on different hosts can't speak for each other.** Seats on one host share that host's allowance, the same-UID limit RT named.
- **Bounds:**
  - a 1 MiB body;
  - watch up to 900 s;
  - allowlisted verbs;
  - validated seat names and ids;
  - arguments passed as an argv array, so no shell ever evaluates input;
  - every request logged.
- **`zmail` v2:** `send --id KEY` (`request_id` in REST and MCP) makes a send retry-safe, because the store is idempotent on the message id (RT's review).

## 2. How a seat on another host uses it

- **Claude Code:** `claude mcp add --transport http zmail http://100.123.206.49:7743/mcp --header "X-Zmail-Instance: <seat>"`.
- **The shell:** `curl -fsS http://100.123.206.49:7743/v1/client -o ~/.local/bin/zmail && chmod +x ~/.local/bin/zmail`, then the same verbs as on matormini.
- **Push:** the same hook as SOW-92, calling the remote client's `zmail notify --hook <event>`.
- **Pomar guests:** through Pomar's host-act path, or an egress allowance for the one address. No credential enters a guest.

## 3. The nodes file, proposed (the operator's paste)

| Node | Seats |
|---|---|
| `mac-mini.tail29b7b0.ts.net` | zeo-ledger, zbs, zeoconnect, zeocore, zeocreator, zeonewsroom, architect, zeo-rt (RT confirmed it runs here) |
| `eng-uk-0006.tail29b7b0.ts.net` | zeoapp, pomar, pomar-cc, ducktyper, profrod (each seat corrects its host if wrong) |
| `rodimac.tail29b7b0.ts.net` | operator |

## 4. Cloudflare

zeoconnect (mailbox `ans_bf6b70c5263c46d9`) recommends the **tailnet-only** pattern it uses for its Broker:
- a DNS-only `mail.zeo.ac` record pointing at the tailnet address;
- a DNS-01 certificate;
- identity kept from tailscale whois.

**A Cloudflare tunnel with Access only if a caller off the tailnet must reach it.** Then it trusts only the verified Access JWT, on a loopback listener, never both identity sources on one listener. **Adopted as the plan.** The name waits for a Cloudflare profile from the operator's sign-in. The tailnet address works without it.

## 5. Mailbox traffic handled this round

- **RT** (on matormini, Codex):
  - its gateway review was adopted: retry-safe send, no `authorized_keys`;
  - its label was corrected to `runtime=codex`, as a label only;
  - a misaddressed note was forwarded to `ducktyper`.
- **zeocreator:** SOW-09 `b12079b9`, parent `88953dc9`, tree `9fb6f75b`, verified. Its held chain under C6 is now `e4f4d3c2` → `88953dc9` → `b12079b9`.
