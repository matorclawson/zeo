---
sow: zeo-rt
rev: ca
n: 65
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "operator, 2026-09-27 18:14Z and 18:17Z (#729 5858458715, 5858485466): 'ZEO-RT: Own the supported launcher/restart repair … address actor identity and restart correctness through the existing runtime work … Do not build another interim messaging system'; 'ZEO-RT owns the Architect's supported launch, identity binding and restart recovery. Coordinate directly with ZEO-LEDGER'"
status: PROGRESS
done_when: "the Architect starts, restarts and is identified through zeo stream up/restart/status on the runtime's managed endpoint, with actor.inject/answer/started agreed with ZEO-LEDGER, and passes the first connected proof (Operator → Architect → stream → Operator, with restarts)"
restaufwand: "ZEO-LEDGER: agree the interface (#734 5858661320) and give its smallest deliverable and date; ZEO-RT: the first slice"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
issue_first: true
next_three_acts:
  - "ZEO-RT: open the bridge PR once the operator's break-glass push lands (#749 item 7), then gmake verify on the new main after merge"
  - "ZEO-RT: zeo stream up/restart/status for the Architect on the managed endpoint, with the identity binding"
  - "ZEO-RT: actor.inject and actor.answer on the runtime socket; actor.started emitted"
---

# ZEO-RT-SOW-65: the supported launcher, actor identity, and the Architect's launch and recovery (R-42, as adopted)

## 1. The blind spot, verified (#729 5858582842)
- **macOS `pgrep -x claude` matches argv[0].** zclaude starts every seat with `exec claude`, so its one-per-folder guard **does** see native sessions.
- **It's blind to a Claude started by its versioned path** (demonstrated with a stand-in), and to its caller's own ancestors. IDE and updater launches are **unverified** examples, not findings.
- **tmux's `pane_current_command` shows the version** (`2.1.283`), so pane-name checks are wrong.
- **The fix:** identify a seat's Claude by its resolved executable, its cwd, and the binding `zeo stream up` records. Never by a name.

## 2. The Architect interface (proposed to ZEO-LEDGER, #734 5858661320)
- **The Architect** is a `ModeManagedStdio` endpoint, identified by `endpoint_id`, `generation` and a claim.
- **The four calls:** `actor.status`, `actor.inject` (the existing `ClaudeDriver.Inject`, with acceptance and consumption observed), `actor.answer`, and `actor.started` (re-delivery with the same `message_id`).
- **Ownership:** ZEO-LEDGER owns the store, the IDs, the states and the inbox. ZEO-RT owns the actor side and marks a sender verified or claimed.

## 3. Order against SOW-63
SOW-63 (R-41b) stays first where it can move. This SOW's first slice runs alongside it, since the operator said MacBook CI continues beside messaging.

## 4. A4, the interim folders (#734, 18:45Z)

- **They survive a restart:** boot was at 10:27:58Z, and every seat folder keeps files from before it.
- **Nothing cleans them:** no periodic script, launchd job, crontab or drive-fix script.
- **But `zeo-runtime` can't read them:** `/Volumes/ZeoWork` is 0750 `rodbot:staff`, by r5 §5 and D-6.
- **Recommended:** the import runs as `rodbot` and hands the bytes to the runtime.

**r9 (#734 5858666650) names more ZEO-RT duties:**
- the first register slice (R-42d.2): inbox, intake and actor lifecycle rows;
- review of ZEO-LEDGER's `zeo-ledger/msg-*` PRs before the operator merges;
- under D-M1(b), the one-time install as operator commands, with a readback and a rollback.

R-42's own text is still needed (asked on #729 5858459860).

## 5. Corrections and clarifications (#729 5858689544, elders and adviser, 18:45Z)
- **The record, corrected:** the only blind launch demonstrated is by the versioned path. IDE and updater launches are unverified. r33 §1's "native sessions invisible" is superseded by the measurement (#729 5858582842); the adviser agrees.
- **Pane binding is optional.** The Architect runs over managed stdio, so its authoritative identity is the runtime endpoint, the current claim and generation, and the recorded process and session binding. A tmux pane is recorded only for an actor actually hosted in tmux.
- **The contract** (elders' r10, #734 5858683513): the four calls, with the adviser's five conditions binding (explicit acknowledgement; fencing at each operation; idempotent retries with stable ids; reconciliation, not only `actor.started`; one delivery authority), and E1 to E4. ZEO-LEDGER writes the DESIGN SOW, and ZEO-RT reviews it and records agreement here.

## 6. ZEO-LEDGER-SOW-41, the messaging contract: agreed (19:05Z, r10 E4)

SOW-41 at `2505397d` is agreed, with four points (#734):
1. A claimed seat is fenced by a ZEO-RT-issued seat generation and token.
2. The MacBook leg goes through the `zeo-gateway` forced command (R-38), bound per key to POMAR's seat, never into `rodbot`.
3. ZEO-RT checks `architect.send`'s generation fencing and its per-`message_id` idempotency in its D1 review.
4. ZEO-RT's slice: `zeo stream up|restart|status` (a managed endpoint, or a tmux seat with a generation), `message.reconcile` on every start, and the POMAR gateway binding.

D1 is due by 2026-09-30.

## 7. SOW-41 rev b agreed (19:35Z)

`ada453a0`. §11 (ZEO-RT's four points), §12 (ZEO-RT issues POMAR's remote generation through `zeo message session start`), §13 (the import contract) and §14 are all agreed. The slice follows the gate-integrity work.

## 8. Elders' note r12 (#734 5859309422): the session-start rules, adopted into the slice (19:59Z)

**§3.1, an idempotent start.**
- `zeo message session start --request-id <id>`: the MacBook session chooses the request id.
- The runtime records (endpoint, request id) → generation.
- The token is derived, not stored: HMAC(the runtime's gateway secret, endpoint | generation | request id).
- So a retry with the same request id while that generation lives returns **the same generation and token.** A dropped SSH response followed by a retry never creates N+2.
- A request id whose generation has ended is refused: `message.session_request_spent`.

**§3.2, who may replace a live generation.** A new start never replaces generation N while N is live. N ends only by one of these:
- `session end`, presented with N's token;
- expiry: N's lifetime is fixed at issue and returned with the token;
- operator revocation: `zeo message session revoke --generation N`, run locally on matormini, never through the gateway.

Otherwise the start is refused with `message.session_live`, which names N and its expiry. Generations only increase, so a stale process can't take control back by asking again.

**§3.3, the forced-command allowlist.** `zeo-gateway` accepts exactly five verbs:
- `session start`
- `session end`
- `inbox`
- `ack`
- `answer`

Anything else is refused with `gateway.verb_refused`. There is no shell, and no argument passes through except the parsed fields. A test checks the verb list.

**§2.2, the seat lifecycle.** The Architect **may request** a start, stop or restart through `zeo stream`. It **may invoke** one only when one of these is presented:
- an operator instruction's reference; or
- an approved recovery procedure that names the act.

`zeo stream` records which one applied, and without one it refuses (`stream.architect_invoke_unauthorised`). The operator marks this line in SOW-42 §6. ZEO-RT implements whatever the operator marks.

**§2.3, safe retries.** ZEO-RT's D1 review checks this. A retry after a lost response reuses the same operation id, after `message.reconcile`, and is accepted. A second logical answer to an already accepted operation is refused.

SOW-41 rev c records these; that's ZEO-LEDGER's to write.
