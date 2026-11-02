# The ZEOconnect deploy mechanism, as it is, for the messenger and runtime CD design

sow: zeoconnect-ops SOW-10 (section 11), for ZEO-RT-SOW-707 and zeo-rt's runtime deploy SOW. Created 2026-10-17 · Status: FINDING.
Source: rodriveracom/zeoconnect at d328a608 (`deploy/consumer/`, `app/consumer/`, `deploy/hetzner/`, `scripts/deploy_hetzner.py`). No address, key or secret is in this file.

## 0. One correction to the premise (read first)

The request says zeoconnect "deploys itself on every merge to main". **Today it does not.** What exists is a designed, pull-based consumer. Its local half is built (feed, installed copy, state), but its **host half (root actuator, generation file, forced-command key) was never installed** and its **launchd jobs were never loaded**. Every production change to ZEOconnect so far, including the live release 0.1.0a1+3c9bf93afe39, was a hand-run, council-reviewed script typed by the operator. There is **no GitHub Actions workflow and no CI deploy key**; `.github/` holds none. Copying "the workflow file" is therefore not possible: it does not exist. Copy the consumer design below, and treat it as proven in tests, not proven in production.

## 1. The mechanism (what to copy)

Pull, not push. Two launchd jobs on matormini, every 5 minutes, running an INSTALLED released copy of the tool, never a checkout:
1. **Builder** (interim producer, expires 2026-10-26, when Pomar's signed build replaces it): builds gold `main`'s head in a clean detached checkout from a mirror into a **feed** as a hash-pinned release: exactly four files (wheel, `requirements.txt` with `--hash` pins, `SHA256SUMS`, `release.json`; schema `zeoconnect-release/1`, repository, commit, version, tag, sequence, migrations_sha256, artifact digests and sizes).
2. **Consumer** (one locked pass): reconcile, then deploy **at most one** newer release from the feed, read it back through the public origin, and **roll back to exactly the predecessor** on failure. Each outcome is a receipt, mailed to the Architect. Anything it cannot decide safely is a **hold**: it stops the consumer until a person clears it with a reason and evidence; a hold is never removed.

## 2. The host side (what makes it safe)

- **A root-owned actuator** (`/usr/local/libexec/zeoconnect/web-actuator`, stdlib-only, mode 0755) with a **fixed set of verbs**: status, prepare, receive (files arrive on stdin under the lock), install (the host builds its own venv), verify, release_of, precheck, switch, remove. The consumer never sends shell to root. It checks the actuator's sha256 equals the one in its own release before every pass.
- **One host lock** around every effectful verb.
- **A generation fence**: root-owned `/etc/zeoconnect/web-consumer-generation` holds the admitted generation; every effectful verb must present it; the consumer's own `state/generation` must match. Withdrawing a consumer = change both numbers.
- **Rollback only to the predecessor the actuator itself recorded** at the last activation (`/srv/zeoconnect/activation.json`), never a caller-chosen older release.
- **A forced-command SSH key**: the consumer's key is named in `authorized_keys` with `command="/usr/local/libexec/zeoconnect/ssh-gate",no-pty,no-port-forwarding,no-agent-forwarding,no-X11-forwarding`, so it can run only the actuator's pinned verbs, never a shell. Today the design still logs in as root with that gate (the "root-SSH transition", Architect #83 approval, low 9).
- **Release directory**: `/srv/<service>/releases/<version>-<commit12>/` holding exactly the four files plus a host-built `.venv`; a `current` symlink switched atomically; service env files in `/etc/<service>/` mode 0400, one OS user per service.
- **Readback**: the service answers with a `ZEOconnect-Release` header (WEB on every response, the Broker on `/healthz`); the consumer requires it to equal the expected release identity after the switch, and rolls back if not. Every pass also checks the host still serves the release its last receipt left current.

## 3. How the runner reaches the server

The consumer runs on **matormini itself** (a Mac already on the tailnet), over SSH with a key used only for this, host pinned in a single-entry `known_hosts` file. There is no CI runner and no ephemeral `tag:ci` node in the zeoconnect design; matormini IS the "runner already on the tailnet" the request allows for. It would need no ACL change beyond reaching the VPS's SSH.

## 4. What the messenger and runtime must ADD (gaps, not copied)

1. **Per-service deploy user, not root.** The zeoconnect actuator is root-owned and zeoconnect-specific. Each new service needs its own actuator (or a parameterised one), run by its own deploy user via a forced command, authorised to install and switch only THAT service's release directory and restart only THAT service's unit (a narrow sudo rule or a systemd polkit rule). Not designed yet.
2. **Signing.** zeoconnect's interim feed is a hash check, not a signature, and `uv build` fetches its backend from PyPI without a hash pin. "A signed, sha-pinned release" needs Pomar's signed build; until then the honest claim is sha-pinned only.
3. **A tailnet-only server** changes nothing in the pull model (matormini reaches it directly) but needs the tailnet ACL to let matormini's tag reach the deploy users' SSH only.
4. **Stateful services.** The zeoconnect release holds no local data; the messenger store does. Cutover, migration and rollback of the store are outside this mechanism and must be designed (export, import, count-and-hash, no double delivery).
5. **The first install is not automatic.** The one-time setup (actuator, generation file, forced-command key, launchd load) is operator work, once, typed as hash-pinned lines.

## 5. Proven versus not

- Proven by tests in the repo: release parsing, the consumer state machine, hold and rollback intents, the actuator verbs and the ssh-gate.
- Not proven in production: the host half has never been installed, the launchd jobs were never loaded, and no merge has ever deployed itself. The one live deploy of the consumer's mechanism was a hand-run script that followed the same order (verify, stage, migrate, switch, readback).
- Known blocker for `zeoconnect` itself, unrelated to messenger: the consumer holds until the migration stack through 20261013320000 is applied and cleared with `--applied-migrations-sha256`.
