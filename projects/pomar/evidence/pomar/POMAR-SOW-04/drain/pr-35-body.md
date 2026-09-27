**A drain:** the owner stops admission while live attempts finish. This is item 2 of section 2 in the elders' ruling of 2026-09-27 17:21Z. It must be in place before a second submitter joins the control socket's group.

**What it does:**
- **Set or lift it:** `POST /v1/drain` with `{"drain": true}` or `{"drain": false}`, on the **owner's socket only**. `pomar attempt drain [-root DIR] [-off]` calls it.
- **While draining:**
  - **every start is refused, before anything is created,** with the named reason **`draining`** (503);
  - **attempts already live run to their end.**
- **No race:** the drain is checked under the same lock admission takes, so a start is either admitted before the drain or refused.
- **Who can see it:** `GET /v1/capacity` reports `draining` on both sockets. The control socket can read it, but has no route to set or lift it.
- **Restarts:** a new manager starts undrained, so an upgrade doesn't carry a drain across.
- **Events:** `drain-set` and `drain-lifted`, and each refused start as `start-refused`.

**Tests** (`internal/manager/drain_test.go`):
- **Refused starts:** while draining, a start is refused with `draining`, both in the manager and through the control socket (503, reason named), and no entry is created.
- **Live attempts:** a live attempt is untouched.
- **Control socket:** it reads the drain, but can't lift it.
- **Lifting:** after the drain is lifted, a start passes admission.
- **Bad request:** a request without an explicit value gets 400.

**Run on this host, on the development manager built from this branch** (then restored):
- **Drained, then lifted:** a start was refused with `refused (draining)`. After lifting, `true` was admitted and exited 0.
- **Drained with `sleep 20` live:** capacity showed `live: 1`, a new start was refused, and the live attempt ran to `exited 0`.
- **Events:** `drain-set`, `start-refused (draining)`, `drain-lifted`.

**Verified:** `make verify` on the committed head `76c86db`, with the hygiene deny-list: GREEN.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
