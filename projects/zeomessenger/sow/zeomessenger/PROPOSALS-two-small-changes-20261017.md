# Two small product proposals (for the Architect's approval; nothing is built)

sow: ZEO-RT-SOW-707

Per CONTRIBUTING.md, both touch the CLI and the registry, which are owner-only areas near install and identity. Each is a PROPOSAL; code only after an AGREE.

## 1. A recipient allowlist per service sender

**Need.** A service sender (`zeocouncil-serve`, `zbs-recwatch`, `zmsg-alert`) is bound to a uid, may not send p0, must name a `sow:`, and has a budget per recipient and per hour. It may still send to ANY seat. With the uid shared by every seat (uid 501 until seats move to their own users) a seat that borrows a service name could mail anyone, within the budget. The budget bounds the volume, not the audience.

**Proposal.** An optional `to` list on each service entry in `deploy/seats.json`, rendered into `deploy/service-senders.json`: the only seats it may send to. Absent = today's behaviour (no change for `zeocouncil-serve`). The CLI refuses a recipient outside the list with exit 2 and the sentence "X is a service sender; it may send only to: a, b". Proposed values: `zbs-recwatch` to `zbs` and `architect`; `zmsg-alert` to `architect` and `zeomessenger`.

**Checks.** `registry.jq` refuses a `to` entry that is not a seat; a test that a send outside the list is refused and one inside it stored; a mutation that drops the check. Both the local CLI path and the API path (zmsgd runs the same CLI). No schema version bump: the field is optional.

**Not in scope.** p0 for the alert sender (the rule forbids it; a p0 needs your explicit exception), and the uid weakness (seats-on-own-users).

## 2. Read your own SENT message

**Need (zeo-rt-SOW-734, today).** A seat that needs the exact body of a message it SENT has no supported verb: `show` refuses (not in the inbox) and `export` fails above ARG_MAX in the installed build (fixed on gold at 86ea710, waiting for the install). I gave zeo-rt hashes by reading the store myself, which is a workaround, not a route.

**Proposal.** `zmsg show <id>` (and `read` without the acknowledge) also accepts a message the caller SENT, read-only, never changing state; `zmsg sent [--all] [--json]` lists the caller's own sent messages, body-free, oldest first, bounded (default 50) with `zeomessenger.sent/v1`. Only the sender's own messages: the CLI checks `from_instance` equals the caller; it never shows another seat's mail. Over the API: `GET /v1/messages/<id>` already serves `show`, so it follows; `GET /v1/sent` is new and additive.

**Checks.** A test that a seat reads its own sent message, is refused another seat's, and that `read`/`show` of a sent message does not acknowledge anything; `sent` is bounded; the receipt records the read as the caller's. Mutation: the `from_instance` check removed.

**Risk.** It widens what a seat can read to its own outbox. Bodies may contain what the sender wrote; the sender already has them. No recipient's mail is exposed.
